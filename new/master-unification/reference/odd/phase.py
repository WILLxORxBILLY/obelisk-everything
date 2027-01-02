"""Independent common-phase twirl by real rotations, without phase eigenvectors."""
from math import comb
from fractions import Fraction as F
from collections import Counter
import numpy as np
assert __debug__
# Restricted difference of the two parity sectors on t active pairs.
# Direct integral over all angles, using cos^p sin^q moments, matrix scaled by 2^t.
for t in range(1,9):
    vals=[]
    for j in range(t+1):
        if j%2 or (t-j)%2:
            vals.append(0)
        else:
            a,b=j//2,(t-j)//2
            z=F(comb(2*a,a)*comb(2*b,b)*2**t,4**(a+b)*comb(a+b,a))
            assert z.denominator==1
            vals.append(z.numerator)
    u=range(1<<t)
    D=np.array([[vals[(x^y).bit_count()]*(-1)**((x&y).bit_count()) for y in u] for x in u],np.int64)
    D2=D@D
    assert np.array_equal(D2@D,(1<<(2*t))*D) and D.trace()==0
    rank=int(D2.trace())>>(2*t)
    assert rank==(0 if t%2 else comb(t,t//2))
    print('hot pairs',t,'twirled parity rank',rank)
# Message tradeoff via independent dynamic programming on 64 cold and 64 hot cosets.
for m in range(1,10):
    for z in [F(1,2**m),F(comb(2*m,m),4**m)]:
        a=[0]
        for j in range(128):
            bonus=(2*z if j<64 else 0)
            a=[max(a[i-x]+[0,1,1+bonus][x] for x in range(3) if i>=x and i-x<len(a)) for i in range(len(a)+2)]
        assert all(v==min(i,128)+min(64,max(0,i-128))*2*z for i,v in enumerate(a))
print('m = 1 through 9, two continuous phase menus, all message budgets through 256')
