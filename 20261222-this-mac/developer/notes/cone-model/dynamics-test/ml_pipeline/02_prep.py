"""Steps 4-8 of the dynamics run: cleaning, weekly channels, chronological split, features, preprocessing.
Agent-written 2026-11-08. Nothing here fits anything: every transform is stateless (log1p), every rule is declared.
Run from this folder: /Users/wrm/Developer/boyd-jeff/.venv/bin/python -I 02_prep.py
"""
import json
import sys
from pathlib import Path

import numpy as np
import pandas as pd

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import guard  # noqa: E402
import importlib.util  # noqa: E402

spec = importlib.util.spec_from_file_location('eda', HERE / '01_eda.py')
eda = importlib.util.module_from_spec(spec)
spec.loader.exec_module(eda)

LOG = {}


def clean_ccc():
    frames = []
    for f, sep in (('ccc/df_10808404.tab', '\t'), ('ccc/df_10822959.tab', '\t'), ('ccc/ccc-phase3-public.csv', ',')):
        df = pd.read_csv(eda.RAW / f, sep=sep, low_memory=False)
        n0 = len(df)
        df = df.drop_duplicates()
        LOG[f'rule C1 exact duplicate rows dropped, {f}'] = [n0, len(df)]
        claims = df['claims'] if 'claims' in df.columns else df['claims_summary']
        frames.append(pd.DataFrame({'date': pd.to_datetime(df['date'], errors='coerce'),
                                    'valence': pd.to_numeric(df['valence'], errors='coerce'),
                                    'claims': claims.astype(str), 'size_mean': pd.to_numeric(df['size_mean'], errors='coerce')}))
    c = pd.concat(frames, ignore_index=True)
    bad = ~c['valence'].isin([0, 1, 2])
    LOG['rule C2 valence outside {0,1,2} set to unknown (counted in neither channel)'] = int(bad.sum())
    c.loc[bad, 'valence'] = np.nan
    c['is_move'] = c['claims'].str.contains(eda.MOVE) & c['valence'].isin([0, 1])
    c['is_counter'] = c['claims'].str.contains(eda.COUNTER) & (c['valence'] == 2)
    LOG['rule C3 movement events (claims rule, valence 0 or 1)'] = int(c['is_move'].sum())
    LOG['rule C4 countermovement events (claims rule, valence 2)'] = int(c['is_counter'].sum())
    LOG['rule C5 participant size missing among movement events (size not used as a weight)'] = round(float(c.loc[c['is_move'], 'size_mean'].isna().mean()), 3)
    return c


def clean_mpv():
    mpv, dcol, date = eda.read_mpv()
    empty = date.isna() & mpv.drop(columns=[dcol]).isna().all(axis=1)
    LOG['rule M1 entirely empty rows dropped (MPV)'] = [int(len(mpv)), int(len(mpv) - empty.sum())]
    LOG['rule M2 rows with a name but no date (would be dropped)'] = int((date.isna() & ~empty).sum())
    return pd.DataFrame({'date': date[~empty]}).dropna()


def read_trends(weeks):
    """Google Trends (Supermetrics GT, US, web). Two windows per query group, joined on their 53-week overlap
    (2020-12-27 to 2021-12-26) by one ratio: the later window is rescaled to the earlier window's scale.
    Rule T1: an empty value (Trends: not enough data) is 0. Rule T2: a Sunday-start Trends week is assigned to the Monday after.
    Rule T3: countermovement search = back the blue + blue lives matter (same query, same scale)."""
    T = eda.RAW / 'trends'
    def load(f):
        d = pd.read_csv(T / f, comment='#').fillna(0)
        d['week'] = pd.to_datetime(d['week']) + pd.Timedelta(days=1)
        return d.set_index('week')
    out = {}
    for name, f1, f2, cols in (('outer_search', 'blm_2017_2021.csv', 'blm_2021_2025.csv', ['black_lives_matter']),
                               ('counter_search', 'counter_2017_2021.csv', 'counter_2021_2025.csv', ['back_the_blue', 'blue_lives_matter'])):
        a, b = load(f1)[cols].sum(axis=1), load(f2)[cols].sum(axis=1)
        ov = a.index.intersection(b.index)
        ok = (a[ov] > 0) & (b[ov] > 0)
        r = float(np.median(a[ov][ok] / b[ov][ok]))
        LOG[f'rule T4 {name}: windows joined on {int(ok.sum())} overlapping weeks, later window x {r:.4f}'] = r
        joined = pd.concat([a[a.index < b.index.min()], b * r])
        out[name] = joined.reindex(weeks).to_numpy(float)
        LOG[f'rule T5 {name}: weeks with no Trends row'] = int(np.isnan(out[name]).sum())
    return out


def main():
    c = clean_ccc()
    k = clean_mpv()
    weeks = pd.date_range(eda.START, eda.END, freq='W-MON')
    c = c[c['date'].notna()].copy()
    c['week'] = eda.monday(c['date'])
    k['week'] = eda.monday(k['date'])
    W = pd.DataFrame({'week': weeks})
    W['input'] = np.log1p(k.groupby('week').size().reindex(weeks, fill_value=0).to_numpy(float))
    W['output'] = np.log1p(c[c['is_move']].groupby('week').size().reindex(weeks, fill_value=0).to_numpy(float))
    W['counter'] = np.log1p(c[c['is_counter']].groupby('week').size().reindex(weeks, fill_value=0).to_numpy(float))
    tr = read_trends(weeks)
    W['outer'] = np.log1p(tr['outer_search'])
    W['counter_search'] = np.log1p(tr['counter_search'])
    W['ccc_phase'] = np.where(W['week'] < pd.Timestamp('2021-01-01'), 1, np.where(W['week'] < pd.Timestamp('2025-01-01'), 2, 3))
    for ch in ('input', 'output', 'counter', 'outer', 'counter_search'):
        W[f'{ch}_next'] = W[ch].shift(-1)
    n0 = len(W)
    W = W.dropna(subset=['input_next']).reset_index(drop=True)
    LOG['rule W1 last week dropped (its next week is outside the window)'] = [n0, len(W)]
    # quality checks
    assert W['week'].is_unique and W['week'].is_monotonic_increasing
    assert (W[['input', 'output', 'counter', 'outer', 'counter_search']] >= 0).all().all()
    assert W[['outer', 'counter_search']].notna().all().all()
    W.to_csv(HERE / 'weekly.csv', index=False)

    n = len(W)
    n_tr = int((W['week'] < pd.Timestamp('2020-01-01')).sum())
    n_va = int(((W['week'] >= pd.Timestamp('2020-01-01')) & (W['week'] < pd.Timestamp('2022-01-01'))).sum())
    n_te = n - n_tr - n_va
    train, val, test = guard.split(W, target='output_next', time_col='week', test_size=n_te / n, val_size=n_va / n, state_dir=HERE)
    for name, part in (('train', train), ('val', val), ('holdout', test)):
        part.to_pickle(HERE / f'split_{name}.pkl')
        LOG[f'split {name}'] = [len(part), str(part['week'].min().date()), str(part['week'].max().date())]
    (HERE / 'prep_log.json').write_text(json.dumps(LOG, indent=2))
    print(json.dumps(LOG, indent=2))

    plt = guard._plt()
    f, ax = plt.subplots(figsize=(11, 4))
    for part, col in ((train, '#4c78a8'), (val, '#f58518'), (test, '#999999')):
        ax.plot(part['week'], part['output'], color=col, lw=1)
    for ch, col in (('input', '#3a9d5d'), ('counter', '#8a5cd6')):
        ax.plot(W['week'], W[ch], color=col, lw=0.6, alpha=0.6)
    ax.axvline(pd.Timestamp('2021-01-01'), color='k', ls=':', lw=0.8)
    ax.axvline(pd.Timestamp('2025-01-01'), color='k', ls=':', lw=0.8)
    ax.set_ylabel('log(1 + weekly count)')
    pre = float(np.expm1(train['output'].median()))
    post = float(np.expm1(W.loc[(W['week'] >= '2020-07-01') & (W['week'] < '2021-01-01'), 'output'].median()))
    guard.fig(4, 'channels_after_cleaning', f,
              f"The three channels after cleaning, on a log scale; protest events coloured by split (blue train {len(train)} weeks, orange validation {len(val)}, grey holdout {len(test)}). "
              f"Dotted lines mark where the protest data changes phase (2021, 2025). Median protest events per week: {pre:.0f} in training, "
              f"{post:.0f} in the second half of 2020, so the 2020 jump and its raised level lie wholly outside training.", state_dir=HERE)


if __name__ == '__main__':
    main()
