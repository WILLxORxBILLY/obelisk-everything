"""Enumerate symplectic bases, then test before/after responses on the full table."""
from collections import Counter,defaultdict
from itertools import product,combinations
import json
assert __debug__

def sums(xs):
    out=[0]
    for x in xs:out.extend([u^x for u in out])
    return tuple(out)

def check(n):
    V=range(2**n)
    basis=tuple(1<<i for i in range(n))
    B=[[sum(((x>>i)&1)*((y>>(i^1))&1) for i in range(n))%2 for y in V] for x in V]
    profiles={tuple(B[i]):i for i in V}
    def turn(a,w):return w^a if B[a][w] else w
    def bases(prefix,available):
        if len(prefix)==n:
            yield prefix
            return
        for a in available:
            for b in available:
                if B[a][b]:
                    yield from bases(prefix+(a,b),[v for v in available if not B[v][a] and not B[v][b]] if len(prefix)+2<n else [])
    # No linearity assumption on the requested maps is needed. The images
    # of the basis uniquely fix all other images by comparison.
    totals=Counter()
    by_label=defaultdict(Counter)
    maps=defaultdict(list)
    for u in bases((),list(V[1:])):
        totals['isometries']+=1
        # For n=6 prune impossible linear readings using basis-pair inputs.
        # B(e_i+e_j,U(e_i+e_j)) must equal the XOR of the two single readings.
        if n==6 and any(B[basis[i]][u[j]]!=B[basis[j]][u[i]] for i,j in combinations(range(n),2)):
            continue
        image=sums(u)
        if n<=4:
            assert all(B[image[i]][image[j]]==B[i][j] for i in V for j in V)
        q=tuple(B[i][image[i]] for i in V)
        if q not in profiles:
            assert n<6 and any(image[image[i]]!=i for i in V)
            continue
        assert all(image[image[i]]==i for i in V)
        shifts={i^j for i,j in enumerate(image)}
        rank=len(shifts).bit_length()-1
        assert 2**rank==len(shifts) and all(not B[i][j] for i,j in combinations(shifts,2))
        z=profiles[q]
        assert z in shifts
        totals['linear_readouts']+=1
        by_label[z][rank]+=1
        maps[z].append(image)
    assert len(maps)==2**n and all(by_label[i]==by_label[1] for i in V[1:])
    # For each pair, impose only the necessary support condition on
    # outputs. The two exhibited words (or one) attain the resulting bound.
    example=None
    for x,y in product(V,repeat=2):
        z=x^y
        one=tuple(turn(z,w) for w in V)
        two=tuple(turn(y,turn(x,w)) for w in V)
        plane={0,x,y,z}
        local={u for u in maps[z] if all(u[w] in plane or u[w]^w in plane for w in V)}
        assert local==({one} if B[x][y] else {one,two})
        totals['ordered_actor_pairs']+=1
        if x and y and x!=y and not B[x][y]:
            totals['independent_silent']+=1
            assert len(local)==2
            assert sum(a!=b for a,b in zip(one,two))==3*len(V)//4
            if n<=4:
                for p in V:
                    separates=any(B[w][turn(p,one[w])]!=B[w][turn(p,two[w])] for w in V)
                    assert separates==bool(B[x][p] or B[y][p])
                    totals['one_letter_tests']+=1
        elif B[x][y]:
            totals['ordered_positive']+=1
            assert B[z][two[z]]==1 and B[z][one[z]]==0
        if n==4 and (x,y)==(1,5):
            example=[dict(input_at_d=u[8],available_from_pair=u in local,
                          changed_inputs=sum(a!=b for a,b in enumerate(u))) for u in maps[z]]
    if n<=4:
        for (a,us),(b,vs) in product(maps.items(),repeat=2):
            if not B[a][b]:continue
            for u,v in product(us,vs):
                assert tuple(B[i][v[u[i]]] for i in V) not in profiles
                totals['arbitrary_positive_representative_pairs']+=1
    return dict(n=n,counts=totals,zero_by_displacement_rank=by_label[0],
                each_nonzero_by_displacement_rank=by_label[1],example=example)

print(json.dumps(dict(status="PASS",encoding="a,b,c,d,e,f are masks 1,2,4,8,16,32. The four-dimensional example has x=a, q=a+c, z=c.",runs=[check(n) for n in (2,4,6)]),indent=2))
