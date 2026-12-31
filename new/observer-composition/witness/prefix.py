"""Exact construction from residual classes. Independent check by enumerating machines."""
from itertools import product,permutations
from collections import defaultdict,Counter
def words(alph,n):
 for i in range(n+1):yield from product(alph,repeat=i)
def check_machine(A,W,F):
 o={}
 for w in words(A,len(next(iter(W)))):
  x=0
  for a in w:x=F[a][x]
  if x in o and o[x]!=W.get(w):return False
  o[x]=W.get(w)
 return True
def solve(A,W,exhaust=True):
 n=len(next(iter(W)));assert all(len(w)==n for w in W)
 parts=defaultdict(list)
 for w,g in W.items():
  for i in range(n+1):parts[w[:i]].append((w[i:],g))
 T={u:frozenset(v) for u,v in parts.items()}
 root=T[()];trans={};depth={}
 for u,t in T.items():
  depth[t]=len(u)
  if u:trans[T[u[:-1]],u[-1]]=t
 slots={root:[0]};level=[0];F=[{} for _ in A]
 for k in range(1,n+1):
  for t,d in depth.items():
   if d!=k:continue
   sources=[[x for (s,b),v in trans.items() if a==b and v==t for x in slots[s]] for a in A]
   m=max(map(len,sources));slots[t]=list(range(len(level),len(level)+m));level.extend([k]*m)
   for a in A:F[a].update(zip(sources[a],slots[t]))
 for f in F:
  for x in set(range(len(level)))-set(f.values()):
   y=x
   while y in f:y=f[y]
   f[y]=x
  assert set(f)==set(f.values())==set(range(len(level)))
  assert all(level[f[i]]<=level[i]+1 for i in f)
 if exhaust:assert check_machine(A,W,F)
 return len(depth),len(level),F
def run():
 A=(0,1);w=list(product(A,repeat=2))
 hist=Counter()
 for v in product([None,0,1],repeat=4):
  W={x:g for x,g in zip(w,v) if g is not None}
  if not W:continue
  r,m,f=solve(A,W)
  for z in range(1,m):
   assert not any(check_machine(A,W,p) for p in product(permutations(range(z)),repeat=2))
  hist[r,m]+=1
 print('All 80 nonempty partial two-letter binary tasks. Residual classes and reversible optima',sorted(hist.items()))
 r,m,f=solve(A,{(0,0):0,(1,0):0,(1,1):1})
 assert (r,m)==(5,6)
 # Full records. Labels are (stage,digit), no hidden counter.
 for b,n in [(2,3),(3,2)]:
  a=tuple(range(n*b))
  W={tuple(i*b+j for i,j in enumerate(x)):x for x in product(range(b),repeat=n)}
  c,m,F=solve(a,W)
  assert c==m==sum(b**i for i in range(n+1))
  assert all(f[f[x]]==x for f in F for x in f)
 print('7^10 leaves',7**10,'full prefix memory',sum(7**i for i in range(11)))
def batches():
 # Fold is 0, the three named taps are 1,2,3. Layer sizes are part
 # of the protocol, actual fold deliveries remain mandatory.
 from math import factorial,comb,perm
 sizes=3,2,3,2
 paths=[()]
 for n in sizes:
  paths=[a+(0,)+t for a in paths for t in permutations(range(1,n+1))]
 assert len(paths)==144
 for ordered in [False,True]:
  W={u:(u if ordered else 1) for u in paths}
  # Construct the permutations then check every possible delivery by layers,
  # identifying runs with the same physical memory and same live prefix
  # (None for a dead prefix).
  s,m,f=solve(range(4),W,False)
  assert s==m==(599 if ordered else 25)
  live={u[:i] for u in W for i in range(15)}
  frontier={(0,())};outputs={}
  for depth in range(15):
   for x,u in frontier:
    assert outputs.setdefault(x,W.get(u))==W.get(u)
   frontier={(f[a][x],v if v in live else None)
    for x,u in frontier for a in range(4) for v in [None if u is None else u+(a,)]}
  print('All bounded batch words with chronological answer',ordered,'minimum',m)
 # Count actual prefix and residual languages by occupied sets. For the
 # latter check unique incoming labelled edges, including the fold.
 for b in [1,7]:
  tree=classes=1;prefixes=1;k=0
  for n in sizes:
   tree+=prefixes*sum(perm(n,j)*b**j for j in range(n+1))
   classes+=b**k*(1+b)**n
   prefixes*=factorial(n)*b**n;k+=n
  via_tree=sum(b**sum(a!=0 for a in u) for u in live)
  def typ(u):
   q=0;occupied=set()
   for a in u:
    if a:occupied.add((q,a))
    else:q+=1
   return q,frozenset(occupied)
  by_type={typ(u) for u in live};inn={}
  for u in live-{()}:
   assert inn.setdefault((typ(u),u[-1]),typ(u[:-1]))==typ(u[:-1])
  assert via_tree==tree and sum(b**len(s) for q,s in by_type)==classes
  print('Alphabet per tap',b,'priced inverse command',classes,'internal chronological return',tree)
if __name__=='__main__':run();batches()
