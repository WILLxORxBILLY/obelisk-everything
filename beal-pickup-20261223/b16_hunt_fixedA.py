"""B-only partner search for a fixed short list A (section 42).  Unknowns: multiplicities of B on the
window [lo, hi]; equations sum_B C(b - lo, j) = (m/7) sum_A C(a - lo, j), j = 0..6 (binomial basis,
linear in the multiplicities).  Lattice form (LLL kernel + particular solution) solved by HiGHS."""
import sys, time
from math import comb
from fractions import Fraction as Fr
import numpy as np, highspy
from fpylll import IntegerMatrix, LLL

def kernel_B(A, m, lo, hi):
    xs = list(range(lo, hi + 1)); n = len(xs)
    rows = [[comb(x - lo, j) for x in xs] for j in range(7)]
    rhs = []
    for j in range(7):
        t = Fr(m, 7) * sum(comb(a - lo, j) for a in A)
        if t.denominator != 1: return None
        rhs.append(int(t))
    N = 10 ** 30; N1 = 10 ** 6; r = 7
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
    if not part: return None
    t = part[0][n] // N1; x0 = [t * x for x in part[0][:n]]
    return xs, x0, ker

def solve_B(A, m, lo, hi, secs, threads=1):
    kf = kernel_B(A, m, lo, hi)
    if kf is None: return "no integral target", None
    xs, x0, ker = kf; n = len(xs); r2 = len(ker)
    h = highspy.Highs(); h.setOptionValue("output_flag", False); h.setOptionValue("time_limit", float(secs))
    h.setOptionValue("threads", threads)
    h.addVars(r2, np.array([-1e5] * r2, dtype=float), np.array([1e5] * r2, dtype=float))
    h.changeColsIntegrality(r2, np.arange(r2, dtype=np.int32), np.array([highspy.HighsVarType.kInteger] * r2))
    for i in range(n):
        idx = [tt for tt in range(r2) if ker[tt][i]]
        h.addRow(float(-x0[i]), float(m - x0[i]), len(idx), np.array(idx, dtype=np.int32), np.array([float(ker[tt][i]) for tt in idx]))
    h.run()
    if h.getInfo().primal_solution_status == 2:
        sol = h.getSolution().col_value
        lam = [round(s) for s in sol[:r2]]
        X = [x0[i] + sum(ker[tt][i] * lam[tt] for tt in range(r2)) for i in range(n)]
        if min(X) >= 0:
            B = [x for x, c in zip(xs, X) for _ in range(c)]
            return "found", B
    return h.modelStatusToString(h.getModelStatus()), None

def check(A, B):
    return len(A) == 7 and all(Fr(sum(x ** j for x in A), 7) == Fr(sum(y ** j for y in B), len(B)) for j in range(1, 7))

if __name__ == "__main__":
    import json
    known = json.load(open('b16_highs_found.json'))
    for k in known:
        A, m = k['A'], k['m']; lo, hi = min(A) - 16, max(A) + 16
        t0 = time.time(); st, B = solve_B(A, m, lo, hi, 300)
        print(f"known A={A} m={m}: {st} in {time.time()-t0:.1f}s", "check", check(A, B) if B else "-", flush=True)
