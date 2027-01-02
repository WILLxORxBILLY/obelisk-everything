"""Check nine-bit sections and the complete small error spectrum."""
import sys,json,os
sys.path.insert(0,os.getcwd())
from forms import G,dot,span
from collections import Counter
from pathlib import Path
from itertools import product
sys.path.insert(0,str(Path('../force29').resolve()))
from program import Model,row,array
blocks=[]
for a in range(1,16):
    minority=int(sum(dot(a,x)for x in G)==2)
    r,s=[x for x in G if dot(a,x)==minority]
    d=r^s
    def vals(z):return {int(dot(x,a)==minority)for x,y in product(G,repeat=2)if x^y==z}
    assert all(vals(z)==({0,1}if not z or dot(a,z)else {int(z==d)})for z in range(16))
    shields=[];lines=set();covered=set()
    for h in range(1,16):
        if h==a:continue
        P=[z for z in range(16)if not dot(h,z)]
        D=[z for z in P if not dot(a,z)]
        assert len(D)==4 and sum(z in G[1:]for z in P)%2
        lines.add(tuple(D))
        v=int(d in P)
        q=next(q for q in range(16)if all((v^dot(q,z)) in vals(z)for z in P))
        assert not v or (not dot(q,d)and v==1)
        covered.update(z for z in P if not dot(q,z))
        if not v:assert q==0
        shields.append([h,v,q,D])
    assert len(lines)==7 and len(covered)==16
    blocks.append([a,d,shields])
E=[u+4*s for u in (1,2,3)for s in range(4)]
census=Counter();surv=[];raw=[]
for mask in range(4096):
    col=[x for i,x in enumerate(E)if mask>>i&1]
    w=[sum((-1)**(dot(x,a)^(a>=12))for a in col)for x in range(16)]
    odd=[x for x,v in enumerate(w)if v%8==0]
    if any(v%4 for v in w):tag='fractional'
    elif odd and len({x^odd[0]^y for x in odd for y in odd})!=len(odd):tag='nonaffine'
    else:
        tag='full'if len(odd)==16 else 'half'
        surv.append([mask,len(odd)])
    raw.append([tag,w]);census[tag]+=1
assert surv==[[0,16],[255,8],[3855,8],[4080,8]]
print('hyperplanes',len(blocks)*14,'coherent masks',surv,dict(census))
# One concrete section family. Complete actual h choices are listed,
# including the absent words, which the circuit is not required to fit.
# Here ℓ is bit 0, majority at zero. d=14.
a=1
d=blocks[0][1];assert d==14
def bits(z):return {x&1 for x,y in product(G,repeat=2)if x^y==z}
def legal(z,w):return {i^j for i in bits(z)for j in bits(w)}
X=list(product(range(16),repeat=2))
Y=[sorted(legal(z,w))for z,w in X]
assert sum(0 not in t for t in Y)==12
assert Counter(map(len,Y))=={2:207,1:49}
m=Model('Double',[row(x^y*16^((x&1)^(z&1))*256^z*512^t*8192,17)
                  for x,y,z,t in product(G,repeat=4)])
Z=[m.add(m.raw[j],m.raw[j+4])for j in range(4)]
W=[m.add(m.raw[j+9],m.raw[j+13])for j in range(4)]
u=m.add(m.raw[0],m.raw[9])
# Native witness of the missing fibre, both values and unambiguous fixing.
m.table('miss',[int(z==d and w==2)for z,w in zip(m.labels(Z),m.labels(W))])
m.table('both',[int(z==0 and w==2)for z,w in zip(m.labels(Z),m.labels(W))])
m.table('wrong',[int(z==d and w==2 and h==0)for z,w,h in zip(m.labels(Z),m.labels(W),m.labels([u]))])
m.src+=["prove force(unit,1,other("+u+",x8),0)",'prove force(miss,1,x8,1)','prove force(both,1,x8,"free")',
        'refute force(wrong,1,x8,0)','refute derive('+array(Z+W)+',x8)']
assert all(v in legal(z,w)for z,w,v in zip(m.labels(Z),m.labels(W),m.labels([u])))
data=dict(grid=Y,hyperplanes=blocks,positions=E,spectra=raw,native=m.check())
p=Path('sections.json');s=json.dumps(data,sort_keys=True,separators=(',',':'))+'\n'
if '--write' in sys.argv:p.write_text(s)
assert s==p.read_text()
