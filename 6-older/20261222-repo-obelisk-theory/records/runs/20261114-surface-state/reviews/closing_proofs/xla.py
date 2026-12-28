# tracker #226. Closing-check reviewer's own exact linear algebra (Fractions). Not the owner's code.
from fractions import Fraction as Fr


def rref(rows, ncols):
    """Exact reduced row echelon form. rows: list of lists (Fractions/ints). Returns (R, pivots)."""
    A = [[Fr(v) for v in r] for r in rows]
    piv = []
    r = 0
    for c in range(ncols):
        p = None
        for k in range(r, len(A)):
            if A[k][c] != 0:
                p = k
                break
        if p is None:
            continue
        A[r], A[p] = A[p], A[r]
        inv = 1 / A[r][c]
        A[r] = [v * inv for v in A[r]]
        for k in range(len(A)):
            if k != r and A[k][c] != 0:
                f = A[k][c]
                A[k] = [a - f * b for a, b in zip(A[k], A[r])]
        piv.append(c)
        r += 1
        if r == len(A):
            break
    return A[:r], piv


def nullspace(rows, ncols):
    """Basis (list of vectors) of {v : rows v = 0}."""
    if not rows:
        return [[Fr(int(i == j)) for i in range(ncols)] for j in range(ncols)]
    R, piv = rref(rows, ncols)
    free = [c for c in range(ncols) if c not in set(piv)]
    basis = []
    for f in free:
        v = [Fr(0)] * ncols
        v[f] = Fr(1)
        for i, pc in enumerate(piv):
            v[pc] = -R[i][f]
        basis.append(v)
    return basis


def rank(rows, ncols):
    if not rows:
        return 0
    return len(rref(rows, ncols)[1])


def in_span(vec, gens, dim):
    """Is vec in span(gens)?"""
    return rank(gens + [vec], dim) == rank(gens, dim)


def matvec(M, v):
    return [sum((a * b for a, b in zip(row, v)), Fr(0)) for row in M]
