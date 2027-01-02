"""Check the real square and branching obstructions on the ten supplied settings."""
from itertools import combinations, product
from bank import B,q,eta,settings,actors,span,V

# Real involutions at every vertex and scalar commutators at every silent edge.
choices={}
for a in settings:
    allowed=[v for v in V if all(B(v,b)==(a==b) for b in settings if not B(a,b))]
    assert allowed
    choices[a]=min(allowed,key=q)
forced=[a for a,v in choices.items() if q(v)]
assert forced==[136,138,113,229]
print('corrections',choices,'forced negative squares',forced)
for a,b in combinations(settings,2):
    if not B(a,b):
        assert B(choices[a],b)==B(choices[b],a)==0
# The obstruction to simultaneous scalar braid relations survives arbitrary Z tags.
hub=128
leaves=(167,136,13)
assert all(B(a,hub) for a in leaves) and not any(B(a,b) for a,b in combinations(leaves,2))
assert not any(all((x[j]^t[i])==(i==j) for i,j in product(range(3),repeat=2))
               for x in product(range(2),repeat=3) for t in product(range(2),repeat=3))
# The unique square invariant among refinements stable under all installed turns.
for menu in [[1<<i for i in range(8)],settings]:
    assert [d for d in V if all(q(a)^B(a,d) for a in menu)]==[0]
# Check the extra generator's radical on each requested full-rank factor.
for base in [[1,2],[1,2,6,33],[9,18,97,134],[1<<i for i in range(8)]]:
    W=span(base)
    assert all(any(B(v,b) for b in base) for v in W if v)
    for d in W:
        assert [v for v in W if all(B(v,b)==B(d,b) for b in base)]==[d]
        assert eta(d,d)^1==1-q(d)
    print('rank, Gauss sum, singular count',len(base),sum((-1)**q(x) for x in W),sum(1-q(x) for x in W))
