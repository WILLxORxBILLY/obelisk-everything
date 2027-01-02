from itertools import permutations
import sys,json
from pathlib import Path
assert __debug__
def canonical(C):
 d={}
 for i in C:
  x=C[0]^i
  if x not in d:
   if not d:d[0]=0
   else:d.update({k^x:v+len(d) for k,v in d.items()})
 return tuple(d[i^C[0]] for i in C)
def work(C):
 G={x:[(x^(3<<i),C[i]) for i in range(7) if x>>i&3 in (1,2)] for x in range(256)}
 from functools import cache
 @cache
 def step(x,y,a):return frozenset(tuple(sorted((u,v))) for u,c in G[x] for v,d in G[y] if c^d==a)
 R={(0,0):[frozenset([(85,85)])]}
 L=[(0,0,R[(0,0)][0],())]
 for t in range(24):
  N=[]
  for r,p,S,w in L:
   if not any(V==S for V in R[(r,p)]):continue
   for a in range(8):
    U=frozenset().union(*(step(x,y,a) for x,y in S))
    k=r^a; q=1-p
    if not U or (k==q==0 and (85,85) not in U):raise AssertionError(w+(a,))
    old=R.setdefault((k,q),[])
    if any(V<=U for V in old):continue
    R[(k,q)]=[V for V in old if not U<V]+[U]
    N.append((k,q,U,w+(a,)))

  L=N
  if not L:break
 assert not L
 return sorted([r,p,sorted(256*x+y for x,y in S)] for (r,p),fs in R.items() for S in fs)
cert=[[C,work(C)] for C in sorted(set(map(canonical,permutations(range(1,8)))))]
Path(sys.argv[1]).write_text(json.dumps(cert,separators=(',',':'))+'\n')
print('families',len(cert),'sets',sum(len(L) for _,L in cert))
