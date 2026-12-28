"""Steps 9-12 of the event-study run. Agent-written 2026-11-08 after Gate B (Billy, 2026-11-08: "Go on!").
Every model predicts weeks +1..+12 of each episode standing at the end of the trigger week (week 0).
Fits on training episodes only; scores on validation episodes only. The holdout pickle is not loaded here.
Run from cone-model/event-study: /Users/wrm/Developer/boyd-jeff/.venv/bin/python -I ml_pipeline/03_model.py
"""
import json
import re
import sys
from pathlib import Path

import numpy as np
import pandas as pd

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parents[1] / 'py'))
import dynamics as D  # noqa: E402

CH = ['outer', 'counter_search', 'output', 'counter']
CELL = {'outer': 'E', 'counter_search': 'C', 'output': 'O', 'counter': 'C'}
LAGS = list(range(1, 13))
T0 = pd.Timestamp('2012-05-28')
CHRON = HERE.parents[1] / 'dynamics-test' / 'chronology'


def load():
    tr = pd.read_pickle(HERE / 'split_train.pkl').sort_values('start').reset_index(drop=True)
    va = pd.read_pickle(HERE / 'split_val.pkl').sort_values('start').reset_index(drop=True)
    return tr, va


def arrays(P, ch):
    pre = P[[f'{ch}_-2', f'{ch}_-1']].mean(axis=1).to_numpy(float)
    y0 = P[f'{ch}_+0'].to_numpy(float)
    Y = P[[f'{ch}_{L:+d}' for L in LAGS]].to_numpy(float)
    return pre, y0, Y


def score(preds, P):
    """Mean squared error over all available (episode, channel, lag) cells, and per channel."""
    se, n, per = 0.0, 0, {}
    for ch in CH:
        _, _, Y = arrays(P, ch)
        m = np.isfinite(Y) & np.isfinite(preds[ch])
        e = (preds[ch][m] - Y[m]) ** 2
        per[ch] = {'mse': float(e.mean()) if m.any() else None, 'cells': int(m.sum())}
        se += float(e.sum()); n += int(m.sum())
    return se / n, per


# ---------------------------------------------------------------- baselines
def no_response(P):
    return {ch: np.repeat(arrays(P, ch)[0][:, None], len(LAGS), axis=1) for ch in CH}


def persistence(P):
    return {ch: np.repeat(arrays(P, ch)[1][:, None], len(LAGS), axis=1) for ch in CH}


def fit_average_response(tr):
    """a_k(L) by least squares across training episodes: (y(L) - pre) = a(L) * (y(0) - pre)."""
    A = {}
    for ch in CH:
        pre, y0, Y = arrays(tr, ch)
        J = y0 - pre
        a = np.zeros(len(LAGS))
        for i in range(len(LAGS)):
            m = np.isfinite(J) & np.isfinite(Y[:, i]) & np.isfinite(pre)
            if m.sum() >= 3 and np.sum(J[m] ** 2) > 1e-9:
                a[i] = float(np.sum(J[m] * (Y[m, i] - pre[m])) / np.sum(J[m] ** 2))
            else:
                a[i] = np.nan                     # not learnable from training episodes
        A[ch] = a
    return A


def average_response(P, A):
    out = {}
    for ch in CH:
        pre, y0, _ = arrays(P, ch)
        if np.isnan(A[ch]).all():
            out[ch] = np.repeat(pre[:, None], len(LAGS), axis=1)      # nothing learned: falls back to no response
        else:
            out[ch] = pre[:, None] + (y0 - pre)[:, None] * np.nan_to_num(A[ch])[None, :]
    return out


# ---------------------------------------------------------------- the law
def chronology_events(with_org):
    A = pd.read_csv(CHRON / 'triggers.csv')

    def nchron(s):
        return sum(1 for p in re.split(r';\s*', str(s)) if re.search(r'(=|:)\s*yes\b', p, re.I) and 'extra' not in p.lower())
    A['n'] = A['in_independent_chronologies'].map(nchron)
    A['d'] = pd.to_datetime(A['date'].astype(str).str.slice(0, 10), errors='coerce')
    q = A[A['type'].isin(['trigger_killing', 'trigger_video_release', 'verdict_or_charging_decision'])
          & (A['status'] == 'established') & (A['n'] >= 1) & A['d'].notna()]
    ev = [('E', d) for d in q['d']]
    if with_org:
        O = pd.read_csv(CHRON / 'organisation.csv')
        O['d'] = pd.to_datetime(O['date'].astype(str).str.slice(0, 10), errors='coerce')
        o = O[O['type'].isin(['org_finance', 'org_legal']) & (O['status'] == 'established') & O['d'].notna()]
        ev += [('C', d) for d in o['d']]
    return sorted(ev, key=lambda x: x[1])


def run_network(events, h, scale, loop, n_weeks, dt=0.05):
    """Weekly timeline from 2012-05-28. One week = `scale` units of network time. Returns, per week w, the cell activations
    at the week's end (truth run), and a function to forecast 12 weeks ahead from the end of week w with only events
    dated on or before that week's end."""
    w = D.weights(loop=loop)
    sh = [(c, (d - T0).days / 7.0, 1.0, h) for c, d in events]
    per = max(1, int(round(scale / dt)))
    step_w = 1.0 / per                        # weeks per step

    def step(a, v, t, known_until):
        u = {j: 0.0 for j in D.CELLS}
        for c, t0, du, hh in sh:
            if t0 <= known_until and t0 <= t < t0 + du:
                u[c] += hh
        na = {j: a[j] + dt * (-a[j] + D.sigmoid(sum(w[(j, k)] * a[k] for k in D.CELLS) + u[j] - 8.0 * v[j] - 5.0)) / D.TAU[j]
              for j in D.CELLS}
        nv = {j: v[j] + dt * (a[j] - v[j]) / 5.0 for j in D.CELLS}
        return na, nv
    a = {j: 0.0 for j in D.CELLS}; v = {j: 0.0 for j in D.CELLS}
    states = []
    for wk in range(n_weeks):
        for n in range(per):
            a, v = step(a, v, wk + n * step_w, 1e9)
        states.append((dict(a), dict(v)))

    def forecast(wk):
        """Activations at the end of weeks wk..wk+12, starting from the end of week wk, events known by then only."""
        a, v = (dict(x) for x in states[wk])
        out = [[a[j] for j in D.CELLS]]
        for L in range(1, 13):
            for n in range(per):
                a, v = step(a, v, wk + L + n * step_w, wk + 1)
            out.append([a[j] for j in D.CELLS])
        return np.array(out)
    return forecast


def law_deltas(P, forecast):
    """For each episode and channel: A_cell(L) - A_cell(0), L = 1..12."""
    out = {ch: np.zeros((len(P), len(LAGS))) for ch in CH}
    for i, wk0 in enumerate(P['week0']):
        wk = int(round((wk0 - T0).days / 7))
        F = forecast(wk)
        for ch in CH:
            ci = D.CELLS.index(CELL[ch])
            out[ch][i] = F[1:, ci] - F[0, ci]
    return out


def fit_law(loop, with_org, tr, va, n_weeks, grid_h=(4, 6, 8, 10, 12), grid_s=(0.5, 1, 2, 4)):
    events = chronology_events(with_org)
    best = None
    for h in grid_h:
        for s in grid_s:
            fc = run_network(events, h, s, loop, n_weeks)
            dtr = law_deltas(tr, fc)
            gains, sse, cells = {}, 0.0, 0
            for ch in CH:
                _, y0, Y = arrays(tr, ch)
                X = dtr[ch]; R = Y - y0[:, None]
                m = np.isfinite(R) & np.isfinite(X)
                if m.sum() >= 12 and np.std(X[m]) > 1e-3:
                    g = float(np.sum(X[m] * R[m]) / np.sum(X[m] ** 2))
                else:
                    g = 0.0
                gains[ch] = g
                sse += float(np.sum((R[m] - g * X[m]) ** 2)); cells += int(m.sum())
            if best is None or sse < best[0]:
                best = (sse, h, s, gains, fc)
    sse, h, s, gains, fc = best
    dva = law_deltas(va, fc)
    preds = {}
    for ch in CH:
        _, y0, _ = arrays(va, ch)
        preds[ch] = y0[:, None] + gains[ch] * dva[ch]
    return {'loop': loop, 'with_org': with_org, 'h': h, 'scale': s, 'gains': gains, 'train_sse': sse}, preds, fc


def sign_tests(P):
    """Across episodes: does pro-police / countermovement peak no earlier than protests / attention (weeks 0..12)?"""
    res = {}
    for a, b in (('outer', 'counter_search'), ('output', 'counter'), ('outer', 'output')):
        later, earlier, tie, n = 0, 0, 0, 0
        for _, r in P.iterrows():
            ya = [r.get(f'{a}_{L:+d}') for L in range(0, 13)]; yb = [r.get(f'{b}_{L:+d}') for L in range(0, 13)]
            if any(pd.isna(x) for x in ya + yb):
                continue
            pa, pb = int(np.argmax(ya)), int(np.argmax(yb)); n += 1
            later += pb > pa; earlier += pb < pa; tie += pb == pa
        res[f'{b} peaks after {a}'] = {'episodes': n, 'after': later, 'before': earlier, 'same_week': tie}
    return res


def main():
    tr, va = load()
    W = pd.read_csv(HERE / 'weekly_raw.csv', parse_dates=['week'])
    n_weeks = len(W)
    out = {'validation_episodes': len(va), 'training_episodes': len(tr)}
    base = {'no_response': no_response(va), 'persistence': persistence(va)}
    A = fit_average_response(tr)
    base['average_response'] = average_response(va, A)
    out['average_response_learnable'] = {ch: bool(~np.isnan(A[ch]).all()) for ch in CH}
    nr, _ = score(base['no_response'], va)
    for k, p in base.items():
        m, per = score(p, va)
        out[k] = {'mse': m, 'ratio_to_no_response': m / nr, 'per_channel': per}
    for loop in (True, False):
        for with_org in (False, True):
            info, preds, _ = fit_law(loop, with_org, tr, va, n_weeks)
            m, per = score(preds, va)
            key = f"law_{'directed' if loop else 'undirected'}{'_with_org' if with_org else ''}"
            out[key] = {**info, 'mse': m, 'ratio_to_no_response': m / nr, 'per_channel': per}
            print(key, round(m / nr, 4), info['h'], info['scale'], {c: round(g, 3) for c, g in info['gains'].items()}, flush=True)
    out['sign_tests_validation'] = sign_tests(va)
    out['sign_tests_training'] = sign_tests(tr)
    (HERE / 'results_val.json').write_text(json.dumps(out, indent=2, default=float))
    for k in ('no_response', 'persistence', 'average_response'):
        print(k, round(out[k]['ratio_to_no_response'], 4))
    print(json.dumps(out['sign_tests_validation'], indent=1))


if __name__ == '__main__':
    main()
