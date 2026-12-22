"""Exact counterexample to I6's gloss "rank n(n-1)/2, that is, it determines the amount on every inside cell".
(1) the n = 3 law found by search_I6.py (all rates 1; (H) holds; not irreducible);
(2) a search for an IRREDUCIBLE law of links satisfying (H) with the same defect.
tracker #226 adversary."""
import random
from fractions import Fraction as F
from la import *
from board_mine import *

def check(n, rates, label):
    Q = generator(n * n, rates)
    inside = [idx(n, c) for c in cells(n) if sector(c) == 'I']
    B, K = krylov(tally_rows(n), Q)
    r_in = rank([[v[x] for x in inside] for v in K], len(inside))
    rd = [cells(n)[x] for x in inside if B.contains([F(1) if t == x else F(0) for t in range(n * n)])]
    H = all(rates.get((idx(n, (k, k)), idx(n, (k + 1, k))), 0) > 0 for k in range(n - 1)) and \
        all(rates.get((idx(n, c), idx(n, (c[0], c[1] - 1))), 0) > 0 for c in cells(n) if sector(c) == 'I')
    print(f'{label}: n={n}, (H) holds={H}, irreducible={irreducible(n*n, rates)}, dim K={len(B)}, rank on inside={r_in} '
          f'(n(n-1)/2={n*(n-1)//2}), inside cells readable: {rd}')
    return H, irreducible(n * n, rates), r_in == n * (n - 1) // 2, len(rd) < len(inside)

n = 3
L = lambda a, b: (idx(n, a), idx(n, b))
rates = {L((1, 1), (0, 1)): F(1), L((2, 2), (2, 1)): F(1), L((0, 0), (1, 0)): F(1), L((1, 1), (2, 1)): F(1),
         L((0, 1), (0, 0)): F(1), L((0, 2), (0, 1)): F(1), L((1, 2), (1, 1)): F(1)}
print(check(3, rates, '(1)'))

rng = random.Random(11)
hits = 0
for trial in range(3000):
    n = rng.choice([3, 4])
    rates = {}
    for c in cells(n):
        for e in neighbours(n, c, False):
            if rng.random() < rng.choice([0.3, 0.5]):
                rates[(idx(n, c), idx(n, e))] = F(1)
    for k in range(n - 1):
        rates[(idx(n, (k, k)), idx(n, (k + 1, k)))] = F(1)
    for c in cells(n):
        if sector(c) == 'I':
            rates[(idx(n, c), idx(n, (c[0], c[1] - 1)))] = F(1)
    if not irreducible(n * n, rates):
        continue
    Q = generator(n * n, rates)
    inside = [idx(n, c) for c in cells(n) if sector(c) == 'I']
    B, K = krylov(tally_rows(n), Q)
    if rank([[v[x] for x in inside] for v in K], len(inside)) == len(inside) and \
       not all(B.contains([F(1) if t == x else F(0) for t in range(n * n)]) for x in inside):
        hits += 1
        if hits == 1:
            print('(2) irreducible example, rates (cell -> cell, all 1):', sorted((cells(n)[a], cells(n)[b]) for (a, b) in rates))
            print(check(n, rates, '(2)'))
print('irreducible hits:', hits)
