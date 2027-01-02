from collections import Counter,deque
from itertools import combinations
from math import log2
CHARTS={"E":(22,41,73,134,97,146,148,104),"U":(230,217,185,118,110,157,155,103)}
for chart,R in CHARTS.items():
 def B(x,y):
  return sum((R[i]&y).bit_count() for i in range(8) if x>>i&1)&1
 def Q(x):
  return ((x.bit_count()+sum((x&R[i]&((1<<i)-1)).bit_count() for i in range(8) if x>>i&1))&1)
 assert all(Q(x^y)==Q(x)^Q(y)^B(x,y) for x in range(256) for y in range(256))
 neutral=[x for x in range(1,256) if not Q(x)]
 hot=[x for x in range(256) if Q(x)]
 assert len(hot)==120
 S={frozenset([0])}
 for k in range(4):
  S={L|frozenset(x^u for u in L) for L in S for x in neutral if x not in L and all(not B(x,u) for u in L)}
 assert len(S)==270
 frames=sorted(S,key=lambda L:tuple(sorted(L)));idx={L:i for i,L in enumerate(frames)}
 adj=[]
 for L in frames:
  dest=Counter(idx[frozenset(x^(a if B(a,x) else 0) for x in L)] for a in hot)
  assert len(dest)==15 and set(dest.values())=={8}
  assert all(len(L&frames[i])==8 for i in dest)
  adj.append(dest)
 assert sum(map(len,adj))//2==2025
 hist=Counter();checks=0
 for i,L in enumerate(frames):
  dist={i:0};q=deque([i])
  while q:
   j=q.popleft()
   for k in adj[j]:
    if k not in dist:dist[k]=dist[j]+1;q.append(k)
  assert len(dist)==270
  for j,M in enumerate(frames):
   d=4-(len(L&M).bit_length()-1)
   assert dist[j]==d
   hist[d]+=1;checks+=1
 # Compare actual covers fibres and their composition for a representative of each distance.
 L=frames[0]
 def basis(L):
  W={0};out=[]
  for x in sorted(L):
   if x not in W:out.append(x);W|={x^y for y in W}
  return out
 def code(V,x):return sum(B(a,x)<<i for i,a in enumerate(basis(V)))
 for d in range(5):
  M=next(M for M in frames if 4-(len(L&M).bit_length()-1)==d)
  relation={(code(L,x),code(M,x)) for x in range(256)}
  assert len(relation)==16*(1<<d)
  assert all(sum(a==i for a,b in relation)==1<<d for i in range(16))
  kernels={a^b for a,c in relation for b,c2 in relation if c==c2}
  assert len(kernels)==1<<d
  assert all(sum((a,c) in relation and (b,c) in relation for c in range(16))==((1<<d) if a^b in kernels else 0) for a in range(16) for b in range(16))
 print(chart,"charge",len(hot),"Lagrangian",len(frames),"turns",len(frames)*len(hot),"undirected graph edges",2025,"distances",dict(sorted(hist.items())),"BFS pairs",checks)
