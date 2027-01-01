"""Alternative cap floor proof and direct averaging of a weighted tail."""
from fractions import Fraction as F
from itertools import product
from csv import DictReader
from math import prod
assert __debug__
for a,n in [(68,318989),(63,648740)]:
    # (1-sqrt(d))^4 = 1+6d+d²−4(1+d)sqrt(d)
    d=1-F(a,100)**2
    for k in [n,n+1]:
        r=1+6*d+d*d-F(1616,k)
        assert r>0 and (r*r>16*(1+d)**2*d)==(k>n)
for row in DictReader(open('budget.csv')):
    d,m,n,E=map(int,row.values())
    assert (m-1)*344 < 14*4194304*29*10**d <= m*344
    assert n-m==318989 and E*2==n*(n+1)
for n,a,k in [(10,F(2),F(160,43)),(16,F(5,2),F(7500,2107))]:
    assert 200*4*a*(n-1)/(43*(a+1)**2*n)==k
# Four W anchors treated as a test distribution for the sampling identity.
p=[F(i,10) for i in [1,2,3,4]]
K=lambda i,j:F(160,43) if i==j else -F(160,387)
I=sum(p[i]*p[j]*K(i,j) for i,j in product(range(4),repeat=2))
for m in range(2,8):
    E=B=0
    for seq in product(range(4),repeat=m):
        w=prod(p[i] for i in seq)
        value=sum(K(i,j) for i,j in product(seq,repeat=2))/m**2
        E+=w*value; B+=w*(value-(K(0,0)-value)/(m-1))
    assert B==I and E-I==(K(0,0)-I)/m
print('two radical-free caps, twelve size bounds, both model prices')
print('weighted scatter checked on',sum(4**m for m in range(2,8)),'ordered tuples')
