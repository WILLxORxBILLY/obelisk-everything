from fractions import Fraction as Q
from math import isqrt,ceil
import csv
assert __debug__
K=Q(7,172); U=Q(1,8)
for a,n in [(68,318989),(63,648740)]:
    t=isqrt((10000-a*a)*10**40)
    for u in (t,t+1):
        assert 101//((1-Q(u,10**22))/2)**4==n
    print('core',a,n)
assert Q(7071,10000)**2<Q(1,2)
assert Q(999,1000)**2<1-Q(6,10000)
assert Q(1,100)/Q(999,1000)<Q(1002,10**5)
assert (Q(6971,10**4)-Q(1002,10**5))/(1+Q(1002,10**5))>Q(68,100)
C=14*2**22
with open('budget.csv','w') as f:
    o=csv.writer(f,lineterminator='\n');o.writerow('digits m sites entries'.split())
    for i in range(1,13):
        m=ceil(C*(U-K)*10**i)
        n=318989+m
        o.writerow([i,m,n,n*(n+1)//2])
        assert C*(U-K)/(m+C)<Q(1,10**i)
for g,a,n,d in [(1,2,10,Q(160,43)),(Q(3,2),Q(5,2),16,Q(7500,2107))]:
    s=16*(1+a)**2
    e=4*(1+6*a+a*a)
    assert (e-(Q(1,4)-K)*s-Q(16,5)*(1+9*K))/(1+a)**2==d
    assert Q(4*a,n-1)*(n-1)/n+Q(7,50)*g*g==Q(47,50)
    print(n,'compact diagonal',d)
print('universal price debit',12+16*K,'upper transfer',C)
