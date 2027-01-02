"""Census of symmetric net results without enumerating 12! schedules explicitly."""
from native import *
from collections import Counter
from operator import xor
from math import factorial
spec=json.loads((data/'turns.json').read_text())
g=spec['rows'];edges=spec['edges'];maps=spec['maps']
I=bytes(1<<i for i in V)
def extend(m):
 a=[0]
 for x in m:a+=[y^x for y in a]
 return bytes(a)
def prod(x,y):return y.translate(extend(x))
def weight(i):return i.bit_count()
def kernel(k):return bytes(sum(1<<i for i in V if k>>weight(i^j)&1)for j in V)
assert all(g[i]==sum(1<<j for j in V if weight(i^j)==1)for i in V)
K={k:kernel(k)for k in range(16) if weight(k)%2}
M=[extend(bytes(m))for m in maps]
def word(w):
 t=I
 for i in w:t=t.translate(M[i])
 return t
def partial(S):
 pool={};count=Counter()
 for w in it.permutations(S):
  t=word(w);count[t]+=1;pool.setdefault(t,w)
 return pool,count
def main():
 stats={k:0 for k in K};witness={}
 n=0;classes=Counter()
 # A applied first, B second, so BA = k iff B = k A^{-1}.
 # Store reversed first halves, so the keys already give A^{-1}.
 for first in it.combinations(range(12),6):
  second=tuple(sorted(set(range(12))-set(first)))
  pa,ca=partial(first);pb,cb=partial(second)
  n+=len(pa);classes[len(pa)]+=1
  for k,target in K.items():
   lookup=extend(target)
   for x,v in ca.items():
    y=x.translate(lookup)
    if y not in cb:continue
    stats[k]+=v*cb[y]
    if k not in witness:
     w=pa[x][::-1]+pb[y]
     assert word(w)==target
     witness[k]=w
 print('invariant products',stats,'witnesses',witness)
 print('asymmetric',factorial(12)-sum(stats.values()),'half maps',n)
 save('orders',dict(total=factorial(12),symmetric=stats,examples=witness,half_maps=n,histogram=dict(sorted(classes.items()))))
if __name__=='__main__':main()
