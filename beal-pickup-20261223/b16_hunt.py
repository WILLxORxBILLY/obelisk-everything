"""Section 42: hunting explicit partners at the open p = 7 lengths with larger short lists.
The joint model of section 23 (b16_joint_highs.py): A on the grid 7*{0..K}, B in [-e, 7K + e], the
multiplicities as unknowns; power sums are linear in them.  New here: A must contain both 0 and 7K
(so K <= 7, already searched completely, is excluded), HiGHS single-threaded for parallel runs.
Not a complete search: B is confined to e beyond A's span.  Usage: b16_hunt.py m K e secs"""
import sys, time
import numpy as np, highspy
from fractions import Fraction as Fr
from b16_joint_highs import kernel_form, check

def solve(m, K, e, secs):
    xs, ys, x0, ker = kernel_form(m, K, e)
    nB, nA = len(xs), len(ys); n = nB + nA; r2 = len(ker)
    h = highspy.Highs(); h.setOptionValue("output_flag", False); h.setOptionValue("time_limit", float(secs))
    h.setOptionValue("threads", 1)
    inf = highspy.kHighsInf
    nv = r2 + nA
    h.addVars(nv, np.array([-1e4] * r2 + [0] * nA, dtype=float), np.array([1e4] * r2 + [1] * nA, dtype=float))
    h.changeColsIntegrality(nv, np.arange(nv, dtype=np.int32), np.array([highspy.HighsVarType.kInteger] * nv))
    ub = [m] * nB + [7] * nA
    for i in range(n):
        idx = [tt for tt in range(r2) if ker[tt][i]]
        coef = [float(ker[tt][i]) for tt in idx]
        lo_i = (1 if i in (nB, n - 1) else 0) - x0[i]          # A contains 0 and 7K
        h.addRow(float(lo_i), float(ub[i] - x0[i]), len(idx), np.array(idx, dtype=np.int32), np.array(coef))
        if i >= nB:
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
        if min(X) >= 0:
            A = [y for y, c in zip(ys, X[nB:]) for _ in range(c)]
            B = [x for x, c in zip(xs, X[:nB]) for _ in range(c)]
            return "found", A, B
        return "found-but-negative", None, None
    return h.modelStatusToString(st), None, None

if __name__ == "__main__":
    m, K, e, secs = map(int, sys.argv[1:5])
    t0 = time.time()
    st, A, B = solve(m, K, e, secs)
    print(f"m={m} ({m % 7} mod 7) K={K} window [{-e}, {7*K + e}]: {st} ({time.time() - t0:.0f}s)", flush=True)
    if A:
        print("A =", A); print("B =", B); print("lengths", len(A), len(B), "exact check:", check(A, B), flush=True)
