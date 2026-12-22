"""Exact finite replay, Python standard library. Run python3 -B replay.py."""
from collections import defaultdict
from itertools import product, permutations

if not __debug__:
    raise RuntimeError("Run with assertions enabled")

WORDS = range(1, 16)
WITNESS = (1, 4, 2, 10, 13, 15, 11, 9, 3, 14, 12, 5, 6, 8, 7)


def swap(x):
    return ((x & 1) << 1) | ((x >> 1) & 1)


def triality(x):
    a, b = x & 3, x >> 2
    return swap(b) | ((swap(a) ^ b) << 2)


def chi(a, b):
    return ((a & (b >> 1)) ^ ((a >> 1) & b)) & 1


def P(u, v):
    return chi(u, v) ^ chi(u >> 2, v >> 2)


def Q(u, v):
    return P(triality(u), v)


def lines():
    for u, v in product(range(16), repeat=2):
        assert P(triality(u), triality(v)) == P(u, v) ^ Q(u, v)
    print("Two readings of P agree with the joint test on all 256 pairs")
    planes = set()
    for u in WORDS:
        ju = triality(u)
        assert triality(ju) == ju ^ u and triality(ju ^ u) == u
        orbit = frozenset((u, ju, ju ^ u))
        assert len(orbit) == 3 and 0 not in orbit
        centralizer = {v for v in range(16) if not P(u, v) and not Q(u, v)}
        assert centralizer == orbit | {0}
        planes.add(orbit)
    assert len(planes) == 5
    assert set().union(*planes) == set(WORDS)
    print("Five common planes, zero omitted:", sorted(sorted(o) for o in planes))


def stars(step):
    edges = ([(i, (i + 1) % 5) for i in range(5)] +
             [(i + 5, (i + step) % 5 + 5) for i in range(5)] +
             [(i, i + 5) for i in range(5)])
    return [tuple(i for i, e in enumerate(edges) if v in e) for v in range(10)]


def allowed(forms):
    return [(u, v, u ^ v) for u, v in permutations(WORDS, 2)
            if all(f(u, v) == 0 for f in forms)]


def count(rows, tuples):
    """Each step extends one row. Lookup keys have 0 at unassigned ports."""
    lookup = defaultdict(list)
    for t in tuples:
        for mask in product((0, 1), repeat=3):
            lookup[tuple(a * b for a, b in zip(t, mask))].append(t)

    def visit(todo, partial):
        if not todo:
            return 1
        i, j, k = todo[0]
        options = lookup[(partial[i], partial[j], partial[k])]
        if not options:
            return 0
        rest = todo[1:]
        total = 0
        for a, b, c in options:
            nxt = partial.copy()
            nxt[i], nxt[j], nxt[k] = a, b, c
            total += visit(rest, nxt)
        return total

    # Order based only on the incidence, independent of the values assigned.
    remaining = rows.copy()
    used, ordered = set(), []
    while remaining:
        row = max(remaining, key=lambda t: len(used.intersection(t)))
        used.update(row)
        ordered.append(row)
        remaining.remove(row)
    return visit(ordered, [0] * 15)


def run():
    lines()
    first = allowed([P])
    both = allowed([P, Q])
    assert len(first) == 90 and len(both) == 30
    assert all((b, c, a) in both for a, b, c in both)
    print("Ordered local triples: P alone", len(first), "and P with Q", len(both))
    for step, name in [(1, "Pentagonal prism"), (2, "Petersen")]:
        rows = stars(step)
        colors = count(rows, list(permutations((1, 2, 3))))
        joint = count(rows, both)
        single = count(rows, first)
        assert colors == (30 if step == 1 else 0)
        assert joint == 5 * colors
        print(name, "named colorings", colors, "P and Q", joint, "P alone", single)
    assert sorted(WITNESS) == list(WORDS)
    values = [tuple(WITNESS[i] for i in row) for row in stars(2)]
    assert all(t in first for t in values)
    assert all(P(a, b) == P(b, c) == P(c, a) == 0 for a, b, c in values)
    fails = [i for i, (a, b, _) in enumerate(values) if Q(a, b)]
    assert fails == [0, 1, 3, 7, 8, 9]
    print("Petersen witness by vertex:", values)
    print("Petersen witness Q failures:", fails)
    print("All checks passed.")


if __name__ == "__main__":
    run()
