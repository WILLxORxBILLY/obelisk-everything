"""Steps 13-14 of the event-study run. Agent-written 2026-11-08 after Gate C (Billy, 2026-11-08: "Yes").
errors: error analysis on validation episodes only.   final: the single holdout touch through guard.final_test.
Every model keeps the settings chosen in steps 10-11 on training episodes; nothing is refitted on validation or holdout.
Run from cone-model/event-study: /Users/wrm/Developer/boyd-jeff/.venv/bin/python -I ml_pipeline/04_eval.py errors|final
"""
import importlib.util
import json
import sys
from pathlib import Path

import numpy as np
import pandas as pd

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import guard  # noqa: E402

spec = importlib.util.spec_from_file_location('m', HERE / '03_model.py')
m = importlib.util.module_from_spec(spec)
spec.loader.exec_module(m)

# settings selected in steps 10-11 (results_val.json, results_val_tuned.json)
SEL = {'directed': {'loop': True, 'h': 4, 'scale': 12}, 'undirected': {'loop': False, 'h': 4, 'scale': 1}}


def frozen_models():
    tr, _ = m.load()
    n_weeks = len(pd.read_csv(HERE / 'weekly_raw.csv'))
    events = m.chronology_events(False)
    models = {}
    for name, cfg in SEL.items():
        fc = m.run_network(events, cfg['h'], cfg['scale'], cfg['loop'], n_weeks)
        dtr = m.law_deltas(tr, fc)
        gains = {}
        for ch in m.CH:
            _, y0, Y = m.arrays(tr, ch)
            X = dtr[ch]; R = Y - y0[:, None]
            mk = np.isfinite(R) & np.isfinite(X)
            gains[ch] = float(np.sum(X[mk] * R[mk]) / np.sum(X[mk] ** 2)) if (mk.sum() >= 12 and np.std(X[mk]) > 1e-3) else 0.0
        models[name] = (fc, gains)
    A = m.fit_average_response(tr)
    return models, A


def all_predictions(P, models, A):
    preds = {'no_response': m.no_response(P), 'persistence': m.persistence(P), 'average_response': m.average_response(P, A)}
    for name, (fc, gains) in models.items():
        d = m.law_deltas(P, fc)
        preds[f'law_{name}'] = {ch: m.arrays(P, ch)[1][:, None] + gains[ch] * d[ch] for ch in m.CH}
    return preds


def per_episode(P, preds):
    rows = []
    for i in range(len(P)):
        r = {'start': str(P['start'].iloc[i].date()), 'first_event': P['first_event'].iloc[i][:70]}
        for k, p in preds.items():
            se, n = 0.0, 0
            for ch in m.CH:
                y = m.arrays(P, ch)[2][i]; q = p[ch][i]
                mk = np.isfinite(y) & np.isfinite(q)
                se += float(np.sum((y[mk] - q[mk]) ** 2)); n += int(mk.sum())
            r[k] = se / n if n else None
        rows.append(r)
    return pd.DataFrame(rows)


def errors():
    _, va = m.load()
    models, A = frozen_models()
    E = per_episode(va, all_predictions(va, models, A))
    E.to_csv(HERE / 'errors_val_by_episode.csv', index=False)
    print(E.to_string())
    plt = guard._plt()
    f, ax = plt.subplots(figsize=(11, 4))
    x = np.arange(len(E)); w = 0.27
    for j, (k, c) in enumerate((('persistence', '#999999'), ('law_directed', '#d39b1c'), ('law_undirected', '#c7a35a'))):
        ax.bar(x + (j - 1) * w, E[k], w, label=k.replace('_', ' '), color=c)
    ax.set_xticks(x); ax.set_xticklabels([f"{s}\n{t[:22]}" for s, t in zip(E['start'], E['first_event'])], fontsize=6.5, rotation=0)
    ax.set_ylabel('error per scored cell'); ax.legend(fontsize=8)
    worst = E.loc[(E['law_directed'] - E['persistence']).idxmax()]
    best = E.loc[(E['law_directed'] - E['persistence']).idxmin()]
    guard.fig(13, 'errors_by_episode', f,
              f"Validation error per episode for persistence and the two selected law versions. The directed law loses most to persistence on the episode starting {worst['start']} "
              f"({worst['law_directed']:.2f} against {worst['persistence']:.2f}) and gains most on {best['start']} ({best['law_directed']:.2f} against {best['persistence']:.2f}).",
              state_dir=HERE)


def final():
    te = pd.read_pickle(HERE / 'split_holdout.pkl')
    models, A = frozen_models()
    record = {}

    def predict_fn(features):
        P = features.copy()
        P['probe_output_peak'] = te['probe_output_peak'].to_numpy()   # windows only; the probe column is not used by any model
        P = P.sort_values('start').reset_index(drop=True)
        preds = all_predictions(P, models, A)
        nr, _ = m.score(preds['no_response'], P)
        for k, p in preds.items():
            s, per = m.score(p, P)
            record[k] = {'mse': s, 'ratio_to_no_response': s / nr, 'per_channel': per}
        record['per_episode'] = per_episode(P, preds).to_dict(orient='records')
        record['sign_tests_holdout'] = m.sign_tests(P)
        return np.full(len(P), record['law_directed']['ratio_to_no_response'])

    def directed_law_ratio_to_no_response(y_true, y_pred):
        return float(y_pred[0])

    score = guard.final_test(predict_fn, te, target='probe_output_peak', metric_fn=directed_law_ratio_to_no_response,
                             state_dir=HERE, pipeline_md=HERE / 'PIPELINE.md')
    record['holdout_episodes'] = int(len(te))
    (HERE / 'holdout_result.json').write_text(json.dumps(record, indent=2, default=float))
    print('guard score', score)
    for k in ('no_response', 'persistence', 'average_response', 'law_directed', 'law_undirected'):
        print(k, round(record[k]['ratio_to_no_response'], 4), {c: (None if v['mse'] is None else round(v['mse'], 3), v['cells']) for c, v in record[k]['per_channel'].items()})
    print(json.dumps(record['sign_tests_holdout'], indent=1))
    for r in record['per_episode']:
        print(r['start'], r['first_event'][:50], {k: (None if r[k] is None else round(r[k], 3)) for k in ('persistence', 'law_directed', 'law_undirected', 'average_response')})


if __name__ == '__main__':
    {'errors': errors, 'final': final}[sys.argv[1]]()
