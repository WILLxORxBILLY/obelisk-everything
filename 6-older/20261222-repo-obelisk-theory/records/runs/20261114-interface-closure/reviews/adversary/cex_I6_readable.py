"""I6 says: restricted to the inside, a closed observation containing the outside's band tally has
rank n(n-1)/2, "that is, it determines the amount on every inside cell".  Full rank of the restriction
does not give that: a reading that equals the unit reading of an inside cell ON THE INSIDE may still be
non-zero on the surface or outside.  Search laws satisfying (H) exactly as worded.
tracker #226 adversary."""
import random
from fractions import Fraction as F
from la import *
from board_mine import *

rng = random.Random(7)
def rr(): return F(rng.randint(1, 9), rng.randint(1, 3))


def law(n, kind):
    rates = {}
    for c in cells(n):
        s = sector(c)
        for e in neighbours(n, c, False):
            x, y = idx(n, c), idx(n, e)
            if kind == 'frozen-outside':
                if s == 'O':
                    continue                      # outside cells never move
                if s == 'S' and sector(e) != 'O':
                    continue                      # surface cells feed the outside only
            if kind == 'one-way-inside' and s == 'I' and (e[0] - e[1]) < (c[0] - c[1]):
                continue                          # inside cells never move away from the surface
            rates[(x, y)] = rr()
    # enforce (H) exactly as worded
    for k in range(n - 1):
        rates[(idx(n, (k, k)), idx(n, (k + 1, k)))] = rates.get((idx(n, (k, k)), idx(n, (k + 1, k))), 0) or rr()
    for c in cells(n):
        if sector(c) == 'I':
            e = (c[0], c[1] - 1)
            rates[(idx(n, c), idx(n, e))] = rates.get((idx(n, c), idx(n, e)), 0) or rr()
    return rates

for n in (3, 4, 5):
    inside = [idx(n, c) for c in cells(n) if sector(c) == 'I']
    for kind in ('random', 'frozen-outside', 'one-way-inside'):
        rates = law(n, kind)
        Q = generator(n * n, rates)
        B, K = krylov(tally_rows(n), Q)
        r_in = rank([[v[x] for x in inside] for v in K], len(inside))
        readable = sum(B.contains([F(1) if t == x else F(0) for t in range(n * n)]) for x in inside)
        print(f'n={n} {kind:15s}: dim K={len(B)} of {n*n}; rank on inside {r_in} (n(n-1)/2={n*(n-1)//2}); '
              f'inside cells whose amount can be read: {readable} of {len(inside)}')
