"""Section 24: symmetric joint search for any prime p (both lists symmetric about 0, both unknown).
A = p*{0 (a0 times), +-u (a_u times)}, B = {0 (c0 times), +-v (c_v times)}.  Equal means 1..p-1 are
(p-1)/2 equations in w = x^2 (section 16c); binomial basis:
   p * sum_v c_v C(v^2, j) = m * sum_u a_u C(p^2 u^2, j),  j = 1..(p-1)/2,
   a0 + 2 sum a_u = p,  c0 + 2 sum c_v = m,  A with at least (p+1)/2 distinct values.
Lattice reduction, then HiGHS.  Usage: b16_joint_sym.py p m K V secs"""
import sys
from math import comb
from fractions import Fraction as Fr
from fpylll import IntegerMatrix, LLL
import highspy, numpy as np

def solve(p, m, K, V, secs):
    k = (p - 1) // 2
    # columns: c0, c_1..c_V, a0, a_1..a_K
    nB, nA = V + 1, K + 1; n = nB + nA
    rows = []
    for j in range(1, k + 1):
        rows.append([0] + [p * comb(v * v, j) for v in range(1, V + 1)] + [0] + [-m * comb(p * p * u * u, j) for u in range(1, K + 1)])
    rows.append([1] + [2] * V + [0] * nA); rows.append([0] * nB + [1] + [2] * K)
    rhs = [0] * k + [m, p]
    r = len(rows); N = 10 ** 60; N1 = 10 ** 8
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
    nv = r2 + K
    h.addVars(nv, np.array([-1e6] * r2 + [0] * K, dtype=float), np.array([1e6] * r2 + [1] * K, dtype=float))
    h.changeColsIntegrality(nv, np.arange(nv, dtype=np.int32), np.array([highspy.HighsVarType.kInteger] * nv))
    ub = [m] + [m // 2] * V + [p] + [k] * K
    lb = [0] * nB + [1] + [0] * K                         # a0 >= 1 (p odd)
    for i in range(n):
        idx = [tt for tt in range(r2) if ker[tt][i]]; coef = [float(ker[tt][i]) for tt in idx]
        h.addRow(float(lb[i] - x0[i]), float(ub[i] - x0[i]), len(idx), np.array(idx, dtype=np.int32), np.array(coef))
        if i > nB:                                        # a_u >= on_u, a_u <= k on_u
            jy = r2 + (i - nB - 1)
            h.addRow(float(-x0[i]), inf, len(idx) + 1, np.array(idx + [jy], dtype=np.int32), np.array(coef + [-1.0]))
            h.addRow(-inf, float(-x0[i]), len(idx) + 1, np.array(idx + [jy], dtype=np.int32), np.array(coef + [-float(k)]))
    h.addRow(float((p + 1) // 2 - 1) / 2.0, inf, K, np.arange(r2, r2 + K, dtype=np.int32), np.ones(K))   # 1 + 2*(#u) >= (p+1)/2
    # B not entirely divisible by p: some c_v with p not dividing v is positive (else divide by p)
    h.run()
    if h.getInfo().primal_solution_status == 2:
        sol = h.getSolution().col_value; lamv = [round(sol[tt]) for tt in range(r2)]
        X = [x0[i] + sum(ker[tt][i] * lamv[tt] for tt in range(r2)) for i in range(n)]
        B = sorted([0] * X[0] + [s * v for v in range(1, V + 1) for _ in range(X[v]) for s in (1, -1)])
        A = sorted([0] * X[nB] + [s * p * u for u in range(1, K + 1) for _ in range(X[nB + u]) for s in (1, -1)])
        return "found", A, B
    return h.modelStatusToString(h.getModelStatus()), None, None

def check(p, A, B):
    return all(Fr(sum(x ** j for x in A), len(A)) == Fr(sum(y ** j for y in B), len(B)) for j in range(1, p))

if __name__ == "__main__":
    p, m, K, V, secs = map(int, sys.argv[1:6])
    st, A, B = solve(p, m, K, V, secs)
    print(f"p={p} m={m} ({m % p} mod {p}) K={K} V={V}: {st}", flush=True)
    if A:
        print("A =", A); print("B =", B)
        ok = check(p, A, B); first = next((j for j in range(p, 3 * p) if not check(p, A, B) or Fr(sum(x ** j for x in A), len(A)) != Fr(sum(y ** j for y in B), len(B))), None)
        print("lengths", len(A), len(B), "; means 1..p-1 equal (exact):", ok, "; distinct values in A:", len(set(A)), flush=True)
