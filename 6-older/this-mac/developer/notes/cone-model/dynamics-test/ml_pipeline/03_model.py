"""Steps 9-12 of the dynamics run. Agent-written 2026-11-08 after Gate B ("Approve Gate B", Billy, 2026-11-08).
Fits on training weeks only; scores on validation weeks only. The holdout is not loaded here.
Run from cone-model/dynamics-test: /Users/wrm/Developer/boyd-jeff/.venv/bin/python -I ml_pipeline/03_model.py baselines
"""
import json
import sys
from pathlib import Path

import numpy as np
import pandas as pd

HERE = Path(__file__).resolve().parent
CH = ['outer', 'input', 'output', 'counter', 'counter_search']


def load():
    tr = pd.read_pickle(HERE / 'split_train.pkl').sort_values('week').reset_index(drop=True)
    va = pd.read_pickle(HERE / 'split_val.pkl').sort_values('week').reset_index(drop=True)
    return tr, va


def mse(pred, true):
    return float(np.mean(np.sum((pred - true) ** 2, axis=1)))


# ---------------------------------------------------------------- baselines
def stays_put(df):
    return df[CH].to_numpy(float)


def hawkes_memory(y, beta):
    """Exponentially weighted memory of a channel's own past: m_t = (1 - beta) y_t + beta m_{t-1}."""
    m = np.zeros_like(y)
    acc = y[0]
    for t, v in enumerate(y):
        acc = (1 - beta) * v + beta * acc
        m[t] = acc
    return m


def fit_hawkes(train):
    """Per channel: y_{t+1} = mu + a * y_t + b * m_t(beta). Least squares on training weeks; beta by grid."""
    params = {}
    for ch in CH:
        y = train[ch].to_numpy(float)
        tgt = train[f'{ch}_next'].to_numpy(float)
        best = None
        for beta in np.linspace(0.0, 0.98, 50):
            m = hawkes_memory(y, beta)
            X = np.column_stack([np.ones_like(y), y, m])
            coef, *_ = np.linalg.lstsq(X, tgt, rcond=None)
            err = float(np.mean((X @ coef - tgt) ** 2))
            if best is None or err < best[0]:
                best = (err, beta, coef)
        params[ch] = {'beta': float(best[1]), 'mu': float(best[2][0]), 'a': float(best[2][1]), 'b': float(best[2][2])}
    return params


def predict_hawkes(params, history, df):
    """Run the memory over training + this part in time order (past only), predict next week for this part's rows."""
    full = pd.concat([history, df]).drop_duplicates('week').sort_values('week').reset_index(drop=True)
    out = np.zeros((len(df), len(CH)))
    idx = full.index[full['week'].isin(df['week'])]
    for j, ch in enumerate(CH):
        p = params[ch]
        y = full[ch].to_numpy(float)
        m = hawkes_memory(y, p['beta'])
        pred = p['mu'] + p['a'] * y + p['b'] * m
        out[:, j] = pred[idx]
    return out


def baselines():
    tr, va = load()
    true = va[[f'{c}_next' for c in CH]].to_numpy(float)
    sp = stays_put(va)
    hp = fit_hawkes(tr)
    hw = predict_hawkes(hp, tr, va)
    mean_pred = np.tile(tr[[f'{c}_next' for c in CH]].mean().to_numpy(float), (len(va), 1))
    res = {
        'validation_weeks': len(va),
        'stays_put_mse': mse(sp, true),
        'hawkes_mse': mse(hw, true), 'hawkes_ratio': mse(hw, true) / mse(sp, true),
        'train_mean_mse': mse(mean_pred, true), 'train_mean_ratio': mse(mean_pred, true) / mse(sp, true),
        'per_channel_stays_put': {c: float(np.mean((sp[:, j] - true[:, j]) ** 2)) for j, c in enumerate(CH)},
        'per_channel_hawkes': {c: float(np.mean((hw[:, j] - true[:, j]) ** 2)) for j, c in enumerate(CH)},
        'hawkes_params': hp,
    }
    (HERE / 'baselines_val.json').write_text(json.dumps(res, indent=2))
    print(json.dumps(res, indent=2))


# ---------------------------------------------------------------- the law (PROOF-DYNAMICS.md section 5, py/dynamics.py)
sys.path.insert(0, str(HERE.parents[1] / 'py'))
import dynamics as D  # noqa: E402

CELL = {'outer': 'E', 'input': 'S', 'output': 'O', 'counter': 'C', 'counter_search': 'C'}
T0 = pd.Timestamp('2017-01-02')
DT = 0.05


EVENTS_FILE = 'events.csv'


def load_events():
    ev = pd.read_csv(HERE / EVENTS_FILE, parse_dates=['date'])
    ev['t'] = (ev['date'] - T0).dt.days / 7.0
    return ev


def network_weekly(events, h1, h2, dur, loop, n_weeks):
    """Run the declared network (fixed parameters of PROOF-DYNAMICS) from 2017-01-02 with the event shocks.
    Returns, for each week boundary t, the state (a, v) and, for each origin week t, the activation one week ahead
    propagated from the state at t with only the shocks already started by t (no new events)."""
    w = D.weights(loop=loop)
    shocks = [('E' if r.rule == 'E1' else 'C', r.t, dur, h1 if r.rule == 'E1' else h2) for r in events.itertuples()]
    per = int(round(1 / DT))
    a = {j: 0.0 for j in D.CELLS}
    v = {j: 0.0 for j in D.CELLS}

    def step(a, v, t, known_before):
        u = {j: 0.0 for j in D.CELLS}
        for c, t0, d, h in shocks:
            if t0 < known_before and t0 <= t < t0 + d:
                u[c] += h
        na = {j: a[j] + DT * (-a[j] + D.sigmoid(sum(w[(j, k)] * a[k] for k in D.CELLS) + u[j] - 8.0 * v[j] - 5.0)) / D.TAU[j]
              for j in D.CELLS}
        nv = {j: v[j] + DT * (a[j] - v[j]) / 5.0 for j in D.CELLS}
        return na, nv

    now = np.zeros((n_weeks, len(D.CELLS)))
    ahead = np.zeros((n_weeks, len(D.CELLS)))
    for wk in range(n_weeks):
        now[wk] = [a[j] for j in D.CELLS]
        # forecast: one week ahead from this state, only events that started before this week boundary
        fa, fv = dict(a), dict(v)
        for n in range(per):
            fa, fv = step(fa, fv, wk + n * DT, known_before=wk)
        ahead[wk] = [fa[j] for j in D.CELLS]
        # truth run: all events as they happen
        for n in range(per):
            a, v = step(a, v, wk + n * DT, known_before=1e9)
    return now, ahead


def law_predict(df_all, now, ahead, gains, rows):
    """next = this week + gain_k * (forecast activation of the channel's cell - activation now)."""
    out = np.zeros((len(rows), len(CH)))
    for j, ch in enumerate(CH):
        ci = D.CELLS.index(CELL[ch])
        y = df_all.loc[rows, ch].to_numpy(float)
        d = ahead[rows, ci] - now[rows, ci]
        out[:, j] = y + gains[ch] * d
    return out


def fit_law(loop, dur=2.0, grid=(4, 6, 8, 10, 12)):
    tr, va = load()
    full = pd.concat([tr, va]).sort_values('week').reset_index(drop=True)
    ev = load_events()
    n = len(full)
    itr = np.arange(len(tr))
    best = None
    for h1 in grid:
        for h2 in grid:
            now, ahead = network_weekly(ev, h1, h2, dur, loop, n)
            gains = {}
            sse = 0.0
            for ch in CH:
                ci = D.CELLS.index(CELL[ch])
                dpred = ahead[itr, ci] - now[itr, ci]
                dtrue = tr[f'{ch}_next'].to_numpy(float) - tr[ch].to_numpy(float)
                # a gain is identifiable only if the law's predicted change varies on training weeks
                g = float(dpred @ dtrue / (dpred @ dpred)) if np.std(dpred) > 1e-3 else 0.0
                gains[ch] = g
                sse += float(np.mean((dtrue - g * dpred) ** 2))
            if best is None or sse < best[0]:
                best = (sse, h1, h2, gains, now, ahead)
    sse, h1, h2, gains, now, ahead = best
    iva = np.arange(len(tr), n)
    pred = law_predict(full, now, ahead, gains, iva)
    true = va[[f'{c}_next' for c in CH]].to_numpy(float)
    sp = stays_put(va)
    return {'loop': loop, 'dur': dur, 'h1': h1, 'h2': h2, 'gains': gains, 'train_sse': sse,
            'val_mse': mse(pred, true), 'val_ratio': mse(pred, true) / mse(sp, true),
            'per_channel': {c: float(np.mean((pred[:, j] - true[:, j]) ** 2)) for j, c in enumerate(CH)}}, now, ahead, full


def law():
    global EVENTS_FILE
    EVENTS_FILE = sys.argv[2] if len(sys.argv) > 2 else 'events.csv'
    res = {'events_file': EVENTS_FILE}
    for loop in (True, False):
        for dur in (1.0, 2.0, 4.0):
            r, *_ = fit_law(loop, dur)
            res[f"{'directed' if loop else 'undirected'}_dur{dur:g}"] = r
            print(json.dumps({k: r[k] for k in ('loop', 'dur', 'h1', 'h2', 'val_ratio')}), flush=True)
    (HERE / ('law_val.json' if EVENTS_FILE == 'events.csv' else 'law_val_s1.json')).write_text(json.dumps(res, indent=2))


if __name__ == '__main__':
    {'baselines': baselines, 'law': law}[sys.argv[1]]()
