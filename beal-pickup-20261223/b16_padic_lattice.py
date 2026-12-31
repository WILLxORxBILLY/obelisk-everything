"""Lattice + CP-SAT search for an exact p-adic certificate (power basis).
Find counts c_x >= 0 (x in [lo, hi]) of 41 free entries with
     sum_x c_x x^j + sum_core core^j = n_j + p^E w_j   (j = 1..6),   w_j any integers,
n_j = (47/7) S_j(A).  The six core entries are fixed, so the Hensel minor 6! V(core) is known."""
import math, time
from fractions import Fraction as Fr
from fpylll import IntegerMatrix, LLL
from ortools.sat.python import cp_model
def vp(n, p):
    n = abs(n); v = 0
    if n == 0: return 10**9
    while n % p == 0: n //= p; v += 1
    return v
def vandermonde(xs):
    v = 1
    for i in range(len(xs)):
        for j in range(i + 1, len(xs)): v *= xs[j] - xs[i]
    return v
def certify(A, m, p, core, free):
    B = list(core) + list(free)
    n = [Fr(m, 7) * sum(a**j for a in A) for j in range(1, 7)]
    res = [Fr(sum(b**j for b in B)) - n[j - 1] for j in range(1, 7)]
    vres = min(vp(r.numerator, p) - vp(r.denominator, p) for r in res) if any(res) else 10**9
    delta = vp(math.factorial(6) * vandermonde(list(core)), p)
    return len(B) == m and vres >= 2 * delta + 1, vres, delta
def search(A, m, p, E, core, lo, hi, secs=600, lam=12, workers=8):
    mod = p**E
    n = [Fr(m, 7) * sum(a**j for a in A) for j in range(1, 7)]
    assert all(x.denominator % p for x in n)
    # work with integer targets: multiply by the denominator d (a unit at p)
    d = 1
    for x in n: d = d * x.denominator // math.gcd(d, x.denominator)
    R = [int(n[j - 1] * d) - d * sum(c**j for c in core) for j in range(1, 7)]
    xs = list(range(lo, hi + 1)); N = len(xs); nf = m - len(core)
    # unknowns: c_x (N), w_j (6); equations: d*sum c_x x^j - mod*w_j = R_j ; sum c_x = nf
    rows = [[d * x**j for x in xs] + [-mod * int(i == j - 1) for i in range(6)] for j in range(1, 7)]
    rows.append([1] * N + [0] * 6)
    rhs = R + [nf]
    nv = N + 6; neq = len(rows)
    Wt = 10**40; W1 = 10**6
    Bm = IntegerMatrix(nv + 1, nv + 1 + neq)
    for i in range(nv):
        Bm[i, i] = 1
        for e in range(neq): Bm[i, nv + 1 + e] = Wt * rows[e][i]
    Bm[nv, nv] = W1
    for e in range(neq): Bm[nv, nv + 1 + e] = -Wt * rhs[e]
    t0 = time.time(); LLL.reduction(Bm); tl = time.time() - t0
    vecs = [[Bm[r, c] for c in range(nv + 1 + neq)] for r in range(nv + 1)]
    kern = [v[:nv] for v in vecs if all(x == 0 for x in v[nv + 1:]) and v[nv] == 0]
    part = [v for v in vecs if all(x == 0 for x in v[nv + 1:]) and abs(v[nv]) == W1]
    if not part: return "no particular solution (equations inconsistent over Z)", None, tl
    p0 = part[0]; s = 1 if p0[nv] == W1 else -1
    c0 = [s * x for x in p0[:nv]]
    Kc = [k[:N] for k in kern]
    M = cp_model.CpModel()
    L = [M.NewIntVar(-lam, lam, f"l{i}") for i in range(len(Kc))]
    for x in range(N):
        M.Add(c0[x] + sum(Kc[k][x] * L[k] for k in range(len(Kc)) if Kc[k][x]) >= 0)
    S = cp_model.CpSolver(); S.parameters.max_time_in_seconds = secs; S.parameters.num_workers = workers
    st = S.Solve(M)
    if st in (cp_model.OPTIMAL, cp_model.FEASIBLE):
        lv = [S.Value(l) for l in L]
        c = [c0[x] + sum(Kc[k][x] * lv[k] for k in range(len(Kc))) for x in range(N)]
        free = [xs[x] for x in range(N) for _ in range(c[x])]
        return "found", free, tl
    return S.StatusName(st), None, tl
if __name__ == "__main__":
    import sys
    A = [7 * u for u in (0, 0, 1, 1, 2, 3, 4)]
    core = [6, 7, 8, 9, 10, 11]
    for p, E in ((2, 7), (2, 25), (3, 11)):
        st, free, tl = search(A, 47, p, E, core, -20, 60, secs=300)
        print(f"p={p} E={E}: {st} (LLL {tl:.1f}s)", flush=True)
        if free:
            ok, vres, delta = certify(A, 47, p, core, free)
            print(f"   free = {free}\n   residual valuation {vres}, minor valuation {delta}, Hensel 2*delta+1 = {2*delta+1}: certified {ok}", flush=True)
