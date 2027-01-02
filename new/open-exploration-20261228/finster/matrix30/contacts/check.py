"""Combinatorial and algebraic replay, independent of the analytic shifted determinant estimate in 200."""
import sympy as s
from itertools import product,combinations
from fractions import Fraction as Q
assert __debug__
l=s.symbols('l')
base=s.Rational(7,50)*(1-6*l+l*l)
A=8+12*l;B=8+6*l
def gap(k):return base+1/(k/A+(10-k)/B)-s.Rational(47,50)
assert s.cancel(gap(4)-l*l*(4+21*l)/(25*(5+6*l)))==0
assert s.cancel(gap(10)-gap(0)-s.Rational(3,5)*l)==0
assert 8*Q('.01')**2>Q('.6')*Q('.01')**2
assert 180*9>24*11 and 90*Q('.09')**2>Q('.6')
def cover(E):
    labels=sorted({x//2 for e in E for x in e})
    for k in range(len(labels)+1):
        for slots in combinations(labels,k):
            for bits in product(range(2),repeat=k):
                S={2*i+b for i,b in zip(slots,bits)}
                if all(i in S or j in S for i,j in E):return S
    return None
edges=[(4*i,4*(i+1)) for i in range(4)]
disjoint=[(0,4),(2,6),(8,12),(10,14)]
for E,want in [(disjoint,4),(edges,2),([(0,4),(0,8),(0,12),(0,16)],1),
               ([(0,4),(0,5),(1,4),(1,5)],None)]:
    assert all(i//4!=j//4 for i,j in E)
    D=cover(E)
    assert (None if D is None else len(D))==want
    print('4-contact control',E,want)
    if D is None:continue
    # Assemble the 400-entry product with the lower values for the 4 pairs.
    t=Q(1,100);u=t*t;f=Q(7,50)*(1-6*u+u*u)
    h=[1/(8+(12 if i in D or i+1 in D else 6)*u) for i in range(0,20,2)]
    p=[0 if i in D else h[i//2]/sum(h)/(1 if (i^1) in D else 2) for i in range(20)]
    assert sum(p)==1
    def price(i,j):
        if i//2==j//2:return f+8+(12*u if i==j else 0)
        return Q(7,50)+Q(9,5)*t if (min(i,j),max(i,j)) in E else f
    L=sum(p[i]*p[j]*price(i,j) for i,j in product(range(20),repeat=2))
    assert L==f+1/sum(h) and (L>Q('.94'))==(want>=4)
    print('iid lower table',L,'gap',L-Q('.94'))
for n in range(4):assert Q(n,4)<1
assert Q('-.06')+Q('.14')*Q('.0001')<0
print('threshold and polynomial identities PASS')
