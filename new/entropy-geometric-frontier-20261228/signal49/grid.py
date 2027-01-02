"""Gauge basis, exact width crossing and storage checks."""
from fractions import Fraction as F
from itertools import product
import json
assert __debug__
v=[(1,0),(0,1),(-1,1),(-1,0),(0,-1),(1,-1)]
det=lambda x,y:x[0]*y[1]-x[1]*y[0]
tests=0
for i,u in enumerate(v):
 assert all(v[i-1][k]==u[k]+v[i-2][k] for k in [0,1])
 for j,w in enumerate(v):
  d=det(u,w)
  assert d in [-1,0,1] and bool(d)==bool((i-j)%3)
  if d:
   for z in v:
    a,b=det(z,w)//d,det(u,z)//d
    assert abs(a)<=1 and abs(b)<=1 and tuple(a*x+b*y for x,y in zip(u,w))==z
    tests+=1
e=F(1,256);C=2
rho=1+e/(16*(C+e))
assert (rho-1)*3*(C+e/4)<e/4
assert F(999,1000)**2*F(998,1000)>F(199,200)
assert F(1001,1000)**2*F(1002,1000)<F(201,200)
assert e<1-F(199,200) and 1/(1-e)<F(201,200)
limit=3*(C+e/4)
def large(n):return (e/2).numerator*pow(rho.numerator,n)*limit.denominator>limit.numerator*pow(rho.denominator,n)*(e/2).denominator
n=1
while not large(n):n*=2
lo=n//2
while n>lo+1:
 j=(n+lo)//2
 if large(j):n=j
 else:lo=j
assert large(n) and not large(n-1)
print(tests,'gauge identities, first large width after',n,'enlargements')
print('Storage error corners fit. Divergent drift is outside the positive guarantee.')
open('grid.json','w').write(json.dumps(dict(v=v,e=str(e),rho=str(rho),bound=str(limit),first=n))+'\n')
