"""Pure calculations from pinned v6 engine modules, with demonstration drivers removed."""

import itertools
from fractions import Fraction as F

# dynamics/consolidation.py
MARK = {0: (1, 0), 1: (0, 0), 2: (0, 1), 3: (1, 1)}


def rails(t):
    return tuple(sum(MARK[a][r] for a in t) for r in (0, 1))


def coarsest(states, obs, ops):
    cls = {t: obs(t) for t in states}
    while True:
        sig = {t: (cls[t],) + tuple(cls[op(t)] for op in ops) for t in states}
        ids = {}
        new = {t: ids.setdefault(sig[t], len(ids)) for t in states}
        if len(ids) == len(set(cls.values())):
            return len(ids)
        cls = new


def braid(i, j):
    def f(t):
        t = list(t)
        x, y = t[i], t[j]
        t[i], t[j] = (2 * x - y) % 4, x
        return tuple(t)

    return f


def twist(i, j):
    def f(t):
        t = list(t)
        x, y = t[i], t[j]
        t[i], t[j] = (2 * y - x) % 4, (2 * x - y) % 4
        return tuple(t)

    return f


def holonomy_check():
    masks = (5, 3, 6)
    hol = lambda j: (j).bit_count() % 2
    keeps = all(hol(j ^ m) == hol(j) for j in range(8) for m in masks)
    orbits = all(
        (hol(j) == hol(k)) == (j == k or any(k == j ^ m for m in masks)) for j in range(8) for k in range(8)
    )
    return keeps and orbits


# dynamics/memory.py
def in_triangle(P, A, B, C):
    def cross(o, a, b):
        return (a[0] - o[0]) * (b[1] - o[1]) - (a[1] - o[1]) * (b[0] - o[0])

    d1, d2, d3 = cross(A, B, P), cross(B, C, P), cross(C, A, P)
    neg = d1 < 0 or d2 < 0 or d3 < 0
    pos = d1 > 0 or d2 > 0 or d3 > 0
    return not (neg and pos)


def diamond(lam):
    return [(lam, F(0)), (-lam, F(0)), (F(0), lam), (F(0), -lam)]


def edge_grid(steps):
    pts = set()
    for k in range(steps + 1):
        t = F(-1) + F(2 * k, steps)
        pts |= {(t, F(-1)), (t, F(1)), (F(-1), t), (F(1), t)}
    return sorted(pts)


def triangles_holding(lam, steps):
    grid = edge_grid(steps)
    D = diamond(lam)
    return sum(1 for A, B, C in itertools.combinations(grid, 3) if all(in_triangle(P, A, B, C) for P in D))


def quarter_turn_chain(r):
    """P = r C4 + (1 - r) U4 and the check P v = (i r) v for v = (1, i, -1, -i), over Q(i)."""
    C4 = [[F(int(i == (j + 1) % 4)) for j in range(4)] for i in range(4)]
    P = [[r * C4[i][j] + (1 - r) * F(1, 4) for j in range(4)] for i in range(4)]
    stoch = all(x >= 0 for row in P for x in row) and all(
        sum(P[i][j] for i in range(4)) == 1 for j in range(4)
    )
    # v_j = i^(-j) as (re, im); C4 shifts j -> j + 1, so (C4 v)_i = v_{i-1} = i * v_i.
    v = [(F(1), F(0)), (F(0), F(-1)), (F(-1), F(0)), (F(0), F(1))]
    Pv = [
        (sum(P[i][j] * v[j][0] for j in range(4)), sum(P[i][j] * v[j][1] for j in range(4))) for i in range(4)
    ]
    target = [(-r * v[i][1], r * v[i][0]) for i in range(4)]  # (i r) v_i
    return stoch, Pv == target


TRI = [(F(-1), F(-1)), (F(1), F(-1, 3)), (F(-1, 3), F(1))]
HALF = [[F(1, 4), F(0), F(1, 2)], [F(3, 4), F(3, 8), F(1, 8)], [F(0), F(5, 8), F(3, 8)]]  # HALF[i][j]
CENTRE = [F(1, 4), F(3, 8), F(3, 8)]


def three_state_turn(r):
    P = [[2 * r * HALF[i][j] + (1 - 2 * r) * CENTRE[i] for j in range(3)] for i in range(3)]
    stoch = all(x >= 0 for row in P for x in row) and all(
        sum(P[i][j] for i in range(3)) == 1 for j in range(3)
    )
    turn = all(
        sum(TRI[i][0] * P[i][j] for i in range(3)) == -r * TRI[j][1]
        and sum(TRI[i][1] * P[i][j] for i in range(3)) == r * TRI[j][0]
        for j in range(3)
    )
    tr = sum(P[i][i] for i in range(3))
    tr2 = sum(P[i][j] * P[j][i] for i in range(3) for j in range(3))
    return {"r": str(r), "stochastic": stoch, "carries_turn": turn, "trace": str(tr), "trace_sq": str(tr2)}


def wide_turn(r):
    """The triangle (0, 1), (-a, -1/2), (a, -1/2), a = 1/(2r): carries the turn when 1/2 <= r, 3 r^2 <= 1."""
    a = 1 / (2 * r)
    T = [(F(0), F(1)), (-a, F(-1, 2)), (a, F(-1, 2))]
    cols = [
        [F(1, 3), (3 * r * r + 1) / 3, (1 - 3 * r * r) / 3],
        [F(0), (1 - r * r) / 2, (r * r + 1) / 2],
        [F(2, 3), (1 - 3 * r * r) / 6, (3 * r * r + 1) / 6],
    ]
    stoch = all(w >= 0 for c in cols for w in c) and all(sum(c) == 1 for c in cols)
    turn = all(
        sum(cols[j][i] * T[i][0] for i in range(3)) == -r * T[j][1]
        and sum(cols[j][i] * T[i][1] for i in range(3)) == r * T[j][0]
        for j in range(3)
    )
    in_square = all(abs(c) <= 1 for p in T for c in p)
    return {"r": str(r), "stochastic": stoch, "carries_turn": turn, "in_square": in_square}


# dynamics/reading_shadow.py
def mm(X, Y):
    return [[sum(X[i][k] * Y[k][j] for k in range(2)) for j in range(2)] for i in range(2)]


def inv(X):
    d = X[0][0] * X[1][1] - X[0][1] * X[1][0]
    return [[X[1][1] / d, -X[0][1] / d], [-X[1][0] / d, X[0][0] / d]]


def in_reading(A, B):
    a, b, c = A
    M = mm(mm(inv(B), [[a, b], [c, -a]]), B)
    return (M[0][0], M[0][1], M[1][0])


def points(A, count=40):
    a, b, c = A
    s = a * a + b * c
    out = []
    step = F(1, 48) if s > 0 else F(1, 6)
    for k in range(count if s <= 0 else 48):
        m = k * step
        if s == 0:
            out.append((F(1), m))
            continue
        den = 1 - s * m * m
        if den <= 0:
            break
        out.append(((1 + s * m * m) / den, 2 * m / den))
    return out


def shadow(M):
    n = [M[0][j] ** 2 + M[1][j] ** 2 for j in range(2)]
    return [[M[i][j] ** 2 / n[j] for j in range(2)] for i in range(2)]


def min_divider(G1, G2):
    d = G1[0][0] * G1[1][1] - G1[0][1] * G1[1][0]
    if d == 0:
        return None
    X = mm(G2, inv(G1))
    return min(min(r) for r in X)


def bracket(P, Q):
    return P[0] * Q[1] - P[1] * Q[0]


# dynamics/unitary_shadow.py
def mu(c, s, w):
    return c * c - s * s + 2 * s * s * w * w


def divides(m1, m2):
    """sym2 m1 -> sym2 m2 divisible iff m2 = k m1 with |k| <= 1."""
    if m1 == 0:
        return m2 == 0
    return abs(m2 / m1) <= 1
