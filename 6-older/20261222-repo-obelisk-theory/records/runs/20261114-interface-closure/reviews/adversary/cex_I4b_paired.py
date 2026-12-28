"""I4b: "On the board with every link at a positive rate: at least n + 1 numbers, of rank at least n - 1 on the
inside."  The proof uses L_O = n, true only when the law has links alone.  Read as worded (every link positive,
paired moves not excluded), the I9 (b) laws are counterexamples when all their links are positive.
tracker #226 adversary."""
from fractions import Fraction as F
from la import *
from board_mine import *
from check_I9_mine import built_law
for n in (5, 6, 7):
    rates, g = built_law(n, 100 + n)
    N = n * n
    Q = generator(N, rates)
    C = cells(n)
    links = [(idx(n, c), idx(n, e)) for c in C for e in neighbours(n, c, False)]
    allpos = all(rates.get(l, 0) > 0 for l in links)
    chiO = indicator(n, lambda c: sector(c) == 'O')
    B, K = krylov([chiO], Q)
    inside = [idx(n, c) for c in C if sector(c) == 'I']
    r_in = rank([[v[x] for x in inside] for v in K], len(inside))
    print(f'n={n}: every link positive: {allpos}; irreducible {irreducible(N, rates)}; outside mass alone needs {len(B)} '
          f'(I4b says at least n+1 = {n+1}); rank on the inside {r_in} (I4b says at least n-1 = {n-1})')
