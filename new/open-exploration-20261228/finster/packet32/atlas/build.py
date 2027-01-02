"""Build geometry and both exact ledger projections. Enumerate the 16-packet model by independent components."""
from fractions import Fraction as F
import sympy as s
from pathlib import Path
from itertools import product,combinations
import csv,json
assert __debug__
V=[i for i in range(32) if i.bit_count()%2==0]
E=[(i,j) for i,j in combinations(range(16),2) if (V[i]^V[j]).bit_count()==2]
P=s.Matrix([[s.Rational({0:104,3:73,29:73}.get(i^j,0),250) for j in V] for i in V])
G=P.T*P
K=10*G-s.Rational(5,8)*s.ones(16)
assert K.rank()==15
assert all(K[i,j]==0 or G[i,j]>=0 for i in range(16) for j in range(16))
assert all(G[i,j]==0 for i,j in combinations(range(16),2) if V[i]^V[j] not in (3,29,30))
for i in range(16):
    for j in range(5):
        h=sum(P[i,k] for k in range(16) if V[k]>>j&1)
        assert s.Rational(73,250)<=h<=s.Rational(177,250)
H=[0,3,29,30]
reps=sorted({min(v^h for h in H) for v in V})
assert len(reps)==4
# Solve each *allowed* nonempty sublist in a coset by testing stationary faces.
choices={}
for n in range(1,5):
    for b in combinations(H,n):
        idx=[V.index(x) for x in b]
        M=G.extract(idx,idx)
        y=M.inv()*s.ones(n,1)
        if min(y)>0:
            choices[b]=(sum(y),dict(zip(b,y)))
choices[()]=(s.Rational(0),{})
assert len(choices)==16
best=[(s.Rational(0),()) for _ in range(17)]
for parts in product(choices,repeat=4):
    n=sum(map(len,parts))
    score=sum(choices[part][0] for part in parts)
    if score>best[n][0]:best[n]=(score,parts)
table=[]
for n,(score,parts) in enumerate(best[1:],1):
    p=s.zeros(16,1)
    for tag,b in zip(reps,parts):
        for i,x in choices[b][1].items():p[V.index(i^tag)]=x/score
    L=s.Rational(63,200)+10/score
    assert sum(p)==1 and min(p)>=0 and p.dot(G*p)*score==1 and len([x for x in p if x])==n
    assert (L>s.Rational(47,50))==(n<16)
    table.append([str(L),float(L),list(map(float,p)),list(map(float,P*p))])
ledger=[]
for a,b,c,d,k,N in list(csv.reader(Path('../charges/ledger.csv').read_text().splitlines()))[1:]:
    ledger.append([*[float(F(x)) for x in (a,b,c,d)],k,int(N)])
ledger.sort(key=lambda row:row[5] if row[4] not in ('outside','corner') else 10**17)
blocks=[]
for path,w,v in list(csv.reader(Path('../analytic/cells.csv').read_text().splitlines()))[1:]:
    lo=[0.,0.,0.]
    hi=[1.,1.,1.]
    for i,b in enumerate(path):
        j=i%3
        (lo if b=='1' else hi)[j]=(lo[j]+hi[j])/2
    blocks.append([*lo,*hi,int(w),int(v)])
blocks.sort(key=lambda r:r[-1])
assert len(blocks)==516 and len(ledger)==2891
data=dict(V=V,E=E,tri=P.tolist(),K=K.tolist(),prices=table,ledger=ledger,blocks=blocks)
Path('data.json').write_text(json.dumps(data,separators=(',',':'),default=float)+'\n')
html=Path('template.html').read_text()
for a,b in [('/*DATA*/','data.json'),('TABSHERE','tabs.js'),('BODYHERE','body.js')]:
    html=html.replace(a,Path(b).read_text())
Path('Population.html').write_text(html)
