from pathlib import Path
import json,itertools
from sympy.combinatorics import Permutation,PermutationGroup
def check(n,k,H,L,gens,order,dmin,exact):
 assert len(L)==k and 2*len(H)+k==n and all(0<=x<2**n for x in H+L)
 assert all(not (bin((h&v)).count("1")%2) for h in H for v in H+L)
 basis={}
 def reduce(v):
  a=0
  while v and v.bit_length() in basis:
   b,i=basis[v.bit_length()]; v^=b;a^=i
  return v,a
 for j,v in enumerate(H+L):
  w,a=reduce(v);assert w
  basis[w.bit_length()]=(w,a^((1<<(j-len(H))) if j>=len(H) else 0))
 def signature(v,l):return sum((bin((v&w)).count("1")%2)<<i for i,w in enumerate(l))
 gram=[signature(v,L) for v in L];alt=not any(bin(v).count("1")%2 for v in L)
 assert (reduce(2**n-1)==(0,0))==alt
 def move(v,p):
  a=0
  while v:
   e=v&-v;v-=e;a|=1<<p[e.bit_length()-1]
  return a
 perm=[]
 for p in gens:
  assert sorted(p)==list(range(n))
  assert all(reduce(move(h,p))==(0,0) for h in H)
  m=[reduce(move(l,p)) for l in L]
  assert not any(v for v,a in m)
  def image(z):
   a=0
   for i,(_,b) in enumerate(m):
    if z>>i&1:a^=b
   return a
  perm.append(Permutation([image(i) for i in range(2**k)]))
 computed=PermutationGroup(perm).order();assert computed==order
 col=[(signature(1<<i,H),signature(1<<i,L)) for i in range(n)]
 # Colliding syndromes with different quotient signatures detect a logical error.
 seen={0:(0,0)};best=n+1
 for j in range(1,2 if n>500 else 3):
  for ids in itertools.combinations(range(n),j):
   a=b=0
   for i in ids:a^=col[i][0];b^=col[i][1]
   size,prev=seen.setdefault(a,(j,b))
   if prev!=b:best=min(best,j+size)
 if alt and best>4:assert dmin<=6
 assert best>=dmin and (not exact or best==dmin)
 print(n,k,'Gram rows',gram,'alternating',alt,'generators',len(gens),'induced order',computed,'distance',('=' if exact else '>='),dmin,flush=True)
for f,order,d in [('o6_code',23040,4),('sp6_code_318',1451520,6),('o8_code_2478',185794560,3)]:
 z=json.loads((Path('../open-probs-filed/P12-css-permutation-groups')/(f+'.json')).read_text())
 H,L=[[int(v,16) for v in z[t]] for t in ('H','L')];G=z['perms'];n=z['n']
 check(n,z['k'],H,L,G,order,d,n==66)
 if n==318:check(325,7,H+[x<<318 for x in [85,102,120]],L+[127<<318],[p+list(range(318,325)) for p in G],order,3,True)
