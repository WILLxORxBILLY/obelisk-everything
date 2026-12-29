"""Replay the one-bit calculation in SQUARES.md. No external packages."""
from collections import Counter
from itertools import combinations, product

V = range(6)
E = tuple(frozenset(p) for p in combinations(V, 2))
coordinates = tuple((i, a) for i in V for a in E if i not in a)
units = {ia: 1 << n for n, ia in enumerate(coordinates)}
N = len(coordinates)


def rank(rows):
    basis = {}
    for row in rows:
        while row:
            i = row.bit_length()
            if i not in basis:
                basis[i] = row
                break
            row ^= basis[i]
    return len(basis)


def mask(predicate):
    return sum(unit for (i, a), unit in units.items() if predicate(i, a))


def read(row, bits):
    return (row & bits).bit_count() % 2


def active(x, a):
    return len(x & a) == 1


def turn(x, a):
    return x ^ a if active(x, a) else x


def run(x, word):
    bits = count = 0
    for actor in word:
        if active(x, actor):
            i, = x - actor
            bits ^= units[i, actor]
            count += 1
        x = turn(x, actor)
    return x, bits, count


def difference(x, left, right):
    y, a, s = run(x, left)
    z, b, t = run(x, right)
    assert y == z
    return a ^ b, s, t


def tests():
    squares, braids, full = [], [], []
    equal_actors = 0
    for x, a, b in product(E, repeat=3):
        # Chronological order. The actors alone supply the replacement name.
        row, s, t = difference(x, (a, b), (b, turn(a, b)))
        full.append(row)
        if s == t == 2:
            if a == b:
                assert row == 0
                equal_actors += 1
            else:
                assert not a & b
                squares.append(row)
        elif s == t:
            assert row == 0
        else:
            assert {s, t} == {1, 2}
        if active(a, b):
            braid, _, _ = difference(x, (a, b, a), (b, a, b))
            braids.append(braid)
    assert equal_actors == 120 and len(squares) == 360 and len(set(squares)) == 45
    assert len(braids) == 1800 and set(braids) == {0}
    assert N == 60 and rank(squares) == 35 and rank(full) == 46
    print("Undirected firing bits", N)
    print("All-active F19", equal_actors, "repeated-actor identities and",
          len(squares), "disjoint cases giving", len(set(squares)), "squares of rank", rank(squares))
    print("Adjacent Artin relations", len(braids), "of rank", rank(braids))
    print("All F19 contexts", len(full), "of rank", rank(full))
    return squares, full


def triangle(i, j, k, l):
    return sum(units[i, frozenset(pair)] for pair in combinations((j, k, l), 2))


def interior(i, j, k):
    return (units[i, frozenset((j, k))] ^ units[j, frozenset((i, k))] ^
            units[k, frozenset((i, j))])


def verify():
    squares, full = tests()
    # Each column is written over the same 60 undirected firings.
    potentials = [mask(lambda i, a: i in e and len(a & e) == 1) for e in E]
    actors = [mask(lambda i, a: a == e) for e in E]
    exchange = mask(lambda i, a: min(a) < i < max(a))
    parity = mask(lambda i, a: True)
    generators = potentials + actors + [exchange]
    assert all(read(row, g) == 0 for row in squares for g in generators)
    assert all(read(row, g) == 0 for row in full for g in potentials)
    dims = [rank(cols) for cols in (potentials, potentials + [parity],
                                   potentials + actors, generators)]
    assert dims == [14, 15, 24, 25]
    assert rank(generators) + rank(squares) == rank(potentials) + rank(full) == N
    print("Dimensions for potentials, plus parity, plus arbitrary actor bits, plus exchange", dims)

    # Compare every omitted F19 equation with a triangle of fired edges.
    stars, small, root = [], [], []
    for j, k, l in combinations(V, 3):
        h = [triangle(i, j, k, l) for i in V if i not in (j, k, l)]
        q = interior(j, k, l)
        stars.extend(h)
        small.append(q)
        if j == 0:
            root.append(h[0])
        for g in generators:
            assert all(read(u, g) == read(h[0], g) for u in h)
            assert read(q ^ h[0], g) == int(g == exchange)
    counts = Counter(row for row in full if row and row not in squares)
    assert counts == Counter({row: 12 for row in stars + small})
    assert len(root) == 10 and len(stars) == 60 and len(small) == 20
    assert rank(squares + stars) == rank(squares + small) == 45
    probes = root + [interior(0, 1, 2)]
    assert rank(squares + probes) == 46
    assert rank(squares + [p ^ probes[0] for p in probes[1:]]) == 45
    print("Non-square nonzero rows", len(stars), "star and", len(small), "interior, each seen 12 times")
    print("Ranks after either family, equalizing 11 probes, or zeroing 11 probes", 45, 45, 46)

    special = mask(lambda i, a: a == {1, 2})
    witness = (triangle(0, 1, 2, 3), triangle(0, 1, 3, 4), interior(1, 2, 3))
    signatures = [tuple(read(h, g) for h in witness) for g in (parity, special, exchange)]
    assert signatures == [(1, 1, 1), (1, 0, 1), (0, 0, 1)]
    print("Three closed walks for firing parity, actor 12 alone, exchange", signatures)
    print("PASS")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Assertions required")
    verify()
