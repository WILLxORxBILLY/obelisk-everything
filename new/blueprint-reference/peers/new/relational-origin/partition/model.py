"""Exact adjacent-plane arithmetic for the transported partition."""
from collections import Counter

def Q(x):
    return (x & (x>>1) & 0x55555555).bit_count()&1

def B(x,y):
    return ((((x&0x55555555)<<1)|((x&0xaaaaaaaa)>>1))&y).bit_count()&1

def T(x,y):
    return y^x if B(x,y) else y

def spans(S):
    H={0}
    for v in S:
        H|={y^v for y in H}
    return H

def seeds(r):
    assert r>=4 and r%2==0
    return [1,2,4,8,5]+[x for i in range(4,r,2) for x in (1<<i,(2<<i)^1)]

def recipe(S):
    todo=list(S)
    have={x:None for x in S}
    for i,x in enumerate(todo):
        for y in todo[:i]:
            if x^y not in have and B(x,y):
                have[x^y]=x,y
                todo.append(x^y)
    return have

def blocks(r):
    # Unknown plus chart, but true one is the standard Q. Witnessed roles only.
    if r==2:
        return [(1,2)], [3]
    # basis of a minus subspace obtained as H + ... + H + anisotropic plane
    # in the final two hyperbolic planes, removing its orthogonal anisotropic mate
    if r>=6:
        u=3;v=5^8
        fresh=[(16,32),(48^u,48^v)]+[(1<<i,2<<i) for i in range(6,r,2)]
    else:
        fresh=[(1,2),(1,15)]
    marks=[3,13]+[x^3 for i in range(4,r,2) for x in (1<<i,2<<i)]
    return fresh,marks

def audit(r):
    n=1<<r
    V=range(1,n)
    def hat(x):
        return x+n*(1^Q(x))
    X=[x for x in V if not Q(x)]
    Y=[x for x in V if Q(x)]
    S=seeds(r) if r>2 else [1,2]
    gen=recipe(S)
    assert len(gen)==n-1
    assert len(spans(map(hat,S)))==(2*n if r>2 else n)
    for x,p in gen.items():
        if p is not None:
            assert hat(x)==hat(p[0])^hat(p[1])
    fresh,marks=blocks(r)
    assert all(not Q(a) and not Q(b) and B(a,b) for a,b in fresh)
    assert all(Q(x) for x in marks)
    for roster in [[x for p in fresh for x in p],marks]:
        assert [x for x in [0]+X if all(not B(x,v) for v in roster)]==[0]
    print('rank',r,'generators',len(S),'generated',len(gen),'plus choices',len(X)+1,
          'calibrating fresh hits',len(fresh),'single marks',len(marks))
    if r>6:
        return
    for x in V:
        for y in V:
            assert T(hat(x),hat(y))==hat(T(x,y))
        for d in [0]+X:
            v=2*n+d
            u=T(hat(x),v)
            e=u%(n)
            assert e==(d if Q(x)^B(d,x) else d^x) and not Q(e) and T(hat(x),u)==v
            for y in V:
                z=T(x,y)
                assert B(v,hat(y))==B(u,hat(z))==1^Q(y)^B(d,y)==1^Q(z)^B(e,z)
    if r>=4:
        u=2*n
        for x in [1,4,5]:
            u=T(hat(x),u)
        assert u==3*n

def banks():
    # Every rank-four bank. Compare its raw linear equations to full positive closure.
    V=range(1,16)
    choices=[x for x in range(16) if not Q(x)]
    out=Counter()
    for mask in range(1<<15):
        S=[x for x in V if mask>>(x-1)&1]
        good=[d for d in choices if all(Q(x)^B(d,x) for x in S)]
        if good:
            C=recipe(S)
            assert good==[d for d in choices if all(Q(x)^B(d,x) for x in C)]
            d=good[0]
            diff={v for v in range(16) if Q(v)==B(d,v) and all(not B(v,a) for a in S)}
            assert {e^d for e in good}==diff
        out[len(good)]+=1
    print('rank-four actor sets by compatible plus count',sorted(out.items()))

if __name__=='__main__':
    for r in range(2,11,2):
        audit(r)
    banks()
