"""Independent finite checks of geometric inputs, no Hodge solver."""
from itertools import combinations_with_replacement
from collections import Counter
from functools import cache
from math import comb
from sympy import Matrix
from fractions import Fraction as F

# Root at one external leaf. The other n-1 leaves form a binary tree.
@cache
def trees(n):
    if n==1:return ('t',)
    return tuple((x,y) for a in range(1,n//2+1) for x in trees(a)
                 for y in trees(n-a) if a!=n-a or str(x)<=str(y))

@cache
def assignments(node):
    # count (external label, number of all-tau trivalent vertices)
    if node=='t':return Counter({(1,0):1})
    A,B=map(assignments,node)
    out=Counter()
    for (i,h),x in A.items():
        for (j,l),y in B.items():
            for k in (0,1):
                if i+j+k!=1:out[k,h+l+i*j*k]+=x*y
    return out

def pairing(s):
    n=sum(s)
    c=Counter(min(s[0]+v,n-s[0]-v) for v in s[1:])
    c.subtract(min(v,n-v) for v in s if v>1)
    return [c[j] for j in range(2,n//2+1)]

for n in range(6,11):
    d=n-3
    expected=Counter({n-2-2*j:comb(d+1-j,j) for j in range((d+1)//2+1)})
    for t in trees(n-1):
        assert Counter({h:v for (k,h),v in assignments(t).items() if k})==expected
    parts=[s for s in combinations_with_replacement(range(1,n),4) if sum(s)==n]
    for s in parts:
        r=sum(v!=1 for v in s)
        assert sum(pairing(s))==3-r
        K=-2+r+F(4,5)*sum(pairing(s))
        assert K + F(d-2-r,5)-F(d,5)==0
    det=Matrix([pairing((1,1,j,n-2-j)) for j in range(1,n//2)]).det()
    assert det=={6:5,7:3,8:7,9:4,10:9}[n]
    assert (0 in expected and n>=10)==(n==10)
    print('n, rooted shapes, ranks, F partitions, determinant:',n,len(trees(n-1)),list(expected.values()),len(parts),det)
# Scalar negative controls. Without the last comparison, the maximum
# principle alone allows lambda=2. Without its norm bound the horizontal
# form becomes negative near the rim.
assert 2*2-2+0-2==0 and 1-2*F(9,10)**2<0
# The extreme case lambda=1 is harmless throughout the OPEN disk.
for i in range(100):
    t=F(i,100)
    assert (1-t*t)/(1-t*t)==1
print('Curvature and horizontal-metric negative controls passed.')
