"""Verify the finite ledger by independent moment expansion and a triangle bound."""
import csv
from math import comb,prod
from fractions import Fraction as F
from collections import Counter
if not __debug__:raise SystemExit(2)
A,B=F(805451747,4434990000),F(121348,443499)
x,y,z=F(71,986),F(1715,6554),F(1280,1921)
l,v=F(3,20),F(23,35)
assert x+y+z==1
W={1:1,0:8,-1:1}
# Ordered supports on 5 axes meet the base {1,2} in 0,1,2 places.
O=Counter({0:24})
for a in [3,1]:
 for b in [3,1]:
    for s in [-1,1]:O[F(s*a*b,10)]+=6
for a,b in [(3,1),(1,3)]:
 for r in [-1,1]:
    for s in [-1,1]:O[F(3*a*r+b*s,10)]+=1
assert sum(O.values())==80
def price(t):return F(7,50)*F(23,17)**2+F(40,17)**2*(1+t)*max(t-l,0)
assert sum(price(t)*m for t,m in O.items())/80==F(18183,14450)
assert F(47,50)-x*price(1)-y*price(-v)-z*price(l)==F(252,41905)
def avg(n,t,sign=-1):
 return sum((comb(n,2*i) if sign==-1 else comb(n//2,i))*F(t)**(n-2*i)*(sign*(1-t*t))**i*
            F(comb(2*i,i),4**i*(1+i)) for i in range(n//2+1))
def law(n,m,s=-1):return sum(j*avg(n,t,s) for t,j in m.items())/sum(m.values())
with open('angular.csv') as f:rows=list(csv.reader(f))[1:]
assert len(rows)==49
for i,row in enumerate(rows):
 n,h,w,o,r,g=map(F,row)
 assert i==n and w==law(i,W) and o==law(i,O)
 assert h==x+y*avg(i,-v)+z*avg(i,l)
 assert r==(A*w+B*o if i else 1) and h==r+g
 assert g==0 if i in [0,1,2,3,4,6] else 0<g<=F(161667,980000)
e=y*avg(48,v,1)+z*avg(48,l,1)
assert x-e-A*law(48,W,1)-B*law(48,O,1)>F(18,1000)
assert x+e<F(8,100)
# Independently enumerate partitions via the Weyl product on shifted rows.
small=[]
for m in range(58):
 for j in range(m+1):
    for k in range(j+1):
        if (m+j+k)%4 or m+j-k<10:continue
        L=[m,j,k,0]
        d=prod(F(L[a]-L[b]+b-a,b-a) for a in range(4) for b in range(a+1,4))
        if d*(1+int(m-j!=k))<=735:small.append((m,j,k,int(d)))
assert sorted(small)==[(6,5,1,735),(6,6,0,336)]
print('Sphere integrals, orbit counts and high-degree tail pass.')
print('Weyl partitions',small)
