"""Section 24: the joint search (both lists unknown, lattice reduction, HiGHS) for any prime p.
A lies on the grid p*{0..K} (after a shift A lies in pZ), B on the window [-e, pK + e].
Equations (binomial basis): p * sum_x c_x C(x - lo, j) = m * sum_y d_y C(y - lo, j), j = 0..p-1,
sum d = p.  A must have at least (p+1)/2 distinct values (fewer are fixed by the means).
Usage: b16_joint_p.py p m K e secs"""
import sys, math
from math import comb
from fractions import Fraction as Fr
from fpylll import IntegerMatrix, LLL
import highspy, numpy as np

def solve(p, m, K, e, secs):
    lo, hi = -e, p * K + e
    xs = list(range(lo, hi + 1)); ys = [p * k for k in range(K + 1)]
    nB, nA = len(xs), len(ys); n = nB + nA
    rows = [[p * comb(x - lo, j) for x in xs] + [-m * comb(y - lo, j) for y in ys] for j in range(p)]
    rows.append([0] * nB + [1] * nA); rhs = [0] * p + [p]
    r = len(rows); N = 10 ** 40; N1 = 10 ** 8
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
    if not part: return "no integer solution", None, None
    t = part[0][n] // N1; x0 = [t * x for x in part[0][:n]]; r2 = len(ker)
    h = highspy.Highs(); h.setOptionValue("output_flag", False); h.setOptionValue("time_limit", float(secs))
    inf = highspy.kHighsInf
    nv = r2 + nA
    h.addVars(nv, np.array([-1e5] * r2 + [0] * nA, dtype=float), np.array([1e5] * r2 + [1] * nA, dtype=float))
    h.changeColsIntegrality(nv, np.arange(nv, dtype=np.int32), np.array([highspy.HighsVarType.kInteger] * nv))
    ub = [m] * nB + [p] * nA
    for i in range(n):
        idx = [tt for tt in range(r2) if ker[tt][i]]; coef = [float(ker[tt][i]) for tt in idx]
        h.addRow(float((1 if i == nB else 0) - x0[i]), float(ub[i] - x0[i]), len(idx), np.array(idx, dtype=np.int32), np.array(coef))
        if i >= nB:
            jy = r2 + (i - nB)
            h.addRow(float(-x0[i]), inf, len(idx) + 1, np.array(idx + [jy], dtype=np.int32), np.array(coef + [-1.0]))
            h.addRow(-inf, float(-x0[i]), len(idx) + 1, np.array(idx + [jy], dtype=np.int32), np.array(coef + [-float(p)]))
    h.addRow(float((p + 1) // 2), inf, nA, np.arange(r2, r2 + nA, dtype=np.int32), np.ones(nA))
    h.run()
    if h.getInfo().primal_solution_status == 2:
        sol = h.getSolution().col_value; lamv = [round(sol[tt]) for tt in range(r2)]
        X = [x0[i] + sum(ker[tt][i] * lamv[tt] for tt in range(r2)) for i in range(n)]
        A = [y for y, c in zip(ys, X[nB:]) for _ in range(c)]
        B = [x for x, c in zip(xs, X[:nB]) for _ in range(c)]
        return "found", A, B
    return h.modelStatusToString(h.getModelStatus()), None, None

def check(p, A, B):
    return len(A) == p and min(B) >= -10 ** 9 and all(Fr(sum(x ** j for x in A), p) == Fr(sum(y ** j for y in B), len(B)) for j in range(1, p))

if __name__ == "__main__":
    p, m, K, e, secs = map(int, sys.argv[1:6])
    st, A, B = solve(p, m, K, e, secs)
    print(f"p={p} m={m} ({m % p} mod {p}) K={K} e={e}: {st}", flush=True)
    if A:
        print("A =", A); print("B =", B)
        print("lengths", len(A), len(B), "; means 1..p-1 equal (exact):", check(p, A, B), flush=True)
