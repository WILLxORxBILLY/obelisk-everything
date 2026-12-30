"""Exact endpoint and lift checks on the original twelve sign slots."""
from collections import Counter
from itertools import product, combinations
from fractions import Fraction as F
from math import comb
if not __debug__: raise RuntimeError("Use assertions")

n=12
def view(w):
    return tuple((-1)**((w & (73 << j)).bit_count()) for j in range(3))
def W(w):return n-2*w.bit_count()
def ccount(w):return (w >> 9).bit_count()
def t(w):return w ^ (7 << 9)
words=range(1<<n)
fibres={v:[w for w in words if view(w)==v] for v in product([1,-1], repeat=3)}
moved=0
for v,B in fibres.items():
    hist=Counter(w.bit_count() for w in B)
    nr=v.count(-1)
    assert len(B)==512 and sorted(hist)==list(range(nr,nr+10))
    counts=Counter((hist[k],k%2) for k in hist)
    bound=2*sum(h*min(counts[h,0],counts[h,1]) for h in set(hist.values()))
    assert bound==(216 if nr in [0,3] else 0)
    moved+=bound
    print('visible signs',v,'endpoint counts',*[hist[i] for i in sorted(hist)],'maximum pivots',bound)
    old={};new={}
    for w in B:
        assert t(t(w))==w and view(t(w))==v and (w.bit_count()^t(w).bit_count())&1
        j=ccount(w)
        old.setdefault(W(w),set()).add(W(t(w)))
        key=(W(w),j>=2)
        h=(((n-W(w))//2-nr)%2)+2*(j>=2)
        assert j==h and W(t(w))==W(w)-6+4*h
        new.setdefault(key,set()).add(W(t(w)))
    assert max(map(len,old.values()))==2 and max(map(len,new.values()))==1
    assert max(abs(sum((-1)**(w.bit_count()+(w&mask).bit_count()) for w in B)) for k in (0,1,2,4)
               for mask in (sum(1<<z for z in A) for A in combinations(range(n),k)))==0
print('deterministic reversible endpoint maximum pivot fraction',F(moved,len(words)))
# The three predictions used here differ in only the two linear test coordinates.
d=Counter()
for a in product(range(2),repeat=n+1):
    m1=sum(a[k]*comb(n,k)*(n-2*k) for k in range(n+1))
    m2=sum(a[k]*comb(n,k)*((n-2*k)**2-n) for k in range(n+1))
    assert (m1==m2==0)==all(a[i]==a[i%2] for i in range(n+1))
    d[(m1==0,m2==0)]+=1
print('endpoint tests including constants',sorted(d.items()))
# At v=+++ compute loss moments on a representative augmented fibre.
for key in (False,True):
    B=[w for w in fibres[(1,1,1)] if (ccount(w)>=2)==key]
    assert F(sum((-1)**((w>>9)&1) for w in B),len(B))==(F(-1,2) if key else F(1,2))
print('majority lift predicts the next endpoint, reveals singleton bias of magnitude 1/2')
print('PASS')
