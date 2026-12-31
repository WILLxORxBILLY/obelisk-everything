"""Two reversible join layouts. Leaves are positive integers, branches are tuples."""
from law import support,B,Q
from functools import cache
from itertools import product
from math import comb
from random import Random

@cache
def members(r):
    X,Y,E=support(r)
    R={z:[a for a in Y if B(a,z)] for z in Y}
    return X,Y,E,R

@cache
def counts(r,h):
    s=1<<(r//2)
    k=s*(s+2)//4
    ell=k-s
    return [0]+[comb(2*n-2,n-1)//n*k**n*ell**(n-1) for n in range(1,h+1)]

def width(r,h):
    X,Y,_,_=members(r)
    P=len(Y)*sum(counts(r,h))
    return P,(P+len(X)).bit_length(),(r<<h)

def inspect(r,t):
    """Return root, number of fresh pairs, and zero-based rank there."""
    X,Y,E,R=members(r)
    if isinstance(t,int):
        if t not in X:
            raise ValueError('invalid leaf')
        return t,0,0
    a,i,u=inspect(r,t[0])
    b,j,v=inspect(r,t[1])
    if not B(a,b) or bool(i)!=bool(j):
        raise ValueError('silent or mixed')
    z=a^b
    if not i:
        return z,1,E[z].index(a)
    n=i+j
    C=counts(r,n)
    # left size, left root, left rank, right rank
    off=len(R[z])*sum(C[d]*C[n-d] for d in range(1,i))
    return z,n,off+(R[z].index(a)*C[i]+u)*C[j]+v

def expand(r,z,n,w):
    X,Y,E,R=members(r)
    C=counts(r,n)
    assert 0<=w<C[n]
    if n==1:
        a=E[z][w]
        return (a,z^a)
    for i in range(1,n):
        j=n-i
        total=len(R[z])*C[i]*C[j]
        if w<total:
            u,v=divmod(w,C[j])
            b,u=divmod(u,C[i])
            a=R[z][b]
            return expand(r,a,i,u),expand(r,z^a,j,v)
        w-=total
    raise AssertionError('block')

def encode(r,h,t):
    X,Y,_,_=members(r)
    z,n,w=inspect(r,t)
    if not n:
        return X.index(z)+1
    if n>h:
        raise ValueError('horizon')
    C=counts(r,h)
    return 1+len(X)+Y.index(z)*sum(C)+sum(C[:n])+w

def decode(r,h,code):
    X,Y,_,_=members(r)
    if 1<=code<=len(X):
        return X[code-1]
    C=counts(r,h)
    z,w=divmod(code-1-len(X),sum(C))
    if not 0<=z<len(Y):
        raise ValueError('blank or out of bounds')
    for n in range(1,h+1):
        if w<C[n]:
            return expand(r,Y[z],n,w)
        w-=C[n]
    raise AssertionError('code')

def J(r,h,a,b):
    try:
        return encode(r,h,(decode(r,h,a),decode(r,h,b)))
    except ValueError:
        return 0

def S(r,h,p):
    try:
        t=decode(r,h,p)
        if isinstance(t,tuple):
            return tuple(encode(r,h,c) for c in t)
    except ValueError:
        pass
    return 0,0

def shear(r,h,a,b,p,split=False):
    for op in ([1,0] if split else [0,1]):
        if op:
            x,y=S(r,h,p)
            a,b=a^x,b^y
        else:
            p^=J(r,h,a,b)
    return a,b,p

def slots(t,h):
    if isinstance(t,int):
        return (t,)+(0,)*((1<<h)-1)
    assert h>0
    return tuple(z for p in zip(*(slots(c,h-1) for c in t)) for z in p)

def unweave(v):
    if not any(v[1:]):
        assert v[0]
        return v[0]
    return tuple(unweave(v[k::2]) for k in (0,1))

def check(r,h,code):
    t=decode(r,h,code)
    assert encode(r,h,t)==code
    a,b=S(r,h,code)
    assert a and b and J(r,h,a,b)==code
    assert shear(r,h,a,b,0)==(0,0,code)
    assert shear(r,h,0,0,code,True)==(a,b,0)
    v=slots(t,h)
    assert unweave(v)==t
    for k in [0,1]:
        assert slots(t[k],h)==v[k::2]+(0,)*(1<<(h-1))

def audit(r,h):
    X,Y,E,R=members(r)
    P,w,wide=width(r,h)
    C=counts(r,h)
    s=1<<(r//2)
    assert len(X)>2**(r-1) or r==2
    for group,threshold in ((X,4),(Y,6)):
        if r>=threshold:
            A={x:{t for t in group if B(x,t)} for x in group}
            assert all(not A[x].isdisjoint(A[y]) for x in group for y in group)
    if r==4:
        for a,b in product(X,repeat=2):
            mid=[w for w in X if B(a,w) and B(b,w)]
            assert mid and (a==b or len(mid)==2-B(a,b))
            if B(a,b):
                assert all(B(a^w,b^w) for w in mid)
        for a,b in product(Y,repeat=2):
            if a==b or B(a,b):
                assert any(B(a,w) and B(b,w) and B(a^w,w) and B(b^w,w) for w in Y)
    if r<=6:
        assert set((inspect(r,t)[0],inspect(r,t)[2]) for t in product(X,repeat=2)
                   if B(*t))==set(product(Y,range(C[1])))
        for n in range(2,h+1):
            for z in Y:
                assert C[n]==sum(C[i]*C[n-i] for i in range(1,n) for y in Y if B(y,z))
    rng=Random(20261231+r)
    codes=set()
    for j,z in enumerate(Y):
        for n,c in enumerate(C):
            if c:
                for b in (0,c-1):
                    codes.add(len(X)+j*sum(C)+sum(C[:n])+b+1)
    codes.update(rng.randrange(P)+len(X)+1 for _ in range(1000))
    for code in sorted(codes):
        check(r,h,code)
    for _ in range(1000):
        state=tuple(rng.randrange(1<<w) for _ in range(3))
        assert state==shear(r,h,*shear(r,h,*state),True)
    print('rank',r,'through',h,'cherries | per root',C[1:],'| parents',P,
          '| bits dense',w,'interleaved',wide,'| boundaries and samples',len(codes))

if __name__=='__main__':
    for r in (2,4,6,8,10):
        audit(r,5)
    for r,h in ((2,5),(4,3),(6,2)):
        X,Y,E,R=members(r)
        P,w,wide=width(r,h)
        for code in range(len(X)+1,len(X)+P+1):
            check(r,h,code)
        print('Exhaustive inversions',r,h,P)
    # All submitted pairs including invalid, blank, fresh and oversized at rank four h=2.
    for x,y in product(range(512),repeat=2):
        p=J(4,2,x,y)
        out=shear(4,2,x,y,0)
        assert out==((0,0,p) if p else (x,y,0))
        assert shear(4,2,*out,True)==(x,y,0)
    print('Every nine-bit pair passed both data shears including refusals.')
    assert width(6,5)==(26050010246960,45,192)
