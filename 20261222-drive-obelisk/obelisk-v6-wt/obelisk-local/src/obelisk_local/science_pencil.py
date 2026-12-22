"""Pure arithmetic from Obelisk v6 b52ee004, engine/information/memory_vs_action.py."""

from fractions import Fraction as F


def mul(A, B):
    n = len(A)
    return [[sum(A[i][k] * B[k][j] for k in range(n)) for j in range(n)] for i in range(n)]


def sub(A, B):
    return [[a - b for a, b in zip(r, s)] for r, s in zip(A, B)]


def add(A, B):
    return [[a + b for a, b in zip(r, s)] for r, s in zip(A, B)]


def neg(A):
    return [[-a for a in r] for r in A]


def tr(A):
    return sum(A[i][i] for i in range(len(A)))


def det2(A):
    return A[0][0] * A[1][1] - A[0][1] * A[1][0]


def comm(A, B):
    return sub(mul(A, B), mul(B, A))


def inv(A, B):
    C = comm(A, B)
    return tr(mul(C, C)) / (2 * det2(sub(B, A)))


def q(A, B):
    C2 = mul(comm(A, B), comm(A, B))
    assert C2[0][1] == 0 and C2[1][0] == 0 and C2[0][0] == C2[1][1]
    return C2[0][0]


def action_AB(A, B):
    """Finster's action on the moduli of the eigenvalues of AB, (|l1| - |l2|)^2 / 2."""
    M = mul(A, B)
    t, d = tr(M), det2(M)
    disc = t * t - 4 * d
    if disc <= 0:
        return F(0)
    return (disc if d > 0 else t * t) / 2
