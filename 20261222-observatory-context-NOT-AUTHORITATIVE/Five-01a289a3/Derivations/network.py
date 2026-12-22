from itertools import combinations, product
from collections import Counter
from math import comb
from native import run
def comps(n,edges):
 p=list(range(n))
 for i,j in edges:p=[p[i] if x==p[j] else x for x in p]
 return len(set(p))
def schedule(k,n,r):
 # Base 2^(n-1) digits as binary colorings of the n copies.
 return [(u,v,[((i>>(a*(n-1)+u))^(i>>(a*(n-1)+v) if v<n-1 else 0))&1 for i in range(k)]) for a in range(r) for u,v in combinations(range(n),2)]
def cost(k,n,L):
 return sum(comps(n,[(u,v) for u,v,s in L if s[i]!=s[j]])-1 for i,j in combinations(range(k),2))
for n in range(2,8):
 for k in [2,3,4,5,8,11,16,17,32,33]:
  r=((k-1).bit_length()+n-2)//(n-1)
  assert cost(k,n,schedule(k,n,r))==0
  assert cost(k,n,schedule(k,n,r-1))>0
  if k==11:print('copies, complete sweeps, tree sweeps',n,r,4)
# Exhaust all one-sweep fixed protocols modulo reversing a partition.
for k in (3,4,5):
 n=3;E=list(combinations(range(n),2))
 opts=[[i>>j&1 for j in range(k)] for i in range(1<<(k-1))]
 D=Counter(cost(k,n,[(u,v,x) for (u,v),x in zip(E,w)]) for w in product(opts,repeat=3))
 print('three-copy one sweep',k,'min extra bits',min(D),'attaining',D[min(D)])
 assert (min(D)==0)==(k<=4)
# Three roles and three copies, 512 initial placements.
k=n=3;L=schedule(k,n,1);E=list(combinations(range(k),2))
def reply(x):return tuple((x[u]^x[v])>>h&1 for u,v,s in L for h,(i,j) in enumerate(E) if s[i]!=s[j])
V=list(product(range(8),repeat=3));rows=[reply(x) for x in V]
assert set(Counter(rows).values())=={8}
pr=[(x[0]^x[1])*8+(x[1]^x[2]) for x in V]
assert len(set(zip(rows,pr)))==len(set(pr))==64
v=run('network',[('finite',dict(records=pr,actions=[list(range(len(V)))],targets=[sum(x<<i for i,x in enumerate(r)) for r in rows]))])[0]
assert v['memory']['states']==64
