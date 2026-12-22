"""Parameter-free diagnostics on the daily channels (DESIGN.md §3-6). Agent-written 2026-11-09 on Billy's order of
18:12 CST. Imports arc_clock and forbidden_firings from clock_gate.py and the encoder from compass_spectral.py
read-only (loaded from file; no bytecode written into that folder). Nothing is fitted.

Run: /Users/wrm/Developer/boyd-jeff/.venv/bin/python -I -B py/diagnostics.py   (from notes/empirical-prep-20261109)
Writes ../results/diagnostics.json and ../results/TABLES.md.
"""
import cmath
import csv
import hashlib
import importlib.util
import inspect
import json
import math
import sys
from pathlib import Path

import numpy as np

sys.dont_write_bytecode = True
HERE = Path(__file__).resolve().parent
ROOT = HERE.parent
DATA, RES = ROOT / 'data', ROOT / 'results'
MODEL = HERE.parents[1] / 'model-update-20261109' / 'py'
DECLARED = {'clock_gate.py': 'b324d84f08c6b39b6e0647dd035d409178f10b934b8dd1a97248d19f805de088',
            'compass_spectral.py': 'd47381895aa5641a20cbb466f603921e9cd0d6e7e8ab41a4e5df5098c255cfcd'}
MOVES = ('blm', 'gun', 'abortion', 'immigration', 'israel_palestine')
RING = ('Trig', 'M', 'Inst', 'K')            # cell order: outer 0°, output 90°, inner 180°, input 270° (DESIGN §3)
R = 3
SEED = 20261109
PAIRS = (('Trig', 'M'), ('K', 'M'), ('M', 'K'), ('Inst', 'M'), ('Trig_all', 'M'))
ANCHORS = {'A1 {Trig:0, K:270}': (('Trig', 0.0), ('K', 270.0)),
           'A2 {Trig:0, M:270}': (('Trig', 0.0), ('M', 270.0)),
           'A3 {Trig:0, Inst:180}': (('Trig', 0.0), ('Inst', 180.0))}


def load(name):
    path = MODEL / name
    digest = hashlib.sha256(path.read_bytes()).hexdigest()
    spec = importlib.util.spec_from_file_location(name[:-3] + '_ro', path)
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod, digest


cg, H_CG = load('clock_gate.py')
cs, H_CS = load('compass_spectral.py')


def read(kind, move):
    with open(DATA / f'{kind}_{move}.csv', newline='') as h:
        r = csv.reader(h)
        hd = next(r)
        rows = list(r)
    return [x[0] for x in rows], {c: np.array([int(x[i + 1]) for x in rows]) for i, c in enumerate(hd[1:])}


# ------------------------------------------------------------------ diagnostic 1: forbidden firings (C9)
def firing_tests(daily, weekly, rng):
    cnt_d = [[int(daily[c][t]) for c in RING] for t in range(len(daily['M']))]
    cnt_w = [[int(weekly[c][t]) for c in RING] for t in range(len(weekly['M']))]
    lit = lambda Y: [[1 if y > 0 else 0 for y in row] for row in Y]
    clocks = {'CAL-D': lambda Y: [1] * len(Y), 'ARC-D': lambda Y: [cg.arc_clock(row) for row in Y],
              'EVT-D': lambda Y: [sum(row) for row in Y]}
    out = {}
    for shuffled in (False, True):
        Yd = cnt_d
        if shuffled:
            perm = rng.permutation(len(cnt_d))
            Yd = [cnt_d[k] for k in perm]
        for ck, f in list(clocks.items()) + [('CAL-W', None)]:
            Yc = cnt_w if ck == 'CAL-W' else Yd
            if ck == 'CAL-W' and shuffled:
                perm_w = rng.permutation(len(cnt_w))
                Yc = [cnt_w[k] for k in perm_w]
            ticks = [1] * len(Yc) if ck == 'CAL-W' else f(Yc)
            for reading, Y in (('counts', Yc), ('lit', lit(Yc))):
                bad, ch = cg.forbidden_firings(Y, ticks, R=R)
                per = {}
                for i, c in enumerate(RING):
                    b, n = cg.forbidden_firings([[row[i]] for row in Y], ticks, R=R)
                    per[c] = [b, n, b / n if n else None]
                out[f"{ck}|{reading}|{'shuffled' if shuffled else 'ordered'}"] = {
                    'ring': [bad, ch, bad / ch if ch else None], 'per_channel': per,
                    'ticks_total': int(sum(ticks)), 'windows_with_zero_ticks': int(sum(1 for x in ticks if x == 0))}
    return out


# ------------------------------------------------------------------ diagnostic 2: calendar vs moment correlation
def lagcorr(a, b, lag):
    x, y = a[:-lag], b[lag:]
    if len(x) < 3 or x.std() == 0 or y.std() == 0:
        return None
    return float(np.corrcoef(x, y)[0, 1])


def correlations(daily, weekly):
    active = sum(daily[c] for c in RING) > 0
    recs = {'calendar day': {c: np.log1p(daily[c].astype(float)) for c in daily},
            'calendar week': {c: np.log1p(weekly[c].astype(float)) for c in weekly},
            'moment (active days)': {c: np.log1p(daily[c][active].astype(float)) for c in daily}}
    out = {'dark_day_share': float(1 - active.mean()), 'active_days': int(active.sum())}
    for rk, X in recs.items():
        out[rk] = {}
        for a, b in PAIRS:
            cs_ = [lagcorr(X[a], X[b], l) for l in range(1, 15)]
            ok = [(v, l + 1) for l, v in enumerate(cs_) if v is not None]
            best = max(ok) if ok else (None, None)
            out[rk][f'{a}->{b}'] = {'lag1': cs_[0], 'max_1_14': best[0], 'argmax_lag': best[1]}
    return out


# ------------------------------------------------------------------ diagnostic 3: the two-anchor spectral compass
def wrap(x):
    return (x + 180.0) % 360.0 - 180.0


def chi_declared(X):
    """Added after the first run (18:25 CST), exploratory: E5's circulation read on the declared placement of DESIGN §3
    (cells 0..3 = Trig, M, Inst, K), with every channel put on unit variance first, because circulation on K is not
    invariant to the channels' units (K -> S K S^-1). Placement by the eigenvector is not affected by the scaling.
    Under A2's placement (M and K swapped) the value is exactly the negative. rel = circ / sum of |ring links|."""
    A = np.array(X, dtype=float)
    sd = A.std(axis=0)
    if (sd == 0).any():
        return None
    Z = ((A - A.mean(axis=0)) / sd).tolist()
    Kz = cs.predictor(Z, lag=1)
    circ = cs.circulation(Kz, [0, 1, 2, 3])
    norm = sum(abs(Kz[i][(i + 1) % 4]) + abs(Kz[(i + 1) % 4][i]) for i in range(4))
    # each ring link's share: K[i][i+1] - K[i+1][i] > 0 means cell i+1 (higher angle) leads cell i
    links = {f'{RING[(i + 1) % 4]} leads {RING[i]}': round(Kz[i][(i + 1) % 4] - Kz[(i + 1) % 4][i], 4) for i in range(4)}
    return {'circulation_std': round(circ, 5), 'rel': round(circ / norm, 4) if norm else None, 'links': links,
            'M_leads_K_minus_K_leads_M (off the ring)': round(Kz[3][1] - Kz[1][3], 4)}


def compass(X):
    """X[s][c] in RING order. Returns the mode, mapping-free order, and the three anchored readings."""
    Kp = cs.predictor(X, lag=1)
    ev = cs.eigvals(Kp)
    res = {'eigenvalues': [[round(z.real, 5), round(z.imag, 5)] for z in ev],
           'largest_abs_eigenvalue': round(max(abs(z) for z in ev), 5),
           'largest_abs_complex_eigenvalue': round(max([abs(z) for z in ev if abs(z.imag) > 1e-12] or [0.0]), 5),
           'chi_declared': chi_declared(X)}
    try:
        lam, u = cs.compass_mode(Kp)
    except ValueError:
        res['mode'] = None
        return res
    mag = [abs(z) for z in u]
    phi = [math.degrees(cmath.phase(z)) for z in u]
    rel = {c: round(wrap(phi[i] - phi[0]), 2) for i, c in enumerate(RING)}
    # a mode lam^s: channel c peaks at s = -phi_c / omega, so with omega > 0 a higher phase leads (E8: K = shift).
    order = sorted(RING, key=lambda c: -(rel[c] % 360.0))
    res['mode'] = {'lambda': [round(lam.real, 5), round(lam.imag, 5)], 'abs_lambda': round(abs(lam), 5),
                   'omega_deg_per_window': round(math.degrees(cmath.phase(lam)), 3),
                   'rel_phase_to_Trig': rel, 'weight': {c: round(m / max(mag), 3) for c, m in zip(RING, mag)},
                   'lead_order_from_Trig': ' -> '.join(order[order.index('Trig'):] + order[:order.index('Trig')])}
    res['anchored'] = {}
    for name, ((a, ta), (b, tb)) in ANCHORS.items():
        pl = cs.place(u, {RING.index(a): ta, RING.index(b): tb}, n=4)
        res['anchored'][name] = {'angles': {c: round(pl['angles'][i], 1) for i, c in enumerate(RING)},
                                 'cells': {c: pl['cells'][i] for i, c in enumerate(RING)},
                                 'mirrored': pl['mirrored'], 'misfit_deg': round(pl['misfit'], 2),
                                 'other_misfit_deg': round(pl['other_misfit'], 2), 'ambiguous': pl['ambiguous'],
                                 'direction_chi_sign': cs.direction(lam, pl),
                                 'circulation': (None if (c := cs.circulation(Kp, pl['cells'])) is None else round(c, 5))}
    return res


def known_answer():
    rng = np.random.default_rng(SEED)
    out = {}
    for name, step in (('loop order (Trig->K->Inst->M)', -1), ('reverse (Trig->M->Inst->K)', +1)):
        X = [[(1.0 if (step * s) % 4 == j else 0.0) + 0.1 * rng.standard_normal() for j in range(4)] for s in range(600)]
        r = compass(X)
        out[name] = {k: {'direction': v['direction_chi_sign'], 'circulation': v['circulation'], 'ambiguous': v['ambiguous']}
                     for k, v in r['anchored'].items()}
        out[name]['lead_order'] = r['mode']['lead_order_from_Trig']
    a1 = out['loop order (Trig->K->Inst->M)']['A1 {Trig:0, K:270}']
    b1 = out['reverse (Trig->M->Inst->K)']['A1 {Trig:0, K:270}']
    out['passed'] = bool(a1['direction'] == 1 and a1['circulation'] > 0 and b1['direction'] == -1 and b1['circulation'] < 0
                         and out['loop order (Trig->K->Inst->M)']['A3 {Trig:0, Inst:180}']['ambiguous'])
    return out


def main():
    RES.mkdir(exist_ok=True)
    src = {f: hashlib.sha256(inspect.getsource(getattr(cg, f)).encode()).hexdigest()[:16] for f in ('arc_clock', 'forbidden_firings')}
    meta = {'module_sha256': {'clock_gate.py': H_CG, 'compass_spectral.py': H_CS},
            'module_sha256_as_declared': {'clock_gate.py': H_CG == DECLARED['clock_gate.py'],
                                          'compass_spectral.py': H_CS == DECLARED['compass_spectral.py']},
            'function_source_sha256_16': src, 'R': R, 'seed': SEED, 'ring_order': RING}
    out = {'meta': meta, 'known_answer': known_answer(), 'movements': {}}
    print('known answer passed:', out['known_answer']['passed'])
    rng = np.random.default_rng(SEED)
    for m in MOVES:
        days, D = read('daily', m)
        _, W = read('weekly', m)
        lg = lambda S: [[math.log1p(float(S[c][t])) for c in RING] for t in range(len(S['M']))]
        active = sum(D[c] for c in RING) > 0
        Xd = lg(D)
        half = len(Xd) // 2
        rec = {'firings': firing_tests(D, W, rng), 'correlations': correlations(D, W),
               'compass': {'daily': compass(Xd), 'weekly': compass(lg(W)),
                           'moment (active days)': compass([x for x, a in zip(Xd, active) if a]),
                           f'daily first half (to {days[half - 1]})': compass(Xd[:half]),
                           f'daily second half (from {days[half]})': compass(Xd[half:])}}
        rec['chi_declared_by_year'] = {y: chi_declared([x for x, d in zip(Xd, days) if d.startswith(y)])
                                       for y in sorted({d[:4] for d in days})}
        out['movements'][m] = rec
        print(m, 'done')
    (RES / 'diagnostics.json').write_text(json.dumps(out, indent=1))
    tables(out)


def f3(x):
    return '—' if x is None else f'{x:.3f}'


def tables(out):
    L = ['# Tables generated by `py/diagnostics.py` (agent-written, 2026-11-09)', '',
         f"Model files loaded read-only; sha256 as declared in DESIGN.md: {out['meta']['module_sha256_as_declared']}.",
         f"Known-answer check of the encoder on synthetic four-channel loops: passed = {out['known_answer']['passed']}.", '']
    L += ['## T1. Firings the law forbids, ring of four poles (bad / chances), ordered days vs shuffled days', '',
          '| Movement | Clock | Reading | Ordered | Shuffled | M ordered | K ordered |', '|---|---|---|---|---|---|---|']
    for m, r in out['movements'].items():
        for ck in ('CAL-D', 'CAL-W', 'ARC-D', 'EVT-D'):
            for rd in ('lit', 'counts'):
                o, s = r['firings'][f'{ck}|{rd}|ordered'], r['firings'][f'{ck}|{rd}|shuffled']
                L.append(f"| {m} | {ck} | {rd} | {o['ring'][0]}/{o['ring'][1]} = {f3(o['ring'][2])} | {f3(s['ring'][2])} | "
                         f"{f3(o['per_channel']['M'][2])} | {f3(o['per_channel']['K'][2])} |")
    L += ['', '## T2. Lag-1 correlation and the largest over lags 1-14 (lag), calendar vs moment time', '']
    for rk in ('calendar day', 'calendar week', 'moment (active days)'):
        L += [f'### {rk}', '', '| Movement | ' + ' | '.join(f'{a}→{b}' for a, b in PAIRS) + ' |', '|---' * (len(PAIRS) + 1) + '|']
        for m, r in out['movements'].items():
            c = r['correlations'][rk]
            L.append(f'| {m} | ' + ' | '.join(f"{f3(c[f'{a}->{b}']['lag1'])} (max {f3(c[f'{a}->{b}']['max_1_14'])} @{c[f'{a}->{b}']['argmax_lag']})"
                                               for a, b in PAIRS) + ' |')
        L.append('')
    L += ['Dark-day share (days on which no channel has an event): ' +
          ', '.join(f"{m} {r['correlations']['dark_day_share']:.3f}" for m, r in out['movements'].items()), '']
    L += ['## T3. Two-anchor spectral compass', '',
          '| Movement | Record | λ (|λ|, ω°/window) | Lead order (mapping-free) | A1 χ, circ | A2 χ, circ | A3 ambiguous | A1 angles M, Inst | A1 misfit° |',
          '|---|---|---|---|---|---|---|---|---|']
    for m, r in out['movements'].items():
        for rk, c in r['compass'].items():
            if c.get('mode') is None:
                L.append(f'| {m} | {rk} | no rotating mode | — | — | — | — | — | — |')
                continue
            md, a = c['mode'], c['anchored']
            A1, A2, A3 = a['A1 {Trig:0, K:270}'], a['A2 {Trig:0, M:270}'], a['A3 {Trig:0, Inst:180}']
            L.append(f"| {m} | {rk} | {md['abs_lambda']:.3f}, {md['omega_deg_per_window']:+.1f} | {md['lead_order_from_Trig']} | "
                     f"{A1['direction_chi_sign']:+d}, {A1['circulation']} | {A2['direction_chi_sign']:+d}, {A2['circulation']} | "
                     f"{A3['ambiguous']} | {A1['angles']['M']}, {A1['angles']['Inst']} | {A1['misfit_deg']} |")
    L += ['', '## T4. Strength of the rotating mode, and χ on the declared placement (added after the first run, exploratory)', '',
          'χ_decl is E5\'s circulation on unit-variance channels placed Trig 0°, M 90°, Inst 180°, K 270° (A1\'s placement); '
          'under A2\'s placement it is exactly the negative. Positive = loop order (Trig → K → Inst → M).', '',
          '| Movement | Record | largest |λ| | largest complex |λ| | χ_decl (rel) |', '|---|---|---|---|---|']
    for m, r in out['movements'].items():
        for rk, c in r['compass'].items():
            ch = c['chi_declared']
            L.append(f"| {m} | {rk} | {c['largest_abs_eigenvalue']:.3f} | {c['largest_abs_complex_eigenvalue']:.3f} | "
                     f"{'—' if ch is None else f'{ch['circulation_std']:+.4f} ({ch['rel']:+.3f})'} |")
    L += ['', '### χ_decl by calendar year (sign: + loop order under A1, − reverse; — a channel empty that year)', '',
          '| Movement | ' + ' | '.join(sorted(next(iter(out['movements'].values()))['chi_declared_by_year'])) + ' | + / − |',
          '|---' * 11 + '|']
    for m, r in out['movements'].items():
        ys = r['chi_declared_by_year']
        cells = ['—' if v is None else f"{v['rel']:+.2f}" for v in ys.values()]
        pos = sum(1 for v in ys.values() if v and v['rel'] > 0)
        neg = sum(1 for v in ys.values() if v and v['rel'] < 0)
        L.append(f'| {m} | ' + ' | '.join(cells) + f' | {pos} / {neg} |')
    (RES / 'TABLES.md').write_text('\n'.join(L) + '\n')


if __name__ == '__main__':
    main()
