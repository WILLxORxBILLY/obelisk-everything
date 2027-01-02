from math import isqrt
from fractions import Fraction
from functools import lru_cache
def three(t):
    for a in range(isqrt(t)+1):
        for b in range(isqrt(t-a*a)+1):
            c=isqrt(t-a*a-b*b)
            if a*a+b*b+c*c==t:return tuple(x for x in (a,b,c) if x)
@lru_cache(None)
def recipe(n):
    if n==1:return 1,(),0
    if n==2:return 2,(1,1),1
    t=n;parts=three(t)
    if parts is None:t=2*n;parts=three(t)
    assert parts is not None and 1<=len(parts)<=3 and sum(x*x for x in parts)==t
    assert all(1<=x<n for x in parts)
    # Induction: two independent uniform r_i states make r_i^2 equal amplitudes.
    for r in parts:
        recipe(r)
        assert Fraction(r*r,t)*Fraction(1,r*r)==Fraction(1,t)
    if t==2*n:
        assert 2*Fraction(1,t)==Fraction(1,n)
    return t,parts,1+sum(2*recipe(r)[2] for r in parts)+(n if t==2*n else 0)
# upper resource count here charges every conditional tensor-register operation and n pair mixers
twice=[];mx=0
for n in range(1,4097):
    t,p,c=recipe(n)
    if t==2*n:twice.append(n)
    mx=max(mx,c)
print('4096 exact recursive recipes; doubled',len(twice),'max charged count under declared addressing',mx)
print('7',recipe(7),'15',recipe(15),'28',recipe(28))
