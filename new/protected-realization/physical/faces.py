"""Whole-turn activation criterion. Exact binary certificates."""
from aperture import *
from compiler import ref
from collections import Counter
pairs=list(combinations(E,2))
def wedge(u,v):
    return sum((int(bool(u&i) and bool(v&j))^int(bool(u&j) and bool(v&i)))<<n for n,(i,j) in enumerate(pairs))
def faces():
    for u in V:
        for v in range(u+1,256):
            if u and u^v>v:yield u,v
def coeff(f):
    return sum((f(i)^f(j)^f(i^j)^f(0))<<k for k,(i,j) in enumerate(pairs))
def close():
    # Pullbacks of s by all prefixes until their polar parts span the exterior square.
    levels=[([],list(range(256)))]
    basis=Basis()
    witness=[]
    for w,images in levels:
        for a in E:
            y=[images[T(a,x)]^(P(a,x)&256) for x in V]
            v=coeff(lambda x:y[x]>>8)
            if basis.add(v):
                levels.append(([a]+w,y))
                witness.append(([a]+w,v))
    assert len(witness)==28
    cache={tuple(u):r for u,r in levels}
    for w,v in witness:
        for x in V:
            y=x
            for a in w:y=P(a,y)
            assert y==cache[tuple(w)][x]
    print('28 polar directions; word lengths',sorted(Counter(len(w) for w,_ in witness).items()))
    return witness

# Eight auxiliary Boolean coordinates on the 256 grades, built as y cubed
# in a fixed polynomial basis. Only the binary incidence properties matter.
def mul(u,v):
    r=0
    while v:
        if v&1:r^=u
        v>>=1
        u<<=1
        if u&256:u^=0x11d
    return r
def aux(x):return mul(mul(x,x),x)
def audit():
    for a in E:
        b=next(b for b in A if B(a,b))
        for u,v,s in product((0,1),repeat=3):
            r=P(a,(a*u)^(b*v)^(s*256))
            assert (r&255)==(a*(u^v))^(b*v)
            assert (r>>8)==s^(u&v)^(v&eta(a,b))
    assert [P(1,x) for x in range(4)]==[0,1,3,258]
    # Single omission of y0*y1. All other pair bits vanish throughout.
    for s in range(2):
        for x in range(4):assert ref(x|s<<8)>>10==ref(P(1,x|s<<8))>>10==0
    # The full chart stores a nonlinear bit on exactly one vertex.
    assert [ref(i)>>9 for i in range(4)]==[0,0,0,1]
    assert [ref(P(1,i))>>9 for i in range(4)]==[0,0,1,0]
    for i in range(4):assert ref(i)>>10==ref(P(1,i))>>10==0
    w=close()
    wd={}
    for u,v in faces():
        k=wedge(u,v)
        assert k and k not in wd
        wd[k]=(u,v)
        t=next(z for z,f in w if parity(f&k))
        y=[0,u,v,u^v]
        for a in t:y=[P(a,g) for g in y]
        assert reduce(int.__xor__,y)==256
    assert len(wd)==10795
    assert all((1<<i) in wd for i in range(28))
    assert (1<<pairs.index((1,2)) ^ 1<<pairs.index((4,8))) not in wd
    assert all(len({aux(x)^aux(x^a) for x in V})==128 for a in range(1,256))
    assert len({mul(i,j) for i in range(1,256) for j in range(1,256)})==255
    print('10795 distinct planes, every signature exposed by an eight-letter-alphabet word')
    print('255 nonzero differences; 128 distinct pairs per row for eight redundant bits')
    # Gray-order echo, retaining the first product, erasing three by differences.
    for i in range(4):
        history=[i^c for c in (0,1,3,2)]
        assert sorted(history)==list(range(4))
        f,g,h,k=(int(x==3) for x in history)
        u,v=i&1,i>>1
        assert (f,g^f^v,h^f^v^u^1,k^f^u)==(u&v,0,0,0)
    print('phase-balanced four-call extraction, all scratch signs zero')
if __name__=='__main__':audit()
