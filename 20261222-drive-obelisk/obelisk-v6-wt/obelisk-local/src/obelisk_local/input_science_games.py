"""Pure calculations from pinned v6 engine modules, with demonstration drivers removed."""

from fractions import Fraction as F


# games/commutator.py
def mul(P, Q):
    a, b, c, d = P
    e, f, g, h = Q
    return (a * e + b * g, a * f + b * h, c * e + d * g, c * f + d * h)


def add(P, Q):
    return tuple(x + y for x, y in zip(P, Q))


def sub(P, Q):
    return tuple(x - y for x, y in zip(P, Q))


def sc(k, P):
    return tuple(k * x for x in P)


def tr(P):
    return P[0] + P[3]


def det(P):
    return P[0] * P[3] - P[1] * P[2]


def inv(P):
    a, b, c, d = P
    D = det(P)
    return (d / D, -b / D, -c / D, a / D)


def comm(P, Q):
    return sub(mul(P, Q), mul(Q, P))


def app(P, v):
    return (P[0] * v[0] + P[1] * v[1], P[2] * v[0] + P[3] * v[1])


def br(p, q):
    return p[0] * q[1] - p[1] * q[0]


def sq(P):
    return mul(P, P)[0]


I = (F(1), F(0), F(0), F(1))
X = (F(0), F(1), F(1), F(0))
J = (F(0), F(1), F(-1), F(0))


def element(p, q):
    """The traceless element with ports p, q: v -> p [q, v] + q [p, v]."""
    return (-(p[0] * q[1] + q[0] * p[1]), 2 * p[0] * q[0], -(2 * p[1] * q[1]), p[1] * q[0] + q[1] * p[0])


def fix(P, v):
    w = app(P, v)
    return br(v, w)


def cross(p, q, r, s):
    num, den = br(p, r) * br(q, s), br(p, s) * br(q, r)
    return num / den if den != 0 else None


# games/complex_ports.py
class G:
    __slots__ = ("im", "re")

    def __init__(s, re, im=0):
        s.re, s.im = F(re), F(im)

    def __add__(s, o):
        o = g(o)
        return G(s.re + o.re, s.im + o.im)

    __radd__ = __add__

    def __sub__(s, o):
        o = g(o)
        return G(s.re - o.re, s.im - o.im)

    def __rsub__(s, o):
        return g(o) - s

    def __mul__(s, o):
        o = g(o)
        return G(s.re * o.re - s.im * o.im, s.re * o.im + s.im * o.re)

    __rmul__ = __mul__

    def __neg__(s):
        return G(-s.re, -s.im)

    def __eq__(s, o):
        o = g(o)
        return s.re == o.re and s.im == o.im

    def __hash__(s):
        return hash((s.re, s.im))

    def conj(s):
        return G(s.re, -s.im)

    def n2(s):
        return s.re * s.re + s.im * s.im

    def __truediv__(s, o):
        o = g(o)
        d = o.n2()
        c = s * o.conj()
        return G(c.re / d, c.im / d)


# games/complex_ports.py
def g(x):
    return x if isinstance(x, G) else G(x)


# games/complex_ports.py
def num(a, b, c, d):
    return br(a, c) * br(b, d)


def den(a, b, c, d):
    return br(a, d) * br(b, c)


def ratio(a, b, c, d):
    return num(a, b, c, d) * den(a, b, c, d).conj()


# games/complex_ports.py
def det4(m):
    # Laplace expansion, Fractions
    def det3(a):
        return (
            a[0][0] * (a[1][1] * a[2][2] - a[1][2] * a[2][1])
            - a[0][1] * (a[1][0] * a[2][2] - a[1][2] * a[2][0])
            + a[0][2] * (a[1][0] * a[2][1] - a[1][1] * a[2][0])
        )

    return sum((-1) ** j * m[0][j] * det3([row[:j] + row[j + 1 :] for row in m[1:]]) for j in range(4))


def concyclic_det(zs):
    return det4([[z.n2(), z.re, z.im, F(1)] for z in zs]) == 0


# games/two_cells.py
def kron(A, B):
    return [[A[i // 2][k // 2] * B[i % 2][k % 2] for k in range(4)] for i in range(4)]


# emergence/check.py
def val(t, x, z, u, v):
    return (t + z) * u * u + 2 * x * u * v + (t - z) * v * v


# emergence/check.py
def contact(t, u, v):
    N = u * u + v * v
    return (-t * 2 * u * v / N, -t * (u * u - v * v) / N)
