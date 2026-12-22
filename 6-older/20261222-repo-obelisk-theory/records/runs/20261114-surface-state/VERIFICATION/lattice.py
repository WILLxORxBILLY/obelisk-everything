"""The records' lattice of places, its readings, and media in which neighbouring places exchange.

tracker #226.  Agent-written 2026-11-14.  Exact arithmetic throughout.

Lattice (record C-072): n bands 0..n-1 (band 0 next to the top point).  A place is (i, j) with
0 <= j <= i <= n-1: i its down cell, j its across cell.  Surface places have i == j.  Links join
places that differ by one in one index.

A medium gives a rate r(x -> x') to every ordered pair of linked places and a removal rate
kappa(x) to every place.  Its law on patterns e is
    de(x)/dt = sum_{x'} [ r(x' -> x) e(x') - r(x -> x') e(x) ] - kappa(x) e(x).
"""
from fractions import Fraction as F
from exact import nullspace, rank, matmul, matvec, solve_right


def places(n):
    return [(i, j) for i in range(n) for j in range(i + 1)]


def moves(n, x):
    """The moves that exist from place x, as (label, target).  Labels: i+ i- j+ j-."""
    i, j = x
    out = []
    if i + 1 <= n - 1:
        out.append(('i+', (i + 1, j)))
    if i - 1 >= j:
        out.append(('i-', (i - 1, j)))
    if j + 1 <= i:
        out.append(('j+', (i, j + 1)))
    if j - 1 >= 0:
        out.append(('j-', (i, j - 1)))
    return out


def variables(n, removal):
    """The free numbers of a medium: ('r', place, label, target) and, if removal, ('k', place)."""
    V = []
    for x in places(n):
        for lab, y in moves(n, x):
            V.append(('r', x, lab, y))
    if removal:
        for x in places(n):
            V.append(('k', x, None, None))
    return V


def generator(n, V, vals):
    """The matrix Q of the law de/dt = Q e."""
    P = places(n)
    idx = {x: t for t, x in enumerate(P)}
    Q = [[F(0)] * len(P) for _ in P]
    for v, val in zip(V, vals):
        if val == 0:
            continue
        x = idx[v[1]]
        if v[0] == 'r':
            Q[idx[v[3]]][x] += val
            Q[x][x] -= val
        else:
            Q[x][x] -= val
    return Q


def medium(n, rate, removal=None):
    """Q from functions rate(place, label) and (optionally) removal(place)."""
    V = variables(n, removal is not None)
    vals = [F(rate(v[1], v[2])) if v[0] == 'r' else F(removal(v[1])) for v in V]
    return generator(n, V, vals)


# ---- readings (each a list of n rows over the places) ----

def two_points(n, w=F(1, 2)):
    return [[(w if i == k else 0) + ((1 - w) if j == k else 0) for (i, j) in places(n)] for k in range(n)]


def flat_shadow(n):
    return [[F(1) if j <= k <= i else F(0) for (i, j) in places(n)] for k in range(n)]


def down(n):
    return [[F(1) if i == k else F(0) for (i, j) in places(n)] for k in range(n)]


def across(n):
    return [[F(1) if j == k else F(0) for (i, j) in places(n)] for k in range(n)]


# ---- "a reading is a state" ----

def is_state(Lam, Q):
    """True when Q carries ker(Lam) into ker(Lam): the reading obeys a law of its own."""
    P = len(Q)
    for k in nullspace(Lam, P):
        if any(x != 0 for x in matvec(Lam, matvec(Q, k))):
            return False
    return True


def law_matrix(Lam, Q):
    """M with Lam Q = M Lam, for a reading of full row rank that is a state."""
    LLt = [[sum(a * b for a, b in zip(r1, r2)) for r2 in Lam] for r1 in Lam]
    LQ = matmul(Lam, Q)
    LQLt = [[sum(a * b for a, b in zip(r1, r2)) for r2 in Lam] for r1 in LQ]
    M = solve_right(LLt, LQLt)
    assert matmul(M, Lam) == LQ, "not a state"
    return M


def closing_space(n, Lam, removal):
    """All media (as vectors over variables(n, removal)) for which the reading Lam is a state.

    The condition Lam Q k = 0 for every k in ker(Lam) is linear in the rates; this returns an
    exact basis of its solution space.
    """
    V = variables(n, removal)
    P = len(places(n))
    ker = nullspace(Lam, P)
    cols = []
    for t in range(len(V)):
        unit = [F(0)] * len(V)
        unit[t] = F(1)
        Qv = generator(n, V, unit)
        col = []
        for k in ker:
            col.extend(matvec(Lam, matvec(Qv, k)))
        cols.append(col)
    nrows = len(cols[0]) if cols else 0
    rows = [[cols[c][r] for c in range(len(V))] for r in range(nrows)]
    return V, nullspace(rows, len(V))


def hidden_for_ever(Lam, Q):
    """Dimensions, tick by tick, of the patterns invisible to Lam, Lam Q, Lam Q^2, ...; the last
    entry is the dimension of the largest subspace of ker(Lam) carried into itself by Q."""
    P = len(Q)
    rows = [list(r) for r in Lam]
    cur = [list(r) for r in Lam]
    dims = [P - rank(rows, P)]
    for _ in range(P):
        cur = matmul(cur, Q)
        rows = rows + cur
        d = P - rank(rows, P)
        dims.append(d)
        if d == dims[-2]:
            break
    return dims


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
        """check_passed_with_error: what the check returned when run on the planted error."""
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
