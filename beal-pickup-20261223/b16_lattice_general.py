"""B16 at p = 7 for pairs that need not be symmetric (section 19).  Fixed short list A = 7*u (u integers,
least 0).  Unknowns: the count c_x of each value x of B in the window allowed by the sixth central
moment: |b - mean| <= (m/7 * sum (a - mean)^6)^(1/6).  Equations (binomial basis after shifting the
window to start at 0):  7 * sum_x c_x C(x, j) = m * sum_A C(a, j),  j = 0..6.
Lattice reduction gives a particular solution and a reduced kernel; CP-SAT then searches with exact
bounds on the coefficients, so INFEASIBLE means: no integer partner of this A at this length."""
import sys, math
from math import comb
from fractions import Fraction as Fr
from fpylll import IntegerMatrix, LLL
from ortools.sat.python import cp_model

def window(A, m):
    mu = Fr(sum(A), len(A))
    R = (float(Fr(m, 7) * sum((Fr(a) - mu) ** 6 for a in A))) ** (1 / 6)
    return math.ceil(float(mu) - R - 1e-9), math.floor(float(mu) + R + 1e-9)

def solve(A, m, secs, workers=4):
    """Exhaustive search for an integer partner of A at length m (see module text)."""
    lo, hi = window(A, m)
    xs = list(range(lo, hi + 1)); n = len(xs)
    rows = [[7 * comb(x - lo, j) for x in xs] for j in range(7)]
    rhs = [m * sum(comb(a - lo, j) for a in A) for j in range(7)]
    N = 10 ** 30; N1 = 10 ** 8; r = 7
    Bm = IntegerMatrix(n + 1, n + 1 + r)
    for i in range(n):
        Bm[i, i] = 1
        for e in range(r): Bm[i, n + 1 + e] = N * rows[e][i]
    Bm[n, n] = N1
    for e in range(r): Bm[n, n + 1 + e] = -N * rhs[e]
    LLL.reduction(Bm)
    vecs = [[Bm[i, j] for j in range(n + 1 + r)] for i in range(n + 1)]
    ker = [v[:n] for v in vecs if v[n] == 0 and all(x == 0 for x in v[n + 1:])]
    part = [v for v in vecs if abs(v[n]) == N1 and all(x == 0 for x in v[n + 1:])]
    if not part:
        return "no integer solution", None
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
    bounds = []
    for i in range(r2):
        lo_l = sum(g * ((0 - x0[j]) if g > 0 else (m - x0[j])) for j, g in enumerate(G[i]))
        hi_l = sum(g * ((m - x0[j]) if g > 0 else (0 - x0[j])) for j, g in enumerate(G[i]))
        bounds.append((math.floor(lo_l) - 1, math.ceil(hi_l) + 1))
    M = cp_model.CpModel()
    L = [M.NewIntVar(a, b, f"l{i}") for i, (a, b) in enumerate(bounds)]
    X = []
    for i in range(n):
        e = x0[i] + sum(kv[i] * L[tt] for tt, kv in enumerate(ker) if kv[i])
        xi = M.NewIntVar(0, m, f"x{i}"); M.Add(xi == e); X.append(xi)
    S = cp_model.CpSolver(); S.parameters.max_time_in_seconds = secs; S.parameters.num_workers = workers
    st = S.Solve(M)
    if st in (cp_model.OPTIMAL, cp_model.FEASIBLE):
        return "found", sorted(x for x, xi in zip(xs, X) for _ in range(S.Value(xi)))
    return S.StatusName(st), None

def check(A, B):
    return all(Fr(sum(x ** j for x in A), len(A)) == Fr(sum(y ** j for y in B), len(B)) for j in range(1, 7))

if __name__ == "__main__":
    A = [int(t) for t in sys.argv[1].split(",")]; m = int(sys.argv[2]); secs = int(sys.argv[3])
    st, B = solve(A, m, secs)
    print(A, m, window(A, m), st)
    if B: print(B, len(B), check(A, B))
