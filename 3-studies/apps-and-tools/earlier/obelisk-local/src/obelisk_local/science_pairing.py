"""Pure arithmetic from Obelisk v6 b52ee004, engine/sandwich/ising_pairing_gram.py."""

from fractions import Fraction as F


class QD:
    """Element a + b*delta in Q[delta]/(delta^2 - 2), with a, b in Fraction."""

    __slots__ = ("a", "b")

    def __init__(self, a=0, b=0):
        self.a = F(a)
        self.b = F(b)

    def __add__(self, o):
        return QD(self.a + o.a, self.b + o.b)

    def __sub__(self, o):
        return QD(self.a - o.a, self.b - o.b)

    def __neg__(self):
        return QD(-self.a, -self.b)

    def __mul__(self, o):
        return QD(self.a * o.a + 2 * self.b * o.b, self.a * o.b + self.b * o.a)

    def inv(self):
        denom = self.a * self.a - 2 * self.b * self.b
        if denom == 0:
            raise ZeroDivisionError("Zero in Q[delta]/(delta^2 - 2)")
        return QD(self.a / denom, -self.b / denom)

    def __truediv__(self, o):
        return self * o.inv()

    def __eq__(self, o):
        if isinstance(o, int):
            return self.a == o and self.b == 0
        return self.a == o.a and self.b == o.b

    def is_zero(self):
        return self.a == 0 and self.b == 0

    def __repr__(self):
        return f"({self.a}, {self.b})"


QD_ZERO = QD(0, 0)
QD_ONE = QD(1, 0)
QD_DELTA = QD(0, 1)


def qd_pow_delta(k):
    """delta^k in Q[delta]/(delta^2 - 2)."""
    half, rem = divmod(k, 2)
    p = F(1 << half)
    return QD(0, p) if rem else QD(p, 0)


def qd_rank(mat):
    """Exact Gaussian elimination rank over Q[delta]/(delta^2 - 2)."""
    m = len(mat)
    n = len(mat[0]) if m else 0
    A = [row[:] for row in mat]
    r = 0
    for c in range(n):
        piv = None
        for i in range(r, m):
            if not A[i][c].is_zero():
                piv = i
                break
        if piv is None:
            continue
        A[r], A[piv] = A[piv], A[r]
        inv_p = A[r][c].inv()
        for j in range(c, n):
            A[r][j] = A[r][j] * inv_p
        for i in range(r + 1, m):
            factor = A[i][c]
            if not factor.is_zero():
                for j in range(c, n):
                    A[i][j] = A[i][j] - factor * A[r][j]
        r += 1
    return r


# ============================================================================
# Noncrossing pairings & loop counting (matching PairingGram.lean)
# ============================================================================


def nc_pairings(n):
    """Generate all noncrossing pairings of 0..n-1 in lexicographic partner-list order."""
    if n == 0:
        return [()]

    def gen(avail):
        if not avail:
            yield ()
            return
        a = avail[0]
        rest = avail[1:]
        for idx in range(0, len(rest), 2):
            b = rest[idx]
            inside = rest[:idx]
            outside = rest[idx + 1 :]
            for p_in in gen(inside):
                for p_out in gen(outside):
                    yield ((a, b),) + p_in + p_out

    out = []
    for arcs in gen(tuple(range(n))):
        p = [0] * n
        for a, b in arcs:
            p[a] = b
            p[b] = a
        out.append(tuple(p))
    out.sort()
    return out


def loops(p, q):
    """Number of closed loops when gluing pairing p to mirror image of q (orbits of <p, q>)."""
    n = len(p)
    visited = [False] * n
    cnt = 0
    for i in range(n):
        if visited[i]:
            continue
        cnt += 1
        cur = i
        while not visited[cur]:
            visited[cur] = True
            nxt = q[cur]
            visited[nxt] = True
            cur = p[nxt]
    return cnt


def loop_table(ps):
    return [[loops(p, q) for q in ps] for p in ps]


# ============================================================================
# Exact Fraction LDL^T & rank
# ============================================================================
