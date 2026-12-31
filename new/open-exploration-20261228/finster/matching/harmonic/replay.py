from fractions import Fraction as Q
from math import comb
import csv
assert __debug__
with open('modes.csv') as f:rows=list(csv.DictReader(f))
assert len(rows)==253
u,v=[Q(1)],[Q(0),Q(1)]
z=Q(0)
k=0
for n in range(2,257):
    t=[Q(0)]+[x*Q(2*n+1,n+2) for x in v]
    for i,x in enumerate(u):t[i]-=x*Q(n-1,n+2)
    u,v=v,t
    assert sum(v)==1
    if n<4:continue
    # Integrate 3(t+t^2)(1-t^2) P_n over the positive half.
    x=3*sum(a*sum(Q(b,i+j) for j,b in [(2,1),(3,1),(4,-1),(5,-1)])for i,a in enumerate(v))
    d=comb(n+4,4)-comb(n+2,4)
    z+=max(0,-d*x)
    if x<0:k+=d
    assert list(map(Q,rows[n-4].values()))==[n,d,x,d*x,z,k]
    if n%4==0:
        N=max(8,4*((n+7)//8))
        assert x<0 and x*x*1024*N**7>=1
print('Integrated actual cost against all 253 normalized zonal polynomials. Every entry agrees.')
