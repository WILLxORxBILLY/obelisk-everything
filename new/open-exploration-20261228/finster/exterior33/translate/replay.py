"""Independent directed Arb reader for all three boundary trials at exactly h=10^-512."""
from flint import arb,ctx
from fractions import Fraction as F
from itertools import product
from math import prod
from pathlib import Path
import csv
ctx.prec=5500
assert __debug__
def q(x):
    y=F(x)
    return arb(y.numerator)/y.denominator
h=arb(1)/10**512
for row in csv.DictReader(Path('trials.csv').read_text().splitlines()):
    tag=row['trial']
    d=tag=='eight'
    n=16 if d else 10
    a=q('2.5') if d else q(2)
    g=a-1
    ref=a.sqrt()
    dr=h if d else -h
    z=((ref+dr)**2-1).sqrt()
    r=q('0.5').sqrt() if d else -(a/(5 if tag=='five' else 1)).sqrt()
    s=(z*z-g)/(r*z+(1 if d else -1)*(r*r*z*z+(g-r*r)*(z*z-g)).sqrt())
    assert s>0 and s<6*h
    V=[tuple(q(i)/q(2).sqrt() for i in b) for b in product((-1,1),repeat=5) if prod(b)==1] if d else [
        tuple(k*int(i==j)*ref for i in range(5)) for j in range(5) for k in (-1,1)]
    t=[-r if tag=='five' and i%2==1 else r if tag=='five' else v[0] for i,v in enumerate(V)]
    T=[g.sqrt()*(1+s*s).sqrt()+x*s for x in t]
    p=[q(1)/n-(q('.56')*g+q(16)/n)*g.sqrt()*x*s/(8*a) for x in t]
    assert all(x>0 for x in p) and sum(p).contains(1)
    ids=[i for i,x in enumerate(t) if (x-r).contains(0)]
    assert len(ids)==int(row['marked'])
    for i,y in enumerate(T):
        if i in ids:assert (y-z).contains(0)
        elif d:assert 1<y*y<g
        else:assert g<y*y<q('1.5')
    m=sum(p[i]*(2+T[i]**2) for i in ids)
    price=arb(0)
    for i,j in product(range(n),repeat=2):
        L=sum(x*y for x,y in zip(V[i],V[j]))-g
        H=1+L+T[i]*T[j]
        A=T[i]*T[j]
        hinge=H**2-A**2
        if (L+1).contains(0):
            assert hinge.contains(0)
            hinge=arb(0)
        elif hinge<0: hinge=arb(0)
        else: assert hinge>0
        price+=p[i]*p[j]*(q('.14')*A**2+hinge)
    ratio=(price-q('.94'))/(h*h*m*m)
    assert abs(ratio-q(row['compact_coefficient']))<arb(1)/10**500
    print(tag,'at h=10^-512 within 10^-500 of',row['compact_coefficient'])
print('Independent Lorentz pair reader, 5500-bit outward enclosures PASS')
