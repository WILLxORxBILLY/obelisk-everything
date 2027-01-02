"""Inline the full BLM record into blm-dynamics.html. Agent-written 2026-11-09 (Billy: "i feel like it's still missing a lot
of datapoints"). Reads the three blind chronologies (dynamics-test/chronology) and the observed weekly series
(event-study/ml_pipeline/weekly_raw.csv) and writes them between the BLM-DATA markers in the page. Nothing is fitted.
Run from notes/social-physics-20261109: /Users/wrm/Developer/boyd-jeff/.venv/bin/python -I -B build_blm_page_data.py
"""
import json
import re
from pathlib import Path

import numpy as np
import pandas as pd

CM = Path('/Users/wrm/Developer/billy/notes/cone-model')   # the model folder (frozen; read only from here)
CH = CM / 'dynamics-test' / 'chronology'
PAGE = Path(__file__).resolve().parent / 'blm-dynamics-playground.html'
T0 = pd.Timestamp('2013-07-01')
NW = 652

# which cell a row drives, by type (the event study's rule: triggers drive the outside; scandals and the countermovement
# drive the countermovement); everything else is shown as a record, not a drive
DRIVE = {'trigger_killing': 'E', 'trigger_video_release': 'E', 'verdict_or_charging_decision': 'E',
         'countermovement': 'C', 'org_finance': 'C', 'org_legal': 'C'}
KIND = {'trigger_killing': 'trigger', 'trigger_video_release': 'trigger', 'verdict_or_charging_decision': 'verdict',
        'protest_wave': 'protest', 'policy_federal': 'policy', 'policy_state_local': 'policy',
        'corporate_or_cultural_adoption': 'adoption', 'public_opinion_measure': 'opinion', 'countermovement': 'counter',
        'org_finance': 'org', 'org_legal': 'org', 'org_founding_or_structure': 'org', 'org_leadership': 'org',
        'allegation': 'org', 'other': 'other'}


def nchron(s):
    return sum(1 for p in re.split(r';\s*', str(s)) if re.search(r'(=|:)\s*yes\b', p, re.I) and 'extra' not in p.lower())


def rows():
    out = []
    for f in ('triggers.csv', 'organisation.csv', 'outcomes.csv'):
        A = pd.read_csv(CH / f)
        for r in A.itertuples():
            d = pd.to_datetime(str(r.date)[:10], errors='coerce')
            if pd.isna(d):
                d = pd.to_datetime(str(r.date)[:7] + '-15', errors='coerce')
            if pd.isna(d):
                continue
            w = (d - T0).days / 7.0
            if w < -2 or w > NW:
                continue
            n = nchron(r.in_independent_chronologies)
            drive = DRIVE.get(r.type)
            if r.type in ('trigger_killing', 'trigger_video_release', 'verdict_or_charging_decision') and n < 1:
                drive = None        # the tested rule: a trigger must appear in at least one independent chronology
            if r.status not in ('established',):
                drive = None        # only established rows drive the law; reported/disputed rows are shown, not used
            out.append({'w': round(w, 2), 'd': d.strftime('%Y-%m-%d'), 'k': KIND.get(r.type, 'other'), 's': r.status,
                        'c': drive, 't': str(r.event)[:220], 'src': f.split('.')[0]})
    out.sort(key=lambda x: x['w'])
    return out


def observed():
    W = pd.read_csv(CM / 'event-study' / 'ml_pipeline' / 'weekly_raw.csv', parse_dates=['week'])
    W['w'] = ((W['week'] - T0).dt.days / 7).round().astype(int)
    W = W[(W['w'] >= 0) & (W['w'] < NW)]
    res = {}
    # declared display scale: each series (already log1p) divided by its own maximum over the page's window
    for col, name in (('outer', 'attention'), ('output', 'protest'), ('counter', 'counter'), ('input', 'input')):
        s = W.set_index('w')[col].reindex(range(NW))
        mx = float(s.max())
        res[name] = [None if pd.isna(v) else round(float(v) / mx, 3) for v in s]
    # NGO activity (persistence/ngo_activity.py): distinct named organisations at BLM events in the trailing 8 weeks,
    # log1p, divided by its maximum. Coding breaks at 2021-01-01 and 2025-01-01 (CCC phases).
    N = pd.read_csv(Path(__file__).resolve().parent / 'persistence' / 'ngo_weekly.csv', parse_dates=['week'])
    N['w'] = ((N['week'] - T0).dt.days / 7).round().astype(int)
    s = np.log1p(N.set_index('w')['active_orgs_8w']).reindex(range(NW))
    res['ngo'] = [None if pd.isna(v) else round(float(v) / float(s.max()), 3) for v in s]
    return res


def main():
    data = {'events': rows(), 'observed': observed()}
    blob = 'const BLMDATA = ' + json.dumps(data, separators=(',', ':')) + ';'
    html = PAGE.read_text()
    start, end = '/*BLM-DATA*/', '/*END-BLM-DATA*/'
    i, j = html.index(start) + len(start), html.index(end)
    PAGE.write_text(html[:i] + '\n' + blob + '\n' + html[j:])
    ev = data['events']
    print(len(ev), 'rows;', sum(1 for e in ev if e['c']), 'drive the law;',
          {k: sum(1 for e in ev if e['k'] == k) for k in sorted({e['k'] for e in ev})})


if __name__ == '__main__':
    main()
