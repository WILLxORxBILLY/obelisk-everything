"""Exact constants and E/U pairing. Decimal controls are illustrative."""
from fractions import Fraction as F
from math import factorial
from itertools import combinations
import json
from decimal import Decimal as D, getcontext
from pathlib import Path
assert __debug__
r=F(694,1000)
assert sum(r**i/factorial(i) for i in range(7))>2
assert F(1415,1000)**2>2 and F(1415,1000)*(r-F(1,4)-F(1,48)-F(1,240))<F(3,5)
source=json.loads(Path('../../descent/data/bank.json').read_text())
for rows in [source['B'],[230,217,185,118,110,157,155,103]]:
    def eta(x,y):
        return ((x&y).bit_count()+sum((r&y&((1<<i)-1)).bit_count() for i,r in enumerate(rows) if x>>i&1))%2
    def B(x,y):return eta(x,y)^eta(y,x)
    W=[0]
    for a in [6,9,96,144]:W+=[v^a for v in W]
    assert len(set(W))==16 and all(eta(x,x)==0 for x in W)
    assert eta(3,3)==B(3,96)==B(96,99)==1 and eta(99,99)==0 and 99 not in W
    print('right grades',rows[0],len(W),sum(B(x,3) for x in W),'hot orientation eta(96,3)',eta(96,3))
print('exact constants and two-chart controls PASS')
getcontext().prec=68
L=D(2).ln()
def f(t):
    if t==1:return L
    return ((1+t)*(1+t).ln()+(1-t)*(1-t).ln())/2
def root(n):
    lo=D('0.5')
    hi=D(1)
    for j in range(196):
        a=(lo+hi)/2
        if a*((1+a)/(1-a)).ln()/2<n*f(a):lo=a
        else:hi=a
    return (lo+hi)/2
for n in (3,5,7,11,17):
    a=root(n)
    z=a**n
    def score(t):
        return t*f(a)/z if t<=z else f(t**(D(1)/n))
    def price(t):return n*score(t)-f(t)
    assert price(D(1))<2*price(D('.5'))
    for t in [D('0.0001'),D('.1'),D('0.333333'),D(2).sqrt()-1]:
        c=(1-t*t)/(1+t*t)
        s=2*t/(1+t*t)
        gap=score(c)+score(s)-L
        assert gap>=s/60
        if t==D('0.0001'):
            assert price(s)+price(c)<2*price(D('.5'))
        print(n,format(t,'.7f'),format(z,'.9f'),format(gap,'.9f'),format(price(c)+price(s)-2*price(D('.5')),'.9f'))
