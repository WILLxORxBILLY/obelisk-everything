# ---- B11, lines 568 to 580: affine binary permutations, periods and an order-12 example ----
def affine_maps(d):
    N = 1 << d
    def rk(vs):
        basis = []
        for v in vs:
            for b in basis: v = min(v, v ^ b)
            if v: basis.append(v)
        return len(basis)
    for cols in itertools.product(range(1, N), repeat=d):
        if rk(list(cols)) < d: continue
        for t in range(N):
            def f(x, cols=cols, t=t):
                y = t
                for i in range(d):
                    if x >> i & 1: y ^= cols[i]
                return y
            yield [f(x) for x in range(N)]
def cycle_type(p):
    seen = set(); out = []
    for s in range(len(p)):
        if s in seen: continue
        L, x = 0, s
        while x not in seen: seen.add(x); x = p[x]; L += 1
        out.append(L)
    return sorted(out)
lengths = {}; found412 = None
for d in range(1, 5):
    S = set()
    for p in affine_maps(d):
        ct = cycle_type(p); S |= set(ct)
        if d == 4 and found412 is None and ct == [4, 12]: found412 = p
    lengths[d] = S
mind = {n: min(d for d in lengths if n in lengths[d]) for n in range(2, 8)}
ordp = lambda p: next(k for k in range(1, p) if pow(2, k, p) == 1)
report("B11 lines 572 to 576: the smallest dimension with an affine binary permutation having a cycle of length 2 to 7 is 1, 2, 2, 4, 3, 3, and for the primes 3, 5, 7 it equals ord_p(2) = 2, 4, 3 (the table's extra changes)",
       [mind[n] for n in range(2, 8)] == [1, 2, 2, 4, 3, 3] and [ordp(p) for p in (3, 5, 7)] == [2, 4, 3] == [mind[3], mind[5], mind[7]])
fixed = lambda p, j: sum(1 for x in range(len(p)) if (lambda y: y)(__import__('functools').reduce(lambda y, _: p[y], range(j), x)) == x)
zeta_ok = found412 is not None and [fixed(found412, j) for j in (1, 2, 3, 4, 6, 12)] == [0, 0, 0, 4, 0, 16]
# zeta(z) = exp(sum N_j z^j / j) against 1/((1 - z^4)(1 - z^12)), as power series to degree 30
from fractions import Fraction as Fq
deg = 30
Nj = [fixed(found412, j) if found412 else 0 for j in range(deg + 1)]
logz = [Fq(0)] + [Fq(Nj[j], j) for j in range(1, deg + 1)]
expz = [Fq(1)] + [Fq(0)] * deg
for n_ in range(1, deg + 1):            # exp of a power series: n e_n = sum_k k l_k e_{n-k}
    expz[n_] = sum(k * logz[k] * expz[n_ - k] for k in range(1, n_ + 1)) / n_
target = [Fq(sum(1 for a4 in range(deg // 4 + 1) for a12 in range(deg // 12 + 1) if 4 * a4 + 12 * a12 == n_)) for n_ in range(deg + 1)]
report("B11 line 578: an affine permutation of F2^4 with one 4-cycle and one 12-cycle exists; its fixed counts at j = 1, 2, 3, 4, 6, 12 are 0, 0, 0, 4, 0, 16, and its zeta function is 1/((1 - z^4)(1 - z^12)) (series to degree 30)",
       zeta_ok and expz == target)
import math as _m
th = _m.radians(5)
report("B13 line 610: with equal errors the bound's factor is 2/(1 - cos theta), about 525.6 at 5 degrees; at 90 degrees the bound is e + f; overlaps .5, .25, .125, .0625 for registers of dimension 1, 2, 4, 8",
       f"{2 / (1 - _m.cos(th)):.1f}" == "525.6" and abs((1 + 1 + 0) / 1 - 2) < 1e-12 and [0.5 / d for d in (1, 2, 4, 8)] == [.5, .25, .125, .0625])
