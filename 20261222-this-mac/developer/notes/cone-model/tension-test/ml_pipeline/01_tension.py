"""The tension test (contract ../../ml_pipeline/CONTRACT-TENSION-DRAFT.md, Gate A approved 2026-11-08).
Agent-written 2026-11-08. Builds the declared predictors and outcomes for the 31 event-study episodes and runs the
declared rank tests and the pre-wave warning check. Nothing is fitted here. Exploratory: the episodes' holdout was used once.
Run from cone-model/tension-test: /Users/wrm/Developer/boyd-jeff/.venv/bin/python -I ml_pipeline/01_tension.py
"""
import json
import re
import sys
from pathlib import Path

import numpy as np
import pandas as pd

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import guard  # noqa: E402

ES = HERE.parents[1] / 'event-study' / 'ml_pipeline'
CHRON = HERE.parents[1] / 'dynamics-test' / 'chronology' / 'triggers.csv'
FLOYD = pd.Timestamp('2020-05-25')
RNG = np.random.default_rng(20261108)


def fred(name):
    d = pd.read_csv(HERE / 'raw' / 'fred' / f'{name}.csv')
    d.columns = ['date', 'value']
    d['date'] = pd.to_datetime(d['date'])
    d['value'] = pd.to_numeric(d['value'], errors='coerce')
    return d.dropna()


def load_index(series, start):
    """log( mean over the 4 weeks before the episode / mean over the 52 weeks before those )."""
    s = series
    recent = s[(s.date < start) & (s.date >= start - pd.Timedelta(weeks=4))]['value'].mean()
    base = s[(s.date < start - pd.Timedelta(weeks=4)) & (s.date >= start - pd.Timedelta(weeks=56))]['value'].mean()
    return float(np.log(recent / base))


def priming(start, events):
    gap = (start - events).dt.days / 7.0
    g = gap[gap > 1.0]
    return float(np.exp(-g / 52.0).sum())


def qualifying_events():
    A = pd.read_csv(CHRON)

    def nchron(s):
        return sum(1 for p in re.split(r';\s*', str(s)) if re.search(r'(=|:)\s*yes\b', p, re.I) and 'extra' not in p.lower())
    A['n'] = A['in_independent_chronologies'].map(nchron)
    A['d'] = pd.to_datetime(A['date'].astype(str).str.slice(0, 10), errors='coerce')
    q = A[A['type'].isin(['trigger_killing', 'trigger_video_release', 'verdict_or_charging_decision'])
          & (A['status'] == 'established') & (A['n'] >= 1) & A['d'].notna()]
    return q['d'].sort_values().reset_index(drop=True)


def outcomes(P, ch):
    pre = P[[f'{ch}_-2', f'{ch}_-1']].mean(axis=1)
    rise = P[[f'{ch}_{L:+d}' for L in range(0, 4)]].max(axis=1) - pre
    late = P[[f'{ch}_{L:+d}' for L in range(4, 13)]].mean(axis=1) - pre
    ok = P[[f'{ch}_{L:+d}' for L in range(-2, 13)]].notna().all(axis=1)
    return rise.where(ok), (late / rise).where(ok & (rise > 0.05))


def spearman(x, y, perms=10000):
    m = x.notna() & y.notna()
    x, y = x[m].rank().to_numpy(), y[m].rank().to_numpy()
    n = len(x)
    if n < 4:
        return {'n': int(n), 'rho': None, 'p_one_sided': None}
    r = float(np.corrcoef(x, y)[0, 1])
    null = np.array([np.corrcoef(x, RNG.permutation(y))[0, 1] for _ in range(perms)])
    return {'n': int(n), 'rho': r, 'p_one_sided': float((np.sum(null >= r) + 1) / (perms + 1))}


def lag1(series):
    s = series.dropna().to_numpy()
    if len(s) < 6 or np.std(s) == 0:
        return np.nan
    return float(np.corrcoef(s[:-1], s[1:])[0, 1])


def main():
    P = pd.read_csv(ES / 'episodes_windows.csv', parse_dates=['start', 'week0'])
    W = pd.read_csv(ES / 'weekly_raw.csv', parse_dates=['week']).set_index('week')
    ev = qualifying_events()
    icsa, epu, vix = fred('ICSA'), fred('USEPUINDXD'), fred('VIXCLS')
    T = pd.DataFrame({'start': P['start'], 'first_event': P['first_event']})
    T['priming'] = [priming(s, ev) for s in P['start']]
    T['load_claims'] = [load_index(icsa, s) for s in P['start']]
    T['load_epu'] = [load_index(epu, s) for s in P['start']]
    T['load_vix'] = [load_index(vix, s) for s in P['start']]
    z = lambda c: (T[c] - T[c].mean()) / T[c].std()
    for k in ('claims', 'epu', 'vix'):
        T[f'tension_{k}'] = z('priming') + z(f'load_{k}')
    for ch in ('outer', 'output'):
        T[f'rise_{ch}'], T[f'persist_{ch}'] = outcomes(P, ch)
    T.to_csv(HERE / 'episode_predictors.csv', index=False)

    # steps 1-2: profile and figures of the episode-level table
    prof_df = T.drop(columns=['first_event']).copy()
    guard.profile(prof_df, target='persist_outer', time_col='start', state_dir=HERE)
    guard.eda_figures(prof_df, target='persist_outer', time_col='start', state_dir=HERE)

    preds = ['priming', 'load_claims', 'load_epu', 'load_vix', 'tension_claims', 'tension_epu', 'tension_vix']
    res = {'dropped_no_rise': {ch: int((T[f'rise_{ch}'].notna() & T[f'persist_{ch}'].isna()).sum()) for ch in ('outer', 'output')},
           'persistence': {}, 'peak_control': {}}
    notF = T['start'] != FLOYD
    for ch in ('outer', 'output'):
        for p in preds:
            res['persistence'][f'{p} -> persist_{ch}'] = {'all': spearman(T[p], T[f'persist_{ch}']),
                                                         'without_floyd': spearman(T[p][notF], T[f'persist_{ch}'][notF])}
            res['peak_control'][f'{p} -> rise_{ch}'] = {'all': spearman(T[p], T[f'rise_{ch}']),
                                                       'without_floyd': spearman(T[p][notF], T[f'rise_{ch}'][notF])}
    # pre-wave warning: lag-1 autocorrelation of weekly public attention, 26 weeks before each episode
    T['ac_attention_pre26'] = [lag1(W['outer'][(W.index < s) & (W.index >= s - pd.Timedelta(weeks=26))]) for s in P['week0']]
    big = T.assign(peak=P[[f'output_{L:+d}' for L in range(0, 13)]].max(axis=1)).dropna(subset=['peak']).nlargest(3, 'peak')
    res['warning'] = {'largest_three': [str(d.date()) for d in big['start']],
                      'ac_largest_three': [None if pd.isna(v) else float(v) for v in T.loc[big.index, 'ac_attention_pre26']],
                      'ac_others_median': float(T.drop(index=big.index)['ac_attention_pre26'].median()),
                      'ac_others_n': int(T.drop(index=big.index)['ac_attention_pre26'].notna().sum())}
    T.to_csv(HERE / 'episode_predictors.csv', index=False)
    (HERE / 'tension_results.json').write_text(json.dumps(res, indent=2))

    def show(block):
        for k, v in res[block].items():
            a, b = v['all'], v['without_floyd']
            f = lambda r: f"rho {r['rho']:+.2f} (n {r['n']}, p {r['p_one_sided']:.3f})" if r['rho'] is not None else f"n {r['n']}"
            print(f'  {k:36s} all: {f(a)} | without Floyd: {f(b)}')
    print('dropped (no rise):', res['dropped_no_rise'])
    print('PERSISTENCE'); show('persistence')
    print('PEAK CONTROL'); show('peak_control')
    print('WARNING', res['warning'])

    plt = guard._plt()
    f, axes = plt.subplots(1, 2, figsize=(11, 4))
    for ax, ch in zip(axes, ('outer', 'output')):
        m = T[f'persist_{ch}'].notna()
        ax.scatter(T.loc[m, 'tension_claims'], T.loc[m, f'persist_{ch}'], color='#d39b1c')
        for _, r in T[m].iterrows():
            if r['start'] == FLOYD or abs(r[f'persist_{ch}']) > 1.5:
                ax.annotate(str(r['start'].date()), (r['tension_claims'], r[f'persist_{ch}']), fontsize=7)
        ax.axhline(0, color='k', lw=0.6)
        ax.set_xlabel('tension at the trigger (priming + jobless-claims load, standardised)'); ax.set_ylabel('share of the rise left at weeks +4..+12')
        ax.set_title({'outer': 'public attention', 'output': 'protest events'}[ch], fontsize=9)
    r1 = res['persistence']['tension_claims -> persist_outer']; r2 = res['persistence']['tension_claims -> persist_output']
    guard.fig(2, 'tension_vs_persistence', f,
              f"Each point is one episode: tension at the trigger (declared: priming + jobless-claims load) against how much of its rise was left 4-12 weeks later. "
              f"Attention: rho {r1['all']['rho']:+.2f} (n {r1['all']['n']}), without Floyd {r1['without_floyd']['rho']:+.2f}. Protests: rho {r2['all']['rho']:+.2f} "
              f"(n {r2['all']['n']}), without Floyd {r2['without_floyd']['rho']:+.2f}. Exploratory: these episodes were already used.", state_dir=HERE)


if __name__ == '__main__':
    main()
