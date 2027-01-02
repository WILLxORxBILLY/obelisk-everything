from itertools import product
from math import gcd
from collections import Counter
for k in range(1,6):
 q=2**k
 # Primitive projective lines: (1,t) all t, (t,1) even t.
 ps=[(1,t) for t in range(q)]+[(t,1) for t in range(0,q,2)]
 A=list(product(range(q),repeat=2))
 def subgroup(p):return frozenset((i*p[0]%q,i*p[1]%q) for i in range(q))
 U=[subgroup(p) for p in ps]
 An=[frozenset((x,y) for x,y in A if (x*p[0]+y*p[1])%q==0) for p in ps]
 assert len(set(U))==3*2**(k-1) and all(len(a)==q for a in U+An)
 hist=Counter();checks=0
 for i,p in enumerate(ps):
  for j,r in enumerate(ps):
   g=gcd(q,p[0]*r[1]-p[1]*r[0])
   assert len(U[i]&U[j])==len(An[i]&An[j])==g
   # Lagrangian dimension/fusion defect index, no probability.
   inter=len(U[i]&U[j])*len(An[i]&An[j])
   assert q*q//inter==(q//g)**2
   hist[q//g]+=1;checks+=1
 # Actual equivariant functor incidence and return multiplicities per intersection size.
 def cosets(H):
  todo=set(A);C=[]
  while todo:
   p=min(todo);c=frozenset(((p[0]+x)%q,(p[1]+y)%q) for x,y in H)
   todo-=c;C.append(c)
  return C
 H=U[0];C=cosets(H)
 for d in sorted(hist):
  J=next(J for J in U if q//len(H&J)==d)
  D=cosets(J)
  R=[[int(bool(a&b)) for b in D] for a in C]
  assert all(sum(row)==d for row in R)
  # In an equivariant functor each return matrix entry carries the induced regular representation of H/K.
  for i in range(q):
   for j in range(q):
    n=sum(R[i][t]*R[j][t] for t in range(q))
    assert n in [0,d]
    assert n==d if any(R[i][t] and R[j][t] for t in range(q)) else n==0
 print("level",k,"projective lines",len(ps),"pairs",checks,"defect dimensions",dict(sorted(hist.items())))
# Exact rational line samples: determinant divisibility threshold recovers equality.
from itertools import combinations
P=[(x,y) for x in range(0,12) for y in range(-11,12) if gcd(x,y)==1 and (x>0 or y>0)]
checks=0
for p,r in combinations(P,2):
 D=p[0]*r[1]-p[1]*r[0]
 assert D!=0
 k=(abs(D)&-abs(D)).bit_length()
 q=2**k
 assert gcd(q,D)==q//2
 assert all(gcd(2**j,D)==2**j for j in range(1,k))
 checks+=1
print("rational distinct-pair thresholds",checks)
# All signed brackets are recovered from a marked double-braiding exponent
# modulo 2^k once the declared height bound makes the centered lift unique.
q=512 # exceeds 4*11^2
for p,r in combinations(P,2):
 d=p[0]*r[1]-p[1]*r[0]
 exponent=d%q
 lift=exponent if exponent<q//2 else exponent-q
 assert lift==d
print("exact signed bracket readback at modulus 512:",checks)
# Verify original four projective ports (0, infty, 1, -1).
p=(0,1);r=(1,0);s=(1,1);t=(1,-1)
br=lambda x,y:x[0]*y[1]-x[1]*y[0]
from fractions import Fraction
chi=Fraction(br(p,s)*br(r,t),br(p,t)*br(r,s))
assert chi==-1
print("original four-distinction cross ratio",chi)
