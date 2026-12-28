"""Statements I1 and I4: no observer that knows the two sides apart can keep fewer than one number per layer.

tracker #226.  Agent-written 2026-11-14.  Candidate mathematics about the records' encoding; adopts nothing.

I1 (standard).  For a law Q and an observation L there is a smallest closed observation containing L: the span
of L Q^k.  Every closed observation from which L can be read contains it.

I4.  Two sectors O and I and a middle set S; a law that keeps the total, has non-negative rates and is
irreducible; no move goes straight between O and I.  D_O: the least number of moves that always suffices, from a
cell of O, to reach a cell of O that has a move into S; D_I likewise.  Then every closed observation from which
the masses of O and of I can be read has at least D_O + D_I + 3 numbers.  On the board with the records' links
D_O and D_I are at least n - 2, so at least 2n - 1 numbers; for every irreducible law of links that is the same
all along the surface in how it changes depth, exactly 2n - 1 (the depth observation).  If moves straight
between O and I are allowed, the bound is max(D_O, D_I) + 2.

I4b (one side's observer).  Same hypotheses, moves straight between O and I allowed.  L: the largest number of
moves an amount anywhere outside O needs to get into O.  Every closed observation from which the mass of O alone
can be read has at least max(D_O + 1, L) + 1 numbers, and restricted to the cells outside O it has rank at least
L.  On the board, for a law of links alone with every link at a positive rate: at least n + 1 numbers, and rank
at least n - 1 on the inside (one for each depth of the other side).  n + 1 is reached at n = 3 (the reviewer's
example).  With paired moves both numbers can be smaller (the laws of I9).

With paired moves fewer numbers can do than 2n - 1: see check_minimal_state.py (I9).

How the numbers are computed.  Small cases in fractions.  Larger boards modulo a prime: a rank modulo a prime
never exceeds the true rank, so every "at least" below is rigorous, and "exactly 2n - 1" uses in addition that the
depth observation is closed for the law (checked exactly) and contains the sector masses.

Run:  python -B check_lower_bound.py [nmax]      (default 7)
"""
import random
import sys
from fractions import Fraction as F

from board import (Tally, cells, depth, sector, variables, generator, is_closed, irreducible, radius, depth_rows, sector_rows,
                   smallest_closed, smallest_closed_mod, rank_mod, rank, same_span, rows_times, rref)
from laws import random_law, depth_uniform_law, mirror_law, product_law, rnd
from check_minimal_state import level_law, equal_totals

NMAX = int(sys.argv[1]) if len(sys.argv) > 1 else 7


def sets(n):
    C = cells(n)
    O = [t for t, x in enumerate(C) if sector(x) == 'O']
    S = [t for t, x in enumerate(C) if sector(x) == 'S']
    I = [t for t, x in enumerate(C) if sector(x) == 'I']
    return O, S, I


def sparse_law(n, rng):
    """A random irreducible law of links with about a third of the moves switched off."""
    V = variables(n)
    for _ in range(200):
        vals = [rnd(rng) if rng.random() < 0.66 else F(0) for _ in V]
        Q = generator(n, V, vals)
        O, S, I = sets(n)
        if irreducible(Q) and radius(Q, O, S + I) is not None and radius(Q, I, S + O) is not None:
            return Q
    raise RuntimeError("no irreducible sparse law found")


def moves_into(Q, target):
    """For every cell, the least number of moves that takes an amount from it into the set `target` (0 on the set)."""
    N = len(Q)
    dist = {t: 0 for t in target}
    frontier = list(target)
    level = 0
    while frontier:
        level += 1
        nxt = []
        for t in range(N):
            if t not in dist and any(Q[u][t] != 0 for u in frontier):
                dist[t] = level
                nxt.append(t)
        frontier = nxt
    return dist


def layered_chain(rng, sizes_o, sizes_i, s_size):
    """Two sectors in layers joined through a middle set; random sparse moves between neighbouring layers."""
    names = [('S', 0, k) for k in range(s_size)]
    for d, sz in enumerate(sizes_o):
        names += [('O', d + 1, k) for k in range(sz)]
    for d, sz in enumerate(sizes_i):
        names += [('I', d + 1, k) for k in range(sz)]
    N = len(names)
    Q = [[F(0)] * N for _ in range(N)]

    def adjacent(a, b):
        if a[0] == b[0]:
            return abs(a[1] - b[1]) <= 1
        if 'S' in (a[0], b[0]):
            return max(a[1], b[1]) == 1
        return False
    for u, a in enumerate(names):
        for v, b in enumerate(names):
            if u != v and adjacent(a, b) and rng.random() < 0.55:
                r = rnd(rng)
                Q[v][u] += r
                Q[u][u] -= r
    return names, Q


def main():
    T = Tally("check_lower_bound")
    rng = random.Random(20261114)
    T.check("the irreducibility test can fail: two cells of which only one can reach the other; and it can pass: two cells that exchange",
            not irreducible([[F(-1), F(0)], [F(1), F(0)]]) and irreducible([[F(-1), F(2)], [F(1), F(-2)]]))
    print("I1  the smallest closed observation")
    for n in (2, 3):
        Q = random_law(n, rng)
        Lam = sector_rows(n)[:1]
        K = smallest_closed(Lam, Q)
        bigger = smallest_closed(Lam + depth_rows(n)[:2], Q)
        T.check(f"n={n}: the span of L Q^k is closed, contains L, and lies inside a closed observation that contains L",
                is_closed(K, Q) and rank(K + Lam, n * n) == len(K) and rank(bigger + K, n * n) == len(bigger))
    print("I4  on the board with the records' links")
    for n in range(3, NMAX + 1):
        O, S, I = sets(n)
        sec = sector_rows(n)
        laws = [("every link at a random rate", random_law(n, rng)), ("a third of the links switched off", sparse_law(n, rng)),
                ("unchanged by exchanging the indices", mirror_law(n, rng)), ("each index by its own rule", product_law(n, rng))]
        whole = []
        for name, Q in laws:
            DO, DI = radius(Q, O, S + I), radius(Q, I, S + O)
            d, _ = smallest_closed_mod([sec[0], sec[2]], Q)
            whole.append(d == n * n)
            T.check(f"n={n}, {name}: D_O={DO}, D_I={DI}; the smallest closed observation containing the two sector masses has at least "
                    f"{d} numbers, which is at least D_O+D_I+3={DO + DI + 3} and at least 2n-1={2 * n - 1}",
                    irreducible(Q) and DO >= n - 2 and DI >= n - 2 and d >= DO + DI + 3 >= 2 * n - 1)
        T.check(f"n={n} (recorded): for these four kinds of law the two sector masses need the whole pattern, n^2 = {n * n} numbers",
                all(whole))
        for trial in range(2):
            Q, w, V, vals = depth_uniform_law(n, rng)
            DO, DI = radius(Q, O, S + I), radius(Q, I, S + O)
            d, _ = smallest_closed_mod([sec[0], sec[2]], Q)
            T.check(f"n={n}, a law the same all along the surface ({trial + 1}): exactly 2n-1={2 * n - 1} numbers, the depth observation",
                    irreducible(Q) and is_closed(depth_rows(n), Q) and DO == DI == n - 2 and d == 2 * n - 1)
    print("I4b one side's observer, on the board with the records' links")
    for n in range(3, NMAX + 1):
        O, S, I = sets(n)
        chi_o = sector_rows(n)[0]
        for name, Q, positive in (("every link at a random rate", random_law(n, rng), True),
                                  ("a third of the links switched off", sparse_law(n, rng), False),
                                  ("the same all along the surface", depth_uniform_law(n, rng)[0], True)):
            DO = radius(Q, O, S + I)
            dist = moves_into(Q, O)
            L = max(dist.values())
            d, B = smallest_closed_mod([chi_o], Q)
            r_rest, _ = rank_mod([[row[t] for t in S + I] for row in B], len(S + I))
            r_in, _ = rank_mod([[row[t] for t in I] for row in B], len(I))
            T.check(f"n={n}, {name}: D_O={DO}, L={L}; the smallest closed observation containing the outside's mass alone has at least "
                    f"{d} numbers >= max(D_O+1, L)+1 = {max(DO + 1, L) + 1}; its rank on the cells off the outside is {r_rest} >= L"
                    + (f", on the inside {r_in} >= n-1 = {n - 1}" if positive else ""),
                    d >= max(DO + 1, L) + 1 and r_rest >= L and (not positive or (L == n and d >= n + 1 and r_in >= n - 1)),
                    "for a law the same all along the surface: all 2n-1" if name.startswith("the same") and d == 2 * n - 1 else "")
    wA = {(2, -1): F(1), (1, 1): F(1), (1, -1): F(1), (0, 1): F(1), (0, -1): F(1), (-1, 1): F(2), (-1, -1): F(1), (-2, 1): F(3)}
    QA, wA, VA, valsA = depth_uniform_law(3, rng, w=wA)
    secA = sector_rows(3)
    T.check("n=3, links alone, every link positive, the same all along the surface (the reviewer's totals): the outside's mass alone "
            "needs exactly 4 = n+1 numbers, so the bound of I4b is reached; the two masses together need 5 = 2n-1",
            all(v > 0 for v in valsA) and irreducible(QA) and is_closed(depth_rows(3), QA)
            and len(smallest_closed([secA[0]], QA)) == 4 and len(smallest_closed([secA[0], secA[2]], QA)) == 5)
    for n in (5, 7):
        D = (n - 2) // 2
        O, S, I = sets(n)
        Qp, Vp, valsp, wp = level_law(n, rng)
        d, B = smallest_closed_mod([sector_rows(n)[0]], Qp)
        r_in, _ = rank_mod([[row[t] for t in I] for row in B], len(I))
        T.check(f"n={n}, a law of I9 (links and paired moves, every link used): the outside's mass alone lies in the {2 * D + 3} level "
                f"numbers, which are closed, so it needs at most {2 * D + 3} < n+1 numbers and has rank at most {D + 1} < n-1 on the "
                f"inside (computed: {d} and {r_in}).  So 'links alone' is needed in the board sentence of I4b",
                equal_totals(n, Qp) and irreducible(Qp) and d <= 2 * D + 3 < n + 1 and r_in <= D + 1 < n - 1)
    T.check("the kernel test can fail: a law with every link at a random rate does not close the depth numbers",
            not is_closed(depth_rows(4), random_law(4, rng)))
    print("    the same in fractions, small boards")
    for n in (3, 4, 5):
        Q, w, V, vals = depth_uniform_law(n, rng)
        K = smallest_closed([sector_rows(n)[0], sector_rows(n)[2]], Q)
        T.check(f"n={n}: exactly: the smallest closed observation containing the two sector masses is the depth observation",
                same_span(K, depth_rows(n), n * n))
    print("I4  on random layered chains (two sectors joined through a middle set)")
    tested = low = 0
    for trial in range(300):
        names, Q = layered_chain(rng, [rng.randint(1, 3) for _ in range(rng.randint(1, 4))],
                                 [rng.randint(1, 3) for _ in range(rng.randint(1, 4))], rng.randint(1, 3))
        if not irreducible(Q):
            continue
        O = [t for t, c in enumerate(names) if c[0] == 'O']
        S = [t for t, c in enumerate(names) if c[0] == 'S']
        I = [t for t, c in enumerate(names) if c[0] == 'I']
        DO, DI = radius(Q, O, S + I), radius(Q, I, S + O)
        chi_o = [F(1) if c[0] == 'O' else F(0) for c in names]
        chi_i = [F(1) if c[0] == 'I' else F(0) for c in names]
        d = len(smallest_closed([chi_o, chi_i], Q))
        tested += 1
        low += d < DO + DI + 3
    T.check(f"{tested} irreducible random chains (exact): the smallest closed observation never has fewer than D_O+D_I+3 numbers",
            tested >= 50 and low == 0)
    print("    what the hypotheses do")
    Q2 = [[F(-2), F(5)], [F(2), F(-5)]]                      # two cells that exchange directly: O = {0}, I = {1}
    d = len(smallest_closed([[F(1), F(0)], [F(0), F(1)]], Q2))
    T.check("two cells that exchange directly: 2 numbers suffice; D_O+D_I+3 would be 3, max(D_O,D_I)+2 is 2 (so 'no direct move' is needed)",
            d == 2)
    Q3 = [[F(-1), F(0), F(0)], [F(1), F(0), F(1)], [F(0), F(0), F(-1)]]      # o -> s <- i, the middle cell only receives
    d = len(smallest_closed([[F(1), F(0), F(0)], [F(0), F(0), F(1)]], Q3))
    T.check("a middle cell that only receives (the law is not irreducible): 2 numbers, where D_O+D_I+3 would be 3 "
            "(so 'irreducible' is needed)", d == 2 and not irreducible(Q3))
    # a mirror pair of paths exchanging at their ends: max(D_O, D_I) + 2 is attained
    a = 4
    N = 2 * a
    Qp = [[F(0)] * N for _ in range(N)]
    up = [rnd(rng) for _ in range(a)]
    dn = [rnd(rng) for _ in range(a)]
    x = rnd(rng)

    def add(u, v, r):
        Qp[v][u] += r
        Qp[u][u] -= r
    for k in range(a - 1):                                   # cells 0..a-1: O, depth k+1; cells a..2a-1: I, depth k+1
        add(k, k + 1, up[k]); add(k + 1, k, dn[k]); add(a + k, a + k + 1, up[k]); add(a + k + 1, a + k, dn[k])
    add(0, a, x); add(a, 0, x)
    d = len(smallest_closed([[F(1)] * a + [F(0)] * a, [F(0)] * a + [F(1)] * a], Qp))
    T.check(f"two equal paths of {a} cells exchanging directly at their ends: the two masses need exactly max(D_O,D_I)+2 = {a + 1} "
            f"numbers (less than the 2x{a} cells, and less than D_O+D_I+3 = {2 * a + 1})", d == a + 1)
    # exchange at unbounded range: every cell of O leaves to I at one total rate, and back
    worst = 0
    for trial in range(20):
        a, b = rng.randint(2, 6), rng.randint(2, 6)
        N = a + b
        Qv = [[F(0)] * N for _ in range(N)]
        for u in range(N):
            for v in range(N):
                if u != v and (u < a) == (v < a) and rng.random() < 0.6:
                    r = rnd(rng)
                    Qv[v][u] += r
                    Qv[u][u] -= r
        phi, phi2 = rnd(rng), rnd(rng)
        for u in range(N):
            targets = [v for v in range(N) if (v < a) != (u < a)]
            parts = [rnd(rng) for _ in targets]
            tot = sum(parts)
            for v, p in zip(targets, parts):
                r = (phi if u < a else phi2) * p / tot
                Qv[v][u] += r
                Qv[u][u] -= r
        worst = max(worst, len(smallest_closed([[F(1)] * a + [F(0)] * b, [F(0)] * a + [F(1)] * b], Qv)))
    T.check("exchange at unbounded range (every cell of a sector leaves to the other at one total rate): the two sector masses are closed "
            "by themselves, 2 numbers, whatever the size (20 random cases)", worst == 2)
    print("    with paired moves on the board")
    for n in range(4, min(NMAX, 7) + 1):
        O, S, I = sets(n)
        Q = random_law(n, rng, paired=True)
        DO = radius(Q, O, S + I)
        Qu, w, V, vals = depth_uniform_law(n, rng, paired=True)
        d, _ = smallest_closed_mod([sector_rows(n)[0], sector_rows(n)[2]], Qu)
        T.check(f"n={n}: with every paired move at a positive rate D_O = {DO} = floor((n-2)/2); for a law the same all along the surface "
                f"drawn at random the two sector masses need exactly 2n-1 = {2 * n - 1} numbers (one random law for each n; other such laws "
                f"need fewer, I9 (e))",
                DO == (n - 2) // 2 and is_closed(depth_rows(n), Qu) and d == 2 * n - 1)
    print("    planted errors")
    n = 5
    O, S, I = sets(n)
    Q, w, V, vals = depth_uniform_law(n, rng)
    d, _ = smallest_closed_mod([sector_rows(n)[0], sector_rows(n)[2]], Q)
    T.planted("the claim 'at least 2n numbers on the board with links'", d >= 2 * n)
    T.planted("D_O + D_I + 3 with D counted to the surface row (one move more) instead of to an exit cell",
              d >= (radius(Q, O, S + I) + 1) + (radius(Q, I, S + O) + 1) + 3)
    bad = list(vals)
    t = next(t for t, (xx, lab, y) in enumerate(V) if xx == (3, 1) and lab == 'i-')
    bad[t] += F(1, 5)
    d2, _ = smallest_closed_mod([sector_rows(n)[0], sector_rows(n)[2]], generator(n, V, bad))
    T.planted("'2n-1 numbers suffice' for a law that is not the same along one layer", d2 <= 2 * n - 1)
    return 0 if T.summary() else 1


if __name__ == '__main__':
    sys.exit(main())
