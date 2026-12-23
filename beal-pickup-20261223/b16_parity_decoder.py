"""B16, parity range: a decoder that reads the moment record only (odd lengths).

Input: the power means M_1..M_J of an unknown rational list, and candidate lengths that are
odd, pairwise without common factor, with 2*L*L' <= 2^J for every pair.
Steps (all exact, no search over lists):
 1. moments of d = (difference of two independent draws), from the record;
 2. scale: k = the largest kappa for which all E[C(d / 2^kappa, j)], j = 1..J, have odd
    denominators  (proof in NEW-RESULTS 2d: it is the power of 2 common to all differences);
 3. g = sum_{j<=J} (-2)^j E[C(d / 2^k, j)]  =  (E/L)^2 modulo 2^(J+1),
    E = (#even) - (#odd) of the list in lowest form;
 4. the length is the only candidate L for which g*L^2 is the square of an odd integer
    of size below L.
"""
from fractions import Fraction as Fr
from math import comb, factorial
from itertools import combinations_with_replacement as cwr
import random

def v2(x):
    if x == 0: return 10**9
    n, d, v = abs(x.numerator), x.denominator, 0
    while n % 2 == 0: n //= 2; v += 1
    while d % 2 == 0: d //= 2; v -= 1
    return v

def diff_moments(M, J):
    Mx = [Fr(1)] + list(M)
    return [sum(comb(j, i) * (-1) ** (j - i) * Mx[i] * Mx[j - i] for i in range(j + 1)) for j in range(J + 1)]

_binpoly = {}
def binpoly(j):
    if j not in _binpoly:
        poly = [Fr(1)]
        for r in range(j):
            new = [Fr(0)] * (len(poly) + 1)
            for k, c in enumerate(poly):
                new[k + 1] += c; new[k] -= r * c
            poly = new
        _binpoly[j] = [c / factorial(j) for c in poly]
    return _binpoly[j]

def binom_moments(dm, J, kappa):
    sc = [dm[i] / Fr(2) ** (kappa * i) for i in range(J + 1)]
    return [sum(c * sc[i] for i, c in enumerate(binpoly(j))) for j in range(J + 1)]

def decode(M, J, lengths):
    dm = diff_moments(M, J)
    if dm[2] == 0: return 'constant', None
    kappa = v2(dm[2]) // 2 + 1
    while True:
        bm = binom_moments(dm, J, kappa)
        if all(b.denominator % 2 for b in bm): break
        kappa -= 1
    g = sum((-2) ** j * bm[j] for j in range(J + 1))
    mod = 2 ** (J + 1)
    out = []
    for L in lengths:
        t = g * L * L
        t = t.numerator * pow(t.denominator, -1, mod) % mod
        if any((E * E - t) % mod == 0 for E in range(-L + 2, L - 1, 2)):
            out.append(L)
    return out, kappa

def true_scale(x):
    return min(v2(Fr(a) - Fr(b)) for a in x for b in x if a != b)

if __name__ == "__main__":
    rng = random.Random(11)
    # 1. every nonconstant integer list in a box, lengths 3 and 5, six means (2*15 <= 64)
    bad = tot = 0
    for L, R in ((3, 16), (5, 8)):
        for x in cwr(range(R + 1), L):
            if len(set(x)) == 1: continue
            M = [Fr(sum(v ** j for v in x), L) for j in range(1, 6)]
            ans, kap = decode(M, 5, (3, 5)); tot += 1
            if ans != [L] or kap != true_scale(x): bad += 1
    print(f"all lists in a box, lengths 3 and 5, five means: {tot} lists, wrong length or wrong scale: {bad}")
    # 2. random rational lists with hidden scale and shift
    bad = tot = 0
    for n, m, J in ((3, 5, 5), (5, 7, 7), (3, 7, 6), (7, 9, 7), (5, 11, 7), (5, 9, 7), (9, 11, 8), (11, 13, 9), (3, 13, 7), (13, 17, 9)):
        assert 2 * n * m <= 2 ** J
        for _ in range(1500):
            L = rng.choice((n, m))
            v = [rng.randint(-60, 60) for _ in range(L)]
            if len(set(v)) == 1: continue
            scale = Fr(rng.choice([1, 3, 5, 7, 9, 15]), rng.choice([1, 3, 7, 11])) * Fr(2) ** rng.randint(-6, 6)
            shift = Fr(rng.randint(-99, 99), rng.choice([1, 2, 4, 3, 12, 64]))
            x = [scale * a + shift for a in v]
            M = [sum(a ** j for a in x) / L for j in range(1, J + 1)]
            ans, kap = decode(M, J, (n, m)); tot += 1
            if ans != [L] or kap != true_scale(x): bad += 1
    print(f"random rational lists, hidden scale and shift, ten pairs of odd lengths: {tot} lists, wrong: {bad}")
    # 3. adversarial: the number of odd entries is a power of two, entries large
    bad = tot = 0
    for n, m, J, o in ((5, 9, 7, 4), (9, 5, 7, 8), (17, 3, 7, 16), (9, 7, 7, 8), (17, 5, 8, 16), (33, 3, 8, 32)):
        for _ in range(1500):
            L = n
            v = [2 * rng.randint(-2000, 2000) + 1 for _ in range(o)] + [2 * rng.randint(-2000, 2000) for _ in range(L - o)]
            x = [Fr(a) for a in v]
            M = [sum(a ** j for a in x) / L for j in range(1, J + 1)]
            ans, kap = decode(M, J, (n, m)); tot += 1
            if ans != [L] or kap != 0: bad += 1
    print(f"hard cases (odd entries a power of two in number, large entries): {tot} lists, wrong: {bad}")

    # 4. one odd length n against one even length m = 2^h * m1: run the decoder with the
    #    single candidate n; answer n if it accepts, m if it does not.
    #    Proved when 2^J >= 2*n*m*2^h and 2^J >= m^2  (NEW-RESULTS 2d).
    bad = tot = 0
    for n, m in ((3, 2), (5, 6), (7, 4), (5, 12), (5, 16), (9, 8), (7, 10), (11, 6), (3, 20), (3, 44)):
        h = 0
        while m % 2 ** (h + 1) == 0: h += 1
        m1 = m // 2 ** h
        J = 1
        while 2 ** J < 2 * n * m * 2 ** h or 2 ** J < m * m: J += 1
        for _ in range(1200):
            L = rng.choice((n, m))
            v = [rng.randint(-50, 50) for _ in range(L)]
            if rng.random() < 0.3:                       # hard: all of one parity, or few odd
                v = [2 * a for a in v]; v[0] += rng.choice((0, 1, 2))
            if len(set(v)) == 1: continue
            scale = Fr(rng.choice([1, 3, 5]), rng.choice([1, 3, 7])) * Fr(2) ** rng.randint(-5, 5)
            x = [scale * a + Fr(rng.randint(-9, 9), rng.choice([1, 2, 8, 3])) for a in v]
            M = [sum(a ** j for a in x) / L for j in range(1, J + 1)]
            ans, _ = decode(M, J, (n,)); tot += 1
            if (ans == [n]) != (L == n): bad += 1
    print(f"one odd length against one even length, ten pairs: {tot} lists, wrong: {bad}")
