"""B16, symmetric collisions for any prime p, by lattice reformulation (Aardal-Hurkens-Lenstra).
Fixed short list A = p*{0 (a0 times), +-u (u in half)}.  Unknowns: x = (c0, c_1..c_V), the number of
zeros of B and the number of pairs +-v.  Equations (binomial basis in w = x^2):
    c0 + 2*sum c_v = m;   p * sum_v c_v C(v^2, j) = m * sum_A C(a^2, j)   (j = 1..(p-1)/2).
LLL gives a particular solution x0 and a reduced basis of the kernel; then CP-SAT looks for
x = x0 + sum lambda_i k_i >= 0 with small coefficients only.  Usage: b16_lattice.py p m V a0 u1,u2,.. secs"""
import sys
from math import comb
from fractions import Fraction as Fr
from fpylll import IntegerMatrix, LLL
from ortools.sat.python import cp_model

def solve(p, m, V, a0, half, secs, lam=60, keq=None):
    k = (p - 1) // 2 if keq is None else keq          # keq w-equations = means 1..2*keq equal
    n = V + 1
    rows = [[1] + [2] * V]                                              # count
    rhs = [m]
    for j in range(1, k + 1):
        rows.append([0] + [p * comb(v * v, j) for v in range(1, V + 1)])
        rhs.append(m * sum(comb(p * p * u * u, j) for u in half))   # each pair counted once on both sides
    r = len(rows)
    N = 10 ** 30; N1 = 10 ** 8                      # large N1: exactly one reduced row has t = +-1
    B = IntegerMatrix(n + 1, n + 1 + r)
    for i in range(n):
        B[i, i] = 1
        for e in range(r): B[i, n + 1 + e] = N * rows[e][i]
    B[n, n] = N1
    for e in range(r): B[n, n + 1 + e] = -N * rhs[e]
    LLL.reduction(B)
    vecs = [[B[i, j] for j in range(n + 1 + r)] for i in range(n + 1)]
    ker = [v[:n] for v in vecs if v[n] == 0 and all(x == 0 for x in v[n + 1:])]
    part = [v for v in vecs if abs(v[n]) == N1 and all(x == 0 for x in v[n + 1:])]
    if not part:
        return "no integer solution", None
    x0 = [s * x for s, x in zip([part[0][n] // N1] * n, part[0][:n])]
    # exact bounds on lambda: lambda = G (x - x0) with G = (K K^T)^-1 K, and 0 <= x_i <= m (or m//2)
    from fractions import Fraction as Fq
    r2 = len(ker)
    KK = [[Fq(sum(a * b for a, b in zip(ker[i], ker[j]))) for j in range(r2)] for i in range(r2)]
    inv = [[Fq(int(i == j)) for j in range(r2)] for i in range(r2)]
    for c in range(r2):
        pv = next(rr for rr in range(c, r2) if KK[rr][c] != 0)
        KK[c], KK[pv] = KK[pv], KK[c]; inv[c], inv[pv] = inv[pv], inv[c]
        f0 = KK[c][c]; KK[c] = [x / f0 for x in KK[c]]; inv[c] = [x / f0 for x in inv[c]]
        for rr in range(r2):
            if rr != c and KK[rr][c] != 0:
                f = KK[rr][c]; KK[rr] = [x - f * y for x, y in zip(KK[rr], KK[c])]; inv[rr] = [x - f * y for x, y in zip(inv[rr], inv[c])]
    G = [[sum(inv[i][t] * ker[t][j] for t in range(r2)) for j in range(n)] for i in range(r2)]
    xmax = [m] + [m // 2] * V
    bounds = []
    for i in range(r2):
        lo = sum(g * ((0 - x0[j]) if g > 0 else (xmax[j] - x0[j])) for j, g in enumerate(G[i]))
        hi = sum(g * ((xmax[j] - x0[j]) if g > 0 else (0 - x0[j])) for j, g in enumerate(G[i]))
        bounds.append((int(lo) - 1, int(hi) + 1))
    M = cp_model.CpModel()
    L = [M.NewIntVar(lo, hi, f"l{i}") for i, (lo, hi) in enumerate(bounds)]
    X = []
    for i in range(n):
        e = x0[i] + sum(kv[i] * L[t] for t, kv in enumerate(ker) if kv[i])
        xi = M.NewIntVar(0, m, f"x{i}"); M.Add(xi == e); X.append(xi)
    nz = [M.NewBoolVar(f"nz{v}") for v in range(1, V + 1) if v % p]
    for b_, v in zip(nz, [v for v in range(1, V + 1) if v % p]):
        M.Add(X[v] >= 1).OnlyEnforceIf(b_); M.Add(X[v] == 0).OnlyEnforceIf(b_.Not())
    M.AddBoolOr(nz)
    S = cp_model.CpSolver(); S.parameters.max_time_in_seconds = secs; S.parameters.num_workers = 4
    st = S.Solve(M)
    if st in (cp_model.OPTIMAL, cp_model.FEASIBLE):
        xs = [S.Value(x) for x in X]
        Bl = sorted([0] * xs[0] + [s * v for v in range(1, V + 1) for _ in range(xs[v]) for s in (1, -1)])
        return "found", Bl
    return S.StatusName(st), None

def check(A, B, J):
    return all(Fr(sum(x ** j for x in A), len(A)) == Fr(sum(y ** j for y in B), len(B)) for j in range(1, J + 1))

if __name__ == "__main__":
    p, m, V, a0 = map(int, sys.argv[1:5]); half = [int(t) for t in sys.argv[5].split(",")]; secs = int(sys.argv[6])
    A = sorted([0] * a0 + [s * p * u for u in half for s in (1, -1)])
    assert len(A) == p
    st, Bl = solve(p, m, V, a0, half, secs)
    print(f"p={p} m={m} V={V} A={A}: {st}", flush=True)
    if Bl:
        first = next(j for j in range(p, 60) if not check(A, Bl, j))
        print("B =", Bl); print("lengths", len(A), len(Bl), "; means 1..p-1 equal (exact):", check(A, Bl, p - 1), "; first differing mean:", first)
