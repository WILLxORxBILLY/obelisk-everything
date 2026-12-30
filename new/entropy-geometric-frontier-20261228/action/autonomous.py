"""Rational certificates for the best autonomous refinement at either scale."""
import json
from collections import Counter
from pathlib import Path
from fractions import Fraction as F
import os
os.chdir(Path(__file__).resolve().parent)
if not __debug__:raise RuntimeError("assertions required")
powers=json.loads(Path('dynamics.json').read_text())['powers']
menus=json.loads(Path('menus.json').read_text())
def series(x,n):
    a=sum(x**j/(2*j+1) for j in range(n))
    return a,a+x**n/((2*n+1)*(1-x))
lo,hi=[2*x/3 for x in series(F(1,9),16)]
assert series(F(36,49),24)[0]/(2*hi)>F(107,100)
def f(x):
    if x==1:return F(0),F(0)
    n=200
    a=sum(x**j/(2*j*(2*j-1)) for j in range(1,n))
    return 1-(a+x**n/(2*n*(2*n-1)*(1-x)))/lo,1-a/hi
intervals={}
for z in powers:
    p=z['p']
    square=Counter(F(x*p,512)**2 for x in z['delta'])
    assert sum(square.values())==p
    u=1-sum(x*n for x,n in square.items())/p
    assert u==F(z['U'])*147/4
    c=[sum(f(x)[j]*n for x,n in square.items())/p for j in range(2)]
    assert c[1]<=F(103,100)*u
    a,b=intervals[p]=[f(u)[j]+c[j] for j in range(2)]
    lower=a*10**6//1
    upper=-(-b*10**6//1)
    assert upper-lower<=1
    print('p',p,'U active',u,'S+C in millionths',lower,upper)
for p,q in ((128,256),(256,64),(64,1)):assert intervals[p][0]>intervals[q][1]
assert all(intervals[p]==[1,1] for p in (1,2,4,8,16,32,512))
for k,items in menus.items():
    counts=Counter()
    for x in items:
        m=x['menu']
        assert 512 in m and 1 in m and not {128,64}.intersection(m)
        counts[256 if 256 in m else 'tie']+=1
    print(k,dict(counts))
    assert counts[256]==dict(lit=1,free=128)[k] and sum(counts.values())==256

# Rim half-angle bounds, the exact residual and the three counted dimensions.
assert 1-(2*F(22,7)/15)**2/2>F(29,32)
x=2*F(314,100)/14
assert 1-x*x/2+x**4/24<F(29,32)
assert (1+13*F(3,4))*2*F(22,7)/14<2*F(314,100)
assert F(13,14)**2+3*F(3,14)**2==1
d=4*F(3,14);u=F(4,14)**2/3;t=d*d+u
assert d==F(6,7) and t==F(16,21) and 64*u==3*t*t
print('Rim input, counted product and sharp panel bounds passed')
print('PASS')
