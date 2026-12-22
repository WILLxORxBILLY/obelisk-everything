"""The law with normalized tension (Billy, 2026-11-08: "You can just normalize tension"). Agent-written 2026-11-08.
Raw tension T: +0.9 at each outer event, decay over 52 weeks, fed by the declared jobless-claims load (as in 02_law.py).
Effective background b = b* x T / (T + K): K = mean raw tension over training weeks (before 2017-01-01); b* = 0.95 x the
network's own critical background (directed 2.466, undirected 2.412; computed from the network, not from data).
Forecasts hold b at its value at the forecast week. Only per-channel gains are refitted on training episodes.
Run from cone-model/tension-test: /Users/wrm/Developer/boyd-jeff/.venv/bin/python -I ml_pipeline/03_law_norm.py
"""
import importlib.util
import json
from pathlib import Path

import numpy as np
import pandas as pd

HERE = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location('lt', HERE / '02_law.py')
lt = importlib.util.module_from_spec(spec)
spec.loader.exec_module(lt)
m, D = lt.m, lt.D

CRIT = {'directed': 2.466, 'undirected': 2.412}


def raw_tension(events, load, n_weeks):
    t_ev = np.array([(d - m.T0).days / 7.0 for c, d in events if c == 'E'])
    T, out = 0.0, []
    for wk in range(n_weeks):
        T += lt.ETA * np.sum((t_ev >= wk) & (t_ev < wk + 1))
        T += -T / lt.TAU_T + load[wk]
        out.append(T)
    return np.array(out)


def run_network_bg(events, h, scale, loop, n_weeks, bg, dt=0.05):
    w = D.weights(loop=loop)
    sh = [(c, (d - m.T0).days / 7.0, 1.0, h) for c, d in events]
    per = max(1, int(round(scale / dt)))
    step_w = 1.0 / per

    def step(a, v, t, known_until, b):
        u = {j: b for j in D.CELLS}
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
            a, v = step(a, v, wk + n * step_w, 1e9, bg[wk])
        states.append((dict(a), dict(v)))

    def forecast(wk):
        a, v = dict(states[wk][0]), dict(states[wk][1])
        out = [[a[j] for j in D.CELLS]]
        for L in range(1, 13):
            for n in range(per):
                a, v = step(a, v, wk + L + n * step_w, wk + 1, bg[wk])
            out.append([a[j] for j in D.CELLS])
        return np.array(out)
    return forecast


def main():
    tr, va = m.load()
    n_weeks = len(pd.read_csv(lt.ES / 'weekly_raw.csv'))
    load = lt.weekly_load(n_weeks)
    events = m.chronology_events(False)
    T = raw_tension(events, load, n_weeks)
    train_weeks = int(round((pd.Timestamp('2017-01-02') - m.T0).days / 7))
    K = float(T[:train_weeks].mean())
    nr, _ = m.score(m.no_response(va), va)
    floyd = int(round((pd.Timestamp('2020-05-25') - m.T0).days / 7))
    out = {'K_train_mean_raw_tension': K, 'raw_tension_at_floyd': float(T[floyd]), 'raw_tension_max': float(T.max()),
           'persistence_ratio': m.score(m.persistence(va), va)[0] / nr}
    for name, cfg in lt.SEL.items():
        bstar = 0.95 * CRIT[name]
        bg = bstar * T / (T + K)
        fc = run_network_bg(events, cfg['h'], cfg['scale'], cfg['loop'], n_weeks, bg)
        gains, preds = lt.fit_and_score(fc, tr, va)
        s, per = m.score(preds, va)
        out[f'law_{name}_normalized_tension'] = {'ratio_to_no_response': s / nr, 'gains': gains, 'per_channel': per,
                                                 'b_star': bstar, 'b_at_floyd': float(bg[floyd]), 'b_train_mean': float(bg[:train_weeks].mean())}
        print(f'law_{name}_normalized_tension', round(s / nr, 4), {c: round(g, 3) for c, g in gains.items()},
              f"b at Floyd {bg[floyd]:.2f} of ceiling {bstar:.2f}; training mean {bg[:train_weeks].mean():.2f}", flush=True)
    print('K', round(K, 3), 'raw at Floyd', round(T[floyd], 2), 'persistence', round(out['persistence_ratio'], 4))
    (HERE / 'law_norm_val.json').write_text(json.dumps(out, indent=2, default=float))


if __name__ == '__main__':
    main()
