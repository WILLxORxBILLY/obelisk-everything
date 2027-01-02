"""Independent plane incidence with truth tables on the whole four-space."""
from itertools import combinations,product
from fractions import Fraction as F
from collections import Counter
from pathlib import Path
import json,numpy as np
from bridge import write
table=json.loads(Path('data/extension.json').read_text())
def bits(n):
 return np.array([(i>>np.arange(n))&1 for i in range(1<<n)],dtype=np.int16)
X=bits(4)
def rows(a):
 x,y,z,w=a.T
 return np.stack([x,y,z,x*y,x*z,y*z,x*w,y*w,z*w,w],axis=1)
R=rows(X)
planes=[(i,j,i^j) for i,j in combinations(range(1,16),2) if j<i^j]
assert len(planes)==35
A,B,C=R[np.array(planes)].transpose(1,0,2)
alt=((A+B+C)%2)[:,3:9]
bad=(bits(6)@alt.T%2==0).astype(np.int16)
q=bits(10)@R.T%2
sing=np.all(q[:,planes]==0,axis=2).astype(np.int16)
ok=sing@bad.T==0
U={ (w['k'],w['g']):w for w in table['tables']}
hist=Counter()
for k,g in product(range(64),range(8)):
 adm=not np.any(sing[k,:]*bad[g,:]*np.array([j<8 and l<8 for _,j,l in planes]))
 assert adm==((k,g) in U)
 if not adm:continue
 w=U[k,g]
 el=[i for i in range(128)if ok[k+64*(i%8)+512*(i//64),g+8*((i//8)%8)]]
 assert el==w['allowed'] and w['rows']==sorted(set(i%64 for i in el))
 hits=(bits(6)@bits(6)[w['rows']].T)%2
 d=1 if np.any(np.all(hits,axis=1))else 2
 assert d==len(w['pins'])and np.all(np.any(hits[w['pins']],axis=0))
 hist[d]+=1
assert hist=={1:70,2:280}
print('Complete extensions',int(ok.sum()),'of 65536. Base forms by minimum pins',hist)
# Robust lower bound. δ = sqrt(2η) ≤ 9/2000 when η = 1/100000.
eta=F(1,100000);delta=F(9,2000)
assert delta**2>=2*eta
e=2*(delta+eta)
def margin(Q,w,p):
 return F(256,(1<<p)*Q)-F((1<<w)*Q,256)-(65536-(1<<w))*e**2
# For three labels and Q=32 the gap before perturbation is one.
assert margin(32,4,0)>0
print('Robust four-label purity margin',margin(32,4,0))
# Check 3-label threshold at sharper error.
eta=F(1,1000000);delta=F(3,2000)
e=2*(delta+eta)
assert delta**2>=2*eta and margin(32,3,2)>0
print('Robust three-label purity margin',margin(32,3,2))
data=[]
for s in range(19,65):
 entry={'Q':s,'rankLimit':(s*4*8)//256,'rows':[]}
 for a in (0,1):
  b=3-2*a;old=256//(1<<(a+b))
  n=(old+s-1)//s
  need=n*(1<<(a+b))
  entry['rows'].append(dict(a=a,b=b,old=old,minN=n,need=need))
  assert (need<=entry['rankLimit'])==(s==64)
 data.append(entry)
print('Integer sector sweep',len(data),'dimensions, two sector types, first pass 64')
write('rank',data)
