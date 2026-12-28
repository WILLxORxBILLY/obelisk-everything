"""The whole board with single and paired moves, and the exact tools every checker here uses.  tracker #226.

Agent-written 2026-11-14 (interface closure).  Candidate mathematics about the records' encoding; adopts nothing.
The cells with i < j are the mirror images of the places (record C-083); the approved text says that mirror
"gives the inside no meaning", and nothing here gives it one.

Cells (i, j), 0 <= i, j <= n-1.  depth(x) = i - j.  Outside: depth > 0; inside: depth < 0; surface row: depth 0.
Links (the records' moves): one index changes by one.  Paired moves: both indices change by one at once.
A law gives a rate to every allowed move; it always keeps the total (no removal anywhere in this run).
An observation is a list of rows (fields); it is closed for a law Q when (rows) Q lies in the span of the rows.
"""
from fractions import Fraction as F

from exact import rref, nullspace, rank, matvec, same_span

SINGLE = {'i+': (1, 0), 'i-': (-1, 0), 'j+': (0, 1), 'j-': (0, -1)}
PAIRED = {'++': (1, 1), '--': (-1, -1), '+-': (1, -1), '-+': (-1, 1)}
PRIME = (1 << 61) - 1


def cells(n):
    return [(i, j) for i in range(n) for j in range(n)]


def depth(x):
    return x[0] - x[1]


def sector(x):
    d = depth(x)
    return 'O' if d > 0 else ('I' if d < 0 else 'S')


def moves(n, x, paired=False, swaps_only=False):
    """The moves out of x.  paired=True adds all four paired moves; swaps_only=True adds only the direct exchange
    across the surface row, (j+1, j) <-> (j, j+1)."""
    out = []
    for lab, (a, b) in SINGLE.items():
        y = (x[0] + a, x[1] + b)
        if 0 <= y[0] < n and 0 <= y[1] < n:
            out.append((lab, y))
    if paired or swaps_only:
        for lab, (a, b) in PAIRED.items():
            y = (x[0] + a, x[1] + b)
            if not (0 <= y[0] < n and 0 <= y[1] < n):
                continue
            if swaps_only and not (abs(depth(x)) == 1 and depth(y) == -depth(x)):
                continue
            out.append((lab, y))
    return out


def variables(n, paired=False, swaps_only=False):
    return [(x, lab, y) for x in cells(n) for lab, y in moves(n, x, paired, swaps_only)]


def generator(n, V, vals):
    """Q with de/dt = Q e:  Q[y][x] = rate x -> y,  Q[x][x] = -(total rate out of x)."""
    C = cells(n)
    idx = {x: t for t, x in enumerate(C)}
    Q = [[F(0)] * len(C) for _ in C]
    for (x, lab, y), val in zip(V, vals):
        if val:
            Q[idx[y]][idx[x]] += val
            Q[idx[x]][idx[x]] -= val
    return Q


def closing(n, Lam, paired=False, swaps_only=False):
    """All laws (vectors over variables(...)) for which the observation Lam is closed.  The condition
    Lam Q k = 0 for every k in the kernel of Lam is linear in the rates; an exact basis of its solutions."""
    V = variables(n, paired, swaps_only)
    C = cells(n)
    idx = {x: t for t, x in enumerate(C)}
    ker = nullspace(Lam, len(C))
    col = [[Lam[r][idx[x]] for r in range(len(Lam))] for x in C]
    rows = []
    for k in ker:
        for r in range(len(Lam)):
            rows.append([k[idx[x]] * (col[idx[y]][r] - col[idx[x]][r]) for (x, lab, y) in V])
    return V, nullspace(rows, len(V))


def is_closed(Lam, Q):
    P = len(Q)
    for k in nullspace(Lam, P):
        if any(v != 0 for v in matvec(Lam, matvec(Q, k))):
            return False
    return True


def rows_times(rows, Q):
    P = len(Q)
    cols = [[Q[r][c] for r in range(P)] for c in range(P)]
    return [[sum(a * b for a, b in zip(row, cols[c]) if a != 0) for c in range(P)] for row in rows]


def smallest_closed(Lam, Q):
    """Exact (fractions): a basis of the smallest closed observation that contains Lam, the span of Lam Q^k."""
    P = len(Q)
    basis, _ = rref([r for r in Lam if any(r)], P)
    while True:
        cand, _ = rref(basis + rows_times(basis, Q), P)
        if len(cand) == len(basis):
            return basis
        basis = cand


# ---- the same modulo a prime, for larger boards -------------------------------------------------------------
# A rank computed modulo a prime never exceeds the true rank.  So "dimension >= d" read off a computation mod p is
# rigorous, and so is "dimension = d" whenever d is also an upper bound proved otherwise (the whole space, or the
# space of a closed observation already in hand).  Every use below says which upper bound it relies on.

def _mod(fr):
    return (fr.numerator % PRIME) * pow(fr.denominator % PRIME, PRIME - 2, PRIME) % PRIME


def rank_mod(rows, ncols):
    A = [[_mod(v) if isinstance(v, F) else v % PRIME for v in r] for r in rows]
    r = 0
    for c in range(ncols):
        p = None
        for i in range(r, len(A)):
            if A[i][c]:
                p = i
                break
        if p is None:
            continue
        A[r], A[p] = A[p], A[r]
        inv = pow(A[r][c], PRIME - 2, PRIME)
        A[r] = [(v * inv) % PRIME for v in A[r]]
        for i in range(len(A)):
            if i != r and A[i][c]:
                f = A[i][c]
                A[i] = [(a - f * b) % PRIME for a, b in zip(A[i], A[r])]
        r += 1
        if r == len(A):
            break
    return r, A[:r]


def smallest_closed_mod(Lam, Q):
    """(dimension, basis mod p) of the span of Lam Q^k computed modulo PRIME: a lower bound on the true dimension."""
    P = len(Q)
    Qm = [[_mod(v) for v in row] for row in Q]
    cols = [[Qm[r][c] for r in range(P)] for c in range(P)]
    r, basis = rank_mod(Lam, P)
    while True:
        new = [[sum(a * b for a, b in zip(row, cols[c])) % PRIME for c in range(P)] for row in basis]
        r2, basis2 = rank_mod(basis + new, P)
        if r2 == r:
            return r, basis
        r, basis = r2, basis2


# ---- observations ------------------------------------------------------------------------------------------

def indicator(n, pred):
    return [F(1) if pred(x) else F(0) for x in cells(n)]


def depth_rows(n):
    """One number for each depth: how much sits on the cells with i - j = m, for m = -(n-1) .. n-1."""
    return [indicator(n, lambda x, m=m: depth(x) == m) for m in range(-(n - 1), n)]


def sector_rows(n):
    """The outside's mass, the surface row's mass, the inside's mass."""
    return [indicator(n, lambda x: depth(x) > 0), indicator(n, lambda x: depth(x) == 0), indicator(n, lambda x: depth(x) < 0)]


def surface_rows(n):
    """Each surface cell read by itself."""
    return [indicator(n, lambda x, k=k: x == (k, k)) for k in range(n)]


def tally_rows(n, side):
    """The even-split count by two points of one half ('O' or 'I'), band by band, surface cells left out."""
    return [[(F(1, 2) * (x[0] == k) + F(1, 2) * (x[1] == k)) if sector(x) == side else F(0) for x in cells(n)] for k in range(n)]


def counts_DEF(n):
    """The three counts of S15: a tally by two points for each half, surface cells counted half on each (D),
    read by themselves (E), or with the outside (F)."""
    C = cells(n)
    half = lambda x: F(1, 2) if x[0] == x[1] else F(1)

    def two(member, weight=lambda x: F(1)):
        return [[weight(x) * (F(1, 2) * (x[0] == k) + F(1, 2) * (x[1] == k)) if member(x) else F(0) for x in C] for k in range(n)]
    return {'D': two(lambda x: depth(x) >= 0, half) + two(lambda x: depth(x) <= 0, half),
            'E': two(lambda x: depth(x) > 0) + two(lambda x: depth(x) < 0) + surface_rows(n),
            'F': two(lambda x: depth(x) >= 0) + two(lambda x: depth(x) < 0)}


# ---- graph facts about a law -------------------------------------------------------------------------------

def irreducible(Q):
    """Every cell can reach every other along moves of non-zero rate."""
    N = len(Q)

    def all_from(src, forward):
        seen = {src}
        stack = [src]
        while stack:
            a = stack.pop()
            for b in range(N):
                e = Q[b][a] if forward else Q[a][b]
                if b != a and e != 0 and b not in seen:
                    seen.add(b)
                    stack.append(b)
        return len(seen) == N
    return all_from(0, True) and all_from(0, False)


def radius(Q, members, others):
    """The least number of moves that always suffices, from a cell of `members`, to reach a cell of `members` that has
    a move into `others` (an exit cell).  None when some cell cannot."""
    N = len(Q)
    exits = [t for t in members if any(Q[u][t] != 0 for u in others)]
    dist = {t: 0 for t in exits}
    frontier = list(exits)
    level = 0
    while frontier:
        level += 1
        nxt = []
        for t in members:
            if t not in dist and any(Q[u][t] != 0 for u in frontier):
                dist[t] = level
                nxt.append(t)
        frontier = nxt
    return max(dist.values()) if len(dist) == len(members) and members else None


class Tally:
    """Collects check results; a planted error counts as caught when its check fails."""

    def __init__(self, title):
        self.title = title
        self.rows = []

    def check(self, name, ok, detail=""):
        self.rows.append((name, bool(ok), detail, False))
        print(f"  [{'ok' if ok else 'FAIL'}] {name}" + (f"  ({detail})" if detail else ""))
        return bool(ok)

    def planted(self, name, check_passed_with_error):
        caught = not check_passed_with_error
        self.rows.append((name, caught, "planted error", True))
        print(f"  [{'caught' if caught else 'MISSED'}] planted error: {name}")
        return caught

    def summary(self):
        n_checks = sum(1 for r in self.rows if not r[3])
        n_ok = sum(1 for r in self.rows if not r[3] and r[1])
        n_pl = sum(1 for r in self.rows if r[3])
        n_caught = sum(1 for r in self.rows if r[3] and r[1])
        print(f"{self.title}: {n_ok} of {n_checks} checks pass; {n_caught} of {n_pl} planted errors caught")
        return n_ok == n_checks and n_caught == n_pl
