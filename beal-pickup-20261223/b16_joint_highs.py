"""Section 23: the joint model of b16_joint.py solved by HiGHS (branch and cut) instead of CP-SAT.
Same lattice reformulation; variables are the kernel coefficients (integers) and the counts follow
linearly.  Usage: b16_joint_highs.py m K e secs"""
import sys, math
from math import comb
from fractions import Fraction as Fr
from fpylll import IntegerMatrix, LLL
import highspy, numpy as np

def kernel_form(m, K, e, ehi=None):
    lo, hi = -e, 7 * K + (e if ehi is None else ehi)
    xs = list(range(lo, hi + 1)); ys = [7 * k for k in range(K + 1)]
    nB, nA = len(xs), len(ys); n = nB + nA
    rows = [[7 * comb(x - lo, j) for x in xs] + [-m * comb(y - lo, j) for y in ys] for j in range(7)]
    rows.append([0] * nB + [1] * nA); rhs = [0] * 7 + [7]
    r = len(rows); N = 10 ** 30; N1 = 10 ** 8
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
    t = part[0][n] // N1; x0 = [t * x for x in part[0][:n]]
    return xs, ys, x0, ker

def solve(m, K, e, secs, ehi=None):
    xs, ys, x0, ker = kernel_form(m, K, e, ehi)
    nB, nA = len(xs), len(ys); n = nB + nA; r2 = len(ker)
    h = highspy.Highs(); h.setOptionValue("output_flag", False); h.setOptionValue("time_limit", float(secs))
    inf = highspy.kHighsInf
    lam = [h.addIntegral(lb=-10 ** 4, ub=10 ** 4) for _ in range(r2)] if hasattr(h, "addIntegral") else None
    # build with the low-level API for portability
    h = highspy.Highs(); h.setOptionValue("output_flag", False); h.setOptionValue("time_limit", float(secs))
    nv = r2 + nA                       # lambdas, then on-indicators for A's values
    h.addVars(nv, np.array([-1e4] * r2 + [0] * nA, dtype=float), np.array([1e4] * r2 + [1] * nA, dtype=float))
    h.changeColsIntegrality(nv, np.arange(nv, dtype=np.int32), np.array([highspy.HighsVarType.kInteger] * nv))
    ub = [m] * nB + [7] * nA
    for i in range(n):
        idx = [tt for tt in range(r2) if ker[tt][i]]
        coef = [float(ker[tt][i]) for tt in idx]
        lo_i = (1 if i == nB else 0) - x0[i]
        h.addRow(float(lo_i), float(ub[i] - x0[i]), len(idx), np.array(idx, dtype=np.int32), np.array(coef))
        if i >= nB:                    # d_y >= on_y and d_y <= 7 on_y
            jy = r2 + (i - nB)
            h.addRow(float(-x0[i]), inf, len(idx) + 1, np.array(idx + [jy], dtype=np.int32), np.array(coef + [-1.0]))
            h.addRow(-inf, float(-x0[i]), len(idx) + 1, np.array(idx + [jy], dtype=np.int32), np.array(coef + [-7.0]))
    h.addRow(4.0, inf, nA, np.arange(r2, r2 + nA, dtype=np.int32), np.ones(nA))
    h.run()
    st = h.getModelStatus()
    if h.getInfo().primal_solution_status == 2:
        sol = h.getSolution().col_value
        lamv = [round(sol[tt]) for tt in range(r2)]
        X = [x0[i] + sum(ker[tt][i] * lamv[tt] for tt in range(r2)) for i in range(n)]
        A = [y for y, c in zip(ys, X[nB:]) for _ in range(c)]
        B = [x for x, c in zip(xs, X[:nB]) for _ in range(c)]
        return "found", A, B
    return h.modelStatusToString(st), None, None

def check(A, B):
    return len(A) == 7 and all(Fr(sum(x ** j for x in A), len(A)) == Fr(sum(y ** j for y in B), len(B)) for j in range(1, 7))

if __name__ == "__main__":
    m, K, e, secs = map(int, sys.argv[1:5]); ehi = int(sys.argv[5]) if len(sys.argv) > 5 else None
    st, A, B = solve(m, K, e, secs, ehi)
    print(f"m={m} ({m % 7} mod 7) K={K} window [{-e}, {7*K + (e if ehi is None else ehi)}]: {st}", flush=True)
    if A: print("A =", A); print("B =", B); print("lengths", len(A), len(B), "check:", check(A, B), flush=True)
