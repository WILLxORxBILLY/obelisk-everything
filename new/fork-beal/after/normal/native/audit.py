"""Exhaustive small checks using truth tables and all subspaces of query slopes.
This finite optimization is independent of the native tree compiler.
"""
from collections import Counter
from functools import cache
from itertools import combinations, product
from math import inf


def dot(x, y):
    return (x & y).bit_count() % 2


def bits(xs):
    return sum(1 << x for x in xs)


def spaces(d):
    seen = {frozenset([0])}
    for m in range(1, 1 << d):
        seen |= {s.union(v^m for v in s) for s in seen}
    return sorted(seen, key=len)


def audit(d):
    points = range(1 << d)
    full = bits(points)
    rows = [bits(x for x in points if dot(x, u)) for u in points]
    aff = rows + [full ^ r for r in rows]
    vertices = spaces(d)
    alltests = []
    for slopes in vertices:
        ker = [x for x in points if all(not dot(x, u) for u in slopes)]
        cosets = set(bits(x^y for y in ker) for x in points)
        assert len(cosets) == len(slopes)
        alltests.append((slopes, ker, cosets))
    done = Counter()
    if d == 3:
        functions = range(1 << len(points))
    elif d == 4:
        terms = [rows[1<<a] & rows[1<<b] for a, b in combinations(range(d), 2)]
        functions = [0]
        for term in terms:
            functions += [f^term for f in functions]
    else:
        functions = [bits(x for x in points if (x & 24 == 24 if x & 1 else x & 6 == 6))]
    for f in functions:
        @cache
        def leaf(c):
            return any(not ((r^f) & c) for r in aff)
        def adaptive(slopes):
            @cache
            def solve(c):
                if leaf(c):
                    return 0
                return 1+min((max(solve(c & rows[u]), solve(c & ~rows[u]))
                              for u in slopes if c & rows[u] and c & ~rows[u]), default=inf)
            return solve(full)
        good = [s for s, _, cosets in alltests if all(map(leaf, cosets))]
        if d == 4:
            polar = [sum((((f >> (x^y)) ^ (f >> x) ^ (f >> y)) & 1) << i
                         for i in range(d) for y in [1<<i]) for x in points]
            rank = len(set(polar)).bit_length()-1
            assert rank % 2 == 0
        for slopes, ker, _ in alltests:
            if d == 5 and len(slopes) != len(points):
                continue
            t = adaptive(slopes)
            nonadaptive = min((len(s).bit_length()-1 for s in good if s <= slopes), default=inf)
            assert (t < inf) == (slopes in good) and t <= nonadaptive
            if d == 4:
                ok = all(not dot(polar[x], y) for x in ker for y in ker)
                assert t == nonadaptive == (rank//2 if ok else inf)
            if d == 5:
                assert (t, nonadaptive) == (2, 3)
            done[t, nonadaptive] += 1
    print('d', d, 'spaces', len(vertices), 'functions', len(functions),
          'cases', sum(done.values()), 'depth pairs', sorted(done.items()))


if __name__ == '__main__':
    if not __debug__:
        raise ValueError('Assertions required')
    for d in [3, 4, 5]:
        audit(d)
