"""Own exact linear algebra (closing wording review, tracker #226). Not the owner's exact.py."""
from fractions import Fraction as Fr

def rref(A, ncols):
    A = [[Fr(v) for v in row] for row in A]
    piv = []; r = 0
    for c in range(ncols):
        p = next((i for i in range(r, len(A)) if A[i][c] != 0), None)
        if p is None: continue
        A[r], A[p] = A[p], A[r]
        inv = 1 / A[r][c]
        A[r] = [v * inv for v in A[r]]
        for i in range(len(A)):
            if i != r and A[i][c] != 0:
                f = A[i][c]
                A[i] = [a - f * b for a, b in zip(A[i], A[r])]
        piv.append(c); r += 1
        if r == len(A): break
    return A[:r], piv

def kernel(A, ncols):
    R, piv = rref(A, ncols) if A else ([], [])
    free = [c for c in range(ncols) if c not in piv]
    out = []
    for f in free:
        v = [Fr(0)] * ncols; v[f] = Fr(1)
        for row, pc in zip(R, piv):
            v[pc] = -row[f]
        out.append(v)
    return out

def rank(A, ncols):
    return len(rref(A, ncols)[1]) if A else 0

def mv(A, x):
    return [sum((a * b for a, b in zip(row, x)), Fr(0)) for row in A]
