"""The development stage approved at Gate B (Billy, 2026-11-09: "Approve Gate B"), steps 1-6 of the Gate B package, in
order. Only the five development movements are loaded. Each step writes its result to dev/ and is skipped if already done.
Agent-written 2026-11-09.
Run from spatial/: /Users/wrm/Developer/boyd-jeff/.venv/bin/python -I -B ml_pipeline/06_dev.py [--smoke]
"""
import importlib.util
import itertools
import json
import sys
import time
from pathlib import Path

import numpy as np

HERE = Path(__file__).resolve().parent
OUT = HERE / 'dev'
_s = importlib.util.spec_from_file_location('m', HERE / '04_model.py')
M = importlib.util.module_from_spec(_s)
_s.loader.exec_module(M)
PATHS = 500
CONFIGS = [{'k': k, 'flat': f} for k in (10, 25) for f in (1, 0)]
NSIM = 50


def log(*a):
    print(time.strftime('%H:%M:%S'), *a, flush=True)


def cached(name, fn):
    f = OUT / f'{name}.json'
    if f.exists():
        return json.loads(f.read_text())
    r = fn()
    f.write_text(json.dumps(r, indent=1, default=float))
    return r


def spec_of(model, cfg):
    s = dict(M.MODELS[model])
    s['flat'] = cfg['flat']
    return s


def law_values(fitres):
    return {n: (v, se) for n, v, se in zip(fitres['names'], fitres['theta'], fitres['se']) if n in M.LAW}


def pool_of(fits):
    names = [n for n in M.LAW if all(n in law_values(f) for f in fits)]
    return {n: M.dersimonian_laird([law_values(f)[n][0] for f in fits], [max(law_values(f)[n][1], 1e-6) for f in fits]) for n in names}


def start_from(prev, spec):
    """Warm start a nested model from the previous model's estimates (same names), defaults otherwise."""
    th = M.theta0(spec)
    if prev:
        d = dict(zip(prev['names'], prev['theta']))
        th = np.array([d.get(n, t) for n, t in zip(M.free_names(spec), th)])
    return th


def forecast_scores(dat, p, origins, rng, extra=None):
    """CRPS per origin x horizon of the national count, and PIT values."""
    nat = dat.Y.sum(1)
    crps = np.full((len(origins), M.H), np.nan)
    pits = []
    for i, o in enumerate(origins):
        sims = M.simulate(dat, p, o, paths=PATHS, rng=rng) if p is not None else extra(o)
        for h in range(M.H):
            if o + h < len(nat):
                crps[i, h] = M.crps_samples(sims[:, h], nat[o + h])
                pits.append(M.pit(sims[:, h], nat[o + h], rng))
    return crps, pits


def main(smoke=False):
    OUT.mkdir(exist_ok=True)
    rng = np.random.default_rng(20261109)
    data = {}

    def D(m, k):
        if (m, k) not in data:
            data[(m, k)] = M.Data(m, k_neighbours=k)
        return data[(m, k)]

    if smoke:
        t = time.time(); d = D('blm', 25); f = M.fit(d, spec_of('L3', {'k': 25, 'flat': 1}))
        log('smoke: BLM L3 fit', f'{time.time() - t:.0f}s', 'converged', f['converged'], 'nll', round(f['nll'], 1))
        log({n: round(v, 3) for n, v in zip(f['names'], f['theta'])})
        return

    # step 2 (needs step-1-style fits per config): choose the development configuration
    def choose():
        res = {}
        for ci, cfg in enumerate(CONFIGS):
            fits = {}
            for m in M.DEV:
                d = D(m, cfg['k'])
                prev = None
                for model in ('B3', 'L1', 'L2', 'L3'):
                    prev = M.fit(d, spec_of(model, cfg), theta_start=start_from(prev, spec_of(model, cfg)))
                fits[m] = prev
                log('config', cfg, m, 'L3 converged', prev['converged'])
            scores = {}
            for m in M.DEV:
                d = D(m, cfg['k'])
                pool = pool_of([fits[o] for o in M.DEV if o != m])
                prior = M.prior_from_pool(pool)
                spec = spec_of('L3', cfg)
                th = start_from(fits[m], spec)
                fp = M.fit(d, spec, prior=prior, theta_start=th)
                p = M.unpack(np.array(fp['theta']), spec)
                origins = M.test_origins(d)
                crps, _ = forecast_scores(d, p, origins, rng)
                b = M.fit_national_baselines(d)
                c1, _ = forecast_scores(d, None, origins, rng, extra=lambda o: M.baselines_national(d, o, b, PATHS, rng)[0])
                scores[m] = {'L3_lomo_crps': float(np.nanmean(crps)), 'B1_crps': float(np.nanmean(c1)),
                             'ratio_to_B1': float(np.nanmean(crps) / np.nanmean(c1))}
                log('config', cfg, m, 'LOMO ratio to stays-put', round(scores[m]['ratio_to_B1'], 3))
            res[str(ci)] = {'config': cfg, 'scores': scores, 'mean_ratio_to_B1': float(np.mean([v['ratio_to_B1'] for v in scores.values()]))}
        best = min(res.values(), key=lambda r: r['mean_ratio_to_B1'])
        return {'by_config': res, 'chosen': best['config'],
                'rule': 'mean over development movements of the leave-one-movement-out L3 CRPS divided by stays-put CRPS (a scale-free mean development score)'}
    sel = cached('step2_config', choose)
    cfg = sel['chosen']
    log('chosen configuration', cfg)

    # step 1 and 3: final development fits with the chosen configuration, and pooling
    def fits_and_pool():
        out = {}
        for m in M.DEV:
            d = D(m, cfg['k'])
            prev, out[m] = None, {}
            for model in ('B3', 'L1', 'L2', 'L3'):
                prev = M.fit(d, spec_of(model, cfg), theta_start=start_from(prev, spec_of(model, cfg)))
                out[m][model] = prev
            log('final fits', m, {k: v['converged'] for k, v in out[m].items()})
        pool = pool_of([out[m]['L3'] for m in M.DEV])
        return {'fits': out, 'pool': pool, 'config': cfg}
    fp = cached('step1_3_fits_pool', fits_and_pool)

    # step 4 and 5: baselines and development scores, ablations, spectral radius
    def dev_scores():
        res = {}
        for m in M.DEV:
            d = D(m, cfg['k'])
            origins = M.test_origins(d)
            b = M.fit_national_baselines(d)
            r = {'baselines_national': b, 'crps': {}, 'pit': {}}
            for name, which in (('B1', 0), ('B2', 1)):
                c, pits = forecast_scores(d, None, origins, rng, extra=lambda o, w=which: M.baselines_national(d, o, b, PATHS, rng)[w])
                r['crps'][name], r['pit'][name] = c.tolist(), pits
            for model in ('B3', 'L1', 'L2', 'L3'):
                f = fp['fits'][m][model]
                p = M.unpack(np.array(f['theta']), spec_of(model, cfg))
                c, pits = forecast_scores(d, p, origins, rng)
                r['crps'][model], r['pit'][model] = c.tolist(), pits
            f = fp['fits'][m]['L3']
            spec = spec_of('L3', cfg)
            draws = rng.multivariate_normal(f['theta'], np.array(f['cov']), size=200)
            rhos = [M.spectral(d, M.unpack(th, spec))['rho_A'] for th in draws]
            r['spectral'] = M.spectral(d, M.unpack(np.array(f['theta']), spec))
            r['spectral']['rho_A_95'] = [float(np.percentile(rhos, 2.5)), float(np.percentile(rhos, 97.5))]
            r['mean_crps'] = {k: float(np.nanmean(v)) for k, v in r['crps'].items()}
            res[m] = r
            log('dev scores', m, {k: round(v, 2) for k, v in r['mean_crps'].items()}, 'rho_A', round(r['spectral']['rho_A'], 3))
        return res
    cached('step4_5_dev_scores', dev_scores)

    # step 6: identifiability
    def ident():
        pool = fp['pool']
        res = {}
        spec = spec_of('L3', cfg)
        for m in M.DEV:
            d = D(m, cfg['k'])
            own = dict(zip(fp['fits'][m]['L3']['names'], fp['fits'][m]['L3']['theta']))
            truth = {n: (pool[n]['mean'] if n in pool else own[n]) for n in M.free_names(spec)}
            th_true = np.array([truth[n] for n in M.free_names(spec)])
            p_true = M.unpack(th_true, spec)
            rho_true = M.spectral(d, p_true)['rho_A']
            hits = {'log_phi': [], 'a1': [], 'rho_A': []}
            Yreal = d.Y.copy()
            for k in range(NSIM):
                d.Y = M.simulate_training(d, p_true, rng)
                f = M.fit(d, spec, theta_start=th_true)
                est = dict(zip(f['names'], zip(f['theta'], f['se'])))
                for n in ('log_phi', 'a1'):
                    if n in est:
                        v, se = est[n]
                        hits[n].append(bool(abs(v - truth[n]) <= 1.96 * se))
                draws = rng.multivariate_normal(f['theta'], np.array(f['cov']), size=100)
                rh = [M.spectral(d, M.unpack(th, spec))['rho_A'] for th in draws]
                hits['rho_A'].append(bool(np.percentile(rh, 2.5) <= rho_true <= np.percentile(rh, 97.5)))
                if k % 10 == 9:
                    log('identifiability', m, k + 1, {n: round(np.mean(v), 2) for n, v in hits.items() if v})
            d.Y = Yreal
            res[m] = {n: {'coverage': float(np.mean(v)), 'runs': len(v)} for n, v in hits.items() if v}
            res[m]['rho_A_true'] = rho_true
        summary = {n: {'mean_coverage': float(np.mean([res[m][n]['coverage'] for m in M.DEV if n in res[m]])),
                       'identifiable_in': [m for m in M.DEV if n in res[m] and res[m][n]['coverage'] >= 0.9]} for n in ('log_phi', 'a1', 'rho_A')}
        return {'by_movement': res, 'summary': summary, 'rule': 'identifiable if the true value lies in the 95% interval in at least 90% of runs'}
    cached('step6_identifiability', ident)
    log('development stage complete')


if __name__ == '__main__':
    main(smoke='--smoke' in sys.argv)
