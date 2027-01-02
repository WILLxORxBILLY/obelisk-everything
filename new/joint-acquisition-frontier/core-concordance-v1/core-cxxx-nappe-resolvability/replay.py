from fractions import Fraction as F
from itertools import product
from math import ceil
# Exact finite spectral rank cap: collect top per-sector eigenweights.
def mass(spec,m,r):return sum(sum(sorted(a,reverse=True)[:r*b]) for a,b in zip(spec,m))
for ds,ms in [([2],[2]),([2,2],[1,1]),([3,2],[2,1]),([4,1,2],[1,3,3])]:
 for eps in [F(0),F(1,10),F(1,2),F(9,10)]:
  r=max(1,max(ceil((1-eps)*F(d,m)) for d,m in zip(ds,ms)))
  for i,d in enumerate(ds):
   spec=[[F(0)]*e for e in ds];spec[i]=[F(1,d)]*d
   assert 1-mass(spec,ms,r)<=eps
  if r>1:
   i=max(range(len(ds)),key=lambda i:F(ds[i],ms[i]));spec=[[F(0)]*e for e in ds];spec[i]=[F(1,ds[i])]*ds[i]
   assert 1-mass(spec,ms,r-1)>eps
 print(ds,ms,'sharp worst-case rank checks passed')
# explicit pure Bell input gives maximally mixed first factor, appended tau output I/4
import sympy as S
phi=S.Matrix([1,0,0,1])/S.sqrt(2);rho=phi*phi.T
out=S.Matrix(2,2,lambda a,b:sum(rho[2*a+j,2*b+j] for j in range(2)))
assert rho.rank()==1 and out==S.eye(2)/2
assert S.kronecker_product(out,S.eye(2)/2)==S.eye(4)/4
print('rank-one exact hidden nappe purification of full mixed output')
