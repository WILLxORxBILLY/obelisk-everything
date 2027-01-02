"""Statement I9: with paired moves the least number an observer can keep is about half of what links alone need.

tracker #226.  Agent-written 2026-11-14.  Candidate mathematics about the records' encoding; adopts nothing.

Links and paired moves together are the eight moves to a neighbouring cell (one or both indices change by one).
D = floor((n-2)/2).  For an outside cell (i, j), i > j, put d = i - j (its depth), u = min(j, n-1-i) (how many
cells it is from the nearer of the two edges of the board that bound the outside), and

        level(i, j) = min(d - 1, D - u);          an inside cell takes the level of its mirror image.

I9.  (a) The level takes exactly the values 0..D.  A cell of level 0 has depth 1 or 2.  Every cell of level
k >= 1 has a neighbouring cell of level k-1 on its own side, every cell of level k < D one of level k+1, and
every surface cell has a neighbour of level 0 on each side.  (b) Hence there are laws of links and paired moves,
with non-negative rates, irreducible, with no rate straight from one side to the other and with the two sides
different, for which the 2D + 3 numbers "how much sits on each level of each side, and on the surface row" are
closed; they contain the two sector masses.  (c) By I4 no closed observation containing the two sector masses has
fewer, for any law of links and paired moves with no rate straight across.  So the least is exactly 2D + 3:
n for odd n, n + 1 for even n, against 2n - 1 for links alone.

I9 (e).  Laws the same all along the surface in how they change depth can reach 2D + 3 as well when paired moves
are allowed: exact examples at every n from 4 to 11 (paired_depth_examples.py; n = 4 is the reviewer's).

Also here: an exhaustive search over groupings of the cells (each group inside one sector): for links at n = 3, 4
the fewest groups is 2n - 1; for links with paired moves, rates straight across allowed, no grouping into fewer than
2D + 3 groups is closed for an irreducible law at n = 4 and n = 5 (at n = 3 that is trivial).  A grouping is closed for some irreducible law with non-negative rates exactly when the moves
that such a law may use (inside a group; or from a group to another group into which every one of its cells has a
move) join every cell to every other.

Run:  python -B check_minimal_state.py [nmax]      (default 12)
"""
import random
import sys
from fractions import Fraction as F

from board import (Tally, cells, depth, sector, moves, variables, generator, is_closed, irreducible, radius, sector_rows,
                   smallest_closed_mod)
from laws import rnd, random_law, depth_uniform_law
from board import depth_rows, smallest_closed
from paired_depth_examples import EXAMPLES, depth_totals

NMAX = int(sys.argv[1]) if len(sys.argv) > 1 else 12


def level(n, x):
    """The level of an outside cell; an inside cell takes the level of its mirror image."""
    i, j = x if x[0] > x[1] else (x[1], x[0])
    return min(i - j - 1, (n - 2) // 2 - min(j, n - 1 - i))


def block(n, x):
    s = sector(x)
    return 'S' if s == 'S' else (s, level(n, x))


def allowed(a, b, cross=False):
    """The pairs of groups between which the law of I9 moves amounts: neighbouring levels of one side, and level 0
    of each side with the surface row.  cross=True adds level 0 of one side with level 0 of the other."""
    if a == 'S':
        return b != 'S' and b[1] == 0
    if b == 'S':
        return a[1] == 0
    if a[0] != b[0]:
        return cross and a[1] == 0 and b[1] == 0
    return abs(a[1] - b[1]) == 1


def level_facts(n):
    """I9 (a), by direct inspection of every cell."""
    D = (n - 2) // 2
    out = [x for x in cells(n) if sector(x) == 'O']
    if sorted(set(level(n, x) for x in out)) != list(range(D + 1)):
        return False
    for x in out:
        k = level(n, x)
        near = [level(n, y) for lab, y in moves(n, x, True) if sector(y) == 'O']
        if k == 0 and depth(x) > 2:
            return False
        if k >= 1 and (k - 1) not in near:
            return False
        if k < D and (k + 1) not in near:
            return False
    for s in range(n):
        if 0 not in [level(n, y) for lab, y in moves(n, (s, s), True) if sector(y) == 'O']:
            return False
    return True


def level_law(n, rng, perturb=False, cross=False):
    """A law of I9 (b): every cell of a group sends the same total to each allowed neighbouring group, shared at random
    among its moves into that group; moves inside a group at random rates; every other rate zero.  The totals of the
    two sides are drawn separately."""
    V = variables(n, paired=True)
    w = {}
    by = {}
    for t, (x, lab, y) in enumerate(V):
        by.setdefault((x, block(n, y)), []).append(t)
    vals = [F(0)] * len(V)
    for (x, b), ts in by.items():
        a = block(n, x)
        if a == b:
            for t in ts:
                vals[t] = rnd(rng)
        elif allowed(a, b, cross):
            if (a, b) not in w:
                w[(a, b)] = rnd(rng)
            parts = [rnd(rng) for _ in ts]
            tot = sum(parts)
            for t, p in zip(ts, parts):
                vals[t] = w[(a, b)] * p / tot
    if perturb:
        t = next(t for t, (x, lab, y) in enumerate(V) if allowed(block(n, x), block(n, y)) and vals[t] != 0)
        vals[t] += F(1, 3)
    return generator(n, V, vals), V, vals, w


def equal_totals(n, Q):
    """The criterion of I3 for the grouping by levels, checked directly: every cell of a group sends the same total to
    each other group."""
    C = cells(n)
    names = sorted(set(block(n, x) for x in C), key=str)
    members = {b: [t for t, x in enumerate(C) if block(n, x) == b] for b in names}
    for a in names:
        for b in names:
            if a != b and len({sum(Q[u][t] for u in members[b]) for t in members[a]}) != 1:
                return False
    return True


def block_rows(n):
    names = sorted(set(block(n, x) for x in cells(n)), key=str)
    return [[F(1) if block(n, x) == b else F(0) for x in cells(n)] for b in names]


# ---- exhaustive search over groupings ------------------------------------------------------------------------

def set_partitions(items, most=None):
    """Every way to split `items` into groups (into at most `most` groups, if given)."""
    if not items:
        yield []
        return
    first, rest = items[0], items[1:]
    for p in set_partitions(rest, most):
        for k in range(len(p)):
            yield p[:k] + [[first] + p[k]] + p[k + 1:]
        if most is None or len(p) < most:
            yield [[first]] + p


def closed_for_some_irreducible_law(n, blocks, paired):
    """True exactly when some irreducible law with non-negative rates (links, and paired moves if paired) makes the
    grouping closed: the moves inside a group, and the moves from a group into a group that every one of its cells
    can move into, must join every cell to every other."""
    C = cells(n)
    idx = {x: t for t, x in enumerate(C)}
    mv = [[idx[y] for lab, y in moves(n, x, paired)] for x in C]
    bof = [0] * len(C)
    for b, blk in enumerate(blocks):
        for t in blk:
            bof[t] = b
    targets = [set(bof[y] for y in mv[t]) for t in range(len(C))]
    ok = [set.intersection(*[targets[t] for t in blk]) for blk in blocks]
    adj = [[y for y in mv[t] if bof[y] == bof[t] or bof[y] in ok[bof[t]]] for t in range(len(C))]
    radj = [[] for _ in C]
    for a in range(len(C)):
        for b in adj[a]:
            radj[b].append(a)

    def all_from(g):
        seen = {0}
        stack = [0]
        while stack:
            a = stack.pop()
            for b in g[a]:
                if b not in seen:
                    seen.add(b)
                    stack.append(b)
        return len(seen) == len(C)
    return all_from(adj) and all_from(radj)


def search(n, paired, max_blocks):
    C = cells(n)
    parts = {s: list(set_partitions([t for t, x in enumerate(C) if sector(x) == s], max_blocks - 2)) for s in 'OSI'}
    found = {}
    tried = 0
    for po in parts['O']:
        for ps in parts['S']:
            if len(po) + len(ps) + 1 > max_blocks:
                continue
            for pi in parts['I']:
                nb = len(po) + len(ps) + len(pi)
                if nb > max_blocks:
                    continue
                tried += 1
                if closed_for_some_irreducible_law(n, po + ps + pi, paired):
                    found[nb] = found.get(nb, 0) + 1
    return tried, found


def main():
    T = Tally("check_minimal_state")
    rng = random.Random(20261114)
    print("I9 (a)  the level of a cell")
    T.check("n = 3..60: the levels are 0..D; level 0 only at depth 1 or 2; every cell has a neighbour one level down and one level up "
            "where those exist; every surface cell has a neighbour of level 0", all(level_facts(n) for n in range(3, 61)))
    print("I9 (b), (c)  laws for which the levels are closed, and the count")
    for n in range(3, NMAX + 1):
        D = (n - 2) // 2
        C = cells(n)
        O = [t for t, x in enumerate(C) if sector(x) == 'O']
        S = [t for t, x in enumerate(C) if sector(x) == 'S']
        I = [t for t, x in enumerate(C) if sector(x) == 'I']
        Q, V, vals, w = level_law(n, rng)
        rows = block_rows(n)
        straight = any(v != 0 and {sector(x), sector(y)} == {'O', 'I'} for (x, lab, y), v in zip(V, vals))
        nonneg = all(v >= 0 for v in vals)
        both_ways = all(w[(a, b)] > 0 for (a, b) in w) and all((b, a) in w for (a, b) in w)
        differ = any(w[(('O', k), ('O', k + 1))] != w[(('I', k), ('I', k + 1))] for k in range(D)) or w[('S', ('O', 0))] != w[('S', ('I', 0))]
        closed = equal_totals(n, Q) and (is_closed(rows, Q) if n <= 9 else True)
        d, _ = smallest_closed_mod([sector_rows(n)[0], sector_rows(n)[2]], Q)
        DO, DI = radius(Q, O, S + I), radius(Q, I, S + O)
        T.check(f"n={n}: a law with non-negative rates, irreducible, nothing straight across, amounts passing both ways through the "
                f"surface row, the two sides different; the {2 * D + 3} level numbers are closed (equal totals group by group"
                + (", and the kernel test" if n <= 9 else "") + ")"
                + f"; D_O = D_I = {D}; the smallest closed observation containing the two sector masses has exactly "
                f"2D+3 = {2 * D + 3} numbers (2n-1 = {2 * n - 1}; cells: {n * n})",
                nonneg and irreducible(Q) and not straight and both_ways and differ and closed and len(rows) == 2 * D + 3
                and DO == DI == D and d == 2 * D + 3)
    print("    rates straight across allowed (the general bound is then only D + 2; for laws unchanged by exchanging the indices")
    print("    the remark after I9 keeps 2D + 3)")
    res = {}
    for n in (4, 6, 8, 10):
        D = (n - 2) // 2
        C = cells(n)
        idx = {x: t for t, x in enumerate(C)}
        Q0, V, vals, w = level_law(n, rng, cross=True)
        mir = [idx[(x[1], x[0])] for x in C]
        Q = [[(Q0[y][x] + Q0[mir[y]][mir[x]]) / 2 for x in range(len(C))] for y in range(len(C))]
        across = sum(Q[idx[(j, j + 1)]][idx[(j + 1, j)]] for j in range(n - 1))
        d, _ = smallest_closed_mod([sector_rows(n)[0], sector_rows(n)[2]], Q)
        res[n] = (d, 2 * D + 3, equal_totals(n, Q) and (is_closed(block_rows(n), Q) if n <= 8 else True), across > 0, irreducible(Q))
    T.check("n = 4, 6, 8, 10: a law unchanged by exchanging the indices in which amounts also pass straight across at positive rates and "
            "the level numbers are closed: the two sector masses need exactly 2D+3 numbers, no fewer",
            all(d == m and c and x and irr for d, m, c, x, irr in res.values()), str({n: v[:2] for n, v in res.items()}))
    print("    the tests themselves can fail")
    n = 5
    Qr = random_law(n, rng, paired=True)
    Q0, V0, vals0, w0 = level_law(n, rng)
    sealed = generator(n, V0, [F(0) if sector(x) == 'S' else v for (x, lab, y), v in zip(V0, vals0)])
    T.check("a law with every move at a random rate does not close the level numbers (kernel test and equal totals both say no); "
            "a law of I9 with every rate out of the surface row set to zero is not irreducible",
            not is_closed(block_rows(n), Qr) and not equal_totals(n, Qr) and not irreducible(sealed) and irreducible(Q0))
    print("I9 (e)  laws the same all along the surface, with paired moves, that reach 2D + 3")
    for n in sorted(EXAMPLES):
        D = (n - 2) // 2
        C = cells(n)
        O = [t for t, x in enumerate(C) if sector(x) == 'O']
        S = [t for t, x in enumerate(C) if sector(x) == 'S']
        I = [t for t, x in enumerate(C) if sector(x) == 'I']
        w = depth_totals(n)
        Q, w, V, vals = depth_uniform_law(n, rng, paired=True, w=w)
        straight = any(v != 0 and {sector(x), sector(y)} == {'O', 'I'} for (x, lab, y), v in zip(V, vals))
        links = all(v > 0 for (x, lab, y), v in zip(V, vals) if lab in ('i+', 'i-', 'j+', 'j-'))
        differ = any(w[(m, dm)] != w[(-m, -dm)] for m in range(1, n) for dm in (-2, -1, 1))
        K = smallest_closed([sector_rows(n)[0], sector_rows(n)[2]], Q)
        layers = {}
        for t, x in enumerate(C):
            layers.setdefault(depth(x), []).append(t)
        same = all(len({sum(Q[u][t] for u in layers[b]) for t in layers[a]}) == 1 for a in layers for b in layers if a != b)
        T.check(f"n={n}: the depth numbers are closed (equal totals layer by layer" + (", and the kernel test" if n <= 7 else "")
                + f"), every link has a positive rate, nothing goes straight across, the law is irreducible, the two sides differ, "
                f"and the two sector masses need exactly {len(K)} = 2D+3 numbers (exact; 2n-1 = {2 * n - 1})",
                same and (is_closed(depth_rows(n), Q) if n <= 7 else True) and links and not straight and irreducible(Q) and differ
                and len(K) == 2 * D + 3 and radius(Q, O, S + I) == D and radius(Q, I, S + O) == D)
    print("    exhaustive search over groupings, three, four and five bands")
    tried, found = search(3, False, 5)
    T.check(f"n=3, links: of {tried} groupings into at most 5 groups, none closed for an irreducible law has fewer than 5 = 2n-1 groups",
            min(found) == 5, str(found))
    tried, found = search(3, True, 5)
    T.check(f"n=3, links and paired moves: the three sector masses by themselves are closed for an irreducible law (3 = 2D+3 groups; "
            f"fewer is impossible for any grouping, one group to a sector)", min(found) == 3, str(found))
    tried, found = search(4, False, 7)
    T.check(f"n=4, links: of {tried} groupings into at most 7 groups, none closed for an irreducible law has fewer than 7 = 2n-1; "
            f"{found.get(7)} have 7 (the grouping by depth is one of them)", min(found) == 7 and found[7] == 8, str(found))
    tried, found = search(4, True, 5)
    T.check(f"n=4, links and paired moves, rates straight across allowed: of {tried} groupings into at most 5 groups, none closed for an "
            f"irreducible law has fewer than 5 = 2D+3; {found.get(5)} have 5", min(found) == 5, str(found))
    tried, found = search(5, True, 4)
    T.check(f"n=5, links and paired moves, rates straight across allowed: none of the {tried} groupings into at most 4 groups is closed "
            f"for an irreducible law (2D+3 = 5)", tried == 1038 and not found, str(found))
    print("    planted errors")
    n = 6
    C = cells(n)
    by_pairs = {}
    for t, x in enumerate(C):
        key = 'S' if sector(x) == 'S' else (sector(x), (abs(depth(x)) + 1) // 2 - 1)
        by_pairs.setdefault(key, []).append(t)
    T.planted("the claim 'grouping the depths two by two is closed for an irreducible law with paired moves' (six bands)",
              closed_for_some_irreducible_law(n, list(by_pairs.values()), True))
    by_hooks = {}
    for t, x in enumerate(C):
        i, j = x if x[0] > x[1] else (x[1], x[0])
        key = 'S' if sector(x) == 'S' else (sector(x), min(j, n - 1 - i))
        by_hooks.setdefault(key, []).append(t)
    T.planted("the claim 'grouping by the distance from the edges alone is closed for an irreducible law' (six bands)",
              closed_for_some_irreducible_law(n, list(by_hooks.values()), True))
    Qb, V, vals, w = level_law(7, rng, perturb=True)
    d, _ = smallest_closed_mod([sector_rows(7)[0], sector_rows(7)[2]], Qb)
    T.planted("'2D+3 numbers suffice' for a law of I9 with one rate changed (seven bands)", d <= 2 * ((7 - 2) // 2) + 3)
    return 0 if T.summary() else 1


if __name__ == '__main__':
    sys.exit(main())
