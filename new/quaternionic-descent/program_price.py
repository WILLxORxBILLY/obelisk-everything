"""Direct order of the two actual buttons on signed observable continuations."""
import json
from sympy.combinatorics import PermutationGroup, Permutation
from bank import V,axes,span
from calibration import J
from ground_trial import labels,pull,ticket,plan
assert __debug__
pos={a:i for i,a in enumerate(labels)}
G=PermutationGroup([Permutation([pos[pull[z][j]] for z in labels]) for j in [0,1]])
N=G.order()
assert N==2*(256*348364800)**2==15906640216593530880000
assert 2**73<N<2**74 and 2**36*2**36<N<2**37*2**37
assert len(G.orbit(pos[0,6]))==540 and not G.is_abelian
print('exact static program states',N,'binary width',int(N).bit_length())
# The eight hyperbolic generators of each bank generate all grade labels.
# Their pairwise real trace products and factorization give an operator
# basis of size 256^2. Each element uses positive compiled calls.
assert all(s in plan['turns'] for s in (f'{j}/{a}' for j in [0,1] for a in axes))
assert set(span(axes))==set(V)
assert all(sum(t for i,(j,t) in enumerate(J[x]) if i==j)==16*(x==0) for x in V)
for x in V:
    for y in V:
        assert sum(t*u for (i,t),(j,u) in zip(J[x],J[y]) if i==j)==16*(x==y)
print('65536 independent two-bank actions, minimum active dimension 256')
# Actual opposite conditional trials for each disputed button.
for name,n,j,k in [('a',2,0,7),('c',12,0,4)]:
    p=ticket('',j,k)
    r=ticket(name*n,j,k)
    assert r['word']==name*n+p['word'] and p['flip']^r['flip']==1
    print('matched intervention',name,n,'cell',j,k,'suffix',p['word'])
