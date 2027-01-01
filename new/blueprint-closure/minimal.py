"""Bounded straight-line lower certificate and separate renewal counts."""
from contact import *
from tokens import act
from itertools import permutations
for n,p,b in ((6,1,16),(8,3,64)):
    q=p^32
    init={(z,z) for z in (0,7,39,32,b,39^b,7^b)}|{(p,q),(q,p)}
    def one(pool):
        for A,D in product(pool,repeat=2):
            for mode in ['produce','turn']:
                yield tuple((u^v) if dot(lin(B[n],u),v) else (v if mode=='turn' else 0) for u,v in zip(A,D))
    A=set(one(init))
    D=set().union(*(set(one(init|{v})) for v in A))
    r=7^p
    assert (r,r) not in (init|A|D)
    print('rank',n,'initial / one / at most two',len(init),len(A),len(D),'symmetric r absent')
    # Fixed-pair guard for square profiles. Both axes remain charged in rank six.
    def t(a,x):return x^(a if dot(lin(B[n],a),x) else 0)
    for u,v in ((p,q),(q,p)):
        assert t(t(u,7),t(39,v))==r
    print('three-turn attainment',r)
for c in [0,1]:
    A={(0,0,0)}
    for j in (0,1):
        for _ in range(5):
            T=A|{act(s,a,c) for s in A for a in (j,j+2)}
            if A==T:break
            A=T
        assert all(l==0 for _,l,_ in A)
        assert len(A)==1<<(2*(j+1)+c)
        print('cross',c,'chronological epochs',j+1,'effect signatures',len(A))
    # Same four signed tokens once each. Compare all permutations to sorted.
    cases={}
    for order in permutations(range(4)):
        s=(0,0,0)
        for a in order:s=act(s,a,c)
        cases[order]=s
    assert all(x==15 for x,_,_ in cases.values())
    print('24 permutations, (within-pair parity mask, cross)',sorted(Counter((l,z) for _,l,z in cases.values()).items()))
    if c:
        assert {l for _,l,_ in cases.values()}==set(range(4))
        assert len(set(cases.values()))==8

