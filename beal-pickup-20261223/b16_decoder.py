"""B16 pick-up: a decoder that works on the moment record alone.

Record R = (M_1..M_{p-1}), the ordinary power means of an unknown rational list.
Query q = "is the list of length p (and not constant)?"  Alternatives: length m,
with p prime >= 5, 0 < m < p(p-1)/2, p not dividing m.
The Beal session proved that R forces q (decoder exists) and stopped while it
turned that into an algorithm.  This file gives the algorithm and tests it.
All arithmetic is exact (fractions.Fraction).
"""
from fractions import Fraction as Fr
from itertools import combinations_with_replacement as cwr
from math import comb
import random, sys

INF = 10**9

def vp(x, p):
    """p-adic valuation of a nonzero Fraction."""
    if x == 0:
        return INF
    n, d, v = abs(x.numerator), x.denominator, 0
    while n % p == 0:
        n //= p; v += 1
    while d % p == 0:
        d //= p; v -= 1
    return v

def record(lst, p):
    n = len(lst)
    return [sum(Fr(x) ** j for x in lst) / n for j in range(1, p)]

def central(M, p):
    """central moments mu_2..mu_{p-1} from the record alone."""
    Mx = [Fr(1)] + list(M)
    return {j: sum(comb(j, i) * Mx[i] * (-Mx[1]) ** (j - i) for i in range(j + 1))
            for j in range(2, p)}

def decode(M, p):
    """Return 'constant', 'p' or 'not-p' from the record alone."""
    mu = central(M, p)
    if all(x == 0 for x in mu.values()):
        return 'constant'
    v = {j: vp(mu[j], p) for j in mu}
    e = min(v[j] // j for j in mu if v[j] < INF)          # p-adic scale of the record
    # Test 1 (mean is p-integral in the list's own scale)
    if all(v[j] >= (e + 1) * j - 1 for j in mu):
        return 'p'
    # Test 2 (mean has one p in the denominator): residues must be (1-j) sigma^j
    if all(v[j] == e * j for j in mu):
        nu = {}
        for j in mu:
            x = mu[j] / Fr(p) ** (e * j)
            nu[j] = x.numerator * pow(x.denominator, -1, p) % p
        sigma = nu[3] * pow(2 * nu[2], -1, p) % p
        if sigma and all(nu[j] == (1 - j) * pow(sigma, j, p) % p for j in mu):
            return 'p'
    return 'not-p'

def allowed_m(p):
    return [m for m in range(1, p * (p - 1) // 2) if m % p]

def check_witnesses():
    print("== witnesses printed in the Beal record, recomputed exactly")
    A = list(range(1, 8)); B = [1,1,2,2,2,4,4,4,4,4,6,6,6,7,7]
    ra, rb = record(A, 8), record(B, 8)
    print(" p=7,m=15 means 1..5 equal:", ra[:5] == rb[:5], [int(x) for x in ra[:5]])
    print(" sixth means:", ra[5], rb[5], "difference", ra[5] - rb[5])
    print(" decoder on A (7 powers needed: uses 1..6):", decode(record(A, 7), 7),
          "| on B:", decode(record(B, 7), 7))
    A, B = [45, 28], [49, 36, 36, 25]
    print(" k=3 pair: products", 45*28, (49*36*36*25), "=1260^2:", 49*36*36*25 == 1260**2,
          "| means", [str(x) for x in record(A, 4)], [str(x) for x in record(B, 4)])
    A = [1899,1953,1957,2079,2117,2231,2241,2323]; B = [1909,1919,2001,2037,2163,2187,2263,2321]
    ps = lambda L, j: sum(x**j for x in L)
    prod = lambda L: __import__('math').prod(L)
    print(" degree-7 pair: sums 1..6 equal:", all(ps(A,j)==ps(B,j) for j in range(1,7)),
          "| products equal:", prod(A)==prod(B), "| 7th difference:", ps(A,7)-ps(B,7))
    A = [9,13,32,50,55,59,22,40,78,96,114,116]; B = [10,11,29,39,48,57,26,64,72,100,110,118]
    print(" degree-8 pair: sums 1..7 equal:", all(ps(A,j)==ps(B,j) for j in range(1,8)),
          "| products equal:", prod(A)==prod(B), "| 8th difference:", ps(A,8)-ps(B,8))
    U, W = [1,4,4,6], [2,3,2,8]
    print(" U,W: product", prod(U), prod(W), "sums", ps(U,1), ps(W,1), "squares", ps(U,2), ps(W,2),
          "cubes", ps(U,3), ps(W,3))

def exhaustive(p, R_p, boxes):
    """Every multiset in a box: decoder must say 'p' exactly on nonconstant length-p lists."""
    bad = 0; n_p = 0; n_m = 0
    recs_p = set()
    for lst in cwr(range(R_p + 1), p):
        if len(set(lst)) == 1:
            continue
        r = record(lst, p); recs_p.add(tuple(r)); n_p += 1
        if decode(r, p) != 'p':
            bad += 1; print("  FAIL length-p", lst)
    collisions = 0
    for m, R in boxes.items():
        for lst in cwr(range(R + 1), m):
            r = record(lst, p); n_m += 1
            if tuple(r) in recs_p:
                collisions += 1
            if decode(r, p) == 'p':
                bad += 1; print("  FAIL length", m, lst)
    print(f" p={p}: {n_p} length-{p} lists and {n_m} other lists, decoder errors {bad}, "
          f"shared records {collisions}")
    return bad

def randomized(p, trials, seed):
    rng = random.Random(seed); bad = 0
    ms = allowed_m(p)
    for _ in range(trials):
        lam = Fr(rng.choice([1, 2, 3, p, p*p, 7*p, 11])) / rng.choice([1, 2, p, p*p, 3*p, 13])
        tau = Fr(rng.randint(-50, 50), rng.choice([1, 2, p, p*p, 9]))
        span = rng.choice([2, 3, p, 2*p, p*p, 40])
        a = [rng.randint(0, span) for _ in range(p)]
        if len(set(a)) > 1:
            if decode(record([lam*x + tau for x in a], p), p) != 'p':
                bad += 1; print("  FAIL A", a, lam, tau)
        m = rng.choice(ms)
        style = rng.random()
        if style < 0.4:      # adversarial: many entries in whole classes of size p
            b = []
            while len(b) + p <= m and rng.random() < 0.8:
                r0 = rng.randint(0, p - 1)
                b += [r0 + p * rng.randint(0, 3) for _ in range(p)]
            b += [p * rng.randint(0, 3) for _ in range(m - len(b))]
        else:
            b = [rng.randint(0, span) for _ in range(m)]
        if decode(record([lam*x + tau for x in b], p), p) == 'p':
            bad += 1; print("  FAIL B", m, b, lam, tau)
    print(f" p={p}: {trials} random length-p lists and {trials} random other lists "
          f"(scaled and shifted by rationals with p in them), decoder errors {bad}")
    return bad

if __name__ == "__main__":
    check_witnesses()
    print("== decoder, every list in a box")
    bad = exhaustive(5, 9, {1: 9, 2: 9, 3: 9, 4: 9, 6: 7, 7: 6, 8: 5, 9: 5})
    print("== decoder, random lists")
    for p, t in ((5, 20000), (7, 20000), (11, 6000), (13, 3000)):
        bad += randomized(p, t, 1234 + p)
    print("TOTAL DECODER ERRORS:", bad)
