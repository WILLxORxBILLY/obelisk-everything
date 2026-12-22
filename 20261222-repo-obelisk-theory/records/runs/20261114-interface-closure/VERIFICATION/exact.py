"""Exact rational linear algebra, no outside libraries.  tracker #226.

Agent-written 2026-11-14.  Every matrix is a list of rows of fractions.Fraction.
"""
from fractions import Fraction as F


def rref(rows, ncols):
    """Row-reduce.  Returns (reduced rows, pivot columns)."""
    A = [list(r) for r in rows]
    piv = []
    r = 0
    for c in range(ncols):
        p = None
        for i in range(r, len(A)):
            if A[i][c] != 0:
                p = i
                break
        if p is None:
            continue
        A[r], A[p] = A[p], A[r]
        inv = 1 / A[r][c]
        A[r] = [v * inv for v in A[r]]
        for i in range(len(A)):
            if i != r and A[i][c] != 0:
                f = A[i][c]
                A[i] = [a - f * b for a, b in zip(A[i], A[r])]
        piv.append(c)
        r += 1
        if r == len(A):
            break
    return A[:r], piv


def nullspace(rows, ncols):
    """A basis of {v : rows . v = 0}.  Each basis vector is the fundamental one of a free column."""
    rows = [r for r in rows if any(x != 0 for x in r)]
    if not rows:
        return [[F(int(i == j)) for j in range(ncols)] for i in range(ncols)]
    R, piv = rref(rows, ncols)
    free = [c for c in range(ncols) if c not in piv]
    basis = []
    for f in free:
        v = [F(0)] * ncols
        v[f] = F(1)
        for row, p in zip(R, piv):
            v[p] = -row[f]
        basis.append(v)
    return basis


def rank(rows, ncols):
    rows = [r for r in rows if any(x != 0 for x in r)]
    if not rows:
        return 0
    return len(rref(rows, ncols)[1])


def matmul(A, B):
    m, p = len(B), len(B[0])
    return [[sum(row[k] * B[k][j] for k in range(m) if row[k] != 0) for j in range(p)] for row in A]


def matvec(A, v):
    return [sum(a * b for a, b in zip(row, v) if a != 0) for row in A]


def transpose(A):
    return [list(c) for c in zip(*A)]


def same_span(U, W, ncols):
    """True when the row lists U and W span the same subspace."""
    ru, rw = rank(U, ncols), rank(W, ncols)
    return ru == rw == rank(U + W, ncols)


def solve_right(A, B):
    """X with X A = B, for A square and invertible (rows lists).  Raises if A is singular."""
    m = len(A)
    At = transpose(A)
    Bt = transpose(B)
    aug = [At[i] + Bt[i] for i in range(m)]
    R, piv = rref(aug, m)
    if piv != list(range(m)):
        raise ValueError("singular")
    Xt = [R[i][m:] for i in range(m)]
    return transpose(Xt)
