"""Exact controls for the assumptions of the Lean interfaces.
The zero-overlap matrix is an abstract negative control, never a braid.
"""
from itertools import product
from fractions import Fraction as F
import numpy as np

# Each of the six normal tests reads its own exponent. Forgetting a
# coordinate makes the corresponding independent rotation invisible.
vectors=list(product(range(5),repeat=6))
for i in range(6):
    assert sum(v[i]==1 for v in vectors)==3125
    assert len({v[:i]+v[i+1:] for v in vectors})==3125
    assert sum(v!=vectors[0] and not any(v[:i]+v[i+1:]) for v in vectors)==4
diagonal=[(k,)*6 for k in range(5)]
def fixed_zeros(group):
    return [i for i in range(6) if any(g[i] for g in group)]
assert fixed_zeros(diagonal)==fixed_zeros(vectors)==list(range(6))
print('Normal characters: 15625 vectors. One specified coordinate leaves 3125 choices.')
print('Discarding any one coordinate hides 4 nontrivial rotations. Rank 1 and rank 6 can fix the same origin.')

# A full vacuum projector with a variable last component. All entries
# are rational. Column support agrees with the 21-line decomposition.
cols=[[0],[0,1],[0,2],[0,1,2],[0,3],[0,1,3],[0,2,3],[0,1,2,3,4]]
def check(t):
    lines=[(a,q) for a,S in enumerate(cols) for q in S]
    n=len(lines)
    R=np.full((n,n),F(0),dtype=object)
    for a,S in enumerate(cols):
        if a in (1,2,4):continue
        w=[t if (a,q)==(7,0) else F(1) for q in S]
        norm=sum(x*x for x in w)
        for q,x in zip(S,w):
            for k,y in zip(S,w):
                R[lines.index((a,q)),lines.index((a,k))]=x*y/norm
    assert np.array_equal(R@R,R) and R.trace()==5 and np.array_equal(R.T,R)
    # Intertwiners are diagonal between identical column labels. Impose
    # RX=XR over Q on every such matrix unit by sparse elimination.
    basis={}
    total=0
    for i,(_,q) in enumerate(lines):
        for j,(_,k) in enumerate(lines):
            if q!=k:continue
            total+=1
            v={(r,j):x for r,x in enumerate(R[:,i]) if x}
            for s,x in enumerate(R[j,:]):
                if x:v[i,s]=v.get((i,s),0)-x
            while True:
                v={m:x for m,x in v.items() if x}
                if not v:break
                m=min(v)
                u=v[m]
                if m not in basis:
                    basis[m]={l:x/u for l,x in v.items()}
                    break
                for l,x in basis[m].items():v[l]=v.get(l,0)-u*x
    shared=[a for i,(a,q) in enumerate(lines) if q==0 and R[i,i]==0]
    return total-len(basis),sum(len(cols[a]) for a in shared)
assert check(F(0))==(24,11)
for t in [F(1),F(5)**80,F(1,10**80)]:assert check(t)==(17,6)
print('Abstract rational controls (commutant dimension, shared cost): zero (24,11), nonzero (17,6).')
print('Includes exact 5^80 and 10^-80 components. These are support controls, not braid realizations.')
