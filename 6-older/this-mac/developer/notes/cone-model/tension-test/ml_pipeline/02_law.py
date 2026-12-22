"""The law with and without tension, scored on the event study's validation episodes. Agent-written 2026-11-08 after Gate B
("Approve Gate B", Billy, 2026-11-08). Size and lag-scale are the event study's selections; tension parameters are declared;
only per-channel gains are refitted on training episodes. The event study's holdout is not loaded.
Run from cone-model/tension-test: /Users/wrm/Developer/boyd-jeff/.venv/bin/python -I ml_pipeline/02_law.py
"""
import importlib.util
import json
import sys
from pathlib import Path

import numpy as np
import pandas as pd

HERE = Path(__file__).resolve().parent
ES = HERE.parents[1] / 'event-study' / 'ml_pipeline'
spec = importlib.util.spec_from_file_location('m', ES / '03_model.py')
m = importlib.util.module_from_spec(spec)
spec.loader.exec_module(m)
D = m.D

SEL = {'directed': {'loop': True, 'h': 4, 'scale': 12}, 'undirected': {'loop': False, 'h': 4, 'scale': 1}}
ETA, TAU_T = 0.9, 52.0


def weekly_load(n_weeks):
    L = pd.read_csv(HERE / 'load_series.csv', parse_dates=['date']).set_index('date')['load_per_week'].fillna(0)
    weeks = [m.T0 + pd.Timedelta(weeks=i) for i in range(n_weeks)]
    return np.array([float(L[L.index <= wk + pd.Timedelta(days=6)].iloc[-1]) if (L.index <= wk + pd.Timedelta(days=6)).any() else 0.0
                     for wk in weeks])


def run_network_tension(events, h, scale, loop, n_weeks, load, tension=True, dt=0.05):
    """As m.run_network, plus tension: +ETA at each outer event, decay over TAU_T weeks, fed by load (per week);
    it enters every cell as a background drive. Forecasts use only events known by the forecast week's end, and hold
    the load at its last known value."""
    w = D.weights(loop=loop)
    sh = [(c, (d - m.T0).days / 7.0, 1.0, h) for c, d in events]
    per = max(1, int(round(scale / dt)))
    step_w = 1.0 / per

    def step(a, v, ten, t, known_until, load_now):
        u = {j: (ten if tension else 0.0) for j in D.CELLS}
        for c, t0, du, hh in sh:
            if t0 <= known_until and t0 <= t < t0 + du:
                u[c] += hh
            if tension and t0 <= known_until and t0 <= t < t0 + step_w and c == 'E':
                ten += ETA
        ten += step_w * (-ten / TAU_T + (load_now if tension else 0.0))
        na = {j: a[j] + dt * (-a[j] + D.sigmoid(sum(w[(j, k)] * a[k] for k in D.CELLS) + u[j] - 8.0 * v[j] - 5.0)) / D.TAU[j]
              for j in D.CELLS}
        nv = {j: v[j] + dt * (a[j] - v[j]) / 5.0 for j in D.CELLS}
        return na, nv, ten
    a = {j: 0.0 for j in D.CELLS}; v = {j: 0.0 for j in D.CELLS}; ten = 0.0
    states = []
    for wk in range(n_weeks):
        for n in range(per):
            a, v, ten = step(a, v, ten, wk + n * step_w, 1e9, load[wk])
        states.append((dict(a), dict(v), ten))

    def forecast(wk):
        a, v, ten = dict(states[wk][0]), dict(states[wk][1]), states[wk][2]
        out = [[a[j] for j in D.CELLS]]
        for L in range(1, 13):
            for n in range(per):
                a, v, ten = step(a, v, ten, wk + L + n * step_w, wk + 1, load[wk])
            out.append([a[j] for j in D.CELLS])
        return np.array(out)
    return forecast, [s[2] for s in states]


def fit_and_score(fc, tr, va):
    dtr, dva = m.law_deltas(tr, fc), m.law_deltas(va, fc)
    gains, preds = {}, {}
    for ch in m.CH:
        _, y0, Y = m.arrays(tr, ch)
        X = dtr[ch]; R = Y - y0[:, None]
        mk = np.isfinite(R) & np.isfinite(X)
        gains[ch] = float(np.sum(X[mk] * R[mk]) / np.sum(X[mk] ** 2)) if (mk.sum() >= 12 and np.std(X[mk]) > 1e-3) else 0.0
        preds[ch] = m.arrays(va, ch)[1][:, None] + gains[ch] * dva[ch]
    return gains, preds


def main():
    tr, va = m.load()
    n_weeks = len(pd.read_csv(ES / 'weekly_raw.csv'))
    load = weekly_load(n_weeks)
    events = m.chronology_events(False)
    nr, _ = m.score(m.no_response(va), va)
    out = {'validation_episodes': len(va), 'persistence_ratio': m.score(m.persistence(va), va)[0] / nr}
    for name, cfg in SEL.items():
        for tension in (False, True):
            fc, ten = run_network_tension(events, cfg['h'], cfg['scale'], cfg['loop'], n_weeks, load, tension=tension)
            gains, preds = fit_and_score(fc, tr, va)
            s, per = m.score(preds, va)
            key = f"law_{name}{'_tension' if tension else ''}"
            out[key] = {'ratio_to_no_response': s / nr, 'gains': gains, 'per_channel': per,
                        'tension_at_floyd': float(ten[int(round((pd.Timestamp('2020-05-25') - m.T0).days / 7))]) if tension else None,
                        'tension_max': float(max(ten)) if tension else None}
            print(key, round(s / nr, 4), {c: round(g, 3) for c, g in gains.items()},
                  '' if not tension else f"tension at Floyd {out[key]['tension_at_floyd']:.2f}, max {out[key]['tension_max']:.2f}", flush=True)
    print('persistence', round(out['persistence_ratio'], 4))
    (HERE / 'law_tension_val.json').write_text(json.dumps(out, indent=2, default=float))


if __name__ == '__main__':
    main()
