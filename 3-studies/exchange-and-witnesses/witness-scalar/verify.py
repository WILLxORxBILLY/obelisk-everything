#!/usr/bin/env python3
"""Finite checks for one and two binary symplectic cells. Python 3.9+, standard library."""
from collections import Counter
from itertools import product


def dot(x, z):
    # Position i in a mask belongs to cell i.
    return bin(x & z).count("1") % 2


def plus(a, b):
    return (a[0] ^ b[0], a[1] ^ b[1])


def pairing(a, b):
    return dot(a[0], b[1]) ^ dot(a[1], b[0])


def flip(a, d):
    return plus(a, d) if pairing(a, d) else a


def mul(g, h):
    x, z, k = g
    u, v, l = h
    return (x ^ u, z ^ v, (k + l + 2 * dot(z, u)) % 4)


def project(g):
    return g[:2]


def lift(g, r):
    return mul(g, r) if pairing(project(g), project(r)) else g


ONE, MINUS = (0, 0, 0), (0, 0, 2)


def check_group(space, group):
    center = {g for g in group if all(mul(g, h) == mul(h, g) for h in group)}
    assert center == {(0, 0, k) for k in range(4)}
    for g in group:
        assert mul(ONE, g) == mul(g, ONE) == g
        assert any(mul(g, h) == mul(h, g) == ONE for h in group)
    for g, h in product(group, repeat=2):
        a, b = project(g), project(h)
        gh = mul(g, h)
        assert gh in group and project(gh) == plus(a, b)
        sign = MINUS if pairing(a, b) else ONE
        assert gh == mul(mul(h, g), sign)
        for j in group:
            assert mul(gh, j) == mul(g, mul(h, j))
    assert set(map(project, group)) == set(space)


def check_lifts(space, group):
    for d in space[1:]:
        assert any(pairing(a, d) for a in space)
        assert all(flip(flip(a, d), d) == a for a in space)
        assert all(pairing(flip(a, d), flip(b, d)) == pairing(a, b)
                   for a, b in product(space, repeat=2))
        roots = [r for r in group if project(r) == d and mul(r, r) == MINUS]
        assert len(roots) == 2 and mul(*roots) == ONE
        for r, inverse in (roots, roots[::-1]):
            f = {g: lift(g, r) for g in group}
            assert set(f.values()) == group
            assert any(f[f[g]] != g for g in group)
            for g in group:
                a = project(g)
                assert project(f[g]) == flip(a, d)
                assert lift(f[g], inverse) == g
                assert f[f[g]] == (mul(g, MINUS) if pairing(a, d) else g)
                assert f[f[f[f[g]]]] == g
                if a == (0, 0):
                    assert f[g] == g
                for h in group:
                    assert f[mul(g, h)] == mul(f[g], f[h])


def check_refinements(cells, space, group):
    # Enumerate all Boolean tables with q(0)=0, necessary by polarization.
    pairs = [(a, b, plus(a, b), pairing(a, b)) for a, b in product(space, repeat=2)]
    local = {d for d in space[1:] if bin(d[0] | d[1]).count("1") == 1}
    crossing = (3, 0)  # X on both cells, only used in the two-cell case.
    counts = Counter()
    for tail in product((0, 1), repeat=len(space) - 1):
        q = dict(zip(space, (0,) + tail))
        if not all(q[c] == q[a] ^ q[b] ^ bit for a, b, c, bit in pairs):
            continue
        allowed = {d for d in space[1:] if all(q[flip(a, d)] == q[a] for a in space)}
        assert allowed == {d for d in space[1:] if q[d]}
        # Each q picks the two signs in each fibre whose square is (-1)^q.
        signs = {g for g in group if mul(g, g) == (MINUS if q[project(g)] else ONE)}
        assert len(signs) == 2 * len(space)
        assert all(mul(g, h) in signs for g, h in product(signs, repeat=2))
        for d in space[1:]:
            roots = [r for r in group if project(r) == d and mul(r, r) == MINUS]
            for r in roots:
                assert (all(lift(g, r) in signs for g in signs)) == (d in allowed)
        counts[len(allowed)] += 1
        if cells == 2:
            assert set(space[1:]) - allowed
        if local <= allowed:
            counts["local"] += 1
            assert all(q[x, z] == dot(x | z, (1 << cells) - 1) for x, z in space)
            if cells == 2:
                counts["cross"] += int(crossing in allowed)
                a = (0, 1)  # Z on the first cell.
                assert q[a] == 1 and q[flip(a, crossing)] == 0
    distribution = {k: v for k, v in counts.items() if isinstance(k, int)}
    assert distribution == ({1: 3, 3: 1} if cells == 1 else {6: 10, 10: 6})
    assert counts["local"] == 1 and counts["cross"] == 0
    print(f"rank {2*cells}: {sum(distribution.values())} refinements, "
          f"{counts[len(space)-1]} fully invariant, {counts['local']} locally invariant")
    print("  preserved flips -> number of refinements", dict(sorted(distribution.items())))
    if cells == 2:
        print("  local flips plus X1+X2 preserve 0 refinements")


def main():
    if not __debug__:
        raise RuntimeError("Run without -O so all assertions are checked.")
    for cells in (1, 2):
        space = list(product(range(1 << cells), repeat=2))
        group = {(x, z, k) for x, z in space for k in range(4)}
        check_group(space, group)
        check_lifts(space, group)
        n, directions = len(group), len(space) - 1
        print(f"rank {2*cells}: {n} group elements, {n**3} associative triples, "
              f"{directions} flips, {2*directions} order-four lifts, "
              f"{2*directions*n*n} lifted product checks")
        check_refinements(cells, space, group)
    print("PASS")


if __name__ == "__main__":
    main()
