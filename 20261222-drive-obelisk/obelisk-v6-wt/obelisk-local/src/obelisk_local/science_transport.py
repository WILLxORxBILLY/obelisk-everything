"""Pure arithmetic from Obelisk v6 b52ee004, engine/dynamics/cell_holonomy.py."""

from fractions import Fraction as F


class C:
    """Exact Q(i)."""

    def __init__(self, re, im=0):
        self.re, self.im = F(re), F(im)

    def __add__(self, o):
        return C(self.re + o.re, self.im + o.im)

    def __sub__(self, o):
        return C(self.re - o.re, self.im - o.im)

    def __mul__(self, o):
        return C(self.re * o.re - self.im * o.im, self.re * o.im + self.im * o.re)

    def __truediv__(self, o):
        n = o.re * o.re + o.im * o.im
        return self * C(o.re / n, -o.im / n)

    def __neg__(self):
        return C(-self.re, -self.im)

    def __eq__(self, o):
        return self.re == o.re and self.im == o.im

    def iszero(self):
        return self.re == 0 and self.im == 0

    def js(self):
        return [str(self.re), str(self.im)]


def br(p, q):
    return p[0] * q[1] - p[1] * q[0]


def transport_matrix(x, s, y):
    """Columns: images of e1 = (1,0), e2 = (0,1)."""

    def img(v):
        k1 = br(v, s) / br(y, s)
        k2 = br(x, v) / br(x, s)
        return (k1 * y[0] + k2 * s[0], k1 * y[1] + k2 * s[1])

    c1, c2 = img((C(1), C(0))), img((C(0), C(1)))
    return [[c1[0], c2[0]], [c1[1], c2[1]]]


def mm(A, B):
    return [[A[i][0] * B[0][j] + A[i][1] * B[1][j] for j in range(2)] for i in range(2)]


def det(A):
    return A[0][0] * A[1][1] - A[0][1] * A[1][0]


def tr(A):
    return A[0][0] + A[1][1]


def is_scalar(A, k):
    return A[0][0] == k and A[1][1] == k and A[0][1].iszero() and A[1][0].iszero()


def apply(A, v):
    return (A[0][0] * v[0] + A[0][1] * v[1], A[1][0] * v[0] + A[1][1] * v[1])


def hol(steps):
    """steps: list of (x, s, y), applied in order."""
    H = [[C(1), C(0)], [C(0), C(1)]]
    for x, s, y in steps:
        H = mm(transport_matrix(x, s, y), H)
    return H
