"""Steps 9-12 (fit on BLM only) and the single test run, exactly as declared in ../PREREGISTRATION.md sections 3-5.
Agent-written 2026-11-09. Nothing here runs a fit without --fit (needs Gate B) or the test without --test (needs Gate C).
Run from persistence/: /Users/wrm/Developer/boyd-jeff/.venv/bin/python -I ml_pipeline/03_model.py [--smoke | --fit | --test]
"""
import itertools
import json
import re
import sys
import time
from math import comb
from pathlib import Path

import numpy as np
import pandas as pd

HERE = Path(__file__).resolve().parent
P = HERE.parent
CM = Path('/Users/wrm/Developer/billy/notes/cone-model')   # the model folder (frozen; read only from here)
sys.path.insert(0, str(CM / 'py'))
import dynamics as D  # noqa: E402

RNG = np.random.default_rng(20261109)
H0 = pd.Timestamp('2016-01-04')                       # history starts here
START, END = pd.Timestamp('2017-01-02'), pd.Timestamp('2025-12-22')
BREAKS = (pd.Timestamp('2021-01-01'), pd.Timestamp('2025-01-01'))
DT, PER = 0.05, 20
SIZE, THETA, G_REC, TAU_V, TAU_M = 4.0, 5.0, 8.0, 5.0, 26.0
GRID = {'beta': [0, 2, 4, 6], 'kappa': [2, 5, 10, 20], 'tau_k': [26, 52, 104], 'c': [0, 0.5, 1, 2]}
LAGS = 12
MOVES = ['climate', 'labour', 'lgbtq', 'anti_asian', 'womens_rights']
TRIG_TEST = ['trigger_attack_or_killing', 'trigger_ruling_or_law', 'trigger_enforcement_action', 'trigger_escalation',
             'trigger_video_or_leak']
TRIG_BLM = ['trigger_killing', 'trigger_video_release', 'verdict_or_charging_decision']

CELLS = list(D.CELLS)
Wd = D.weights(loop=True)
WM = np.array([[Wd[(j, k)] for k in CELLS] for j in CELLS])
TAU = np.array([D.TAU[j] for j in CELLS])
E_, I_, O_ = CELLS.index('E'), CELLS.index('I'), CELLS.index('O')


def sig(x):
    return 1.0 / (1.0 + np.exp(-x))


def nchron(s):
    return sum(1 for p in re.split(r';\s*', str(s)) if re.search(r'(=|:)\s*yes\b', p, re.I) and 'extra' not in p.lower())


def qualifying(path, types):
    A = pd.read_csv(path)
    A['n'] = A['in_independent_chronologies'].map(nchron)
    A['d'] = pd.to_datetime(A['date'].astype(str).str.slice(0, 10), errors='coerce')
    q = A[A['type'].isin(types) & (A['status'] == 'established') & (A['n'] >= 1) & A['d'].notna()].sort_values('d')
    return q['d'].reset_index(drop=True)


def episodes(ev):
    eps, cur = [], None
    for d in ev:
        if cur is not None and (d - cur['last']).days < 14:
            cur['last'] = d
        else:
            cur = {'start': d, 'last': d}
            eps.append(cur)
    E = pd.DataFrame(eps)
    E['week0'] = (E['start'] - pd.to_timedelta(E['start'].dt.weekday, unit='D')).dt.normalize()
    return E


def causal_norm(x):
    """x / running maximum of x up to and including that week (0 while the maximum is 0)."""
    m = np.maximum.accumulate(np.nan_to_num(x, nan=0.0))
    return np.where(m > 0, np.nan_to_num(x, nan=0.0) / np.where(m > 0, m, 1), 0.0)


class Movement:
    """Weekly frame from H0 to END: y (protest, log1p), K_obs and A_obs (lagged one week, causal scale), events (weeks)."""

    def __init__(self, weeks, protest_log, active_orgs, attention, event_dates):
        self.weeks = weeks
        self.y = protest_log
        ngo = causal_norm(np.log1p(active_orgs))
        att = causal_norm(attention)
        self.K_obs = np.concatenate([[0.0], ngo[:-1]])           # value at week w = measure ending week w-1
        self.A_obs = np.concatenate([[0.0], att[:-1]])
        self.ev = np.array([(d - H0).days / 7.0 for d in event_dates if H0 <= d <= END + pd.Timedelta(days=6)])
        self.n = len(weeks)

    def idx(self, ts):
        return int(round((ts - H0).days / 7))


def frame(weeks_df, protest, orgs, att, events):
    weeks = pd.date_range(H0, END, freq='W-MON')
    f = pd.DataFrame({'week': pd.to_datetime(weeks_df)}).assign(p=protest, o=orgs, a=att).set_index('week').reindex(weeks)
    return Movement(weeks, f['p'].to_numpy(float), f['o'].fillna(0).to_numpy(float), f['a'].fillna(0).to_numpy(float), events)


def blm():
    """BLM built by 02_prep.py with the same rules as the test movements (multi-issue and omnibus exclusions);
    attention = the BLM Trends series of the event study (expm1 of its log1p column)."""
    S = pd.read_csv(HERE / 'series' / 'blm.csv', parse_dates=['week'])
    W = pd.read_csv(CM / 'event-study' / 'ml_pipeline' / 'weekly_raw.csv', parse_dates=['week'])
    S = S.merge(W[['week', 'outer']], on='week', how='left')
    ev = qualifying(CM / 'dynamics-test' / 'chronology' / 'triggers.csv', TRIG_BLM)
    return frame(S['week'], S['protest_log'], S['active_orgs_8w'], np.expm1(S['outer']), ev)


def test_movement(m):
    S = pd.read_csv(HERE / 'series' / f'{m}.csv', parse_dates=['week'])
    ev = qualifying(P / 'chronology' / f'{m}.csv', TRIG_TEST)
    return frame(S['week'], S['protest_log'], S['active_orgs_8w'], S['attention'], ev), ev


def history(mv, beta, c):
    """Data-steered run to END: K and A set each week from observation; M follows the law. End-of-week states."""
    a, v, M = np.zeros(5), np.zeros(5), 1.0
    Sa, Sv, SM = np.zeros((mv.n, 5)), np.zeros((mv.n, 5)), np.zeros(mv.n)
    for w in range(mv.n):
        K, A = mv.K_obs[w], mv.A_obs[w]
        live = mv.ev[(mv.ev < w + 1) & (mv.ev + 1 > w)]
        for s in range(PER):
            t = w + s * DT
            u = np.zeros(5)
            u[E_] += SIZE * np.sum((live <= t) & (t < live + 1)) + beta * A
            u[I_] += beta * K
            u[O_] += beta * K
            na = a + DT * (-a + sig(WM @ a + u - G_REC * v - THETA)) / TAU
            M += DT * ((1 - M) - c * a[O_] * M) / TAU_M
            v += DT * (a - v) / TAU_V
            a = na
        Sa[w], Sv[w], SM[w] = a, v, M
    return Sa, Sv, SM


def forecast(mv, hist, origins, beta, kappa, tau_k, c):
    """From the end of each origin week: no data enter; K and M follow the law; A held; only events dated before the
    origin week's end act. Returns output activation at the ends of weeks 0..12, shape (len(origins), 13)."""
    Sa, Sv, SM = hist
    o = np.asarray(origins)
    a, v, M = Sa[o].copy(), Sv[o].copy(), SM[o].copy()
    K, A = mv.K_obs[o].copy(), mv.A_obs[o].copy()
    kmax = 8
    EV = np.full((len(o), kmax), np.nan)
    for i, w in enumerate(o):
        e = mv.ev[(mv.ev >= w) & (mv.ev < w + 1)][:kmax]
        EV[i, :len(e)] = e
    out = np.zeros((len(o), LAGS + 1))
    out[:, 0] = a[:, O_]
    for L in range(1, LAGS + 1):
        for s in range(PER):
            t = (o + L + s * DT)[:, None]
            u = np.zeros((len(o), 5))
            with np.errstate(invalid='ignore'):
                u[:, E_] = SIZE * np.nansum(((EV <= t) & (t < EV + 1)).astype(float), axis=1) + beta * A
            u[:, I_] += beta * K
            u[:, O_] += beta * K
            na = a + DT * (-a + sig(a @ WM.T + u - G_REC * v - THETA)) / TAU
            K = K + DT * (kappa * a[:, O_] * M - K) / tau_k
            M = M + DT * ((1 - M) - c * a[:, O_] * M) / TAU_M
            v = v + DT * (a - v) / TAU_V
            a = na
        out[:, L] = a[:, O_]
    return out


def targets(mv, origins):
    Y = np.array([[mv.y[w + L] if w + L < mv.n else np.nan for L in range(LAGS + 1)] for w in origins])
    return Y[:, 0], Y[:, 1:]


def fit_origins(mv):
    """Every BLM week 2017-03-06..2024-12-23 whose window (weeks -8..+12) crosses neither coding break."""
    out = []
    for w in range(mv.n):
        wk = mv.weeks[w]
        if wk < pd.Timestamp('2017-03-06') or wk > pd.Timestamp('2024-12-23'):
            continue
        lo, hi = wk - pd.Timedelta(weeks=8), wk + pd.Timedelta(weeks=12)
        if any(lo < b <= hi for b in BREAKS):
            continue
        if np.isfinite(mv.y[w]) and np.isfinite(mv.y[w + 1:w + LAGS + 1]).all():
            out.append(w)
    return np.array(out)


def gain(dO, dy):
    mk = np.isfinite(dO) & np.isfinite(dy)
    den = np.sum(dO[mk] ** 2)
    return float(np.sum(dO[mk] * dy[mk]) / den) if den > 1e-12 else 0.0


def test_episodes(mv, ev):
    """Episodes by the declared rule; scored only if weeks -8..+12 lie inside 2017-01-02..END and cross no coding break."""
    E = episodes(ev)
    keep = []
    for r in E.itertuples():
        lo, hi = r.week0 - pd.Timedelta(weeks=8), r.week0 + pd.Timedelta(weeks=12)
        if lo < START or hi > END or any(lo < b <= hi for b in BREAKS):
            continue
        keep.append(mv.idx(r.week0))
    return np.array(keep, dtype=int), E


def smoke():
    t0 = time.time()
    mv = blm()
    o = fit_origins(mv)
    h = history(mv, 4, 1)
    f = forecast(mv, h, o, 4, 10, 52, 1)
    print('BLM fit origins', len(o), 'forecast shape', f.shape, 'events', len(mv.ev), f'{time.time() - t0:.1f}s for one combination')
    for m in MOVES:
        tm, ev = test_movement(m)
        k, E = test_episodes(tm, ev)
        print(m, 'qualifying events', len(ev), 'episodes', len(E), 'scorable', len(k))


def mse_rows(pred, Y):
    return np.nanmean((pred - Y) ** 2, axis=1)


def b2_design(mv, o):
    return np.column_stack([np.ones(len(o)), mv.K_obs[o], mv.y[o], mv.A_obs[o]])


def fit():
    """Steps 9-12 on BLM only (Gate B approved 2026-11-09). Writes frozen.json and fit_grid.csv."""
    mv = blm()
    o = fit_origins(mv)
    y0, Y = targets(mv, o)
    dy = Y - y0[:, None]
    rows, hists = [], {}
    for beta, c in itertools.product(GRID['beta'], GRID['c']):
        hists[(beta, c)] = history(mv, beta, c)
    for beta, kappa, tau_k, c in itertools.product(GRID['beta'], GRID['kappa'], GRID['tau_k'], GRID['c']):
        f = forecast(mv, hists[(beta, c)], o, beta, kappa, tau_k, c)
        dO = f[:, 1:] - f[:, :1]
        G = gain(dO.ravel(), dy.ravel())
        m = float(np.mean(mse_rows(y0[:, None] + G * dO, Y)))
        rows.append({'beta': beta, 'kappa': kappa, 'tau_k': tau_k, 'c': c, 'G': G, 'mse': m})
    R = pd.DataFrame(rows).sort_values('mse')
    R.to_csv(HERE / 'fit_grid.csv', index=False)
    best = R.iloc[0].to_dict()
    # B3: the old law (beta = 0; kappa, tau_k, c then have no effect)
    f3 = forecast(mv, hists[(0, 0)], o, 0, 2, 26, 0)
    dO3 = f3[:, 1:] - f3[:, :1]
    G3 = gain(dO3.ravel(), dy.ravel())
    # B2: per-lag OLS on BLM
    X = b2_design(mv, o)
    B2 = [np.linalg.lstsq(X, dy[:, L], rcond=None)[0].tolist() for L in range(LAGS)]
    pred2 = y0[:, None] + X @ np.array(B2).T
    res = {'fit_origins': int(len(o)), 'law': best, 'B3_G': G3,
           'B2_coef_per_lag [const, ngo, week0, attention]': B2,
           'training_mse': {'law': best['mse'], 'B1_stays_put': float(np.mean(mse_rows(np.repeat(y0[:, None], LAGS, 1), Y))),
                            'B2_regression': float(np.mean(mse_rows(pred2, Y))),
                            'B3_old_law': float(np.mean(mse_rows(y0[:, None] + G3 * dO3, Y)))},
           'runner_up_settings': R.iloc[1:6].to_dict('records')}
    (HERE / 'frozen.json').write_text(json.dumps(res, indent=2, default=float))
    print(json.dumps(res, indent=2, default=float))
    return mv, o, res


def sign_p(k, n):
    return None if n == 0 else float(sum(comb(n, i) for i in range(k, n + 1)) / 2 ** n)


def spearman(x, y, perms=10000):
    s = pd.DataFrame({'x': x, 'y': y}).dropna()
    if len(s) < 4:
        return {'n': int(len(s)), 'rho': None, 'p': None}
    a, b = s['x'].rank().to_numpy(), s['y'].rank().to_numpy()
    r = float(np.corrcoef(a, b)[0, 1])
    null = np.array([np.corrcoef(a, RNG.permutation(b))[0, 1] for _ in range(perms)])
    return {'n': int(len(s)), 'rho': r, 'p': float((np.sum(null >= r) + 1) / (perms + 1))}


def holm(ps):
    order = sorted(range(len(ps)), key=lambda i: ps[i])
    adj, run = [None] * len(ps), 0.0
    for rank, i in enumerate(order):
        run = max(run, min(1.0, ps[i] * (len(ps) - rank)))
        adj[i] = run
    return adj


def run_test():
    """The single test run on the five movements (needs Gate C). Writes test_results.json and test_episodes.csv."""
    fz = json.loads((HERE / 'frozen.json').read_text())
    L_ = fz['law']; beta, kappa, tau_k, c, G = L_['beta'], L_['kappa'], L_['tau_k'], L_['c'], L_['G']
    G3, B2 = fz['B3_G'], np.array(fz['B2_coef_per_lag [const, ngo, week0, attention]'])
    rows = []
    for m in MOVES:
        mv, ev = test_movement(m)
        o, _ = test_episodes(mv, ev)
        if len(o) == 0:
            continue
        y0, Y = targets(mv, o)
        f = forecast(mv, history(mv, beta, c), o, beta, kappa, tau_k, c)
        f3 = forecast(mv, history(mv, 0, 0), o, 0, 2, 26, 0)
        preds = {'law': y0[:, None] + G * (f[:, 1:] - f[:, :1]), 'B1': np.repeat(y0[:, None], LAGS, 1),
                 'B2': y0[:, None] + b2_design(mv, o) @ B2.T, 'B3': y0[:, None] + G3 * (f3[:, 1:] - f3[:, :1])}
        err = {k: mse_rows(v, Y) for k, v in preds.items()}
        for i, w in enumerate(o):
            pre = np.mean([mv.y[w - 2], mv.y[w - 1]])
            rise = np.max(mv.y[w:w + 4]) - pre
            pers = (np.mean(mv.y[w + 4:w + 13]) - pre) / rise if rise > 0.05 else np.nan
            rows.append({'movement': m, 'week0': str(mv.weeks[w].date()), 'ngo_at_origin': mv.K_obs[w], 'rise': rise,
                         'persistence': pers, **{f'mse_{k}': float(err[k][i]) for k in err}})
    T = pd.DataFrame(rows)
    T.to_csv(HERE / 'test_episodes.csv', index=False)
    res = {'episodes': {m: int((T.movement == m).sum()) for m in MOVES}}
    res['H1'] = spearman(T['ngo_at_origin'], T['persistence'])
    for h, base in (('H2', 'B3'), ('H3a', 'B1'), ('H3b', 'B2')):
        d = T[f'mse_{base}'] - T['mse_law']
        k, n = int((d > 0).sum()), int((d != 0).sum())
        res[h] = {'vs': base, 'law_better': k, 'law_worse': int((d < 0).sum()), 'p': sign_p(k, n),
                  'mean_mse_law': float(T['mse_law'].mean()), f'mean_mse_{base}': float(T[f'mse_{base}'].mean())}
    hs = ['H1', 'H2', 'H3a', 'H3b']
    for h, a in zip(hs, holm([res[h]['p'] if res[h]['p'] is not None else 1.0 for h in hs])):
        res[h]['p_holm'] = a
    per = {}
    for m in MOVES:
        Tm = T[T.movement == m]
        h1 = spearman(Tm['ngo_at_origin'], Tm['persistence'], 2000)
        per[m] = {'episodes': int(len(Tm)), 'H1_rho': h1['rho'], 'H1_n': h1['n']}
        for h, base in (('H2', 'B3'), ('H3a', 'B1'), ('H3b', 'B2')):
            d = Tm[f'mse_{base}'] - Tm['mse_law']
            per[m][f'{h}_better_minus_worse'] = int((d > 0).sum() - (d < 0).sum())
    res['per_movement'] = per
    for h in hs:
        key = 'H1_rho' if h == 'H1' else f'{h}_better_minus_worse'
        elig = [m for m in MOVES if (per[m]['H1_n'] if h == 'H1' else per[m]['episodes']) >= 5]
        same = sum(1 for m in elig if per[m][key] is not None and per[m][key] > 0)
        res[h]['movements_eligible'] = elig
        res[h]['movements_same_sign'] = same
        res[h]['generalizes'] = bool(res[h]['p_holm'] < 0.05 and same >= 4)
    res['law_with_persistence_generalizes'] = bool(res['H3a']['generalizes'] and res['H3b']['generalizes'])
    (HERE / 'test_results.json').write_text(json.dumps(res, indent=2, default=float))
    print(json.dumps(res, indent=2, default=float))


if __name__ == '__main__':
    if '--smoke' in sys.argv:
        smoke()
    elif '--fit' in sys.argv:
        if '- Gate B: approved' not in (HERE / 'PIPELINE.md').read_text():
            raise SystemExit('Gate B is not approved.')
        fit()
    elif '--test' in sys.argv and 'Gate C: withdrawn' in (HERE / 'PIPELINE.md').read_text():
        raise SystemExit('This test was withdrawn at Gate C (Billy, 2026-11-09: "Yes, both"). It will not run.')
    elif '--test' in sys.argv:
        txt = (HERE / 'PIPELINE.md').read_text()
        if '- Gate C: approved' not in txt or (HERE / 'test_results.json').exists():
            raise SystemExit('Gate C is not approved, or the test has already run once.')
        run_test()
