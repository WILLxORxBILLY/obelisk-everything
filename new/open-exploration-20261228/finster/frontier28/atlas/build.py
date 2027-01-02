from pathlib import Path
from fractions import Fraction as F
import csv,json
assert __debug__
cells={}
with open('../charts/ledger.csv') as src:
 for k,l,h,m,path,method in list(csv.reader(src))[1:]:
    cells.setdefault((int(k),int(l),int(h),int(m)),[]).append((path,method))
assert sum(map(len,cells.values()))==30699 and len(cells)==27
assert all(sum(F(1,4**len(p)) for p,_ in q)==1 for q in cells.values())
with open('../spin/mesh.csv') as src:
 mesh=[[float(F(x)) for x in row[:5]] for row in list(csv.reader(src))[1:]]
assert len(mesh)==5233 and min(q[4] for q in mesh)==8634e-13
d={'cells':list(cells.items()),'mesh':mesh}
d['patterns']=[[int(a),int(b),int(c),float(F(e))] for a,b,c,e in list(csv.reader(open('../lorentz/patterns.csv')))[1:]]
page=Path('template.html').read_text().replace('/*DATA*/',json.dumps(d,separators=(',',':'),allow_nan=False)).replace('TABSHERE',Path('tabs.js').read_text()).replace('BODYHERE',Path('body.js').read_text())
Path('Frontier.html').write_text(page)
