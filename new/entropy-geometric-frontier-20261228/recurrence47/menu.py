"""Every two-gate return on the Reentry reference ray and all signed reversals."""
from fractions import Fraction as F
from itertools import product
from pathlib import Path
from collections import Counter
import json,sys
sys.dont_write_bytecode=True
sys.path.insert(0,str(Path(__file__).parent))
from reach import P,Q,V,K,r2,mul
assert __debug__
T=[*V[:3]]+[tuple(F(x,21)for x in Q[-i:]+Q[:-i])for i in range(3)]
B=K(P,T[3])
R=r2(B);b=F(8,21);a=16*b;c=8;d=25*b;w=a/c;L=w*b*b
assert R==w==F(16,21) and sum(B)==F(6,7)
def run(x,i,j,h,f):
 z=K(x,T[i]) if h else K(T[i],x)
 y=K(T[j],z) if f else K(z,T[j])
 return z,y
tag=lambda X:[str(t)for t in X]
rows=[];gains=Counter()
for i,j,h,f in product(range(6),range(6),range(2),range(2)):
 z,y=run(B,i,j,h,f)
 g=F(sum(y),sum(B))
 ok=sum(z)>0 and g>0 and mul(g,B)==y
 assert ok==(j in(0,3) and i!=j and sum(z)>0 and f==h)
 cap=0
 if ok:
  assert g==8*(1-sum(x*y for x,y in zip(T[i],T[j])))
  assert r2(z)>=sum(z)**2
  t=r2(z)/R
  cap=min(1,F(1,t),F(1,g*g))
  assert cap==min(1,1/g**2)
  assert t>=min(g*g,1)
  gains[g]+=1
 rows.append([i,j,h,f,tag(z),tag(y),int(ok),str(cap),str(g)if ok else None])
assert set(gains)=={b,a,c,d}
print('144 ordered tests. Ray-preserving gains and multiplicities',sorted((str(i),v)for i,v in gains.items()))
assert L==F(1024,9261) and L*d>1 and a*a*b*L>1 and b<w and b**2*a<1<b**2*c
assert w==a/c and b**2*w<1/c<b**2
for i in [0,1,2,3,4,5]:
 assert r2(T[i])==1==sum(T[i])
for row in rows:
 if row[6]:
  print('pair and two orders',*row[:4],'gain',row[-1],'intermediate squared factor',r2(tuple(map(F,row[4])))/R)
Path('menu.json').write_text(json.dumps(dict(seeds=[tag(t) for t in T],B=tag(B),rows=rows),separators=(',',':'))+'\n')
