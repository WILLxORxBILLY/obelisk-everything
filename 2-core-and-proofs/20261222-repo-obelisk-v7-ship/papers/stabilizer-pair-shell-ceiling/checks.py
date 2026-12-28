#!/usr/bin/env python3
"""Standalone checks for "A stabilizer ceiling for publicly recorded qubits,
and collapse versus separation on Walsh shells".

Single-threaded; Python 3 standard library (fractions, itertools, math) and numpy.
Run:   python3 -B checks.py > checks.out
Every assertion is exact (integers / fractions) unless marked numerical.
"""
import os
for _v in ("OMP_NUM_THREADS", "OPENBLAS_NUM_THREADS", "MKL_NUM_THREADS",
           "VECLIB_MAXIMUM_THREADS", "NUMEXPR_NUM_THREADS"):
    os.environ[_v] = "1"      # keep numpy single-threaded
import time
from fractions import Fraction
from itertools import combinations, product
from math import comb, isqrt, sqrt

import numpy as np

T0 = time.time()


def section(title):
    print()
    print("=" * 72)
    print(title)
    print("=" * 72)


def wt(v):
    return bin(v).count("1")


E = [1 << i for i in range(8)]
EVEN = [x for x in range(256) if wt(x) % 2 == 0]
assert len(EVEN) == 128

# ======================================================================
section("1. Publication law and the price vector")
# ======================================================================
NU = [Fraction(4 ** (8 - wt(z)), 5 ** 8) for z in range(256)]
assert sum(NU) == 1
f = [0, 1, 4, 11, 24, 45, 60, 55, 112]
moment = sum(comb(8, w) * 4 ** (8 - w) * f[w] for w in range(9))
assert moment == 1840720
ceiling = Fraction(moment, 5 ** 8) / 28
assert ceiling == Fraction(13148, 78125)
print("nu(z) = 4^(8-wt z)/5^8 sums to 1; sum_w C(8,w) 4^(8-w) f(w) = 1840720")
print("ceiling = 1840720 / (390625 * 28) = %s = %.7f" % (ceiling, float(ceiling)))

# ======================================================================
section("2. Parity-block certificate (all set partitions of [8], all parities)")
# ======================================================================
# Enumerate set partitions of {0..7} directly (4140 partitions), every parity vector.


def set_partitions(items):
    if not items:
        yield []
        return
    first, rest = items[0], items[1:]
    for part in set_partitions(rest):
        for k in range(len(part)):
            yield part[:k] + [[first] + part[k]] + part[k + 1:]
        yield [[first]] + part


fw = np.array([f[wt(z)] for z in range(256)], dtype=np.int64)
zz = np.arange(256)
popc = np.array([wt(z) for z in range(256)])
n_part = n_case = n_eq = 0
eq_types = set()
for part in set_partitions(list(range(8))):
    n_part += 1
    masks = [sum(1 << i for i in B) for B in part]
    P = sum(comb(len(B), 2) for B in part)
    lhs = 2 ** (8 - len(part)) * P
    code = np.zeros(256, dtype=np.int64)
    for k, mk in enumerate(masks):
        code |= (popc[zz & mk] % 2) << k
    rhs_all = np.bincount(code, weights=fw, minlength=1 << len(part)).astype(np.int64)
    for beta in range(1 << len(part)):
        rhs = int(rhs_all[beta])
        n_case += 1
        assert lhs <= rhs, (part, beta)
        if lhs == rhs:
            n_eq += 1
            eq_types.add(tuple(sorted(((len(B), (beta >> k) & 1) for k, B in enumerate(part)),
                                      reverse=True)))
assert n_part == 4140
print("set partitions: %d, (partition, parity) cases: %d, all satisfy 2^(8-|pi|) P(pi) <= sum f"
      % (n_part, n_case))
print("equality cases: %d, up to relabelling %d types" % (n_eq, len(eq_types)))

# ======================================================================
section("3. The attaining mixture of parity blocks")
# ======================================================================
LAM = {(1, 0): 40545, (2, 1): 90720, (3, 0): 52080, (4, 0): 92400, (4, 1): 47040,
       (5, 1): 53760, (6, 0): 13440, (8, 0): 128, (8, 1): 512}
assert sum(LAM.values()) == 5 ** 8
assert sum(v * comb(t, 2) for (t, b), v in LAM.items()) == 1840720
# error law of the mixture: tau, then a uniform block B of size t, then z uniform in Z_{B,beta}
law = [Fraction(0)] * 256
for (t, b), v in LAM.items():
    blocks = list(combinations(range(8), t))
    for B in blocks:
        bm = sum(1 << i for i in B)
        Z = [z for z in range(256) if z & ~bm == 0 and wt(z) % 2 == b]
        assert len(Z) == 2 ** (t - 1)
        for z in Z:
            law[z] += Fraction(v, 5 ** 8) / len(blocks) / len(Z)
assert law == NU
print("mixture weights sum to 5^8; objective 1840720; its error law equals nu at all 256 z")
print("=> the ceiling 13148/78125 is attained")

# ======================================================================
section("4. The three-qubit witness")
# ======================================================================
D = 62500000
up = [9050966, 1451383, 783836, 429325, 240000, 138564, 84852, 60000, 0]
down = [0, 12210421, 4317036, 1762422, 763151, 341291, 155777, 72111, 35355]
# the tables are the rounded-down amplitudes of the 91% / 9% rule
for w in range(9):
    tot = 4 ** (8 - w) * 10 ** 10
    if w == 0:
        assert up[0] == isqrt(tot // 8) and tot % 8 == 0
    elif w == 8:
        assert down[8] == isqrt(Fraction(tot, 8).__floor__())
    else:
        # floor(sqrt(tot*91/(100 w))) computed exactly
        assert down[w] == isqrt((tot * 91) // (100 * w)) or \
            down[w] ** 2 <= Fraction(tot * 91, 100 * w) < (down[w] + 1) ** 2
        assert down[w] ** 2 <= Fraction(tot * 91, 100 * w) < (down[w] + 1) ** 2
        assert up[w] ** 2 <= Fraction(tot * 9, 100 * (8 - w)) < (up[w] + 1) ** 2
rho = [4 ** (8 - w) * 10 ** 10 - (8 - w) * up[w] ** 2 - w * down[w] ** 2 for w in range(9)]
assert all(r >= 0 for r in rho)
print("amplitude tables = floor of the 91%/9% rule; residuals:", rho)


def alpha(z, i):
    return up[wt(z)] if not (z >> i) & 1 else down[wt(z)]


# publication law: for x even, g: sum over centres of alpha^2 + residual = D^2 nu(x+g)
for x in EVEN:
    for g in range(256):
        z = x ^ g
        s = sum(alpha(z, i) ** 2 for i in range(8)) + rho[wt(z)]
        assert s == 4 ** (8 - wt(z)) * 10 ** 10
print("publication law holds exactly for all 128 x 256 (x, g)")

# contrast numerator, directly as a sum over flags (g, c) for every x and ordered pair
vals = set()
for x in EVEN:
    for i in range(8):
        for j in range(8):
            if i == j:
                continue
            xp = x ^ E[i] ^ E[j]
            tot = 0
            for g in range(256):
                # u = D A_{g,c}|x>, v = D A_{g,c}|x'>, H = |i><j| + |j><i| in level coordinates
                # flag c = x+g+e_i: x sits at level i and x' at level j
                tot += alpha(x ^ g, i) * alpha(xp ^ g, j)
                # flag c = x+g+e_j: x sits at level j and x' at level i
                tot += alpha(x ^ g, j) * alpha(xp ^ g, i)
            vals.add(tot)
assert len(vals) == 1
N = vals.pop()
assert N == 929987528063646
rate = Fraction(N, D * D)
print("aligned sum: the same value N = %d for all 128 x 56 (x, i, j)" % N)
print("rate3 = N / 62500000^2 = %s = %.12f" % (rate, float(rate)))
assert N != 929987520863646
assert Fraction(238076805, 10 ** 9) < rate < Fraction(238076815, 10 ** 9)
assert Fraction(13148, 78125) < Fraction(2380078, 10 ** 7) < rate
print("13148/78125 < 2380078/10^7 < rate3, and 238076805/10^9 < rate3 < 238076815/10^9")
print("gap rate3 - 13148/78125 = %s = %.7f" % (rate - ceiling, float(rate - ceiling)))

# the per-weight form N = sum_k C(6,k) Phi(k)


def theta(k, a, b):
    return up[k + b] if a == 1 else down[k + b + 1]


N2 = sum(comb(6, k) * sum(2 * theta(k, a, b) * theta(k, b, a) for a in (0, 1) for b in (0, 1))
         for k in range(7))
assert N2 == N
print("N also equals sum_k C(6,k) Phi(k)")


# ======================================================================
section("5. The doubled cube B_r: vector floor 1/sqrt(29), operator ceiling (3/r)^(1/4)")
# ======================================================================


def cube_form(r):
    m = 1 << r
    V = [("L", x) for x in range(m)] + [("R", y) for y in range(m)]
    def B(a, b):
        if a[0] == b[0]:
            return 0
        return 1 if wt(a[1] ^ b[1]) == 1 else 0
    return V, B


for r in range(1, 9):
    m = 1 << r
    # A^2 = r I over F_2 and codegree <= 2, regularity r
    A = np.array([[1 if wt(x ^ y) == 1 else 0 for y in range(m)] for x in range(m)])
    A2 = A @ A
    assert (A.sum(axis=1) == r).all()
    assert (np.diag(A2) == r).all() and (A2 - np.diag(np.diag(A2)) <= 2).all()
    # traces of the incidence matrix of B_r: two hypercubes
    Mfull = np.block([[np.zeros((m, m), int), A], [A, np.zeros((m, m), int)]])
    n = 2 * m
    t2 = int(np.trace(Mfull @ Mfull)); t4 = int(np.trace(np.linalg.matrix_power(Mfull, 4)))
    assert t2 == n * r and t4 == n * (3 * r * r - 2 * r) and t4 <= 3 * r * t2
print("B_r, r = 1..8: r-regular, codegree <= 2, Tr M^2 = nr, Tr M^4 = n(3r^2-2r) <= 3r Tr M^2")


def comp(Bf, s, t):
    return sum(Bf(a, b) for a in s for b in t) % 2   # 1 means anticommuting


for r in range(2, 6):
    V, Bf = cube_form(r)
    m = 1 << r
    pairs = list(combinations(V, 2))
    inc = [(x, i) for x in range(m) for i in range(r)]
    # incident vectors f_{x,i} = 2 1[zeta_i = 1] (-1)^{zeta.x}, zeta_k ~ Bernoulli(1/4)
    def f_ip(x, i, z, j):
        tot = Fraction(0)
        for zeta in range(m):
            pr = Fraction(1)
            for k in range(r):
                pr *= Fraction(1, 4) if (zeta >> k) & 1 else Fraction(3, 4)
            if (zeta >> i) & 1 and (zeta >> j) & 1:
                tot += pr * 4 * (-1) ** (wt(zeta & x) + wt(zeta & z))
        return tot
    n_anti_inc = 0
    for (x, i), (z, j) in combinations(inc, 2):
        s1 = (("L", x), ("R", x ^ (1 << i))); s2 = (("L", z), ("R", z ^ (1 << j)))
        if comp(Bf, s1, s2):
            n_anti_inc += 1
            if r <= 4:
                assert f_ip(x, i, z, j) == Fraction(-1, 8)
    # distant pairs: tag events disjoint when anticommuting; probability >= 1/18
    Theta = [1, 2, 3]
    tags = list(product(Theta, repeat=r))
    def event(x, y):
        out = set()
        for a in tags:
            ax = 0; ay = 0
            for k in range(r):
                if (x >> k) & 1:
                    ax ^= a[k]
                if (y >> k) & 1:
                    ay ^= a[k]
            if ax == ay:
                out.add((a, ax))
        return out
    distant = [(x, y) for x in range(m) for y in range(m) if wt(x ^ y) != 1]
    ev = {d: event(*d) for d in distant}
    omega = len(tags) * 4
    assert min(len(e) for e in ev.values()) * 18 >= omega
    n_anti_dist = 0
    for d1, d2 in combinations(distant, 2):
        s1 = (("L", d1[0]), ("R", d1[1])); s2 = (("L", d2[0]), ("R", d2[1]))
        if comp(Bf, s1, s2):
            n_anti_dist += 1
            assert not (ev[d1] & ev[d2])
    print("r = %d: %d anticommuting incident pairs%s, %d anticommuting distant pairs with disjoint"
          " events, min event probability %s" % (r, n_anti_inc,
          " (inner product -1/8 each, exact)" if r <= 4 else "", n_anti_dist,
          Fraction(min(len(e) for e in ev.values()), omega)))
assert 1 + 1 + 9 + 18 == 29
assert 3 * 29 ** 2 == 2523 and Fraction(3, 2523) == Fraction(1, 29 ** 2)
assert 3 * 3 ** 4 == 243 and Fraction(3, 243) == Fraction(1, 3 ** 4)
print("direction of squared norm 1+1+9+18 = 29 => W_2(B_r) >= 1/sqrt(29)")
print("(3/r)^(1/4) < 1/sqrt(29) iff r > 3*29^2 = 2523; (3/r)^(1/4) < 1/3 iff r > 243")


# ======================================================================
section("6. Separation of the selected family; collapse of the full shell")
# ======================================================================
primes = [p for p in range(3, 61) if all(p % q for q in range(2, p))]
kmax = {p: (32 ** p) // (6 * 27 ** p) for p in primes}
assert [p for p in primes if kmax[p] >= 1][0] == 11
assert kmax[11] == 1 and kmax[13] == 1 and kmax[17] == 2
assert min(p for p in primes if kmax[p] >= 2) == 17
print("largest k with 6k 27^p <= 32^p:", {p: kmax[p] for p in primes if p <= 23})
for p in primes:
    b = sum(comb(3 * p, j) for j in range(p))
    assert b * 4 ** p <= 27 ** p
b11 = sum(comb(33, j) for j in range(11))
assert b11 == 150676186 and 54 * b11 <= 8 ** 11 < 60 * b11
print("p = 11: b = %d, 54 b <= 8^11 < 60 b, so 6kb <= 8^11 holds for k = 9 (a program check,"
      " not the formal threshold condition)" % b11)
# vector floor of F_p at p = 3: Gram identity 1 - dist/(2p)
p = 3
for x in range(1 << (3 * p)):
    for y in (0, 5, 63, 0b101010101):
        ux = [Fraction(1, 2)] + [Fraction((-1) ** ((x >> i) & 1), 1) for i in range(3 * p)]
        uy = [Fraction(1, 2)] + [Fraction((-1) ** ((y >> i) & 1), 1) for i in range(3 * p)]
        ip = ux[0] * uy[0] + sum(ux[i] * uy[i] for i in range(1, 3 * p + 1)) / (4 * p)
        assert ip == 1 - Fraction(wt(x ^ y), 2 * p)
print("F_3: <u_x, u_y> = 1 - dist(x,y)/(2p) exactly (vectors orthogonal on edges, mean >= 1/2)")

# full-shell Walsh block pair, Sylvester matrices of order N = 2, 4, 8, 16
for r in range(1, 5):
    Nn = 1 << r
    Hm = np.array([[(-1) ** wt(a & c) for c in range(Nn)] for a in range(Nn)])
    labels = [(a, b) for a in range(Nn) for b in range(Nn)]
    K = np.array([[Hm[a, e] * Hm[c, b] for (c, e) in labels] for (a, b) in labels])
    q = Nn * Nn - 1
    assert (K == K.T).all() and (np.diag(K) == 1).all() and (K @ K == Nn * Nn * np.eye(Nn * Nn)).all()
    K0 = K[1:, 1:]
    assert (K0 @ np.ones(q) == -np.ones(q)).all()
    # equality Gram matrix (11^T + K + N I)/(N+2): exact checks
    Gm = (np.ones((Nn * Nn, Nn * Nn), int) + K + Nn * np.eye(Nn * Nn, dtype=int))
    assert (np.diag(Gm) == Nn + 2).all() and (Gm[K == -1] == 0).all()
    assert (Gm[1:, 1:].sum(axis=1) == (Nn - 1) * (Nn + 2)).all()
    assert Fraction(int(Gm[1:, 1:].sum()), (Nn + 2) * q * q) == Fraction(1, Nn + 1)
    ev = np.linalg.eigvalsh(K.astype(float))
    assert ev.min() > -Nn - 1e-9          # K + N I >= 0 (numerical; exact from K^2 = N^2)
print("full shell, N = 2,4,8,16: K^2 = N^2 I, K_0 1 = -1, Gram (11^T+K+NI)/(N+2) has unit diagonal,"
      " zeros where K = -1, off-origin squared mean exactly 1/(N+1)")

print()
print("ALL CHECKS PASSED in %.1f s" % (time.time() - T0))
