"""Step 0 construction check (PREREGISTRATION section 7.2): for each movement, the 5 largest national weeks and the 10
largest counties (2017-2025), with the nearest qualifying trigger and a claims sample. Agent-written 2026-11-09.
Run from spatial/: /Users/wrm/Developer/boyd-jeff/.venv/bin/python -I -B ml_pipeline/03_step0.py"""
import importlib.util, json, sys
from pathlib import Path
import numpy as np, pandas as pd
HERE = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location('b', HERE / '01_build.py'); b = importlib.util.module_from_spec(spec); spec.loader.exec_module(b)
T = HERE / 'tables'
sh = np.load(T / 'shared.npz'); weeks = pd.to_datetime(sh['weeks']); counties = sh['counties']
trig = json.loads((T / 'triggers.json').read_text())
c = b.load()
out = {}
for m, (pat, excl) in b.PATTERNS.items():
    Y = np.load(T / f'{m}.npz')['Y']
    nat = Y.sum(1); tw = np.argsort(nat)[::-1][:5]
    tc = np.argsort(Y.sum(0))[::-1][:10]
    td = pd.to_datetime(trig[m])
    def near(w):
        if len(td) == 0: return None
        k = np.argmin(np.abs((td - w).days)); return f"{td[k].date()} ({(td[k]-w).days:+d} d)"
    hit = c['claims'].str.contains(pat) if isinstance(pat, b.re.Pattern) else c['claims'].str.contains(pat, case=False, regex=True)
    if excl: hit &= ~c['claims'].str.contains(excl, case=False, regex=True)
    mv = c[hit & ~c['omni'] & c['valence'].isin([0, 1])]
    out[m] = {'top_weeks': [[str(weeks[w].date()), int(nat[w]), near(weeks[w]),
                             mv[mv.week == weeks[w]]['claims'].str.slice(0, 80).value_counts().index[:2].tolist()] for w in tw],
              'top_counties': [[int(counties[i]), int(Y[:, i].sum()), mv[mv.fips == counties[i]]['claims'].str.slice(0, 60).value_counts().index[:1].tolist()] for i in tc]}
(HERE / 'step0.json').write_text(json.dumps(out, indent=1))
for m, r in out.items():
    print('==', m)
    for x in r['top_weeks']: print('  W', x[0], x[1], 'trigger', x[2], '|', ' / '.join(x[3]))
    print('  C', '; '.join(f"{x[0]}:{x[1]} {x[2][0][:40] if x[2] else ''}" for x in r['top_counties']))
