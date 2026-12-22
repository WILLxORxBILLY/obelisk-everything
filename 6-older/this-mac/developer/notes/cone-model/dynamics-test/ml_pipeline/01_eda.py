"""Steps 1-2 of the dynamics run: inspect the raw sources, build the raw weekly counts, profile, draw EDA figures.
Agent-written 2026-11-08. Read-only on raw/. No cleaning, no fitting.
Run from this folder: /Users/wrm/Developer/boyd-jeff/.venv/bin/python -I 01_eda.py
"""
import json
import re
import sys
import zipfile
import xml.etree.ElementTree as ET
from pathlib import Path

import numpy as np
import pandas as pd

sys.path.insert(0, str(Path(__file__).resolve().parent))
import guard  # noqa: E402

HERE = Path(__file__).resolve().parent
RAW = HERE / 'raw'
START, END = pd.Timestamp('2017-01-02'), pd.Timestamp('2025-12-29')   # Mondays; contract window

# ---------------------------------------------------------------- movement / countermovement rules (declared before looking at weekly counts)
MOVE = re.compile(r"black lives|blm\b|police (brutality|violence|killing|accountability|reform|misconduct)|racial justice|"
                  r"racism|racial equality|defund|justice for|george floyd|breonna|abolish (the )?police", re.I)
COUNTER = re.compile(r"police|blue lives|back the blue|law enforcement|first responders", re.I)


def read_ccc():
    frames = []
    for f, sep in (('ccc/df_10808404.tab', '\t'), ('ccc/df_10822959.tab', '\t'), ('ccc/ccc-phase3-public.csv', ',')):
        df = pd.read_csv(RAW / f, sep=sep, low_memory=False)
        claims = df['claims'] if 'claims' in df.columns else df['claims_summary']
        out = pd.DataFrame({
            'date': pd.to_datetime(df['date'], errors='coerce'),
            'valence': pd.to_numeric(df['valence'], errors='coerce'),
            'claims': claims.astype(str),
            'size_mean': pd.to_numeric(df['size_mean'], errors='coerce'),
            'source_file': f,
        })
        frames.append(out)
    return pd.concat(frames, ignore_index=True)


def read_xlsx_first_sheet(path):
    """Minimal standard-library xlsx reader: first worksheet, shared strings, values as text."""
    ns = {'m': 'http://schemas.openxmlformats.org/spreadsheetml/2006/main'}
    z = zipfile.ZipFile(path)
    shared = []
    if 'xl/sharedStrings.xml' in z.namelist():
        for si in ET.fromstring(z.read('xl/sharedStrings.xml')).findall('m:si', ns):
            shared.append(''.join(t.text or '' for t in si.iter('{%s}t' % ns['m'])))
    sheet = ET.fromstring(z.read('xl/worksheets/sheet1.xml'))
    rows = []
    for row in sheet.iter('{%s}row' % ns['m']):
        vals = {}
        for c in row.findall('m:c', ns):
            ref = re.match(r'([A-Z]+)', c.get('r')).group(1)
            col = 0
            for ch in ref:
                col = col * 26 + ord(ch) - 64
            v = c.find('m:v', ns)
            if v is None:
                isel = c.find('m:is', ns)
                vals[col] = ''.join(t.text or '' for t in isel.iter('{%s}t' % ns['m'])) if isel is not None else None
            elif c.get('t') == 's':
                vals[col] = shared[int(v.text)]
            else:
                vals[col] = v.text
        rows.append(vals)
    width = max(max(r) for r in rows if r)
    table = [[r.get(i) for i in range(1, width + 1)] for r in rows]
    return pd.DataFrame(table[1:], columns=[str(h) for h in table[0]])


def read_mpv():
    df = read_xlsx_first_sheet(RAW / 'mpv' / 'MPVDatasetDownload.xlsx')
    dcol = [c for c in df.columns if 'date' in c.lower()][0]
    raw = df[dcol]
    num = pd.to_numeric(raw, errors='coerce')
    date = pd.to_datetime('1899-12-30') + pd.to_timedelta(num, unit='D')
    date = date.where(num.notna(), pd.to_datetime(raw, format='%m/%d/%Y', errors='coerce'))
    return df, dcol, date


def monday(d):
    return (d - pd.to_timedelta(d.dt.weekday, unit='D')).dt.normalize()


def main():
    ccc = read_ccc()
    mpv, mpv_dcol, mpv_date = read_mpv()
    insp = {
        'ccc_rows': int(len(ccc)), 'ccc_cols_used': list(ccc.columns),
        'ccc_date_range': [str(ccc['date'].min().date()), str(ccc['date'].max().date())],
        'ccc_unparsed_dates': int(ccc['date'].isna().sum()),
        'ccc_valence_counts': {str(k): int(v) for k, v in ccc['valence'].value_counts(dropna=False).items()},
        'ccc_size_missing_frac': float(ccc['size_mean'].isna().mean()),
        'ccc_exact_duplicate_rows': int(ccc.duplicated().sum()),
        'mpv_rows': int(len(mpv)), 'mpv_columns': list(mpv.columns)[:40], 'mpv_date_column': mpv_dcol,
        'mpv_unparsed_dates': int(mpv_date.isna().sum()),
        'mpv_date_range': [str(mpv_date.min().date()), str(mpv_date.max().date())],
    }
    ccc['is_move'] = ccc['claims'].str.contains(MOVE) & (ccc['valence'] != 2)
    ccc['is_counter'] = ccc['claims'].str.contains(COUNTER) & (ccc['valence'] == 2)
    insp['ccc_movement_events'] = int(ccc['is_move'].sum())
    insp['ccc_counter_events'] = int(ccc['is_counter'].sum())
    insp['ccc_movement_size_missing_frac'] = float(ccc.loc[ccc['is_move'], 'size_mean'].isna().mean())

    weeks = pd.date_range(START, END, freq='W-MON')
    ccc = ccc[ccc['date'].notna()].copy()
    ccc['week'] = monday(ccc['date'])
    mv = ccc[ccc['is_move']]
    cm = ccc[ccc['is_counter']]
    k = pd.DataFrame({'date': mpv_date}).dropna()
    k['week'] = monday(k['date'])
    W = pd.DataFrame(index=weeks)
    W['input_killings'] = k.groupby('week').size().reindex(weeks, fill_value=0)
    W['output_events'] = mv.groupby('week').size().reindex(weeks, fill_value=0)
    W['output_size_known'] = mv.groupby('week')['size_mean'].sum(min_count=1).reindex(weeks)
    W['output_events_size_missing'] = mv[mv['size_mean'].isna()].groupby('week').size().reindex(weeks, fill_value=0)
    W['counter_events'] = cm.groupby('week').size().reindex(weeks, fill_value=0)
    W['counter_size_known'] = cm.groupby('week')['size_mean'].sum(min_count=1).reindex(weeks)
    W = W.reset_index().rename(columns={'index': 'week'})
    W['output_events_next'] = W['output_events'].shift(-1)        # probe target for the profile only
    W.to_csv(HERE / 'weekly_raw.csv', index=False)
    insp['weekly_rows'] = int(len(W))
    (HERE / 'inspection.json').write_text(json.dumps(insp, indent=2))
    print(json.dumps(insp, indent=2))

    prof = guard.profile(W, target='output_events_next', time_col='week', state_dir=HERE)
    print('traits', prof.get('traits'), 'leakage', prof.get('leakage_suspects'))
    paths = guard.eda_figures(W, target='output_events_next', time_col='week', state_dir=HERE)
    print([p.name for p in paths])

    plt = guard._plt()
    f, axes = plt.subplots(3, 1, figsize=(11, 7), sharex=True)
    for ax, col, lab, c in zip(axes, ['input_killings', 'output_events', 'counter_events'],
                               ['input: police killings per week (MPV)', 'output: racial-justice / police protest events per week (CCC)',
                                'countermovement: pro-police events per week (CCC, right valence)'], ['#3a9d5d', '#d39b1c', '#8a5cd6']):
        ax.plot(W['week'], W[col], color=c, lw=1)
        ax.set_ylabel(col)
        ax.set_title(lab, fontsize=9)
    axes[1].set_yscale('symlog')
    axes[2].set_yscale('symlog')
    peak = W.loc[W['output_events'].idxmax()]
    guard.fig(2, 'channels_over_time', f,
              f"The three observed channels week by week. Protest events peak in the week of {peak['week'].date()} "
              f"({int(peak['output_events'])} events); killings run at a steady {W['input_killings'].median():.0f} a week (median) with no comparable spike, "
              f"so input is a trigger stream, not a wave; pro-police events total {int(W['counter_events'].sum())}.", state_dir=HERE)

    TR = W[W['week'] < pd.Timestamp('2020-01-01')]          # training weeks only: the lead-lag is the hypothesis under test

    def lagcorr(a, b, lags):
        x, y = np.log1p(TR[a].to_numpy(float)), np.log1p(TR[b].to_numpy(float))
        out = []
        for L in lags:
            if L >= 0:
                xx, yy = x[:len(x) - L], y[L:]
            else:
                xx, yy = x[-L:], y[:len(y) + L]
            out.append(np.corrcoef(xx, yy)[0, 1])
        return out
    lags = list(range(-8, 9))
    f, ax = plt.subplots(figsize=(8, 4))
    c1 = lagcorr('input_killings', 'output_events', lags)
    c2 = lagcorr('output_events', 'counter_events', lags)
    ax.plot(lags, c1, marker='o', label='killings at t, protest events at t+lag')
    ax.plot(lags, c2, marker='o', label='protest events at t, pro-police events at t+lag')
    ax.axvline(0, color='grey', lw=0.8)
    ax.set_xlabel('lag (weeks)')
    ax.set_ylabel('correlation of log(1+count)')
    ax.legend(fontsize=8)
    b1, b2 = lags[int(np.argmax(c1))], lags[int(np.argmax(c2))]
    guard.fig(2, 'lagged_correlations', f,
              f"Descriptive lead-lag on the training weeks only (2017-2019, {len(TR)} weeks; validation and holdout weeks are not looked at): "
              f"killings-to-protests correlation peaks at lag {b1} weeks, protests-to-pro-police at lag {b2} weeks. "
              f"The law predicts both peaks at positive lags; the formal test runs on held-out weeks only.", state_dir=HERE)

    f, ax = plt.subplots(figsize=(8, 4))
    d = np.diff(np.log1p(W['output_events'].to_numpy(float)))
    ax.hist(d, bins=60, color='#d39b1c')
    kurt = float(pd.Series(d).kurt() + 3)
    ax.set_xlabel('weekly change in log(1+protest events)')
    ax.set_ylabel('weeks')
    guard.fig(2, 'weekly_change_tails', f,
              f"Weekly changes in protest activity: kurtosis {kurt:.1f} (3 for a normal curve). Most weeks barely move and a few jump, "
              f"which is why stays-put is hard to beat at one-week horizons.", state_dir=HERE)


if __name__ == '__main__':
    main()
