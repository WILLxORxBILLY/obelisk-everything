"""Derive the local data of three offline plates from pinned proof outputs."""
from fractions import Fraction as F
from pathlib import Path
from hashlib import sha256
from itertools import product
from math import prod, sqrt
import csv,json
assert __debug__
def read(name,key):
    p=Path(name)
    assert sha256(p.read_bytes()).hexdigest()==key
    return p.read_text()
tree=json.loads(read('../hinge/turn.json','8d7d7194281aacd696fd36fe8713687787efd32e00b0a67c894d13edfb625dce'))
rows=read('../insert/costs.csv','061f8cedd954232df2b2086df5392ec34deecea4315fbcec6b9efd39d6913437')
cells=[]
def walk(t,lo,hi):
    k,l,h=t
    if k<3:
        a=lo.copy();b=hi.copy()
        a[k]=b[k]=(lo[k]+hi[k])//2
        walk(l,lo,b);walk(h,a,hi);return
    assert len(l)==18 and all(min(v)>=0 and sum(v)==10**8 for v in h)
    cells.append([lo,hi,l[15]-1000])
walk(tree,[32,0,0],[88,128,288])
cells.sort(key=lambda t:t[2])
assert len(cells)==54 and cells[0][2]==94060528
for d in range(288):
    assert sum((y[0]-x[0])*(y[1]-x[1]) for x,y,t in cells if x[2]<=d<y[2])==56*128
# Compare the bound ratio at consecutive powers of ten.
assert (4*10**20)**28 > 2080**28*10**483
assert (4*10**20)**28 < 2080**28*10**484
samples=[]
for row in csv.DictReader(rows.splitlines()):
    a,b,r,z,w,p,q,c,L=map(float,row.values())
    lat=[1,r,-z];mass=[w,p,q]
    for k,v in enumerate([1,0,.2,0]):
        assert abs(sum(y*x**k for x,y in zip(lat,mass))-v)<1e-13
    def price(m,A,B):
        rho=(A-1)*(B-1)
        return .14*rho+max(0,(1+m*sqrt(A*B))**2-rho)
    assert abs(sum(y*price(x,a,b) for x,y in zip(lat,mass))-c)<1e-13
    X=[(1,[0]*4,w)]
    for x,y in zip(lat[1:],mass[1:]):
        for i in range(4):
            for sign in [1,-1]:
                X.append((x,[int(i==j)*sign*sqrt(1-x*x) for j in range(4)],y/8))
    def inner(u,v):return u[0]*v[0]+sum(x*y for x,y in zip(u[1],v[1]))
    assert abs(sum(u[2]*v[2]*price(inner(u,v),a,a) for u,v in product(X,repeat=2))-L)<1e-13
    samples.append([a,b,r,z,w,p,q,c,L])
assert len(samples)==23
assert samples[14][7]<.94<samples[15][7] and min(r[-1] for r in samples)>.94
data=json.dumps(dict(cells=cells,samples=samples),separators=(',',':'))
Path('data.json').write_text(data+'\n')
raw=Path('template.html').read_text()
for place,txt in [('/*DATA*/',data),('TABSHERE',Path('tabs.js').read_text()),('BODYHERE',Path('body.js').read_text())]:
    assert raw.count(place)==1
    raw=raw.replace(place,txt)
Path('Population.html').write_text(raw)
print('54 leaves and 288 plane slices. Compression crossover bracket (483,484).')
print('All 23 controls and 6647 iid terms checked against the price data.')
