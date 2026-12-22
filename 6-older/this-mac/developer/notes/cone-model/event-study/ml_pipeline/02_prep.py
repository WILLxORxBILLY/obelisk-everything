"""Steps 4-8 of the event-study run: one row per episode, its response window per channel, the split by episode date.
Agent-written 2026-11-08. No fitting: values are log(1 + x), windows are read straight from the weekly table.
Run from cone-model/event-study: /Users/wrm/Developer/boyd-jeff/.venv/bin/python -I ml_pipeline/02_prep.py
"""
import json
import sys
from pathlib import Path

import numpy as np
import pandas as pd

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import guard  # noqa: E402

CH = ['outer', 'counter_search', 'output', 'counter']
LAGS = list(range(-2, 13))


def main():
    W = pd.read_csv(HERE / 'weekly_raw.csv', parse_dates=['week']).set_index('week')
    E = pd.read_csv(HERE / 'episodes.csv', parse_dates=['start', 'week0'])
    rows, log = [], {}
    for e in E.itertuples():
        r = {'start': e.start, 'week0': e.week0, 'n_events': e.n_events, 'first_event': e.first_event}
        for ch in CH:
            for L in LAGS:
                wk = e.week0 + pd.Timedelta(weeks=L)
                r[f'{ch}_{L:+d}'] = float(W[ch].get(wk, np.nan)) if wk in W.index else np.nan
        # how many earlier episodes overlap this one's window (window of 12 weeks)
        r['overlaps_previous'] = int(((E.week0 < e.week0) & (E.week0 + pd.Timedelta(weeks=12) >= e.week0)).sum())
        rows.append(r)
    P = pd.DataFrame(rows)
    P['probe_output_peak'] = P[[f'output_{L:+d}' for L in LAGS]].max(axis=1)
    for ch in CH:
        cols = [f'{ch}_{L:+d}' for L in LAGS]
        log[f'episodes with a full {ch} window'] = int(P[cols].notna().all(axis=1).sum())
    log['episodes'] = int(len(P))
    log['episodes overlapping an earlier window'] = int((P['overlaps_previous'] > 0).sum())
    P.to_csv(HERE / 'episodes_windows.csv', index=False)
    n = len(P)
    n_tr = int((P.start < '2017-01-01').sum()); n_va = int(((P.start >= '2017-01-01') & (P.start < '2022-01-01')).sum()); n_te = n - n_tr - n_va
    train, val, test = guard.split(P, target='probe_output_peak', time_col='start', test_size=n_te / n, val_size=n_va / n, state_dir=HERE)
    for name, part in (('train', train), ('val', val), ('holdout', test)):
        part.to_pickle(HERE / f'split_{name}.pkl')
        log[f'split {name}'] = [len(part), str(part.start.min().date()), str(part.start.max().date())]
    (HERE / 'prep_log.json').write_text(json.dumps(log, indent=2))
    print(json.dumps(log, indent=2))

    plt = guard._plt()
    f, axes = plt.subplots(1, len(CH), figsize=(14, 3.6), sharex=True)
    for ax, ch in zip(axes, CH):
        cols = [f'{ch}_{L:+d}' for L in LAGS]
        for part, col in ((train, '#4c78a8'), (val, '#f58518')):
            M = part[cols].to_numpy(float)
            M = M - np.nanmean(M[:, :2], axis=1, keepdims=True)          # change from the two weeks before
            for m in M:
                ax.plot(LAGS, m, color=col, alpha=0.25, lw=0.8)
            if np.isfinite(M).any(axis=0).all():
                ax.plot(LAGS, np.nanmean(M, axis=0), color=col, lw=2.2)
        ax.axvline(0, color='k', lw=0.6); ax.set_title(ch, fontsize=9); ax.set_xlabel('weeks from episode start')
    guard.fig(4, 'episode_responses', f,
              "Each line is one episode's response in one channel, as the change from its two pre-episode weeks (log scale); blue = training episodes "
              "(2012-2016), orange = validation (2017-2021), thick = their mean. Holdout episodes are not drawn. Training episodes have no pro-police "
              "event data and protest counts only for 2014-08 to 2015-08, so the countermovement's lag can be learned from searches only.", state_dir=HERE)


if __name__ == '__main__':
    main()
