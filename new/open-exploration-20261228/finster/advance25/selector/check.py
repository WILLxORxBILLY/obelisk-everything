"""No numerical tolerances. Output CSV regenerated in memory."""
from math import comb,prod
from io import StringIO
from pathlib import Path
from itertools import combinations
from flint import fmpz_mat
import sys
assert __debug__

def v(x):
    assert x
    return (x&-x).bit_length()-1

def nodes(m,b):
    return [2**(m+1-i)-2**i for i in range(b,m+2-b)]

def B(m):
    # multiplication by y-z followed by addition of the next Newton term
    p=[1]
    for i,z in enumerate(nodes(m,1),1):
        p=[u-z*w for u,w in zip([0]+p,p+[0])]
        p[0]+=2**(i*(i-1)//2)
    return p

def test(m,l):
    # exact strict hook test. Long intervals are safe by the valuation bound.
    s=m-2*l-1
    assert s>0
    h=2*m
    L=h.bit_length()-1
    # u>2m has v(u)<=u/2<u-s+1, so only a maximum at u<=2m can cause failure
    A=max((s-r-1).bit_count()-l*r for r in range(min(s,L+1)))
    D=min((s+r).bit_count()+l*r for r in range(L+1))
    return A-D<l

def loss(m):
    return next((2*l for l in range(1,m//2) if test(m,l)),m-1)

def V(t):
    return prod(y-x for x,y in combinations(t,2))

def checkdet(m,l,T,p):
    b=l+1
    z=nodes(m,b)
    assert len(z)==len(T)+1
    A=[]
    for u in z:
        a=0
        for c in p[::-1]:a=a*u+c
        A.append([(1+u)**t for t in T]+[a])
    # v of unscaled determinant
    d=int(fmpz_mat(A).det())
    expected=v(V(z))+v(V(T))-sum(j-j.bit_count() for j in range(len(T)))+b*l
    assert v(d)==expected,(m,l,T,v(d),expected)

def run():
    data=StringIO()
    print('m,lower_all_lengths,upper_2m,exact_positive_2m',file=data)
    for m in range(1,4097):
        d=loss(m)
        a=1
        while a*a<(2*m).bit_length()-1:a+=1
        assert d<=4*a
        print(m,m-d,m+1 if m>1 else 1,(m+1 if m>1 else 1) if m<=10 else '',sep=',',file=data)
    path=Path('support.csv')
    if '--write' in sys.argv:path.write_text(data.getvalue())
    assert path.read_text()==data.getvalue()
    n=0
    for m in range(4,23):
        p=B(m)
        for l in range(1,m//2):
            b=l+1
            s=m-2*l-1
            w=b*(m-b)
            assert v(p[s])+b*s==w
            assert all(not c or v(c)+b*i>=w+(i>s) for i,c in enumerate(p))
            if not test(m,l) or 2*l!=loss(m):continue
            for T in [range(s),range(0,2*s,2),range(2*m-s+1,2*m+1),range(2*m+9,2*m+s+9)]:
                checkdet(m,l,T,p)
                n+=1
    print('Newton coefficients through m=22, direct determinants',n)
    print('m=1..4096 exact hook certificates, maximum certified losses',max(loss(m) for m in range(1,4097)))
    # Illustrate a genuine failure of strict hook test on a legal diagram
    for k in range(8,80):
        l=1
        while 2*(l+1)**2<=k:
            assert not test(2**k,l)
            l+=1
    print('One-row obstruction through 2^79')
if __name__=='__main__':run()
