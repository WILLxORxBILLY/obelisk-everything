"""Weekly NGO activity on the BLM side, from Crowd Counting Consortium event records. Agent-written 2026-11-09 for the
playground page (Billy: "persistence could be tracked by google trends and NGO activity i think"). Exploratory; not a test.
Movement events: the dynamics-test claims rule (MOVE, valence 0 or 1). Organiser field: 'actors' (2017-2020),
'organizations' (2021 on). An organisation is a named entry that is not a generic crowd label (GENERIC below).
Outputs persistence/ngo_weekly.csv: week, move_events, org_events (events with at least one named organisation),
distinct_orgs (distinct organisation names that week), active_orgs_8w (distinct names in the trailing 8 weeks).
Run from notes/social-physics-20261109: /Users/wrm/Developer/boyd-jeff/.venv/bin/python -I -B persistence/ngo_activity.py
"""
import re
from pathlib import Path

import pandas as pd

CM = Path('/Users/wrm/Developer/billy/notes/cone-model')   # the model folder (frozen; read only from here)
RAW = CM / 'dynamics-test' / 'ml_pipeline' / 'raw' / 'ccc'
src = (CM / 'dynamics-test' / 'ml_pipeline' / '01_eda.py').read_text()
g = {}
exec(src[src.index('MOVE = '):src.index('COUNTER = ')], {'re': re}, g)
MOVE = g['MOVE']
GENERIC = re.compile(r"^(general |local |area )?(protest[eo]rs?|demonstrators?|residents?|students?|community( members)?|"
                     r"activists?|citizens?|people|families|family( members)?|friends?( and family)?|supporters?|"
                     r"members of the public|locals?|youth|parents|teachers|workers|clergy|faith leaders|marchers|"
                     r"organizers|unknown|none|nan|na|others?|various|multiple groups|unspecified)$", re.I)
FILES = (('df_10808404.tab', '\t', 'actors', r',|;| and '), ('df_10822959.tab', '\t', 'organizations', r';'),
         ('ccc-phase3-public.csv', ',', 'organizations', r';'))


def main():
    rows = []
    for f, sep, col, splitter in FILES:
        d = pd.read_csv(RAW / f, sep=sep, low_memory=False).drop_duplicates()
        cl = (d['claims'] if 'claims' in d.columns else d['claims_summary']).astype(str)
        v = pd.to_numeric(d['valence'], errors='coerce')
        x = d[cl.str.contains(MOVE) & v.isin([0, 1])]
        for dt, org in zip(pd.to_datetime(x['date'], errors='coerce'), x[col].astype(str)):
            if pd.isna(dt):
                continue
            names = [n.strip().strip('.').lower() for n in re.split(str(splitter), str(org))]
            names = [n for n in names if n and not GENERIC.match(n)]
            rows.append((dt, names))
    E = pd.DataFrame(rows, columns=['date', 'names'])
    E['week'] = (E['date'] - pd.to_timedelta(E['date'].dt.weekday, unit='D')).dt.normalize()
    weeks = pd.date_range(E['week'].min(), E['week'].max(), freq='W-MON')
    out = []
    by = {w: grp for w, grp in E.groupby('week')}
    for i, w in enumerate(weeks):
        grp = by.get(w)
        names = set() if grp is None else {n for ns in grp['names'] for n in ns}
        win = set()
        for w2 in weeks[max(0, i - 7):i + 1]:
            g2 = by.get(w2)
            if g2 is not None:
                win |= {n for ns in g2['names'] for n in ns}
        out.append({'week': w.date(), 'move_events': 0 if grp is None else len(grp),
                    'org_events': 0 if grp is None else int(sum(1 for ns in grp['names'] if ns)),
                    'distinct_orgs': len(names), 'active_orgs_8w': len(win)})
    O = pd.DataFrame(out)
    O.to_csv(Path(__file__).parent / 'ngo_weekly.csv', index=False)
    O['year'] = pd.to_datetime(O['week']).dt.year
    print(O.groupby('year')[['move_events', 'org_events', 'distinct_orgs', 'active_orgs_8w']].mean().round(1))


if __name__ == '__main__':
    main()
