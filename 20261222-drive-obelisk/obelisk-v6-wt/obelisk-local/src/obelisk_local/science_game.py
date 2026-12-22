"""Pure arithmetic from Obelisk v6 b52ee004, engine/games/three_strategy.py."""

from fractions import Fraction as F


def app(A, x):
    return tuple(sum(A[i][j] * x[j] for j in range(3)) for i in range(3))


def cross(v, w):
    return (v[1] * w[2] - v[2] * w[1], v[2] * w[0] - v[0] * w[2], v[0] * w[1] - v[1] * w[0])


def quad(A, x):
    y = app(A, x)
    return tuple(x[i] * y[i] for i in range(3))


def rest(A, x):
    return cross(x, quad(A, x)) == (0, 0, 0)


def norm(x):
    for c in x:
        if c != 0:
            return tuple(t / c for t in x)
    return None


def field(A, x):
    q = quad(A, x)
    m = sum(q)
    return tuple(q[i] - m * x[i] for i in range(3))


# From engine/games/port_graph.py at the same revision.
def ecost(edges, x, i, v):
    s = F(0)
    for j, (a, b) in enumerate(edges):
        if j != i:
            s += x[j] * (v == a) + (1 - x[j]) * (v == b)
    return s


def rep(edges, x, sign=1):
    out = []
    for i, (a, b) in enumerate(edges):
        d = ecost(edges, x, i, b) - ecost(edges, x, i, a)
        out.append(x[i] * (1 - x[i]) * sign * d)
    return out
