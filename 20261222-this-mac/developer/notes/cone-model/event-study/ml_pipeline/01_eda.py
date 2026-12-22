"""Steps 1-2 of the event-study run: weekly channels 2012-2025, the episodes, inspection and figures.
Agent-written 2026-11-08 under the event-study contract (Gate A, Billy, 2026-11-08: "Approve Gate A").
Run from cone-model/event-study: /Users/wrm/Developer/boyd-jeff/.venv/bin/python -I ml_pipeline/01_eda.py
"""
import importlib.util
import json
import re
import sys
from pathlib import Path

import numpy as np
import pandas as pd

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import guard  # noqa: E402

DYN = HERE.parents[1] / 'dynamics-test' / 'ml_pipeline'
spec = importlib.util.spec_from_file_location('dprep', DYN / '02_prep.py')
dprep = importlib.util.module_from_spec(spec)
spec.loader.exec_module(dprep)          # reuses the first run's cleaning rules C1-C5, M1-M2 (read-only on its raw files)

START, END = pd.Timestamp('2012-05-28'), pd.Timestamp('2025-12-22')
CHRON = HERE.parents[1] / 'dynamics-test' / 'chronology' / 'triggers.csv'


def trends(weeks):
    T = HERE / 'raw' / 'trends'

    def load(f, cols):
        d = pd.read_csv(T / f, comment='#')
        d['week'] = pd.to_datetime(d['week']) + pd.Timedelta(days=1)       # Sunday -> following Monday
        return d.set_index('week')[cols].fillna(0).sum(axis=1)

    out, log = {}, {}
    for name, files, cols in (('outer', ('blm_2012_2017.csv', 'blm_2017_2021.csv', 'blm_2021_2025.csv'), ['black_lives_matter']),
                              ('counter_search', ('counter_2012_2017.csv', 'counter_2017_2021.csv', 'counter_2021_2025.csv'),
                               ['back_the_blue', 'blue_lives_matter'])):
        w0, w1, w2 = (load(f, cols) for f in files)
        ratios = []
        for early, late in ((w0, w1), (w1, w2)):
            ov = early.index.intersection(late.index)
            ok = (early[ov] > 0) & (late[ov] > 0)
            ratios.append((float(np.median(early[ov][ok] / late[ov][ok])), int(ok.sum())))
        # everything on the middle window's scale (2017-2021): w0 * (w1/w0), w2 * (w1/w2)
        r01 = 1 / ratios[0][0]
        r21 = ratios[1][0]
        s = pd.concat([w0[w0.index < w1.index.min()] * r01, w1, w2[w2.index > w1.index.max()] * r21])
        out[name] = s.reindex(weeks).to_numpy(float)
        log[name] = {'w0_to_w1_factor': r01, 'w0_overlap_weeks': ratios[0][1], 'w2_to_w1_factor': r21, 'w2_overlap_weeks': ratios[1][1]}
    return out, log


def wte_protests(weeks):
    d = pd.read_csv(HERE / 'raw' / 'wte2018' / 'BLM_protests_2014.08.09-2015.08.09.tab', sep='\t')
    date = pd.to_datetime(d['date'], format='%m/%d/%y', errors='coerce')
    wk = (date - pd.to_timedelta(date.dt.weekday, unit='D')).dt.normalize()
    counts = wk.value_counts().reindex(weeks, fill_value=0)
    covered = (weeks >= pd.Timestamp('2014-08-04')) & (weeks <= pd.Timestamp('2015-08-03'))
    return np.where(covered, counts.to_numpy(float), np.nan), {'rows': int(len(d)), 'unparsed_dates': int(date.isna().sum()),
                                                               'date_range': [str(date.min().date()), str(date.max().date())]}


def episodes():
    A = pd.read_csv(CHRON)

    def nchron(s):
        return sum(1 for p in re.split(r';\s*', str(s)) if re.search(r'(=|:)\s*yes\b', p, re.I) and 'extra' not in p.lower())
    A['n'] = A['in_independent_chronologies'].map(nchron)
    A['d'] = pd.to_datetime(A['date'].astype(str).str.slice(0, 10), errors='coerce')
    q = A[A['type'].isin(['trigger_killing', 'trigger_video_release', 'verdict_or_charging_decision'])
          & (A['status'] == 'established') & (A['n'] >= 1) & A['d'].notna()].sort_values('d')
    eps, cur = [], None
    for r in q.itertuples():
        if cur is not None and (r.d - cur['last']).days <= 14:
            cur['events'].append(r.event); cur['last'] = r.d
        else:
            cur = {'start': r.d, 'last': r.d, 'events': [r.event]}
            eps.append(cur)
    E = pd.DataFrame([{'start': e['start'], 'n_events': len(e['events']), 'first_event': e['events'][0][:120]} for e in eps])
    E['week0'] = (E['start'] - pd.to_timedelta(E['start'].dt.weekday, unit='D')).dt.normalize()
    return E, {'qualifying_events': int(len(q)), 'episodes': int(len(E))}


def main():
    weeks = pd.date_range(START, END, freq='W-MON')
    c = dprep.clean_ccc()
    k = dprep.clean_mpv()
    c = c[c['date'].notna()].copy()
    c['week'] = (c['date'] - pd.to_timedelta(c['date'].dt.weekday, unit='D')).dt.normalize()
    k['week'] = (k['date'] - pd.to_timedelta(k['date'].dt.weekday, unit='D')).dt.normalize()
    W = pd.DataFrame({'week': weeks})
    tr, tlog = trends(weeks)
    wte, wlog = wte_protests(weeks)
    ccc_out = c[c['is_move']].groupby('week').size().reindex(weeks, fill_value=0).to_numpy(float)
    ccc_ctr = c[c['is_counter']].groupby('week').size().reindex(weeks, fill_value=0).to_numpy(float)
    ccc_on = weeks >= pd.Timestamp('2017-01-02')
    killings = k.groupby('week').size().reindex(weeks, fill_value=0).to_numpy(float)
    W['outer'] = np.log1p(tr['outer'])
    W['counter_search'] = np.log1p(tr['counter_search'])
    W['output'] = np.log1p(np.where(ccc_on, ccc_out, wte))          # WTE 2014-08..2015-08, CCC from 2017, missing between
    W['output_source'] = np.where(ccc_on, 'CCC', np.where(np.isnan(wte), 'none', 'WTE2018'))
    W['counter'] = np.log1p(np.where(ccc_on, ccc_ctr, np.nan))
    W['input'] = np.log1p(np.where(weeks >= pd.Timestamp('2012-12-31'), killings, np.nan))
    W['output_next'] = W['output'].shift(-1)                          # probe target for the profile
    W.to_csv(HERE / 'weekly_raw.csv', index=False)
    E, elog = episodes()
    E.to_csv(HERE / 'episodes.csv', index=False)
    insp = {'weeks': int(len(W)), 'range': [str(W.week.min().date()), str(W.week.max().date())], 'trends_join': tlog,
            'wte2018': wlog, 'episodes': elog,
            'missing_share': {ch: float(W[ch].isna().mean()) for ch in ['outer', 'counter_search', 'output', 'counter', 'input']},
            'episodes_by_period': {'2012-2016': int((E.start < '2017-01-01').sum()),
                                   '2017-2021': int(((E.start >= '2017-01-01') & (E.start < '2022-01-01')).sum()),
                                   '2022-2025': int((E.start >= '2022-01-01').sum())}}
    (HERE / 'inspection.json').write_text(json.dumps(insp, indent=2))
    print(json.dumps(insp, indent=2))

    guard.profile(W.drop(columns=['output_source']), target='output_next', time_col='week', state_dir=HERE)
    guard.eda_figures(W.drop(columns=['output_source']), target='output_next', time_col='week', state_dir=HERE)

    plt = guard._plt()
    f, axes = plt.subplots(5, 1, figsize=(12, 10), sharex=True)
    lab = {'outer': 'public attention: Trends "black lives matter"', 'counter_search': 'countermovement searches: Trends "blue lives matter" + "back the blue"',
           'output': 'protest events (WTE 2018 for 2014-08..2015-08, CCC from 2017)', 'counter': 'pro-police events (CCC, from 2017)',
           'input': 'police killings (MPV, from 2013)'}
    for ax, ch in zip(axes, lab):
        ax.plot(W['week'], W[ch], lw=0.9, color='#333333')
        for s in E['week0']:
            ax.axvline(s, color='#d39b1c', lw=0.5, alpha=0.6)
        ax.set_title(lab[ch], fontsize=9)
        for d in ('2017-01-01', '2022-01-01'):
            ax.axvline(pd.Timestamp(d), color='k', ls=':', lw=1)
    guard.fig(2, 'channels_and_episodes', f,
              f"The five weekly channels, 2012-2025 (log scale), with the {len(E)} episodes marked in gold and the train / validation / holdout cuts dotted. "
              f"Protest counts exist only for 2014-08 to 2015-08 and from 2017; in the 2012-2017 Trends window 'black lives matter' is scaled to its July 2016 peak, "
              f"so the August 2014 Ferguson weeks read as 0 there.", state_dir=HERE)


if __name__ == '__main__':
    main()
