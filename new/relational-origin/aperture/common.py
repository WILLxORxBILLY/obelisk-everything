"""Exact side alphabet when each command must denote one literal active profile."""
from twins import hits,C,T
from itertools import combinations
from collections import Counter

def price(law,maps,x):
    H=[h for h in maps if h[x]==x]
    sets={tuple(sorted(hits(F,x))) for F in law}
    common=set.intersection(*map(set,sets))
    # Enumerate orbits of supports. Stabilizer images forget permutations outside a support.
    rest=set(sets); ordered=0; types=Counter()
    while rest:
        A=min(rest)
        orbit={tuple(sorted(h[a] for a in A)) for h in H}
        assert orbit<=rest
        reps={tuple(h[a] for a in A) for h in H}
        stabilizer={z for z in reps if tuple(sorted(z))==A}
        assert len(reps)==len(orbit)*len(stabilizer)
        types[len(A),len(orbit),len(stabilizer)]+=1
        ordered+=len(reps)
        rest-=orbit
    # An equivariant first-hit output set must be an invariant transversal.
    rest=set.union(*map(set,sets)); O=[]
    while rest:
        a=min(rest);orbit={h[a] for h in H}
        assert orbit<=rest
        O.append(orbit);rest-=orbit
    assert len(O)<16
    one=min(len(Q) for n in range(1,len(O)+1) for s in combinations(O,n)
            if (Q:=set.union(*s)) and all(Q.intersection(A) for A in sets))
    return len(H),sorted(common),one,len(sets),ordered,sorted(types.items())

def check(law,maps):
    print('Initial prices | launch, symmetry size, common hits, first, unordered, ordered, (support size, orbit size, stabilizer image)')
    pins=set(C[4:])
    K=[h for h in maps if {h[v] for v in pins}==pins]
    for name,frames,H in [('common four',[C,T],K),('ambient',law,maps)]:
        for x in (23,60,255):
            p=price(frames,H,x)
            if name=='common four' and x==23:assert p[1:5]==([16],1,2,3)
            if name=='ambient' and x==255:assert p[3:5]==(176,12288)
            print(name,x,*p)
    assert set(hits(C,23))&set(hits(T,23))=={16}
    assert (23^16,16)==(7,16)
    assert {v for v in hits(C,23) if v!=16}=={1,2,4}
    assert {v for v in hits(T,23) if v!=16}=={7}
