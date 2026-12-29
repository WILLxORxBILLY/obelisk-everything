"""Enumerate all cyclic binary three-tensors with unit in dimensions two and four."""
from collections import Counter
from itertools import product

def dual(x):
    # swap e with f and similarly each remaining symplectic pair
    return ((x&0x5555)<<1) | ((x&0xaaaa)>>1)

def B(x,y):
    return (dual(x)&y).bit_count()&1

def orbit(t):
    a,b,c=t
    return min((a,b,c),(b,c,a),(c,a,b))

def enumerate_laws(d):
    inds=range(d)
    basis=[1<<i for i in inds]
    triples=list(product(inds,repeat=3))
    slots=sorted({orbit(t) for t in triples if min(t)})
    cases=0
    answers=Counter()
    for flags in product((0,1),repeat=len(slots)):
        cube=dict(zip(slots,flags))
        def form(i,j,k):
            p,q,r=orbit((i,j,k))
            return B(1<<q,1<<r) if p==0 else cube[p,q,r]
        constants=[[dual(sum(form(i,j,k)<<k for k in inds)) for j in inds] for i in inds]
        def mul(x,y):
            t=0
            for i in inds:
                if x>>i&1:
                    for j in inds:
                        if y>>j&1:
                            t ^= constants[i][j]
            return t
        if any(mul(constants[i][j],basis[k])!=mul(basis[i],constants[j][k])
               for i,j,k in triples if min(i,j,k)): continue
        cases+=1
        def invariant(u):
            def turn(x):
                return x^u if B(x,u) else x
            return all(mul(turn(x),turn(y))==turn(mul(x,y)) for x,y in product(basis,repeat=2))
        assert not invariant(1)
        assert all(B(mul(x,y),1)==B(x,y) for x,y in product(basis,repeat=2))
        flip=0
        for x in range(2,1<<d,4):
            flip |= B(mul(mul(x,x),x),1) << (x//4)
            assert B(mul(mul(x^1,x^1),x^1),1)!=B(mul(mul(x,x),x),1)
        marked=all(invariant(u) for u in range(4,1<<d,4))
        answers[marked,flip]+=1
        if marked:
            g=2^B(mul(mul(2,2),2),1)
            assert mul(g,g)==0
            for x,y in product(range(1<<d),repeat=2):
                r,s=B(x,g),B(y,g)
                a,b=x^r,y^s
                assert mul(x,y)==(r*s ^ (b if r else 0) ^ (a if s else 0) ^ (g if B(a,b) else 0))
    assert sum(n for (marked,_),n in answers.items() if marked)==2
    print('dimension',d,'cyclic tensors',1<<len(slots),'associative',cases,
          'equivariant with origin alone',0,'with positive partner',2,
          'distinct half-choices',len({k for _,k in answers}))

if __name__=='__main__':
    for d in (2,4): enumerate_laws(d)
