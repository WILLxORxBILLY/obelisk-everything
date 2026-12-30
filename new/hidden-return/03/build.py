from pathlib import Path
from panels import rows
import json,csv
from fractions import Fraction as F
m={}
for row in csv.DictReader(Path('../02/data/memory.csv').open()):
    if row['menu']=='switch':
        m.setdefault(row['rho'],[]).append(int(row['records']))
s={r['model']+'|'+r['q']+'|'+r['t']:r for r in rows('signals')}
c={r['mode']+'|'+r['t']:r for r in rows('capacity')}
data=dict(tapes={r["q"]+"|"+r["epsilon"]+"|"+r["n"]:r for r in rows("tapes")},memory=m,signals=s,copies=c,paths=json.loads(Path('data/paths.json').read_text()),phase=rows('phase'),
          resonance=rows('resonance'),devices=json.loads(Path('data/permutations.json').read_text()))
Path('atlas/index.html').write_text(Path('atlas.template.html').read_text().replace('SOURCE_DATA',json.dumps(data,separators=(',',':'))))
