"""Shared exact-arithmetic helpers for the 24-cell dossier checks.

Written independently for this dossier. Nothing here is copied from the
manuscript scripts. All arithmetic is fractions.Fraction unless a function
name says "float".
"""
from fractions import Fraction as F
import itertools

# ---------------------------------------------------------------------------
# Vectors
# ---------------------------------------------------------------------------

def vec(*xs):
    return tuple(F(x) for x in xs)

def dot(u, v):
    return sum((a * b for a, b in zip(u, v)), F(0))

def add(u, v):
    return tuple(a + b for a, b in zip(u, v))

def sub(u, v):
    return tuple(a - b for a, b in zip(u, v))

def scale(c, u):
    return tuple(F(c) * a for a in u)

def neg(u):
    return tuple(-a for a in u)

def zero(n=4):
    return tuple(F(0) for _ in range(n))

# ---------------------------------------------------------------------------
# The 24-cell configuration, in the manuscript's axis order (main.tex:27-31,
# Lean axis12 at d92abba:.../TwentyFourCellContextuality.lean:112-124).
# Axes 0..3 = frame A, 4..7 = frame B (even sign parity), 8..11 = frame C.
# ---------------------------------------------------------------------------
h = F(1, 2)
AX12 = [
    vec(1, 0, 0, 0), vec(0, 1, 0, 0), vec(0, 0, 1, 0), vec(0, 0, 0, 1),
    (h, h, h, h), (h, h, -h, -h), (h, -h, h, -h), (h, -h, -h, h),
    (h, h, h, -h), (h, h, -h, h), (h, -h, h, h), (h, -h, -h, -h),
]
FRAME_OF_AXIS = ["A"] * 4 + ["B"] * 4 + ["C"] * 4
# vertex index a: a<12 -> +AX12[a], a>=12 -> -AX12[a-12]  (Lean vertex24)
V24 = [AX12[j] for j in range(12)] + [neg(AX12[j]) for j in range(12)]
FRAME_OF_VERTEX = FRAME_OF_AXIS + FRAME_OF_AXIS

def frame_vertices(fr):
    return [v for v, f in zip(V24, FRAME_OF_VERTEX) if f == fr]

def frame_axes(fr):
    return [n for n, f in zip(AX12, FRAME_OF_AXIS) if f == fr]

# ---------------------------------------------------------------------------
# Exact linear algebra
# ---------------------------------------------------------------------------

def rref(M):
    """Reduced row echelon form of a list-of-lists of Fractions. Returns (R, pivots)."""
    R = [list(map(F, row)) for row in M]
    if not R:
        return R, []
    nr, nc = len(R), len(R[0])
    piv = []
    r = 0
    for c in range(nc):
        p = None
        for i in range(r, nr):
            if R[i][c] != 0:
                p = i
                break
        if p is None:
            continue
        R[r], R[p] = R[p], R[r]
        inv = 1 / R[r][c]
        R[r] = [x * inv for x in R[r]]
        for i in range(nr):
            if i != r and R[i][c] != 0:
                f = R[i][c]
                R[i] = [a - f * b for a, b in zip(R[i], R[r])]
        piv.append(c)
        r += 1
        if r == nr:
            break
    return R, piv

def rank(M):
    return len(rref(M)[1])

def nullspace(M):
    """Basis of {x : M x = 0} (columns), exact."""
    nc = len(M[0])
    R, piv = rref(M)
    free = [c for c in range(nc) if c not in piv]
    basis = []
    for f in free:
        x = [F(0)] * nc
        x[f] = F(1)
        for i, pc in enumerate(piv):
            x[pc] = -R[i][f]
        basis.append(x)
    return basis

def solve_square(A, b):
    """Solve A x = b for square nonsingular A; returns None if singular."""
    n = len(A)
    M = [list(map(F, A[i])) + [F(b[i])] for i in range(n)]
    R, piv = rref(M)
    if piv != list(range(n)):
        return None
    return [R[i][n] for i in range(n)]

def matmul(A, B):
    return [[sum((A[i][k] * B[k][j] for k in range(len(B))), F(0)) for j in range(len(B[0]))] for i in range(len(A))]

def transpose(A):
    return [list(r) for r in zip(*A)]

def mat_vec(A, v):
    return tuple(sum((A[i][k] * v[k] for k in range(len(v))), F(0)) for i in range(len(A)))

# ---------------------------------------------------------------------------
# Polar body vertex enumeration (exact): vertices of {w : v.w <= 1 for v in V}
# ---------------------------------------------------------------------------

def polar_vertices(V, dim=4):
    verts = set()
    Vl = list(V)
    for idx in itertools.combinations(range(len(Vl)), dim):
        A = [list(Vl[i]) for i in idx]
        w = solve_square(A, [1] * dim)
        if w is None:
            continue
        w = tuple(w)
        if all(dot(v, w) <= 1 for v in Vl):
            verts.add(w)
    return sorted(verts)

# ---------------------------------------------------------------------------
# Exact simplex (two-phase, Bland's rule) for  max c.x  s.t.  A x = b, x >= 0.
# Handles redundant equality rows. Returns dict with status, x, value, y (duals).
# ---------------------------------------------------------------------------

def simplex_max(A, b, c, max_iter=100000):
    m = len(A)
    n = len(A[0]) if m else len(c)
    A = [list(map(F, row)) for row in A]
    b = [F(x) for x in b]
    c = [F(x) for x in c]
    # make b >= 0 (remember flips so the returned duals refer to the original rows)
    flip = [1] * m
    for i in range(m):
        if b[i] < 0:
            A[i] = [-x for x in A[i]]
            b[i] = -b[i]
            flip[i] = -1
    # tableau with artificials n..n+m-1
    T = [A[i] + [F(1) if j == i else F(0) for j in range(m)] + [b[i]] for i in range(m)]
    basis = [n + i for i in range(m)]
    ncol = n + m

    def pivot(r, col):
        inv = 1 / T[r][col]
        T[r] = [x * inv for x in T[r]]
        for i in range(len(T)):
            if i != r and T[i][col] != 0:
                f = T[i][col]
                Ti = T[i]
                Tr = T[r]
                T[i] = [a - f * bb for a, bb in zip(Ti, Tr)]
        basis[r] = col

    def run(cost, allowed):
        # cost: list length ncol (objective to maximize); allowed: set of columns allowed to enter
        it = 0
        while True:
            it += 1
            if it > max_iter:
                return "ITER"
            # reduced costs r_j = cost_j - cost_B B^-1 A_j  (tableau already B^-1 A)
            cb = [cost[bi] for bi in basis]
            enter = None
            for j in range(ncol):
                if j not in allowed or j in basis:
                    continue
                rj = cost[j] - sum((cb[i] * T[i][j] for i in range(len(T)) if T[i][j] != 0), F(0))
                if rj > 0:
                    enter = j
                    break  # Bland: smallest index
            if enter is None:
                return "OPTIMAL"
            # ratio test, Bland tie-break on basis index
            best = None
            for i in range(len(T)):
                if T[i][enter] > 0:
                    ratio = T[i][-1] / T[i][enter]
                    if best is None or ratio < best[0] or (ratio == best[0] and basis[i] < basis[best[1]]):
                        best = (ratio, i)
            if best is None:
                return "UNBOUNDED"
            pivot(best[1], enter)

    # Phase 1: maximize -sum(artificials)
    cost1 = [F(0)] * n + [F(-1)] * m
    st = run(cost1, set(range(ncol)))
    if st != "OPTIMAL":
        return {"status": "PHASE1_" + st}
    infeas = sum((T[i][-1] for i in range(m) if basis[i] >= n), F(0))
    if infeas != 0:
        return {"status": "INFEASIBLE", "phase1_residual": infeas}
    # drive artificials out of basis
    drop_rows = []
    for i in range(m):
        if basis[i] >= n:
            col = next((j for j in range(n) if T[i][j] != 0), None)
            if col is None:
                drop_rows.append(i)
            else:
                pivot(i, col)
    keep = [i for i in range(m) if i not in drop_rows]
    # Phase 2 over original columns only
    cost2 = c + [F(0)] * m
    # remove redundant rows from tableau (their artificial stays, value 0)
    T_keep = [T[i] for i in keep]
    basis_keep = [basis[i] for i in keep]
    T[:] = T_keep
    basis[:] = basis_keep
    st = run(cost2, set(range(n)))
    if st != "OPTIMAL":
        return {"status": st}
    x = [F(0)] * n
    for i, bi in enumerate(basis):
        if bi < n:
            x[bi] = T[i][-1]
    val = sum((ci * xi for ci, xi in zip(c, x)), F(0))
    # duals: y solves B^T y = c_B on kept rows. Columns n..n+m-1 of tableau hold B^-1 restricted.
    # y_k (original row k) = sum_i c_B[i] * (B^-1)[i][k]; B^-1 columns are artificial columns.
    cb = [cost2[bi] for bi in basis]
    y = [flip[k] * sum((cb[i] * T[i][n + k] for i in range(len(T))), F(0)) for k in range(m)]
    return {"status": "OPTIMAL", "x": x, "value": val, "y": y, "dropped_rows": drop_rows}


def check_lp_certificate(A, b, c, x, y):
    """Verify exactly: A x = b, x >= 0, A^T y >= c (dual feasibility for max), and b.y = c.x."""
    m, n = len(A), len(A[0])
    primal = all(sum((F(A[i][j]) * x[j] for j in range(n)), F(0)) == F(b[i]) for i in range(m)) and all(xj >= 0 for xj in x)
    dual = all(sum((F(A[i][j]) * y[i] for i in range(m)), F(0)) >= F(c[j]) for j in range(n))
    gap = sum((F(b[i]) * y[i] for i in range(m)), F(0)) - sum((F(c[j]) * x[j] for j in range(n)), F(0))
    return primal, dual, gap

# ---------------------------------------------------------------------------
# Symmetry group of the 24-cell, generated by closure (exact rational matrices)
# ---------------------------------------------------------------------------

def _mat_key(M):
    return tuple(tuple(r) for r in M)

def generate_group(gens, limit=5000):
    I = [[F(int(i == j)) for j in range(4)] for i in range(4)]
    seen = {_mat_key(I): I}
    frontier = [I]
    while frontier:
        new = []
        for g in frontier:
            for s in gens:
                p = matmul(s, g)
                k = _mat_key(p)
                if k not in seen:
                    seen[k] = p
                    new.append(p)
                    if len(seen) > limit:
                        raise RuntimeError("group too large")
        frontier = new
    return list(seen.values())

def f4_generators():
    def perm(p):
        M = [[F(0)] * 4 for _ in range(4)]
        for i, j in enumerate(p):
            M[j][i] = F(1)
        return M
    gens = [perm((1, 0, 2, 3)), perm((0, 2, 1, 3)), perm((0, 1, 3, 2))]
    gens.append([[F(-1) if (i == j == 0) else F(int(i == j)) for j in range(4)] for i in range(4)])
    Hm = [[F(1, 2)] * 4, [F(1, 2), F(1, 2), F(-1, 2), F(-1, 2)],
          [F(1, 2), F(-1, 2), F(1, 2), F(-1, 2)], [F(1, 2), F(-1, 2), F(-1, 2), F(1, 2)]]
    gens.append(Hm)
    return gens

# ---------------------------------------------------------------------------
# Small logging helper
# ---------------------------------------------------------------------------

class Log:
    def __init__(self):
        self.lines = []
        self.fails = 0
        self.checks = 0

    def __call__(self, *a):
        s = " ".join(str(x) for x in a)
        print(s, flush=True)
        self.lines.append(s)

    def check(self, name, cond, detail=""):
        self.checks += 1
        tag = "PASS" if cond else "FAIL"
        if not cond:
            self.fails += 1
        self(f"[{tag}] {name}" + (f" :: {detail}" if detail else ""))
        return cond

    def expect_fail(self, name, cond_that_should_be_false, detail=""):
        """Negative control: passes when the tested property is FALSE."""
        self.checks += 1
        ok = not cond_that_should_be_false
        if not ok:
            self.fails += 1
        self(f"[{'PASS' if ok else 'FAIL'}] NEGATIVE CONTROL {name} (property must fail; it {'failed' if ok else 'HELD'})" + (f" :: {detail}" if detail else ""))
        return ok

    def summary(self):
        self(f"SUMMARY: {self.checks} checks, {self.fails} failures")
        return self.fails == 0
