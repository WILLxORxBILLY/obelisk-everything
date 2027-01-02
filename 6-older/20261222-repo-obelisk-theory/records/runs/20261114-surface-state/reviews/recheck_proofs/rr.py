# tracker #226. Recheck (proofs and Lean): exact rational linear algebra, written from scratch.
from fractions import Fraction as Fr


def rref(rows, ncols):
    """Return (reduced rows, pivot columns) of a list of rows (lists of Fractions)."""
    A = [list(r) for r in rows]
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
        A[r] = [x * inv for x in A[r]]
        for k in range(len(A)):
            if k != r and A[k][c] != 0:
                f = A[k][c]
                A[k] = [a - f * b for a, b in zip(A[k], A[r])]
        piv.append(c)
        r += 1
        if r == len(A):
            break
    return A[:r], piv


def rank(rows, ncols):
    return len(rref(rows, ncols)[1])


def nullspace(rows, ncols):
    R, piv = rref(rows, ncols)
    free = [c for c in range(ncols) if c not in piv]
    basis = []
    for f in free:
        v = [Fr(0)] * ncols
        v[f] = Fr(1)
        for i, pc in enumerate(piv):
            v[pc] = -R[i][f]
        basis.append(v)
    return basis


def matmul(A, B):
    m, k, n = len(A), len(B), len(B[0])
    return [[sum(A[i][t] * B[t][j] for t in range(k)) for j in range(n)] for i in range(m)]


def transpose(A):
    return [list(r) for r in zip(*A)]
