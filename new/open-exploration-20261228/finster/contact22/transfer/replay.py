"""Check via five-node unisolvence and independent integer fractions."""
from fractions import Fraction as Q
import csv
assert __debug__
with open('rational.csv') as f:
 rows=list(csv.reader(f))[1:]
assert len(rows)==2
for row,a,b in zip(rows,[Q(0),Q(63,100)],[Q(63,100),Q(49,50)]):
 lo,hi,*u=map(Q,row)
 assert (lo,hi)==(a,b) and min(u)>0 and len(u)==5
 for x in (0,1,2,3,4):
    j=(a+x*b)/(1+x)
    F=Q(270,392) if a==0 else 5*(1-j)**2
    P=Q(399,100)-(2+2*j*j)+(3*j*j+2*j-3)/10-Q(6,25)-(1-j)**3/2-(1-j)**4/144-F
    assert sum(c*x**i for i,c in enumerate(u))==P*(1+x)**4
for i in range(4):
 r=Q(i,3)
 assert Q(1,18)-3*r*(1-r)**2/8==(3*r-1)**2*(4-3*r)/72
 assert Q(27,392)-(1-r)**2*(2+7*r)/32==(1-7*r)**2*(10-7*r)/1568
assert Q(1,2**26)<Q(1,10**6) and Q(2,5*2**35)<Q(1,10**6)
print('Two quartics, two factored cubics, exact endpoints below local shifts')
