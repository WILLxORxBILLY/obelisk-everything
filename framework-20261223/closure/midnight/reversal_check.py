#!/usr/bin/env python3
"""Which receivers let one message turn the direction round? (framework session). Uses link_general.py's model."""
import itertools, sys
sys.path.insert(0, '.')
import link_general as G
def affine(U):
    U = set(U)
    return all((x ^ y ^ z) in U for x in U for y in U for z in U)
S = [frozenset(c) for n in range(1, 9) for c in itertools.combinations(G.X, n)]
aff = [U for U in S if affine(U)]; cube = [U for U in S if G.subcube(U)]
counts = {'subcube': 0, 'affine, not a subcube (a parity link)': 0, 'not affine (needs a product)': 0}
tot = {'subcube': 0, 'affine, not a subcube (a parity link)': 0, 'not affine (needs a product)': 0}
for A in S:
    for B in S:
        if not (A & B): continue
        pr = G.productive(A, B)
        if not pr or {m[0] for m in pr} != {'AB'}: continue
        kind = 'subcube' if G.subcube(B) else ('affine, not a subcube (a parity link)' if affine(B) else 'not affine (needs a product)')
        tot[kind] += 1
        for m in pr:
            a, b = G.apply(A, B, m)
            if 'BA' in {x[0] for x in G.productive(a, b)}: counts[kind] += 1; break
print(f'affine supports: {len(aff)} (subcubes among them: {len(cube)}); all supports: {len(S)}')
for k in counts: print(f'receiver B {k}: pairs with only A able to give, {tot[k]}; of these, one answer lets B give back, {counts[k]}')
