"""Exact signed imbalance. Independent of labelled enumeration and runtime tables."""
from math import comb

def multinomial(counts):
    z=1;k=0
    for m in counts:
        z*=comb(k+m,m)
        k+=m
    return z

def delta(P,c):
    """Even minus odd prefixes ending at c on one complete cross component."""
    if len(P)!=len(c) or any(m<0 for m in c):
        raise ValueError('one nonnegative multiplicity per actor')
    single=[i for i,m in enumerate(c) if m & 1]
    half=[m//2 for m in c]
    if not single:
        total=sum(half)
        if not total:return 1
        top=sum(a for a,p in zip(half,P) if p)
        z,r=divmod(multinomial(half)*top,total)
        assert not r
        return z
    if len(single)==1:
        return multinomial(half) if P[single[0]] else 0
    if len(single)==2:
        i,j=single
        return (int(P[i])-int(P[j]))*multinomial(half)
    return 0

def blocks(P,c,components):
    """No cross comparisons between blocks. Ignore forced inert markers."""
    lens=[];z=1
    assert sorted(i for b in components for i in b)==list(range(len(c)))
    for b in components:
        idx=sorted(b)
        lens.append(sum(c[i] for i in idx))
        z*=delta([P[i] for i in idx],[c[i] for i in idx])
    return z*multinomial(lens)

if __name__=='__main__':
    from itertools import product
    from functools import cache
    from hashlib import sha256
    if not __debug__:raise RuntimeError('Enable Python assertions')
    def literal(P,colour,mask=None):
        # Independent recurrence on literal predecessors. The masks are
        # supplied only for the deliberate selective-marker negative test.
        @cache
        def signed(c):
            if not any(c):return 1,0
            if mask is not None and sum(c)==2 and c[0]%2:return 0,0
            even=odd=0
            for j,v in enumerate(c):
                if not v:continue
                prior=c[:j]+(v-1,)+c[j+1:]
                h=P[j];swap=0
                for i,t in enumerate(prior):
                    if i!=j and colour[i]==colour[j] and t&1:
                        h^=1
                        if i>j:swap^=1
                if not h:continue
                a,b=signed(prior)
                if swap:a,b=b,a
                even+=a;odd+=b
            return even,odd
        return signed
    for nmax,d in [(4,7),(6,2)]:
        seen=0
        for n in range(nmax+1):
            for P in product((0,1),repeat=n):
                f=literal(P,[0]*n)
                for c in product(range(d+1),repeat=n):
                    a,b=f(c)
                    assert a-b==delta(P,c),(P,c,a,b)
                    seen+=1
                f.cache_clear()
        print('Complete cross, actors 0..%d, counts 0..%d, exact comparisons %d'%(nmax,d,seen))
    seen=0
    C=[[1,4],[0,2],[3]]
    colour=[1,0,1,2,0]
    for P in product((0,1),repeat=5):
        f=literal(P,colour)
        for c in product(range(4),repeat=5):
            a,b=f(c)
            assert a-b==blocks(P,c,C)
            seen+=1
        f.cache_clear()
    print('Three components, counts 0..3, exact comparisons',seen)
    P=(1,0,1,0);f=literal(P,[0]*4)
    assert f((2,2,2,2))==(28,16)
    assert delta(P,(2,2,2,2))==12
    print('ABCD terminal verified 28 positive, 16 negative, signed difference 12')
    # Direct all-size certificate agrees with explicit quartet scaling.
    for n in (8,128,2048):
        P=[1,0]*(n//2);c=[2]*n
        z=delta(P,c)
        from math import factorial
        assert 2*z==factorial(n)
        b=z.to_bytes((z.bit_length()+7)//8,'big')
        print('Paired n',n,'bits',z.bit_length(),'unsigned big-endian magnitude SHA-256',sha256(b).hexdigest())
    P=(1,0); c=(1,2)
    assert delta(P,c)==1 and literal(P,[0,1])(c)==(0,0)
    P=(1,1,0);c=(2,2,2)
    assert delta(P,c)==4 and literal(P,[0]*3)(c)==(6,2)
    assert literal(P,[0]*3,True)(c)==(4,1)
    print('Negative controls. Missing edge 1 to 0. Selective cut 4 to 3.')
