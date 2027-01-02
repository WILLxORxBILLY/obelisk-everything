"""Use exact signed operands from the first nominal P renewal. Distinct gates remain occurrences."""
from fractions import Fraction as F
from collections import defaultdict
from pathlib import Path
from itertools import product
import json
assert __debug__
boot=json.load(open('../present50/boot.json'))
cert=json.load(open('../present50/walk.json'))[0]['cert']
def K(x,y):
 a,b=([sum(z)-v for v in z]for z in(x,y))
 return tuple(2*(a[i]*b[j]-a[j]*b[i]) for i,j in ((1,2),(2,0),(0,1)))
def check(x):
 r2=sum(v*v for v in x)-sum(x[i-1]*v for i,v in enumerate(x))
 assert 0<sum(x) and sum(x)**2<=r2<=1 and 64*r2>1
 return r2
def vec(x):return ','.join(map(str,x))
V={};G=[];groups=defaultdict(list)
for a in 'ABCabc':
 V[a]=tuple(F(boot['top'])*(a.upper()==b)/(1+a.islower()) for b in 'ABC')
 check(V[a])
for i,(box,m,h,l) in enumerate(cert):
 assert (box,m)==(22,3)
 for j,s in enumerate([h,l]):
  q=[]
  for c in s:
   if c!='*':
    d=chr(ord(c)+(i if ord(c.upper())+i<=67 else i-3))
    q.append((d,d));continue
   b,a=q.pop(),q.pop()
   x,y=a[0],b[0];p=K(V[x],V[y])
   if sum(p)<0:x,y=y,x;p=K(V[x],V[y])
   g=len(G);V[g]=p
   G.append(dict(id=g,deps=[t for t in(x,y)if type(t)==int],args=[x,y],
         code=a[1]+b[1]+'*',value=vec(p),r2=str(check(p)),tree=2*i+j))
   groups[vec(p)].append(g)
   q.append((g,G[-1]['code']))
  assert len(q)==1 and all((v>0)==(k==i) and v>=0 for k,v in enumerate(p))
  if not j:high=p
  else:assert tuple(2*v for v in p)==high
pairs=[g for g in groups.values()if len(g)>1]
assert len(G)==36 and len(groups)==30 and len(pairs)==6
par={d:w['id']for w in G for d in w['deps']}
assert len(par)==30
for a,b in pairs:
 assert not G[a]['deps'] and not G[b]['deps']
 print(a,b,G[a]['args'],G[b]['args'],'parents',par[a],par[b])
assert sum(G[a]['code']!=G[b]['code'] for a,b in pairs)==3
order=sorted(range(36),key=lambda g:bool(G[g]['deps']))
rows=[]
for bits in product([0,1],repeat=6):
 route=dict(zip(V,V))
 for (a,b),z in zip(pairs,bits):
  if z:route[a],route[b]=b,a
 delivered=[];consumed=[]
 for i in order:
  x,y=[route[t] for t in G[i]['args']]
  consumed.extend(t for t in (x,y)if type(t)==int)
  assert all(order.index(t)<order.index(i)for t in (x,y) if type(t)==int)
  assert K(V[x],V[y])==V[i]
  assert [V[x],V[y]]==[V[t]for t in G[i]['args']]
 assert sorted(consumed)==sorted(par)
 rows.append(dict(bits=bits,parents=[[par[route[a]],par[route[b]]]for a,b in pairs]))
print('Distinct allocations',len(rows),'signed values',len(groups))
Path('wires.json').write_text(json.dumps(dict(leaves={a:vec(v)for a,v in V.items()if type(a)==str},
 gates=G,pairs=pairs,order=order,rows=rows),separators=(',',':'))+'\n')
