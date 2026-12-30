"""Section 28: p = 11, non-symmetric short lists sampled.  A = 11u (u in [0, K], least 0, largest K,
at least 6 distinct values, no common factor).  Necessary conditions first, from the law of 2e for
n = 11: at X = -1 (2^11 must divide 11*E_b - m*E_a for some admissible E_b) and at a cube root of 1
(b16_local3c.divisible_w with exponent 11).  Then the fixed-A lattice model (11 equations) with HiGHS.
Usage: b16_p11_sample.py m KMIN KMAX secs count seed log"""
import sys, json, random, math
from math import comb
from fractions import Fraction as Fr
from fpylll import IntegerMatrix, LLL
import highspy, numpy as np
from b16_local3c import divisible_w
P = 11

def window(A, m):
    mu = Fr(sum(A), len(A))
    R = (float(Fr(m, P) * sum((Fr(a) - mu) ** (P - 1) for a in A))) ** (1 / (P - 1))
    return math.ceil(float(mu) - R - 1e-9), math.floor(float(mu) + R + 1e-9)

def passes(A, m):
    Ea = sum(1 if a % 2 == 0 else -1 for a in A)
    if not any((P * Eb - m * Ea) % 2 ** P == 0 for Eb in range(-m, m + 1, 2)): return False
    a = [sum(1 for x in A if x % 3 == c) for c in range(3)]
    for b0 in range(m + 1):
        for b1 in range(m + 1 - b0):
            b2 = m - b0 - b1
            if divisible_w(P * (b0 - b2) - m * (a[0] - a[2]), P * (b1 - b2) - m * (a[1] - a[2]), P): return True
    return False

def partner(A, m, secs):
    lo, hi = window(A, m)
    xs = list(range(lo, hi + 1)); n = len(xs)
    rows = [[P * comb(x - lo, j) for x in xs] for j in range(P)]
    rhs = [m * sum(comb(a - lo, j) for a in A) for j in range(P)]
    N = 10 ** 60; N1 = 10 ** 8; r = P
    Bm = IntegerMatrix(n + 1, n + 1 + r)
    for i in range(n):
        Bm[i, i] = 1
        for q in range(r): Bm[i, n + 1 + q] = N * rows[q][i]
    Bm[n, n] = N1
    for q in range(r): Bm[n, n + 1 + q] = -N * rhs[q]
    LLL.reduction(Bm)
    vecs = [[Bm[i, j] for j in range(n + 1 + r)] for i in range(n + 1)]
    ker = [v[:n] for v in vecs if v[n] == 0 and all(x == 0 for x in v[n + 1:])]
    part = [v for v in vecs if abs(v[n]) == N1 and all(x == 0 for x in v[n + 1:])]
    if not part: return "no integer solution", None
    t = part[0][n] // N1; x0 = [t * x for x in part[0][:n]]; r2 = len(ker)
    h = highspy.Highs(); h.setOptionValue("output_flag", False); h.setOptionValue("time_limit", float(secs)); h.setOptionValue("threads", 1)
    h.addVars(r2, np.full(r2, -1e7), np.full(r2, 1e7))
    h.changeColsIntegrality(r2, np.arange(r2, dtype=np.int32), np.array([highspy.HighsVarType.kInteger] * r2))
    for i in range(n):
        idx = [tt for tt in range(r2) if ker[tt][i]]
        h.addRow(float(-x0[i]), float(m - x0[i]), len(idx), np.array(idx, dtype=np.int32), np.array([float(ker[tt][i]) for tt in idx]))
    h.run()
    if h.getInfo().primal_solution_status == 2:
        sol = h.getSolution().col_value; lamv = [round(sol[tt]) for tt in range(r2)]
        X = [x0[i] + sum(ker[tt][i] * lamv[tt] for tt in range(r2)) for i in range(n)]
        if min(X) >= 0: return "found", [x for x, c in zip(xs, X) for _ in range(c)]
    return h.modelStatusToString(h.getModelStatus()), None

def check(A, B):
    return all(Fr(sum(x ** j for x in A), P) == Fr(sum(y ** j for y in B), len(B)) for j in range(1, P))

if __name__ == "__main__":
    m, KMIN, KMAX, secs, count, seed = map(int, sys.argv[1:7]); log = sys.argv[7]
    rng = random.Random(seed); tried = 0
    while tried < count:
        K = rng.randint(KMIN, KMAX)
        u = sorted([0, K] + [rng.randint(0, K) for _ in range(9)])
        if len(set(u)) < 6 or math.gcd(*u) != 1: continue
        A = [P * x for x in u]
        if not passes(A, m): continue
        tried += 1
        st, B = partner(A, m, secs)
        ok = bool(B) and len(B) == m and check(A, B)
        with open(log, "a") as f:
            f.write(json.dumps({"m": m, "A": A, "status": "found" if ok else st, "B": B if ok else None}) + "\n")
        if ok: print(f"FOUND p=11 m={m} A={A}", flush=True)
