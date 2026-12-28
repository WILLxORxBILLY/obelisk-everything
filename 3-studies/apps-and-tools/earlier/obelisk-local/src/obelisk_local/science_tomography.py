"""Pure arithmetic from Obelisk v6 b52ee004, engine/emergence/tomography.py."""

from fractions import Fraction as F


class C:
    __slots__ = ("im", "re")

    def __init__(s, re, im=0):
        s.re, s.im = F(re), F(im)

    def __add__(s, o):
        return C(s.re + o.re, s.im + o.im)

    def __sub__(s, o):
        return C(s.re - o.re, s.im - o.im)

    def __mul__(s, o):
        return C(s.re * o.re - s.im * o.im, s.re * o.im + s.im * o.re)

    def __neg__(s):
        return C(-s.re, -s.im)

    def conj(s):
        return C(s.re, -s.im)

    def __eq__(s, o):
        return s.re == o.re and s.im == o.im

    def iszero(s):
        return s.re == 0 and s.im == 0


Z0, Z1, ZI = C(0), C(1), C(0, 1)


def mat(rows):
    return [[x if isinstance(x, C) else C(x) for x in r] for r in rows]


def mmul(A, B):
    n, m, p = len(A), len(B), len(B[0])
    return [[sum((A[i][k] * B[k][j] for k in range(m)), C(0)) for j in range(p)] for i in range(n)]


def kron(A, B):
    return [
        [A[i // len(B)][j // len(B)] * B[i % len(B)][j % len(B)] for j in range(len(A) * len(B))]
        for i in range(len(A) * len(B))
    ]


def mconj(A):
    return [[x.conj() for x in r] for r in A]


def madd(A, B):
    return [[a + b for a, b in zip(r, s)] for r, s in zip(A, B)]


def mneg(A):
    return [[-a for a in r] for r in A]


def meq(A, B):
    return all(a == b for r, s in zip(A, B) for a, b in zip(r, s))


def eye(d):
    return [[C(1) if i == j else C(0) for j in range(d)] for i in range(d)]


I2 = mat([[1, 0], [0, 1]])
X2 = mat([[0, 1], [1, 0]])
Y2 = mat([[0, C(0, -1)], [C(0, 1), 0]])
Z2 = mat([[1, 0], [0, -1]])
LET = [I2, X2, Z2, Y2]  # codes 0, 1, 2, 3 as in the Lean module


def rank(vectors):
    """Exact rank of a list of Fraction vectors."""
    rows = [list(v) for v in vectors]
    r, ncol = 0, len(rows[0]) if rows else 0
    for c in range(ncol):
        piv = next((i for i in range(r, len(rows)) if rows[i][c] != 0), None)
        if piv is None:
            continue
        rows[r], rows[piv] = rows[piv], rows[r]
        pv = rows[r][c]
        for i in range(len(rows)):
            if i != r and rows[i][c] != 0:
                f = rows[i][c] / pv
                rows[i] = [a - f * b for a, b in zip(rows[i], rows[r])]
        r += 1
    return r


def realvec(A):
    return [x.re for r in A for x in r] + [x.im for r in A for x in r]


def herm_basis(d):
    """A real basis of the Hermitian d x d matrices (d^2 elements)."""
    out = []
    for i in range(d):
        E = [[C(0)] * d for _ in range(d)]
        E[i][i] = C(1)
        out.append(E)
    for i in range(d):
        for j in range(i + 1, d):
            E = [[C(0)] * d for _ in range(d)]
            E[i][j] = C(1)
            E[j][i] = C(1)
            out.append(E)
            E = [[C(0)] * d for _ in range(d)]
            E[i][j] = C(0, 1)
            E[j][i] = C(0, -1)
            out.append(E)
    return out


def fixed_dim(d, U):
    """dim of {M Hermitian d x d : U conj(M) U^{-1} = M}, U unitary with U conj(U) = +-1, or no J
    when U is None. Computed as d^2 minus the rank of the linear map M -> M - U conj(M) U^dagger."""
    basis = herm_basis(d)
    if U is None:
        return len(basis)
    Ud = [[U[j][i].conj() for j in range(d)] for i in range(d)]
    images = [realvec(madd(M, mneg(mmul(mmul(U, mconj(M)), Ud)))) for M in basis]
    return len(basis) - rank(images)


def fixed_basis(d, U, candidates):
    """The candidates (Hermitian) fixed by M -> U conj(M) U^dagger."""
    if U is None:
        return candidates
    Ud = [[U[j][i].conj() for j in range(d)] for i in range(d)]
    return [M for M in candidates if meq(mmul(mmul(U, mconj(M)), Ud), M)]


def strings(k):
    out = [[[C(1)]]]
    for _ in range(k):
        out = [kron(A, L) for A in out for L in LET]
    return out
