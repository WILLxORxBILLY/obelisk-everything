"""Statements I5, I6, I7: band-by-band information at the boundary costs at least a whole sector, cell by cell.

tracker #226.  Agent-written 2026-11-14.  Candidate mathematics about the records' encoding; adopts nothing.

I5.  A law of links in which every outside cell has a positive rate for the move that lowers its row index.
Every closed observation from which the amount on each surface cell can be read has at least n(n+1)/2 numbers.
For a law of links unchanged by exchanging the two indices the smallest one has at most n(n+1)/2, hence exactly
that many.

I6.  A law of links with (H): each surface cell (k, k), k <= n-2, has a positive rate into the outside cell
(k+1, k); each inside cell next to the surface row, (l, l+1), has a positive rate onto (l, l); every inside cell
has a positive rate for the move that lowers its column index.  Take any closed observation from which the
outside's band tally can be read.  Restricted to the inside cells it has rank at least (n-1)(n-2)/2 (and, for
all laws but those on which one polynomial in the rates vanishes, rank n(n-1)/2: it then tells apart any two
patterns that differ only on the inside); its dimension is at least that rank plus n (n >= 3).  With the direct
exchange across the surface row at positive rates, the rank is n(n-1)/2 without exception.  Full rank on the
inside does not mean that the amount on each inside cell can be read: the reviewer's example is checked below.
Outside (H): if no inside cell ever moves toward the surface row, the least closed observation has rank 0 on the
inside.

I7 (computed).  For n = 3..7 and each of five kinds of law, the smallest closed observation containing the band
tallies of both halves is the whole pattern.

Ranks on larger boards are computed modulo a prime; a rank modulo a prime never exceeds the true rank, so every
"at least" is rigorous, and "the whole pattern" (n^2, the largest possible) is then exact.

Run:  python -B check_band_resolved.py [nmax]      (default 7)
"""
import random
import sys
from fractions import Fraction as F

from board import (Tally, cells, depth, sector, variables, generator, is_closed, irreducible, depth_rows, sector_rows, surface_rows,
                   tally_rows, smallest_closed, smallest_closed_mod, rank, rank_mod, same_span, rows_times)
from laws import random_law, depth_uniform_law, mirror_law, product_law, rnd

NMAX = int(sys.argv[1]) if len(sys.argv) > 1 else 7


def rate_of(n, V, vals):
    return {(x, y): v for (x, lab, y), v in zip(V, vals)}


def staircase(n, r, m):
    """W[x][k]: the sum, over the paths from the outside cell x of depth m to the surface cell (k, k) that lower the depth at
    every step, of the product of the rates."""
    layer = [(j + m, j) for j in range(n - m)]
    memo = {}

    def weight(x, k):
        if depth(x) == 0:
            return F(1) if x == (k, k) else F(0)
        if (x, k) not in memo:
            i, j = x
            memo[(x, k)] = r.get((x, (i - 1, j)), F(0)) * weight((i - 1, j), k) + r.get((x, (i, j + 1)), F(0)) * weight((i, j + 1), k)
        return memo[(x, k)]
    return [[weight(x, k) for k in range(n)] for x in layer]


def symmetric_rows(n):
    """The pattern read without telling a cell from its mirror image: e(i,j) + e(j,i) for i > j, and each surface cell."""
    C = cells(n)
    rows = surface_rows(n)
    for i in range(n):
        for j in range(i):
            rows.append([F(1) if x in ((i, j), (j, i)) else F(0) for x in C])
    return rows


def main():
    T = Tally("check_band_resolved")
    rng = random.Random(20261114)
    print("I5  each surface cell read by itself")
    for n in range(2, NMAX + 1):
        V = variables(n)
        for name, make in (("every link at a random rate", lambda: random_law(n, rng)), ("the same all along the surface", lambda: depth_uniform_law(n, rng)[0]),
                           ("each index by its own rule", lambda: product_law(n, rng))):
            Q = make()
            d, _ = smallest_closed_mod(surface_rows(n), Q)
            T.check(f"n={n}, {name}: at least {d} numbers, which is at least n(n+1)/2 = {n * (n + 1) // 2}", d >= n * (n + 1) // 2)
        Q = mirror_law(n, rng)
        d, _ = smallest_closed_mod(surface_rows(n), Q)
        upper = is_closed(symmetric_rows(n), Q) if n <= 5 else True
        T.check(f"n={n}, a law unchanged by exchanging the indices: exactly n(n+1)/2 = {n * (n + 1) // 2} numbers"
                + (" (the pattern read without telling a cell from its mirror image is closed: checked exactly)" if n <= 5 else ""),
                d == n * (n + 1) // 2 and upper)
    for n in range(3, min(NMAX, 6) + 1):
        V = variables(n)
        vals = [rnd(rng) for _ in V]
        r = rate_of(n, V, vals)
        T.check(f"n={n}: for a law with positive rates the matrix of descending path weights from depth m to the surface row has rank n-m, m = 0..n-1",
                all(rank(staircase(n, r, m), n) == n - m for m in range(n)))
    print("I6  the outside's band tally")
    for n in range(3, NMAX + 1):
        C = cells(n)
        inside = [t for t, x in enumerate(C) if sector(x) == 'I']
        for name, Q in (("every link at a random rate", random_law(n, rng)), ("the same all along the surface", depth_uniform_law(n, rng)[0]),
                        ("links and the direct exchange, random rates", random_law(n, rng, swaps_only=True))):
            d, B = smallest_closed_mod(tally_rows(n, 'O'), Q)
            rI, _ = rank_mod([[row[t] for t in inside] for row in B], len(inside))
            T.check(f"n={n}, {name}: restricted to the inside the smallest closed observation has rank {rI} = n(n-1)/2 (full rank there), "
                    f"and at least {d} numbers in all, which is at least n(n+1)/2",
                    rI == n * (n - 1) // 2 and d >= n * (n + 1) // 2)
    for n in range(3, min(NMAX, 6) + 1):
        V = variables(n)
        vals = [rnd(rng) for _ in V]
        r = rate_of(n, V, vals)
        E = []
        for k in range(n):
            row = [F(0)] * n
            a = r.get(((k, k), (k + 1, k)), F(0))
            b = r.get(((k, k), (k, k - 1)), F(0))
            for c, wgt in ((k, (a + b) / 2), (k + 1, a / 2), (k - 1, b / 2)):
                if 0 <= c < n:
                    row[c] += wgt
            E.append(row)
        alt = [F((-1) ** k) for k in range(n)]
        Qe = generator(n, V, vals)
        cvec = [F(rng.randint(-5, 5)) for _ in range(n)]
        rows_o = tally_rows(n, 'O')
        tau = [sum(cvec[k] * rows_o[k][t] for k in range(n)) for t in range(n * n)]
        nxt = rows_times([tau], Qe)[0]
        C = cells(n)
        on_surface = [nxt[C.index((k, k))] for k in range(n)]
        T.check(f"n={n}: the matrix E of entry weights (surface row into the outside) kills the alternating vector, has rank n-1, and "
                f"is what the outside's tally itself gives on the surface row after one step of the law",
                all(sum(a * b for a, b in zip(row, alt)) == 0 for row in E) and rank(E, n) == n - 1
                and on_surface == [sum(a * b for a, b in zip(row, cvec)) for row in E])
    n = 5
    V = variables(n)
    vals = [F(0) if (sector(x) == 'I' and depth(y) > depth(x)) else rnd(rng) for (x, lab, y) in V]
    Q = generator(n, V, vals)
    C = cells(n)
    inside = [t for t, x in enumerate(C) if sector(x) == 'I']
    d, B = smallest_closed_mod(tally_rows(n, 'O'), Q)
    rI, _ = rank_mod([[row[t] for t in inside] for row in B], len(inside))
    T.check("what (H) does: if no inside cell ever moves toward the surface row, the outside's tally needs nothing of the inside "
            f"(rank {rI} on the inside)", rI == 0)
    n = 3
    V = variables(n)
    used = {((0, 0), (1, 0)), ((0, 1), (0, 0)), ((0, 1), (1, 1)), ((0, 2), (0, 1)), ((1, 0), (0, 0)), ((1, 0), (1, 1)),
            ((1, 0), (2, 0)), ((1, 1), (1, 0)), ((1, 1), (1, 2)), ((1, 1), (2, 1)), ((1, 2), (0, 2)), ((1, 2), (1, 1)),
            ((1, 2), (2, 2)), ((2, 0), (1, 0)), ((2, 1), (1, 1)), ((2, 1), (2, 0)), ((2, 2), (1, 2)), ((2, 2), (2, 1))}
    Q1 = generator(n, V, [F(1) if (x, y) in used else F(0) for (x, lab, y) in V])
    C = cells(n)
    K = smallest_closed(tally_rows(n, 'O'), Q1)
    inside = [t for t, x in enumerate(C) if sector(x) == 'I']
    unit = lambda x: [F(1) if y == x else F(0) for y in C]
    readable = [x for x in C if sector(x) == 'I' and rank(K + [unit(x)], n * n) == len(K)]
    holds_H = all(((k, k), (k + 1, k)) in used for k in range(n - 1)) and all((x, (x[0], x[1] - 1)) in used for x in C if sector(x) == 'I')
    T.check("the reviewer's example (n=3; 18 of the 24 links at rate 1, the rest unused; (H) holds; irreducible): the least closed "
            "observation containing the outside's tally has 8 numbers and full rank 3 on the inside, yet the amount on the inside "
            "cell (0, 1) cannot be read from it (those on (0, 2) and (1, 2) can)",
            holds_H and irreducible(Q1) and len(K) == 8 and rank([[row[t] for t in inside] for row in K], len(inside)) == 3
            and readable == [(0, 2), (1, 2)])
    ok = True
    for nn in (3, 5):
        Cn = cells(nn)
        for side in 'OI':
            rows = tally_rows(nn, side)
            for t, x in enumerate(Cn):
                want = [F(0)] * nn
                if sector(x) == side:
                    want[x[0]] += F(1, 2)
                    want[x[1]] += F(1, 2)
                ok &= [rows[k][t] for k in range(nn)] == want
    T.check("the band tally is the stated one: a cell of the half adds 1/2 at the band of each of its two indices, any other cell "
            "nothing (n = 3, 5)", ok)
    print("I7  the band tallies of both halves (computed)")
    for n in range(3, NMAX + 1):
        both = tally_rows(n, 'O') + tally_rows(n, 'I')
        res = []
        for name, Q in (("random links", random_law(n, rng)), ("the same all along the surface", depth_uniform_law(n, rng)[0]),
                        ("unchanged by exchanging the indices", mirror_law(n, rng)), ("each index by its own rule", product_law(n, rng)),
                        ("the same all along the surface, with paired moves", depth_uniform_law(n, rng, paired=True)[0])):
            d, _ = smallest_closed_mod(both, Q)
            res.append(d)
        T.check(f"n={n}: for five kinds of law the smallest closed observation containing both halves' band tallies is the whole "
                f"pattern, n^2 = {n * n}", all(d == n * n for d in res), str(res))
    print("    planted errors")
    n = 5
    Q = mirror_law(n, rng)
    d, _ = smallest_closed_mod(surface_rows(n), Q)
    T.planted("the claim 'reading each surface cell always needs the whole pattern'", d == n * n)
    Q = random_law(n, rng)
    d, _ = smallest_closed_mod(surface_rows(n), Q)
    T.planted("the claim 'n(n+1)/2 numbers always suffice to read each surface cell'", d <= n * (n + 1) // 2)
    d, _ = smallest_closed_mod(tally_rows(n, 'O') + tally_rows(n, 'I'), depth_uniform_law(n, rng)[0])
    T.planted("the claim 'for a law the same all along the surface the band tallies of both halves close with the depth numbers added'",
              d <= 2 * n + 2 * n - 1)
    return 0 if T.summary() else 1


if __name__ == '__main__':
    sys.exit(main())
