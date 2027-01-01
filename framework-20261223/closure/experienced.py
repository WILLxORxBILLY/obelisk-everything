#!/usr/bin/env python3
"""Experienced against completed share, in the growing register (framework session, Jan 1, 2027).
Bare frame: one x and one y; meanings x=(1,0), y=(0,1), z=(1,1); any two different meanings are other.
Rounds (step 58): each round every ordered pair of things with different meanings that has not yet acted makes one
new thing, of meaning the sum. Under "in step" (Lincoln's rule (c), and Pusey's waiting) the acts of one round may
come in ANY order, but all of round n before any of round n+1. Exact fractions only."""
from fractions import Fraction as F
def layer(C, P):
    """new things of each meaning in the next round; C = counts now, P = counts one round before"""
    x, y, z = C; a, b, c = P
    return (2*y*z - 2*b*c, 2*x*z - 2*a*c, 2*x*y - 2*a*b)
C, P = (1, 1, 0), (0, 0, 0)
out = []
for n in range(6):
    D = layer(C, P); T, L = sum(C), sum(D)
    line = [f'cut {n}: counts {C}, total {T}; next round adds {D} ({L} acts)']
    for k, name in enumerate('xyz'):
        share = F(C[k], T)
        lo = F(C[k], T + L - D[k])                  # all acts of other meanings first
        hi = F(C[k] + D[k], T + D[k])               # all acts of this meaning first
        line.append(f'  {name}: at the cut {float(share):.4f}; during the round anywhere in [{float(lo):.4f}, {float(hi):.4f}]')
    line.append(f'  the round is {float(F(L, T + L)):.4f} of all things after it')
    out += line
    P, C = C, tuple(c + d for c, d in zip(C, D))
    if T + L > 10**40: break
# two pairs: meanings are the 15 nonzero vectors of F2^4 with B = x1 y2 + x2 y1 + x3 y4 + x4 y3; start: one thing of each basis meaning
def Bf(a, b): return ((a & 1) * (b >> 1 & 1) + (a >> 1 & 1) * (b & 1) + (a >> 2 & 1) * (b >> 3 & 1) + (a >> 3 & 1) * (b >> 2 & 1)) % 2
M = range(1, 16)
C = {m: 0 for m in M}; P = {m: 0 for m in M}
for m in (1, 2, 4, 8, 5): C[m] = 1
out.append('two pairs, linked start (step 224): one thing of each of the four basis meanings and one link x1 + x3:')
for n in range(5):
    D = {m: 0 for m in M}
    for a in M:
        for b in M:
            if Bf(a, b): D[a ^ b] += C[a] * C[b] - P[a] * P[b]
    T, L = sum(C.values()), sum(D.values())
    shares = [F(C[m], T) for m in M]
    lo = min(F(C[m], T + L - D[m]) for m in M); hi = max(F(C[m] + D[m], T + D[m]) for m in M)
    spread = max(shares) - min(shares)
    out.append(f'  cut {n}: total {T}; shares at the cut from {float(min(shares)):.4f} to {float(max(shares)):.4f} (even would be 0.0667);'
               f' during the next round some meaning reaches {float(hi):.4f} and some falls to {float(lo):.4f}; the round is {float(F(L, T + L)):.4f} of all')
    P, C = dict(C), {m: C[m] + D[m] for m in M}
# fixed net, waiting (Pusey's d_apart): N parts on a ring, each beat every part acts once; shares per part
out.append('fixed ring of N parts that wait, each beat one act each: the round is N acts beside N*t done, so it is 1/(t+1) of all')
print('\n'.join(out))
