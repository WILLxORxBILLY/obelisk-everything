"""Generate display data from the exact cell ledger and equilibrium certificate."""
import csv, json
from pathlib import Path
from fractions import Fraction as F

assert __debug__
d=json.loads(Path('../profiles/stencil.json').read_text())
V=d['vertices']
blocks=[[v for v in V if v>>j&1==b and v!=k]
        for j in range(5) for b in (0,1) for k in V if k>>j&1==b]
seeds=[]
for b,w in d['blocks']:
    if w not in [s for a,s in seeds]:
        seeds.append((b,w))
seeds=[b for b,w in seeds]+[[0,10,12,18,20,24,30]]
assert len(seeds)==11 and len(set(tuple(v in b for b in seeds) for v in V))==16
E=[]
for i,j,a,b,v in d['edges']:
    assert (i^j).bit_count()==2 and sum(i in c and j in c for c in blocks)==18
    E.append([V.index(i),V.index(j),float(F(a)),float(F(b)),float(F(v))])
assert len(E)==80 and len(blocks)==80
data=dict(V=V,E=E,B=blocks,seed=seeds,cuts=[1,1.11542622,1.35915577,16/11,1.91231943,2.5],
          bulk=[],corner=[],stencil=d['threshold'])
for row in list(csv.reader(Path('../adverse/cells.csv').read_text().splitlines()))[1:]:
    chart,*p,key,floor=row
    assert int(floor)>0
    data[chart].append([*[float(F(x)) for x in p],key,int(floor)])
for k in ('bulk','corner'):
    data[k].sort(key=lambda r:r[-1])
Path('data.json').write_text(json.dumps(data,separators=(',',':'))+'\n')
s=Path('template.html').read_text()
for a,b in [('/*DATA*/','data.json'),('TABSHERE','tabs.js'),('BODYHERE','body.js')]:
    s=s.replace(a,Path(b).read_text())
Path('Population.html').write_text(s)
