"""The pre-registered generalization test (../PREREGISTRATION.md). Agent-written 2026-11-08.
Nothing is fitted: every setting is frozen from BLM. Builds the four movements' weekly channels from the CCC files already
downloaded, draws episodes from the blind chronologies by the BLM rule, and runs H1-H4 with Holm correction.
Run from cone-model/generalization: /Users/wrm/Developer/boyd-jeff/.venv/bin/python -I ml_pipeline/run_test.py
"""
import importlib.util
import json
import re
import sys
from pathlib import Path

import numpy as np
import pandas as pd

HERE = Path(__file__).resolve().parent
CM = HERE.parents[1]
RNG = np.random.default_rng(20261108)


def load_module(name, path):
    spec = importlib.util.spec_from_file_location(name, path)
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod


dprep = load_module('dprep', CM / 'dynamics-test' / 'ml_pipeline' / '02_prep.py')
ln = load_module('ln', CM / 'tension-test' / 'ml_pipeline' / '03_law_norm.py')
tt = load_module('tt', CM / 'tension-test' / 'ml_pipeline' / '01_tension.py')
m = ln.m

MOVES = {
    'gun': (r'gun|firearm|mass shooting|school shooting|shooting victims|gun violence|second amendment|2a|nra|assault weapon',
            r'for gun rights|second amendment rights|against gun control|2a'),
    'abortion': (r'abortion|roe|reproductive|pro-choice|pro-life|planned parenthood|dobbs',
                 r'against abortion|pro-life|for life|anti-abortion|for overturning roe'),
    'immigration': (r'immigra|\bice\b|deport|daca|refugee|asylum|border|migrant|travel ban|muslim ban',
                    r'for (immigration )?enforcement|for border (wall|security)|against (illegal )?immigration|for deport'),
    'israel_palestine': (r'palestin|gaza|israel|zionis|ceasefire|hamas|west bank',
                         r'for israel|in support of israel|against hamas|pro-israel|against antisemitism'),
}
FILES = {'gun': 'gun.csv', 'abortion': 'abortion.csv', 'immigration': 'immigration.csv', 'israel_palestine': 'israel_palestine.csv'}
TRIG = ['trigger_attack_or_killing', 'trigger_ruling_or_law', 'trigger_enforcement_action', 'trigger_escalation', 'trigger_video_or_leak']
START, END = pd.Timestamp('2017-01-02'), pd.Timestamp('2025-12-22')
LAGS = list(range(-2, 13))
G_OUTPUT = 2.993          # frozen: the BLM training gain for protest events, undirected law, part-normalised tension
BSTAR = 0.95 * 2.412


def nchron(s):
    return sum(1 for p in re.split(r';\s*', str(s)) if re.search(r'(=|:)\s*yes\b', p, re.I) and 'extra' not in p.lower())


def episodes(move):
    A = pd.read_csv(HERE.parent / 'chronology' / FILES[move])
    A['n'] = A['in_independent_chronologies'].map(nchron)
    A['d'] = pd.to_datetime(A['date'].astype(str).str.slice(0, 10), errors='coerce')
    q = A[A['type'].isin(TRIG) & (A['status'] == 'established') & (A['n'] >= 1) & A['d'].notna()].sort_values('d')
    eps, cur = [], None
    for r in q.itertuples():
        if cur is not None and (r.d - cur['last']).days <= 14:
            cur['n'] += 1; cur['last'] = r.d
        else:
            cur = {'start': r.d, 'last': r.d, 'n': 1, 'event': str(r.event)[:90]}
            eps.append(cur)
    E = pd.DataFrame(eps)
    E['week0'] = (E['start'] - pd.to_timedelta(E['start'].dt.weekday, unit='D')).dt.normalize()
    return q['d'].reset_index(drop=True), E


def weekly_counts(c, move):
    pat, opp = MOVES[move]
    hit = c['claims'].str.contains(pat, case=False, regex=True) & ~c['multi_issue']
    if move == 'gun':
        hit &= ~c['claims'].str.contains('police', case=False, regex=False)
    side_opp = c['claims'].str.contains(opp, case=False, regex=True)
    weeks = pd.date_range(START, END, freq='W-MON')
    mv = c[hit & ~side_opp].groupby('week').size().reindex(weeks, fill_value=0)
    op = c[hit & side_opp].groupby('week').size().reindex(weeks, fill_value=0)
    return pd.DataFrame({'output': np.log1p(mv.to_numpy(float)), 'counter': np.log1p(op.to_numpy(float))}, index=weeks), int((hit & ~side_opp).sum()), int((hit & side_opp).sum())


def window(W, ch, wk0):
    return np.array([W[ch].get(wk0 + pd.Timedelta(weeks=L), np.nan) for L in LAGS])


def outcome(y):
    pre = np.nanmean(y[:2]); rise = np.nanmax(y[2:6]) - pre
    if not np.isfinite(rise):
        return np.nan, np.nan
    pers = (np.nanmean(y[6:]) - pre) / rise if rise > 0.05 else np.nan
    return rise, pers


def spearman_perm(x, y, perms=10000):
    s = pd.DataFrame({'x': x, 'y': y}).dropna()
    if len(s) < 4:
        return {'n': len(s), 'rho': None, 'p': None}
    a, b = s['x'].rank().to_numpy(), s['y'].rank().to_numpy()
    r = float(np.corrcoef(a, b)[0, 1])
    null = np.array([np.corrcoef(a, RNG.permutation(b))[0, 1] for _ in range(perms)])
    return {'n': int(len(s)), 'rho': r, 'p': float((np.sum(null >= r) + 1) / (perms + 1))}


def sign_test(k, n):
    """One-sided binomial p for k successes of n at 1/2."""
    from math import comb
    if n == 0:
        return None
    return float(sum(comb(n, i) for i in range(k, n + 1)) / 2 ** n)


def holm(ps):
    order = sorted(range(len(ps)), key=lambda i: ps[i])
    adj, run = [None] * len(ps), 0.0
    for rank, i in enumerate(order):
        run = max(run, min(1.0, ps[i] * (len(ps) - rank)))
        adj[i] = run
    return adj


def main():
    c = dprep.clean_ccc()
    c = c[c['date'].notna()].copy()
    c['week'] = (c['date'] - pd.to_timedelta(c['date'].dt.weekday, unit='D')).dt.normalize()
    n_match = sum(c['claims'].str.contains(MOVES[mv][0], case=False, regex=True).astype(int) for mv in MOVES)
    c['multi_issue'] = (n_match >= 2) | c['claims'].str.contains(dprep.eda.MOVE)      # Amendment 1, rule 3
    icsa = tt.fred('ICSA') if (CM / 'tension-test' / 'ml_pipeline' / 'raw' / 'fred' / 'ICSA.csv').exists() else None
    tt.HERE = CM / 'tension-test' / 'ml_pipeline'
    icsa = tt.fred('ICSA')
    n_weeks = int(round((END - m.T0).days / 7)) + 1
    ln.lt.HERE = CM / 'tension-test' / 'ml_pipeline'
    load_w = ln.lt.weekly_load(n_weeks)
    rows, info, law_rows = [], {}, []
    for move in MOVES:
        W, n_mv, n_op = weekly_counts(c, move)
        ev, E = episodes(move)
        info[move] = {'episodes': int(len(E)), 'qualifying_events': int(len(ev)), 'movement_events': n_mv, 'opposing_events': n_op}
        # the law, frozen settings, events = this movement's qualifying events
        events = [('E', d) for d in ev]
        prim_w = ln.raw_tension(events, np.zeros(n_weeks), n_weeks)
        zp = (prim_w - prim_w.mean()) / (prim_w.std() if prim_w.std() > 1e-9 else 1.0)
        zl = (load_w - load_w.mean()) / (load_w.std() if load_w.std() > 1e-9 else 1.0)
        bg = BSTAR / (1 + np.exp(-(zp + zl)))
        fc = ln.run_network_bg(events, 4, 1, False, n_weeks, bg)
        for e in E.itertuples():
            if e.week0 < START or e.week0 + pd.Timedelta(weeks=12) > END:
                continue
            yo, yc = window(W, 'output', e.week0), window(W, 'counter', e.week0)
            rise, pers = outcome(yo)
            rise_c, _ = outcome(yc)
            peak_o = int(np.nanargmax(yo[2:])) if np.isfinite(yo[2:]).any() else None
            peak_c = int(np.nanargmax(yc[2:])) if np.isfinite(yc[2:]).any() else None
            gap = (e.start - ev).dt.days / 7.0
            priming = float(np.exp(-gap[gap > 1.0] / 52.0).sum())
            rows.append({'movement': move, 'start': e.start, 'event': e.event, 'priming': priming,
                         'load': tt.load_index(icsa, e.start), 'rise': rise, 'persistence': pers,
                         'counter_rises': bool(np.isfinite(rise_c) and rise_c > 0.05 and rise > 0.05),
                         'counter_after': None if peak_o is None or peak_c is None else int(np.sign(peak_c - peak_o))})
            wk = int(round((e.week0 - m.T0).days / 7))
            F = fc(wk); oi = m.D.CELLS.index('O')
            y0 = yo[2]; truth = yo[3:]
            law = y0 + G_OUTPUT * (F[1:, oi] - F[0, oi]); pers_pred = np.full(12, y0)
            mk = np.isfinite(truth)
            if mk.any() and np.isfinite(y0):
                law_rows.append({'movement': move, 'start': e.start, 'law_mse': float(np.mean((law[mk] - truth[mk]) ** 2)),
                                 'persistence_mse': float(np.mean((pers_pred[mk] - truth[mk]) ** 2))})
    R = pd.DataFrame(rows)
    z = lambda s: (s - s.mean()) / s.std()
    R['tension'] = z(R['priming']) + z(R['load'])
    R.to_csv(HERE / 'episodes_all_amended.csv', index=False)
    L = pd.DataFrame(law_rows); L.to_csv(HERE / 'law_errors_amended.csv', index=False)

    res = {'data': info}
    both = R[R['counter_rises'] & R['counter_after'].notna()]
    k, n = int((both['counter_after'] > 0).sum()), int((both['counter_after'] != 0).sum())
    res['H1'] = {'after': k, 'before': int((both['counter_after'] < 0).sum()), 'same_week': int((both['counter_after'] == 0).sum()), 'p': sign_test(k, n)}
    res['H2'] = spearman_perm(R['tension'], R['rise'])
    res['H3'] = spearman_perm(R['tension'], R['persistence'])
    d = L['persistence_mse'] - L['law_mse']
    res['H4'] = {'episodes': int(len(L)), 'law_better': int((d > 0).sum()), 'persistence_better': int((d < 0).sum()),
                 'law_mse_mean': float(L['law_mse'].mean()), 'persistence_mse_mean': float(L['persistence_mse'].mean()),
                 'p': sign_test(int((d > 0).sum()), int((d != 0).sum()))}
    ps = [res[h]['p'] if res[h]['p'] is not None else 1.0 for h in ('H1', 'H2', 'H3', 'H4')]
    for h, a in zip(('H1', 'H2', 'H3', 'H4'), holm(ps)):
        res[h]['p_holm'] = a
    per = {}
    for move in MOVES:
        Rm, Lm = R[R.movement == move], L[L.movement == move]
        bm = Rm[Rm['counter_rises'] & Rm['counter_after'].notna()]
        dm = Lm['persistence_mse'] - Lm['law_mse']
        per[move] = {'H1_after_minus_before': int((bm['counter_after'] > 0).sum() - (bm['counter_after'] < 0).sum()),
                     'H2_rho': spearman_perm(Rm['tension'], Rm['rise'], 2000)['rho'],
                     'H3_rho': spearman_perm(Rm['tension'], Rm['persistence'], 2000)['rho'],
                     'H4_law_better_minus_worse': int((dm > 0).sum() - (dm < 0).sum()), 'episodes': int(len(Rm))}
    res['per_movement'] = per
    for h, key in (('H1', 'H1_after_minus_before'), ('H2', 'H2_rho'), ('H3', 'H3_rho'), ('H4', 'H4_law_better_minus_worse')):
        vals = [per[mv][key] for mv in MOVES]
        res[h]['movements_same_sign'] = int(sum(1 for v in vals if v is not None and v > 0))
        res[h]['generalizes'] = bool(res[h]['p_holm'] is not None and res[h]['p_holm'] < 0.05 and res[h]['movements_same_sign'] >= 3)
    (HERE / 'results_amended.json').write_text(json.dumps(res, indent=2, default=str))
    print(json.dumps(res, indent=2, default=str))


if __name__ == '__main__':
    main()
