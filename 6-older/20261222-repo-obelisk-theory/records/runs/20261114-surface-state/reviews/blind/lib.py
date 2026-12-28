"""Blind reviewer's own exact tools (tracker #226). Written from STATEMENTS.md only."""
from fractions import Fraction as F
import random

# ---------- exact linear algebra ----------
def rref(M):
    M = [[F(v) for v in row] for row in M]
    rows = len(M); cols = len(M[0]) if rows else 0
    piv = []; r = 0
    for c in range(cols):
        p = None
        for i in range(r, rows):
            if M[i][c] != 0:
                p = i; break
        if p is None:
            continue
        M[r], M[p] = M[p], M[r]
        pv = M[r][c]
        M[r] = [v / pv for v in M[r]]
        for i in range(rows):
            if i != r and M[i][c] != 0:
                f = M[i][c]
                M[i] = [a - f * b for a, b in zip(M[i], M[r])]
        piv.append(c); r += 1
        if r == rows:
            break
    return M[:r], piv

def rank(M):
    if not M:
        return 0
    return len(rref(M)[1])

def nullspace(M, ncols=None):
    if not M:
        return [[F(int(i == j)) for i in range(ncols)] for j in range(ncols)]
    ncols = len(M[0])
    R, piv = rref(M)
    free = [c for c in range(ncols) if c not in piv]
    basis = []
    for f in free:
        v = [F(0)] * ncols
        v[f] = F(1)
        for i, c in enumerate(piv):
            v[c] = -R[i][f]
        basis.append(v)
    return basis

def matmul(A, B):
    Bt = list(zip(*B))
    return [[sum((a * b for a, b in zip(row, col)), F(0)) for col in Bt] for row in A]

def matvec(A, v):
    return [sum((a * b for a, b in zip(row, v)), F(0)) for row in A]

def same_space(U, W):
    """U, W lists of vectors (rows). True if spans equal."""
    ru, rw = rank(U) if U else 0, rank(W) if W else 0
    if ru != rw:
        return False
    return rank(U + W) == ru

# ---------- lattice ----------
def places(n):
    return [(i, j) for i in range(n) for j in range(i + 1)]

def isplace(x, n):
    i, j = x
    return 0 <= j <= i <= n - 1

def moves(x, n):
    i, j = x
    out = []
    for y in [(i + 1, j), (i - 1, j), (i, j + 1), (i, j - 1)]:
        if isplace(y, n):
            out.append(y)
    return out

def unknowns(n, removal=True):
    P = places(n)
    U = [('r', x, y) for x in P for y in moves(x, n)]
    if removal:
        U += [('k', x) for x in P]
    return U

def generator(n, vals):
    """vals: dict unknown->value. Returns A with de/dt = A e."""
    P = places(n); idx = {x: a for a, x in enumerate(P)}; N = len(P)
    A = [[F(0)] * N for _ in range(N)]
    for u, v in vals.items():
        if v == 0:
            continue
        if u[0] == 'r':
            _, x, y = u
            A[idx[y]][idx[x]] += v
            A[idx[x]][idx[x]] -= v
        else:
            _, x = u
            A[idx[x]][idx[x]] -= v
    return A

# ---------- readings ----------
def read_dn(n):
    P = places(n)
    return [[F(1) if (i == k and j <= k) else F(0) for (i, j) in P] for k in range(n)]

def read_ac(n):
    P = places(n)
    return [[F(1) if (j == k and i >= k) else F(0) for (i, j) in P] for k in range(n)]

def read_T(n, w):
    w = F(w)
    D, Ac = read_dn(n), read_ac(n)
    return [[w * a + (1 - w) * b for a, b in zip(r1, r2)] for r1, r2 in zip(D, Ac)]

def read_S(n):
    P = places(n)
    return [[F(1) if (j <= k <= i) else F(0) for (i, j) in P] for k in range(n)]

# ---------- closing space ----------
def closing_equations(n, Lam, U):
    """Rows of a matrix E with E u = 0 iff Lam A(u) ker(Lam) = 0."""
    K = nullspace(Lam)
    cols = []
    for u in U:
        A = generator(n, {u: F(1)})
        LA = matmul(Lam, A)
        col = []
        for v in K:
            col += matvec(LA, v)
        cols.append(col)
    if not cols or not cols[0]:
        return []
    return [list(r) for r in zip(*cols)]

def closing_space(n, Lam, U):
    E = closing_equations(n, Lam, U)
    if not E:
        return [[F(int(a == b)) for a in range(len(U))] for b in range(len(U))]
    return nullspace(E)

def law_matrix(Lam, A):
    """M with Lam A = M Lam (Lam full row rank). Returns M and residual flag."""
    # solve M Lam = Lam A: M = Lam A Lam^T (Lam Lam^T)^{-1}
    LA = matmul(Lam, A)
    LT = [list(r) for r in zip(*Lam)]
    G = matmul(Lam, LT)
    Gi = inverse(G)
    M = matmul(matmul(LA, LT), Gi)
    ok = matmul(M, Lam) == LA
    return M, ok

def inverse(G):
    m = len(G)
    aug = [list(map(F, row)) + [F(int(i == j)) for j in range(m)] for i, row in enumerate(G)]
    R, piv = rref(aug)
    assert piv[:m] == list(range(m)), 'singular'
    return [row[m:] for row in R]

def rand_frac(rng, lo=1, hi=9, den=7):
    return F(rng.randint(lo, hi), rng.randint(1, den))
