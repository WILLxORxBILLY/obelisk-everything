"""Exact tests of the two-family obstruction and its active score extension."""
from fractions import Fraction as F
import numpy as np
from itertools import product
assert __debug__
eq=np.array_equal
for n in range(2,33):
    for k in range(1,2*n):
        scores=[]
        for u,v in product([0,1],repeat=2):
            a=sorted([u]*n+[v]*n,reverse=True)
            scores.append(sum(a[:k])+sum(1-i for i in a[k:]))
        assert max(scores)==max(k,2*n-k,2*n-abs(k-n))
print('all ranks, dimensions 4 to 64, equal multiplicity bound PASS')
# The input tags are chosen as purifications with the exact desired overlap.
# Two channels use the tag span isometry onto the respective matched vectors.
I=np.eye(16,dtype=np.int64)
E=I[:,7:9]
for a,b,c in [(0,1,1),(7,24,25),(20,99,101),(3,4,5),(1,0,1)]:
    assert a*a+b*b==c*c
    V=c*I
    V[7:9,7:9]=[[a,-b],[b,a]]
    f=F(7*c+a,8*c)
    P=I[:,:8]@I[:,:8].T
    Q=V@P@V.T
    assert eq(Q@Q,c*c*Q) and Q.trace()==8*c*c
    for s in (slice(0,8),slice(8,16)):
        W=c*I[:,s];B=V[:,s]
        assert eq(W.T@W,c*c*np.eye(8,dtype=int)) and eq(B.T@B,W.T@W)
        assert F(int((B*W).sum()),8*c*c)==f
    # Common hidden input density e e^T scaled by 2c.
    X=E@np.array([[c+b,-a],[-a,c-b]])@E.T
    assert eq(X@X,2*c*X) and np.trace(X)==2*c
    assert eq((c*c*P-Q)@X,c*b*X)
    # Fixed U rotates each projector onto P then sends the 16 pass
    # directions into visible zero, respecting hidden sector.
    L=[(i,7 if i<8 else 8) for i in range(16)]
    perm={x:(0,i) for i,x in enumerate(L)}
    for half in (0,1):
        free=[(i,j) for i in range(16) for j in range(16) if j//8==half and (i,j) not in perm]
        target=[(s,j) for s in range(1,16) for j in range(16) if j//8==half]
        assert len(free)==len(target)
        perm.update(zip(free,target))
    assert len(set(perm.values()))==256
    U=np.zeros((256,256),dtype=np.int64)
    for (i,j),(s,l) in perm.items():
        assert j//8==l//8
        U[16*s+l,16*i:16*i+16]=(c*I if i<8 else V.T)[j]
    assert eq(U.T@U,c*c*np.eye(256,dtype=int))
    score=0;total=0*P
    for i in range(16):
        A=U[:,16*i:16*(i+1)]
        score+=int(np.trace(A[:16]@X@A[:16].T))
        B=c*c*P if i<8 else Q
        out=(A@B@A.T).reshape(16,16,16,16).trace(axis1=0,axis2=2)
        total+=out
    assert eq(total,16*c**4*P)
    h=F(score,16*2*c**3)
    assert h==F(c+b,2*c)
    assert (8*f-7)**2==4*h*(1-h)
    print('tag overlap',f,'clean balanced score',h,'global envelope',max(h,F(15,16)),'complements, U, output PASS')
# Strict threshold comparison without rounding or floating-point trig.
def protect(u,h):
    return h>F(15,16) and 8*u>7 and (8*u-7)**2>4*h*(1-h)
for i in range(1001):
    f=F(i,1000)
    assert protect(f,F(1))==(i>875)
    assert protect(f,F(49,50))==(i>910)
    assert not protect(f,F(15,16))
print('3003 comparisons at two sharp transitions and sealed-level equality PASS')
