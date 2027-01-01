"""Exact finite controls. Run after derive.py. Python >=3.10."""
from derive import *
from functools import lru_cache
from fractions import Fraction as Q
from math import comb
def rank(cols):
 v={}
 for x in cols:
  while x:
   i=x.bit_length()
   if i not in v:v[i]=x;break
   x^=v[i]
 return len(v)
def tensor(cols):
 cols=[a for a in cols if a]
 return sum(2**(len(cols)-len(s)+rank(s)) for n in range(len(cols)+1) for s in it.combinations(cols,n))
def pack(groups,B,K,dead=0,hit=False):
 # Tested labels initially meet each local degree constraint. Use biggest remaining marginal first.
 if K<dead:return None
 t=[];f=[];gains=[]
 for i,cs in enumerate(groups):
  if max(cs)>K:return None
  def left(a):return sum(max(z-a,0) for z in cs)
  a=0
  while a+left(a)>K:a+=1
  t.append(a);f.append(left(a))
  for j in range(a,max(cs)):gains.append((-sum(z>j for z in cs),i,j))
 budget=K*B-sum(t)
 if budget<0:return None
 for g,i,j in sorted(gains)[:budget]:
  assert t[i]==j
  f[i]+=g;t[i]+=1
 if sum(f)>(0 if hit else K-dead):return None
 return dict(t=t,f=f)
def minimum(gs,b,d=0,hit=False):
 if hit and not b and gs:return None
 lo=0;hi=d+sum(map(sum,gs))
 while hi>lo+1:
  k=(hi+lo)//2
  if pack(gs,b,k,d,hit):hi=k
  else:lo=k
 return hi
def exhaustive(gs,B,d,hit):
 # Independent search over arbitrary adaptive decision trees followed by exact label covers.
 X=[(i,s) for i,g in enumerate(gs) for s,c in enumerate(g) for _ in range(c)]+[(-1,-1)]*d
 probes=range(len(gs));N=len(X)
 @lru_cache(None)
 def ok(mask,b,seen=False):
  if not mask:return True
  if mask.bit_count()==1 and (not hit or seen or X[mask.bit_length()-1][0]<0):return True
  if not b:return False
  for t in probes:
   children=defaultdict(int)
   for i,(a,x) in enumerate(X):
    if mask>>i&1:children[x if a==t else -1]|=1<<i
   if all(ok(v,b-1,seen or k!=-1) for k,v in children.items()):return True
  return False
 @lru_cache(None)
 def cover(mask):
  if not mask:return 0
  if ok(mask,B):return 1
  z=mask;best=N+1
  while z:
   if z&(mask&-mask) and ok(z,B):best=min(best,1+cover(mask^z))
   z=(z-1)&mask
  return best
 ans=cover((1<<N)-1)
 return ans if ans<=N else None
def checks(d):
 gs=d['counts'];cost=[]
 for b in range(328):
  out=minimum(gs,b)
  assert out==max(28,(584+b)//(1+b),(820+2*b)//(2*b+1))
  cost.append(out)
 panel=[(1,),(2,),(3,),(1,1),(2,1),(2,2),(1,1,1),(2,1,1),(1,1,1,1)]
 checked=0
 for n in range(1,5):
  for bank in it.combinations_with_replacement(panel,n):
   for q in range(3):
    if sum(map(sum,bank))+q>8:continue
    for b,h in it.product(range(min(n+1,4)),[False,True]):
     assert minimum(bank,b,q,h)==exhaustive(bank,b,q,h),(bank,b,q,h)
     checked+=1
 print('K(B) versus adaptive partitions',checked,'original budgets',len(cost),flush=True)
 return dict(independent=checked,frontier=cost,allocation20=pack(gs,20,28))
def products(d):
 mat=d['rows'];tests=Counter();profiles=[]
 # Enumerate all possible observation families through k=3 by their exact parity projections.
 for k in range(1,4):
  X=list(it.product(range(4),repeat=k))
  words=[[sum(mat[a][b]<<i for i,(a,b) in enumerate(zip(x,y))) for y in X] for x in X]
  for family in range(1,1<<(2**k-1)):
   masks=[j for j in range(1,1<<k) if family>>(j-1)&1]
   col=[sum(((m>>i)&1)<<j for j,m in enumerate(masks)) for i in range(k)]
   code=[tuple((a&m).bit_count()%2 for m in masks) for a in range(1<<k)]
   z=Counter(tuple(code[v] for v in row) for row in words)
   assert len(z)==tensor(col) and max(z.values())==2**(k+col.count(0)-rank(col))
   tests[k]+=1
  # Fixed shapes only. Joint parity at a single baseline yields one bit.
 for k in range(1,65):
  # Components: paths with all adjacent products, and disjoint blocks sharing a single product each.
  s=2*3**k-2**k
  profiles.append(dict(k=k,all=4**k,product=s,adjacent=4**k-2**(k-1) if k>1 else 1,blocks=14**(k//2)*4**(k%2),orientation=2**(k-1)))
 print('tensor',tests)
 # Exact incidence counterexamples. Independent changes zero out the full-diagonal trade.
 cube=list(it.product([0,1],repeat=4))
 charge=[(-1)**sum(x) for x in cube]
 masks=range(16);mon=[[int(all(x[j] for j in range(4) if m>>j&1)) for x in cube] for m in masks]
 chi=[[(-1)**sum(x[j] for j in range(4) if m>>j&1) for x in cube] for m in masks]
 assert all(sum(a*b for a,b in zip(charge,c))==0 for c in chi[:-1]+mon[:-1])
 assert all(sum(((-2)**p.bit_count())*mon[p][i] for p in masks if (p&m)==p)==chi[m][i] for m in masks for i in masks)
 native('Trade',dict(low=[0,0],mass=[8,8],fullCount=[0,8],profit=[0,1]),[(0,'covers([low,mass],profit)'),(1,'covers(fullCount,profit)'),(1,'force(low,0,profit,"free")')])
 # Incomplete support: five vertices and one suffix per edge; opposing values give C5.
 edges=[(i,(i+1)%5) for i in range(5)]
 vals=[dict(zip(e,[0,1])) for e in edges]
 bad=lambda a,b:any(a in v and b in v and v[a]!=v[b] for v in vals)
 chrom=next(k for k in range(1,6) if any(all(c[i]!=c[j] for i,j in edges) for c in it.product(range(k),repeat=5)))
 assert chrom==3 and bad(0,1) and not bad(0,2) and not bad(2,4) and bad(0,4)
 return dict(tests=dict(tests),profiles=profiles,incidence=vals,chromatic=chrom)
def streams():
 totals=Counter();examples={}
 for n in range(2,6):
  for mask in range(1,1<<(n-1)):
   P={i for i in range(n-1) if mask>>i&1}
   for cut in range(0,2*n,2):
    G=defaultdict(list)
    for h in local(n,P,cut):
     y=tuple(a for a in h if 0<=a<n-1)
     if len(y)==2*(n-1):G[y].append(h)
     totals['prefixes']+=1
    for y,L in G.items():
     win=[h for h in L if len(h)==2*n+1]
     for h in win:
      parity=lambda s:sum(a>b for a,b in it.combinations(s,2) if min(a,b)>=0)%2
      assert parity(h)==parity(y)
     # A final mandatory E can be pending at cut 2n−2. Separate all such cases.
     ready=[h for h in L if -1 in h]
     assert all(h.count(n-1)!=1 for h in L)
     assert len(win) in (1,n-1)
     if any(h.count(n-1)==0 for h in L):
      assert len(win)==n-1
      totals['ambiguous']+=1
     else:assert len(win)==1
     assert all((len(h)==2*n+1)==(sum(1 for j in h if j>=1)==2*(n-1)) for h in L)
     totals['streams']+=1;totals['histories']+=len(win)
    totals['contracts']+=1
 print('stream',totals)
 return dict(totals)
if __name__=='__main__':
 d=json.load(open(out/'derived.json'))
 save('packing.json',checks(d));save('products.json',products(d));save('streams.json',streams())
