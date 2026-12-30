"""Independent rational enclosures for both cap masses."""
from fractions import Fraction as F
import csv,math
if not __debug__:raise SystemExit("enable assertions")
n=0
for a,b,c in list(csv.reader(open("sizes.csv")))[1:]:
    v=1-1/F(a)
    m=10**30
    lo=F(math.isqrt(v.numerator*m*m//v.denominator),m)
    hi=lo+F(1,m)
    assert 0<lo<=hi<1 and lo**2<=v<hi**2
    for t in [lo,hi]:
        p=(F(1,2)-t/2)**4
        # integrate 3(1-x^2)/4 on the polar cap
        q=F(3,4)*(1-t-(1-t**3)/3)
        assert int(b)*p<=100<(1+int(b))*p
        assert int(c)*q<=20<(1+int(c))*q
    n+=1
assert n==9
print('PASS 18 outward-enclosed integer cutoffs, both floors checked on both sides')
