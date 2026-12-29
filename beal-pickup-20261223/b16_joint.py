"""Section 23: joint search for collisions at p = 7.  Unknowns: counts d_y of the short list A on the grid
7*{0..K} (A lies in 7Z after a shift) and counts c_x of the long list B on the window [-e, 7K + e].
Equations (binomial basis after shifting the window to start at 0): for j = 0..6,
        7 * sum_x c_x C(x - lo, j)  =  m * sum_y d_y C(y - lo, j),   sum d = 7,  sum c = m.
Lattice reduction gives a particular solution and a reduced kernel; CP-SAT searches the kernel with
exact coefficient bounds, adding: d_0 >= 1 (least entry of A at 0) and A has at least 4 distinct values.
One solve covers every short list in the window at once.  Usage: b16_joint.py m K e secs [seed]"""
import sys, math
from math import comb
from fractions import Fraction as Fr
from fpylll import IntegerMatrix, LLL
from ortools.sat.python import cp_model

def joint(m, K, e, secs, seed=0, workers=4):
    lo, hi = -e, 7 * K + e
    xs = list(range(lo, hi + 1)); ys = [7 * k for k in range(K + 1)]
    nB, nA = len(xs), len(ys); n = nB + nA
    rows = []
    for j in range(7):
        rows.append([7 * comb(x - lo, j) for x in xs] + [-m * comb(y - lo, j) for y in ys])
    rows.append([0] * nB + [1] * nA)                    # sum d = 7
    rhs = [0] * 7 + [7]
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
    r2 = len(ker)
    KK = [[Fr(sum(a * b for a, b in zip(ker[i], ker[j]))) for j in range(r2)] for i in range(r2)]
    inv = [[Fr(int(i == j)) for j in range(r2)] for i in range(r2)]
    for c in range(r2):
        pv = next(rr for rr in range(c, r2) if KK[rr][c] != 0)
        KK[c], KK[pv] = KK[pv], KK[c]; inv[c], inv[pv] = inv[pv], inv[c]
        f0 = KK[c][c]; KK[c] = [x / f0 for x in KK[c]]; inv[c] = [x / f0 for x in inv[c]]
        for rr in range(r2):
            if rr != c and KK[rr][c] != 0:
                f = KK[rr][c]; KK[rr] = [x - f * y for x, y in zip(KK[rr], KK[c])]; inv[rr] = [x - f * y for x, y in zip(inv[rr], inv[c])]
    G = [[sum(inv[i][tt] * ker[tt][j] for tt in range(r2)) for j in range(n)] for i in range(r2)]
    ub = [m] * nB + [7] * nA
    bounds = []
    for i in range(r2):
        lo_l = sum(g * ((0 - x0[j]) if g > 0 else (ub[j] - x0[j])) for j, g in enumerate(G[i]))
        hi_l = sum(g * ((ub[j] - x0[j]) if g > 0 else (0 - x0[j])) for j, g in enumerate(G[i]))
        bounds.append((math.floor(lo_l) - 1, math.ceil(hi_l) + 1))
    M = cp_model.CpModel()
    L = [M.NewIntVar(a, b, f"l{i}") for i, (a, b) in enumerate(bounds)]
    X = []
    for i in range(n):
        ex = x0[i] + sum(kv[i] * L[tt] for tt, kv in enumerate(ker) if kv[i])
        xi = M.NewIntVar(0, ub[i], f"x{i}"); M.Add(xi == ex); X.append(xi)
    D = X[nB:]
    M.Add(D[0] >= 1)
    on = []
    for i, dv in enumerate(D):
        bv = M.NewBoolVar(f"on{i}"); M.Add(dv >= 1).OnlyEnforceIf(bv); M.Add(dv == 0).OnlyEnforceIf(bv.Not()); on.append(bv)
    M.Add(sum(on) >= 4)
    S = cp_model.CpSolver(); S.parameters.max_time_in_seconds = secs; S.parameters.num_workers = workers
    S.parameters.random_seed = seed
    st = S.Solve(M)
    if st in (cp_model.OPTIMAL, cp_model.FEASIBLE):
        A = [y for y, dv in zip(ys, D) for _ in range(S.Value(dv))]
        B = [x for x, xv in zip(xs, X[:nB]) for _ in range(S.Value(xv))]
        return "found", A, B
    return S.StatusName(st), None, None

def check(A, B):
    return all(Fr(sum(x ** j for x in A), len(A)) == Fr(sum(y ** j for y in B), len(B)) for j in range(1, 7))

if __name__ == "__main__":
    m, K, e, secs = map(int, sys.argv[1:5]); seed = int(sys.argv[5]) if len(sys.argv) > 5 else 0
    st, A, B = joint(m, K, e, secs, seed)
    print(f"m={m} ({m % 7} mod 7) K={K} e={e}: {st}", flush=True)
    if A: print("A =", A); print("B =", B); print("lengths", len(A), len(B), "six means equal:", check(A, B), flush=True)
