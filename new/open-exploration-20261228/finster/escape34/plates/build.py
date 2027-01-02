from pathlib import Path
import json,csv
from fractions import Fraction as Q
from decimal import Decimal as D,getcontext
from itertools import product
getcontext().prec=55
assert __debug__
def pair(x,y,m):
    det=(3*x*x-1)*(3*y*y-1)
    return D('.14')*det+max(0,(1+3*x*y*m)**2-det)
signs=[s for s in product([1,-1],repeat=5) if s.count(-1)%2==0]
def dot(a,b):return D(sum(x*y for x,y in zip(a,b)))/5
demo=[]
for i in range(301):
    r=1+D(i)/10000
    z=((D(7200)*r*r-2400).sqrt()-10)/50
    assert abs(25*z*z+10*z+25-72*r*r)<D('1e-49')
    p=[r if sum(s)==1 else D(1) for s in signs]
    iid=sum(pair(x,y,dot(a,b)) for x,a in zip(p,signs) for y,b in zip(p,signs))/256
    cross=sum(pair(x,r/z,dot(a,signs[0])) for x,a in zip(p,signs))/16
    assert iid>D('.94') and (cross>D('.94'))==(i<=210)
    if i==220:assert iid==D(11028272228383)/8000000000000
    demo.append(list(map(float,(r,cross,iid,r*D(3).sqrt()/z))))
with open('../tail/coverage.csv') as f:
    cells=[[float(Q(r[1])),float(Q(r[2])),int(r[3]),float(Q(r[-1]))] for r in list(csv.reader(f))[1:]]
assert sum(c[2] for c in cells)==922
data=json.dumps(dict(cells=cells,demo=demo,signs=signs),separators=(',',':'))
Path('data.json').write_text(data+'\n')
doc=Path('template.html').read_text()
for tag,s in [('/*DATA*/',data),('TABSHERE',Path('tabs.js').read_text()),('BODYHERE',Path('body.js').read_text())]:
    assert doc.count(tag)==1
    doc=doc.replace(tag,s)
Path('Reserve.html').write_text(doc)
print('301 radius settings, 77056 ordered prices, 10 spectral slabs')
