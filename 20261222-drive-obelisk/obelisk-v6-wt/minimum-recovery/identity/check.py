"""Every possible nonzero fifth object in the four-generator example."""
from itertools import combinations, product
from collections import Counter

if not __debug__:
    raise RuntimeError("Assertions must be enabled")

V = range(16)
A,B,C,D = old = (1,2,4,8)

def pair(x,y):
    return bin(((x << 1) ^ (x >> 1)) & y).count("1") % 2

def row(x, tests):
    return tuple(pair(x,t) for t in tests)

def closure(entries):
    reached = set(entries)
    while True:
        more = reached | {x^y for x in reached for y in reached}
        if more == reached:
            return reached
        reached = more

def word(w):
    return ''.join(c for c,v in zip("ABCD",old) if w & v) or "O"

assert all(pair(x,x)==0 for x in V)
assert all(pair(x,y)==pair(y,x) for x,y in product(V,repeat=2))
assert all(pair(x^y,z)==(pair(x,z)^pair(y,z)) for x,y,z in product(V,repeat=3))
assert len({row(x,old) for x in V})==16
assert closure(old)==set(V)
totals = Counter()
for e in V:
    if not e or e in old:
        continue
    atoms=old+(e,)
    assert closure(atoms)==set(V)
    assert len({row(x,atoms) for x in V})==16
    assert len({row(x,atoms) for x in atoms})==5
    assert any(row(e,old))
    # Rebuild the pairing from each original adjacency matrix independently.
    images = {}
    for mask in range(32):
        x = 0
        vec = [0]*5
        for j,t in enumerate(atoms):
            if (mask >> j)&1:
                x ^= t
                vec = [p^q for p,q in zip(vec,row(t,atoms))]
        assert tuple(vec)==row(x,atoms)
        images[mask]=x
    assert set(images.values())==set(V)
    for m,n in product(images,repeat=2):
        p=sum(pair(x,y) for i,x in enumerate(atoms) if m>>i&1
              for j,y in enumerate(atoms) if n>>j&1)%2
        assert p==pair(images[m],images[n])
        assert images[m^n]==images[m]^images[n]
    bipolar=any(all(not pair(x,y) or tags[i]!=tags[j] for i,x in enumerate(atoms)
        for j,y in enumerate(atoms)) for tags in product(range(2), repeat=5))
    tri=any(pair(x,y) and pair(y,z) and pair(z,x) for x,y,z in combinations(atoms,3))
    typ='binary' if bipolar else 'triangle' if tri else 'five-cycle'
    assert not (bipolar and tri)
    hits=''.join(c for c,t in zip('ABCD',old) if pair(e,t))
    if e==B^D: assert hits=='A' and bipolar
    if e==A^B: assert hits=='ABC' and tri
    if e==A^B^C^D: assert hits=='AD' and not tri and not bipolar
    totals[typ]+=1
    print(f"fifth={word(e):4}  hits={hits:4}  {typ:10}  profiles=16")
assert totals=={'binary':2,'triangle':8,'five-cycle':1}
print('All eleven choices passed. 2 bipartite, 8 with triangles, 1 five-cycle.')
