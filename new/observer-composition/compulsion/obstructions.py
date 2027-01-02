"""Independent exact certificates below index 960, conditional only on listed maximal subgroups."""
from roots import *
from sympy.combinatorics import Permutation, PermutationGroup
from random import Random

V=range(256);axes=BANKS['E']
TBL={a:np.array([T(a,v)for v in V]) for a in CHARGED}
pairs=[(6,33),(9,18),(105,106),(151,255)]
def order(ms):
    return PermutationGroup([Permutation(m.tolist()) for m in ms]).order()
def spin(a,k):
    # Independent evaluation of the two exterior matrices in the peer hyperbolic coordinates.
    bits=[i for i in range(8) if i.bit_count()%2==k]
    enc=[sum((1<<(j^f)) for (e,h),j in zip(pairs,bits) for f,v in [(0,h),(15,e)] if B(x,v))for x in V]
    dec={y:x for x,y in enumerate(enc)}
    def gamma(b,y):
        z=0
        while y:
            j=(y&-y).bit_length()-1;y&=y-1
            for i,(e,h) in enumerate(pairs):
                if B(b,e if (j>>i)&1 else h):z^=1<<(j^(1<<i))
        return z
    return np.array([dec[gamma(1,gamma(a,y))] for y in enc])
def spaces():
    L={(0,)}
    for _ in range(4):
        L={tuple(sorted(s+tuple(a^x for x in s))) for s in L for a in V if a>s[-1]
           and not Q(a) and all(not B(x,a) and a<=a^x for x in s)}
    U=set(min(L))
    return [{w for w in L if (len(U.intersection(w)).bit_length()-1)%2==i}for i in range(2)]
def orbits(ms,A):
    left=set(A);sizes=[]
    while left:
        q=[left.pop()]
        for w in q:
            for m in ms:
                z=tuple(sorted(int(m[x]) for x in w))
                assert z in A
                if z in left:left.remove(z);q.append(z)
        sizes.append(len(q))
    return sorted(sizes)
def bad(m):
    # Determine relative orientations from preservation of the recovered Gram matrix.
    signs={1:1}
    q=[1]
    for x in q:
        for y in sector(x):
            s=signs[x]*ip(x,y)*ip(m[x],m[y])
            if y not in signs:signs[y]=s;q.append(y)
            assert s==signs[y]
    assert len(q)==120 and all(signs[x]*signs[m[x]]==-1 for x in q)
    return [int(m[x]) for x in axes]
def parabolic():
    # A singular point, then a singular four-space and its image by a family swap.
    X=[TBL[a] for a in CHARGED if not B(6,a)]
    yield [x[X[0]] for x in X[1:]]
    m=[]
    for i,j in permutations(range(4),2):
        e,f=pairs[i];h,k=pairs[j]
        for a in [h,k]:
            m.append(np.array([x^(B(e,x)*a)^(B(a,x)*e) for x in V]))
    yield m
    yield [TBL[1][x[TBL[1]]] for x in m]
def derived(ms):
    # A full-order subgroup generated solely by commutators proves perfectness.
    rng=Random(50)
    def sample():
        u=np.arange(256)
        for _ in range(30):u=rng.choice(ms)[u]
        return u
    for _ in range(9):
        a=sample();b=sample()
        yield a[b[np.argsort(a)[np.argsort(b)]]]
def main():
    F=spaces();assert [len(z)for z in F]==[135,135]
    assert all(tuple(sorted(m[x] for x in w)) in F[1] for m in TBL.values() for w in F[0])
    for n,g in BANKS.items():
        assert order([TBL[i] for i in g])==348364800
        print(n,'O order 348364800')
    A=[a for a in CHARGED if a!=1 and not B(a,1)]
    b,c,d=next((b,c,d) for b,c,d in combinations(A,3) if b^c^d in A
               and not (B(b,c) or B(b,d) or B(c,d)))
    print('silent star obstruction p a b c d',1,b^c^d,b,c,d)
    def certify(ms):
        for m in ms:
            assert all(Q(x)==Q(m[x]) for x in V) and all(np.array_equal(m[np.arange(256)^e],m^m[e]) for e in axes)
        return [orbits(ms,W) for W in F]
    seen=set()
    for t in range(3):
        ms=[TBL[1][TBL[a]] if t==0 else spin(a,0) if t==1 else TBL[1][spin(a,0)[TBL[1]]] for a in A]
        assert all(np.array_equal(m[m],np.arange(256)) for m in ms)
        assert order(ms)==1451520
        v=certify(ms)
        seen.add(str(v));print('index 120 class',t,v)
        if t:print('  a = 7 gives involution with both lifts squaring to -I',bad(ms[A.index(7)]))
    assert len(seen)==3
    fixed=set()
    for ms in parabolic():
        assert order(ms)==order(list(derived(ms)))==1290240
        v=certify(ms)
        sig=tuple(1 in z for z in v)
        fixed.add(sig)
        print('index 135 perfect group, family orbits',v)
    assert len(fixed)==3
    print('All six low-index maximal classes obstructed, conditional on ATLAS list.')
if __name__=='__main__':main()
