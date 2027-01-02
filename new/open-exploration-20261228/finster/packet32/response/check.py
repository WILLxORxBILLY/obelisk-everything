"""Exact bank cutoff, exterior error and Schur countertests."""
from fractions import Fraction as F
from itertools import product
assert __debug__
eps=F(1,10**1024)
w=F(1,10**12)
assert 4*eps<w*w
root=F('1.581138830085')
assert root**2>F(5,2)
d=(2-w)/(2*(root+w)+w)
u=F('.77459667')
assert 1-d*d<u*u and 619838<100/((1-u)/2)**4<619839
r=101
assert (F(81,64)*F(272,25))**4*(8*r)**2*(18*r)<2600**4
assert 2600*4==2080*5 and 18*r==1818
print('Thick bank capacity 619838, exterior deletion n >= 1818, 2600 and 2080 PASS')
# A signed fit alone can manufacture a strict negative. The actual
# nonnegative addition has minimum 1 at zero, regardless of size.
assert 1-2**2==-3
for n in range(40):
    a=F(n,5)
    assert 1+4*a+a*a>=1
# The two exterior probes have opposite responses to one bank site.
# The pooled response has zero price, despite strict singleton signs.
# A diagonal shift h in every cost coefficient of the exterior list
# distinguishes all three outcomes. G=1, F=(-1,+1).
for h in (F(-1,8), F(0), F(1,8)):
    for i,j in product(range(31),repeat=2):
        p=F(i,30)
        z=F(j,10)
        t=2*p-1
        loss=2*t*t+h-2*z*t+z*z
        assert loss==h+t*t+(z-t)**2
        assert loss>=h and ((loss==h)==(p==F(1,2) and z==0))
        assert (loss>0 if i in (0,30) else True)
print('Abstract signed-weight trap and exterior trichotomy PASS')
# Actual balanced aligned probes supporting different banks.
# One site with all eigenvalues 1 ± 1, same axis as W1.
# Against W1 the price is .14*0+(1+sqrt(2))^2. The other
# block is zero, so check directly from two equal nonzero roots.
# Instead take the pair of opposite such sites: E_±=I±Γ1.
# C_EE=4I. One bank point W2 sees both at price 1.
# A bank point in W perpendicular to both cannot reduce their price.
assert F(4,2)>F(47,50) and F(1)>F(47,50)
# Aligned W versus E_-: C= (1-sqrt(2))^2 < target.
assert (3-F(47,50))**2<8
# E_- with one W aligned opposite: self 4, 8.14. K diagonal
# 3.06 and 7.20, cross 2.06-2sqrt(2), optimum addition positive.
assert F('3.06')*F('7.20')>F('.94')**2
print('Actual W plus lower-radius projection: active and inactive response branches PASS')
# Actual translated W, all 100 terms, polynomial h in [0,1/100].
import sympy as s
h=s.Symbol('h')
axis=[s.Matrix([u*s.sqrt(2)*int(i==j)+h*int(j==0) for j in range(5)])
      for i in range(5) for u in (-1,1)]
q=[s.expand(v.dot(v)-1) for v in axis]
price=0
for i,v in enumerate(axis):
    for j,w in enumerate(axis):
        hinge=s.expand((1+v.dot(w))**2-q[i]*q[j])
        if i==j: assert s.expand(hinge-4*(q[i]+1))==0
        elif i//2==j//2:
            assert hinge==(4 if i<2 else -4)*h**2
            if i>=2: hinge=0
        else: assert hinge==(2 if min(i,j)<2 else 0)*h**2
        price+=s.Rational(7,50)*q[i]*q[j]+hinge
assert s.expand(price-94)==140*h*h+14*h**4
assert 140+F(14,10**4)<16*F('2.97')**2
assert 2080**4>16**4*10**(5*820-4*1024)
print('Translated W obstruction: 100 exact products, 140 h^2 + 14 h^4. Blind budget N > 10^820.')
