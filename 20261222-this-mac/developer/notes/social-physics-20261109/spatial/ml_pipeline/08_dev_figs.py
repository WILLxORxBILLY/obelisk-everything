"""Step 12 figures for the development stage only (the five practice movements). Reads dev/*.json written by 06_dev.py;
fits nothing, forecasts nothing, and never opens the sealed movements' tables. Agent-written 2026-11-09.
Run from spatial/: /Users/wrm/Developer/boyd-jeff/.venv/bin/python -I -B ml_pipeline/08_dev_figs.py
"""
import json
import sys
from pathlib import Path

import numpy as np
import pandas as pd

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import guard  # noqa: E402

DEV = ['blm', 'gun', 'abortion', 'immigration', 'israel_palestine']
MODELS = ['B1', 'B2', 'B3', 'L1', 'L2', 'L3']
LABEL = {'B1': 'stays-put', 'B2': 'damped', 'B3': 'county rival', 'L1': 'law: drive + calendar',
         'L2': 'law: + neighbours', 'L3': 'law: full'}
COL = {'B1': '#8a8a8a', 'B2': '#b5b5b5', 'B3': '#4f7bd6', 'L1': '#f0c36b', 'L2': '#e09a2c', 'L3': '#b5520f'}


def main():
    D = HERE / 'dev'
    s = json.loads((D / 'step4_5_dev_scores.json').read_text())
    cfg = json.loads((D / 'step2_config.json').read_text())
    plt = guard._plt()
    weeks = pd.to_datetime(np.load(HERE / 'tables' / 'shared.npz')['weeks'])
    origins = weeks[(weeks >= '2022-01-03') & (weeks <= '2024-09-30')]
    summary = {}

    # 1. mean forecast miss relative to stays-put, every model, every movement
    f, ax = plt.subplots(figsize=(10, 4.5))
    w = 0.13
    for k, mdl in enumerate(MODELS):
        r = [s[m]['mean_crps'][mdl] / s[m]['mean_crps']['B1'] for m in DEV]
        ax.bar(np.arange(len(DEV)) + (k - 2.5) * w, r, w, color=COL[mdl], label=LABEL[mdl])
    ax.axhline(1, color='k', lw=0.8)
    ax.set_yscale('log'); ax.set_xticks(range(len(DEV))); ax.set_xticklabels(DEV)
    ax.set_ylabel('average forecast miss / stays-put miss (log)'); ax.legend(fontsize=7, ncol=3)
    for m in DEV:
        mc = s[m]['mean_crps']
        summary[m] = {'best': min(mc, key=mc.get), 'L3_vs_B1': mc['L3'] / mc['B1'], 'L3_vs_B3': mc['L3'] / mc['B3']}
    wins_b3 = [m for m in DEV if summary[m]['L3_vs_B3'] < 1]
    wins_b1 = [m for m in DEV if summary[m]['L3_vs_B1'] < 1]
    guard.fig(12, 'dev_scores', f,
              'Average forecast miss (CRPS of the national weekly count, horizons 1-12, 144 origins 2022-2024) of every model, '
              'divided by the stays-put miss; below the line is better than stays-put. The full law beats stays-put in '
              f'{len(wins_b1)} of 5 practice movements ({", ".join(wins_b1)}) and the county rival in {len(wins_b3)} of 5 '
              f'({", ".join(wins_b3)}); the declared rule needs 4 of 5 against the county rival. Immigration: the full law '
              f'misses {summary["immigration"]["L3_vs_B1"]:.0f} times as much as stays-put.', state_dir=HERE)

    # 2. miss by horizon
    f, axes = plt.subplots(1, len(DEV), figsize=(15, 3.2))
    for ax, m in zip(axes, DEV):
        for mdl in ('B1', 'B3', 'L3'):
            ax.plot(range(1, 13), np.nanmean(np.array(s[m]['crps'][mdl], float), 0), color=COL[mdl], label=LABEL[mdl])
        ax.set_title(m, fontsize=9); ax.set_xlabel('weeks ahead', fontsize=8); ax.set_yscale('log')
    axes[0].set_ylabel('average miss (events per week)'); axes[0].legend(fontsize=7)
    guard.fig(12, 'dev_miss_by_horizon', f,
              'Average forecast miss by how many weeks ahead, for stays-put, the county rival and the full law. If the law '
              'captured real dynamics its advantage would grow with the horizon; outside BLM its miss is above stays-put at '
              'nearly every horizon.', state_dir=HERE)

    # 3. miss by forecast origin (shows where it blows up)
    f, axes = plt.subplots(len(DEV), 1, figsize=(11, 10), sharex=True)
    for ax, m in zip(axes, DEV):
        for mdl in ('B1', 'L3'):
            ax.plot(origins, np.nanmean(np.array(s[m]['crps'][mdl], float), 1), color=COL[mdl], lw=1, label=LABEL[mdl])
        ax.set_yscale('log'); ax.set_ylabel(m, fontsize=8)
    axes[0].legend(fontsize=7)
    c = np.nanmean(np.array(s['immigration']['crps']['L3'], float), 1)
    bad = int((c > 10 * np.nanmean(np.array(s['immigration']['crps']['B1'], float))).sum())
    guard.fig(12, 'dev_miss_by_origin', f,
              'Average 12-week miss from each forecast week, full law against stays-put. Immigration\'s average is driven by '
              f'{bad} forecast weeks where the law\'s miss is more than ten times stays-put\'s average: the routine level grows '
              'with log(1 + standing groups) without a ceiling, and some counties had more standing groups in 2022-2024 than '
              'in any training week.', state_dir=HERE)

    # 4. calibration of the full law
    f, axes = plt.subplots(1, len(DEV), figsize=(15, 2.8), sharey=True)
    for ax, m in zip(axes, DEV):
        p = np.array(s[m]['pit']['L3'], float)
        ax.hist(p[np.isfinite(p)], bins=10, range=(0, 1), color=COL['L3'], density=True)
        ax.axhline(1, color='k', lw=0.8); ax.set_title(m, fontsize=9)
    guard.fig(12, 'dev_calibration', f,
              'Where the observed weekly count fell inside the full law\'s forecast range (PIT). A calibrated forecast is flat '
              'at 1; a pile-up at the left means the real count was usually below the forecast (forecasts too high), at the '
              'right the reverse.', state_dir=HERE)

    # 5. identifiability
    idf = D / 'step6_identifiability.json'
    if idf.exists():
        idn = json.loads(idf.read_text())
        terms = ['log_phi', 'a1', 'rho_A']
        tl = {'log_phi': 'neighbour import', 'a1': 'standing groups', 'rho_A': 'contagion strength'}
        f, ax = plt.subplots(figsize=(9, 3.8))
        for k, t in enumerate(terms):
            v = [idn['by_movement'][m].get(t, {}).get('coverage', np.nan) for m in DEV]
            ax.bar(np.arange(len(DEV)) + (k - 1) * 0.25, v, 0.25, label=tl[t])
        ax.axhline(0.9, color='k', ls='--', lw=0.8); ax.set_ylim(0, 1.05)
        ax.set_xticks(range(len(DEV))); ax.set_xticklabels(DEV); ax.set_ylabel('share of 50 runs recovered'); ax.legend(fontsize=7)
        ok = {t: idn['summary'][t]['identifiable_in'] for t in terms}
        guard.fig(12, 'dev_identifiability', f,
                  'Fake-data check: 50 histories simulated from the full law with known values on each practice movement, then '
                  'refitted. A bar at or above the dashed line (90%) means the fit recovers that value reliably. Recovered in: '
                  + '; '.join(f'{tl[t]} {len(ok[t])} of 5' for t in terms)
                  + '. So the poor forecasts are not a failure to pin the numbers down.', state_dir=HERE)
        summary['identifiability'] = ok
    summary['chosen_config'] = cfg['chosen']
    (HERE / 'dev' / 'summary.json').write_text(json.dumps(summary, indent=1))
    print(json.dumps(summary, indent=1))


if __name__ == '__main__':
    main()
