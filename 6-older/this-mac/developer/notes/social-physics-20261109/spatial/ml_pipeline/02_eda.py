"""Steps 1-2 on the development movements only (BLM, gun, abortion, immigration, Israel-Palestine). The sealed movements'
tables are not opened here. Agent-written 2026-11-09. Nothing is fitted.
Run from spatial/: /Users/wrm/Developer/boyd-jeff/.venv/bin/python -I -B ml_pipeline/02_eda.py
"""
import json
import sys
from pathlib import Path

import numpy as np
import pandas as pd

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import guard  # noqa: E402

T = HERE / 'tables'
DEV = ['blm', 'gun', 'abortion', 'immigration', 'israel_palestine']
BREAKS = ['2021-01-04', '2025-01-06']


def main():
    sh = np.load(T / 'shared.npz')
    weeks = pd.to_datetime(sh['weeks'])
    ALL = sh['ALL']
    rows, stats = [], {}
    for m in DEV:
        d = np.load(T / f'{m}.npz')
        Y, O, K, Many = d['Y'], d['O'], d['K'], d['M_any']
        other = ALL - Many
        nat = Y.sum(1)
        for w in range(len(weeks)):
            rows.append({'week': weeks[w], 'movement': m, 'events': int(nat[w]), 'opposing': int(O[w].sum()),
                         'active_counties': int((Y[w] > 0).sum()), 'standing_orgs': int(K[w].sum()),
                         'other_issue_events': int(other[w].sum()), 'omnibus_events': int(sh['Z'][w].sum())})
        act = Y[:, Y.sum(0) > 0]
        tr = (weeks >= '2018-01-01') & (weeks <= '2021-12-27')
        a = act[tr]
        stats[m] = {'county-weeks (active counties, training)': int(a.size), 'share zero': round(float((a == 0).mean()), 3),
                    'mean': round(float(a.mean()), 4), 'variance / mean': round(float(a.var() / a.mean()), 2),
                    'max county-week': int(a.max()),
                    'national weekly: corr(log1p count, log1p active counties)': round(float(np.corrcoef(np.log1p(nat), np.log1p((Y > 0).sum(1)))[0, 1]), 3)}
    D = pd.DataFrame(rows)
    D.to_csv(HERE / 'dev_national_weekly.csv', index=False)
    guard.profile(D, target='events', time_col='week', group_col='movement', state_dir=HERE)
    guard.eda_figures(D, target='events', time_col='week', state_dir=HERE)
    plt = guard._plt()
    f, axes = plt.subplots(len(DEV), 1, figsize=(11, 9), sharex=True)
    for ax, m in zip(axes, DEV):
        x = D[D.movement == m]
        ax.plot(x.week, x.events, color='#d39b1c', lw=1, label='movement events')
        ax.plot(x.week, x.opposing, color='#7b4fd6', lw=1, label='opposing events')
        ax.set_yscale('symlog'); ax.set_ylabel(m, fontsize=8)
        for b in BREAKS:
            ax.axvline(pd.Timestamp(b), color='r', ls=':', lw=1)
        for b in ('2018-01-01', '2022-01-03'):
            ax.axvline(pd.Timestamp(b), color='k', ls='--', lw=0.8)
    axes[0].legend(fontsize=7)
    guard.fig(2, 'dev_weekly_counts', f, 'National weekly movement and opposing events for the five development movements (log scale). Red dotted lines: CCC coding changes. Black dashed lines: the training period 2018-2021 and the start of the forecast test in 2022. Each movement has its own shape: BLM one large outside shock in 2020, Israel-Palestine a long plateau from October 2023, gun and abortion one-week spikes on national days.', state_dir=HERE)
    f, ax = plt.subplots(figsize=(7, 4))
    for m in DEV:
        d = np.load(T / f'{m}.npz')['Y']
        v = d[:, d.sum(0) > 0].ravel()
        v = v[v > 0]
        vals, cnt = np.unique(v, return_counts=True)
        ax.loglog(vals, 1 - np.cumsum(cnt) / cnt.sum() + cnt / cnt.sum(), marker='.', lw=0, label=m)
    ax.set_xlabel('events in a county in one week (when above zero)'); ax.set_ylabel('share of county-weeks at least this large')
    ax.legend(fontsize=7)
    guard.fig(2, 'county_week_tail', f, 'How big a county-week gets, when it has any events: the tail is heavy for every development movement (a few county-weeks hold dozens of events), which is why the model counts with a negative binomial, not a Poisson or a squared error.', state_dir=HERE)
    (HERE / 'eda_stats.json').write_text(json.dumps(stats, indent=2))
    print(json.dumps(stats, indent=2))


if __name__ == '__main__':
    main()
