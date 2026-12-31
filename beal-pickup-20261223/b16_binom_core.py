from fractions import Fraction as Fr
from itertools import combinations
import math
def binom_poly_deriv(j, x):          # d/dx C(x, j) at integer x, exactly: sum over k of prod_{l != k}(x - l) / j!
    tot = Fr(0)
    for k in range(j):
        pr = Fr(1)
        for l in range(j):
            if l != k: pr *= (x - l)
        tot += pr
    return tot / math.factorial(j)
def inv(M):
    n = len(M); A = [row[:] + [Fr(int(i == r)) for i in range(n)] for r, row in enumerate(M)]
    for c in range(n):
        piv = next(r for r in range(c, n) if A[r][c] != 0); A[c], A[piv] = A[piv], A[c]
        A[c] = [x / A[c][c] for x in A[c]]
        for r in range(n):
            if r != c and A[r][c] != 0: A[r] = [a - A[r][c] * b for a, b in zip(A[r], A[c])]
    return [row[n:] for row in A]
def vp(x, p):
    if x == 0: return 10**9
    n, d, v = x.numerator, x.denominator, 0
    while n % p == 0: n //= p; v += 1
    while d % p == 0: d //= p; v -= 1
    return v
def need(core, p):
    J = [[binom_poly_deriv(j, c) for c in core] for j in range(1, 7)]
    Ji = inv(J)
    d1 = -min(vp(x, p) for row in Ji for x in row)
    det_v = None
    return d1, 2 * d1 + vp(Fr(math.factorial(6)), p) + 1
for p in (2, 3, 5):
    best = None
    for core in combinations(range(-6, 12), 6):
        d1, K = need(list(core), p)
        if best is None or K < best[0]: best = (K, d1, core)
    print(f"p={p}: core (0..5): d1, K = {need(list(range(6)), p)};  best core over [-6,11]: K = {best[0]} (d1 = {best[1]}) at {best[2]}")
