"""Section 25: p = 7, symmetric short lists sampled at large size.  A = 7*{0 (a0 times), +-u} with
a0 = 1 (three pairs) or 3 (two pairs), at least 2 distinct u, no common factor; B symmetric of
length m.  Three equations in w = x^2:  7 * sum_v c_v C(v^2, j) = m * sum_pairs C(49 u^2, j),
j = 1..3, c0 + 2 sum c_v = m, |v| up to the sixth-moment bound.  Lattice reduction, then HiGHS.
Usage: b16_p7_sample_sym.py m KMIN KMAX secs count seed log"""
import sys, json, random, math
from math import comb
from fractions import Fraction as Fr
from fpylll import IntegerMatrix, LLL
import highspy, numpy as np

def partner(a0, half, m, secs, p=7):
    k = (p - 1) // 2
    A = sorted([0] * a0 + [s * p * u for u in half for s in (1, -1)])
    V = int((m / p * sum(x ** (p - 1) for x in A)) ** (1 / (p - 1))) + 1
    n = V + 1
    rows = [[0] + [p * comb(v * v, j) for v in range(1, V + 1)] for j in range(1, k + 1)] + [[1] + [2] * V]
    rhs = [m * sum(comb(p * p * u * u, j) for u in half) for j in range(1, k + 1)] + [m]
    r = len(rows); N = 10 ** 50; N1 = 10 ** 8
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
    if not part: return "no integer solution", A, None
    t = part[0][n] // N1; x0 = [t * x for x in part[0][:n]]; r2 = len(ker)
    h = highspy.Highs(); h.setOptionValue("output_flag", False); h.setOptionValue("time_limit", float(secs)); h.setOptionValue("threads", 1)
    h.addVars(r2, np.full(r2, -1e7), np.full(r2, 1e7))
    h.changeColsIntegrality(r2, np.arange(r2, dtype=np.int32), np.array([highspy.HighsVarType.kInteger] * r2))
    ub = [m] + [m // 2] * V
    for i in range(n):
        idx = [tt for tt in range(r2) if ker[tt][i]]
        h.addRow(float(-x0[i]), float(ub[i] - x0[i]), len(idx), np.array(idx, dtype=np.int32), np.array([float(ker[tt][i]) for tt in idx]))
    h.run()
    if h.getInfo().primal_solution_status == 2:
        sol = h.getSolution().col_value; lamv = [round(sol[tt]) for tt in range(r2)]
        X = [x0[i] + sum(ker[tt][i] * lamv[tt] for tt in range(r2)) for i in range(n)]
        if min(X) >= 0:
            return "found", A, sorted([0] * X[0] + [s * v for v in range(1, V + 1) for _ in range(X[v]) for s in (1, -1)])
    return h.modelStatusToString(h.getModelStatus()), A, None

def check(A, B, J=6):
    return all(Fr(sum(x ** j for x in A), len(A)) == Fr(sum(y ** j for y in B), len(B)) for j in range(1, J + 1))

if __name__ == "__main__":
    m, KMIN, KMAX, secs, count, seed = map(int, sys.argv[1:7]); log = sys.argv[7]
    rng = random.Random(seed); tried = 0
    while tried < count:
        a0 = rng.choice((1, 1, 3)); npairs = (7 - a0) // 2; K = rng.randint(KMIN, KMAX)
        half = sorted([K] + [rng.randint(1, K) for _ in range(npairs - 1)])
        if len(set(half)) < 2 or math.gcd(*half) != 1: continue
        tried += 1
        st, A, B = partner(a0, half, m, secs)
        ok = bool(B) and len(B) == m and check(A, B)
        with open(log, "a") as f:
            f.write(json.dumps({"m": m, "A": A, "status": "found" if ok else st, "B": B if ok else None}) + "\n")
        if ok: print(f"FOUND p=7 m={m} A={A}", flush=True)
