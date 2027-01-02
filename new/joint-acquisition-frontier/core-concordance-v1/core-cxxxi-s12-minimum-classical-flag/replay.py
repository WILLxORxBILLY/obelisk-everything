from fractions import Fraction as F
from itertools import product
# State-independent uniform public report: characters in batches, exact global Fourier column completeness.
for r in range(1,8):
 d=2**r
 for ell in range(0,r+3):
  G=2**ell
  sets=[list(range(g*(d//G),(g+1)*(d//G))) for g in range(G)] if G<=d else [[g%d] for g in range(G)]
  assert max(map(len,sets))==2**max(r-ell,0)
  mass=[F(0) for _ in range(d)]
  for ss in sets:
   for chi in ss:mass[chi]+=F(1,G*len(ss))
  assert mass==[F(1,d)]*d
  assert sum(sum(((-1)**((a&s).bit_count()%2))*mass[a] for a in range(d)) for s in range(1,d))==0
print('uniform public/private optimal alphabet controls',sum(r+3 for r in range(1,8)))
# Original positive product report on even sector with per-report character g, p=1/5:
# pair affinity sqrt(Pg(x)Pg(y)) is rational: differing-coordinate factors sqrt(p(1-p))=2/5.
for n in range(2,7):
 X=[x for x in range(2**n) if x.bit_count()%2==0]
 for x in X:
  for y in X:
   z=x^y
   val=F(0)
   for g in range(2**n):
    a=F(1)
    for j in range(n):
     xb=(x>>j)&1;yb=(y>>j)&1;gb=(g>>j)&1
     a*=F(2,5) if xb!=yb else F(4,5) if xb==gb else F(1,5)
    val+=a*((-1)**((g&z).bit_count()%2))
   assert val==int(x==y)
 print('original calibrated positive flag law',n,'coordinates checked',len(X)**2)
