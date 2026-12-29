"""Retained profile sets for every subset of the 15 two-wire labels."""
from collections import Counter
from itertools import combinations, permutations, product
from math import factorial

LABELS = range(1, 16)
SITES = range(6)
POINTS = (0, 14, 11, 8, 2, 15)
EDGES = tuple(combinations(SITES, 2))
EDGE_LABEL = {e: POINTS[e[0]] ^ POINTS[e[1]] for e in EDGES}


def B(x, y):
    return (((x >> 2) & y) ^ ((y >> 2) & x)).bit_count() % 2


def turn(x, a):
    return x ^ a if B(x, a) else x


def bit(x):
    return 1 << (x - 1)


def masks(xs):
    result = 0
    for x in xs:
        result |= bit(x)
    return result


def tests():
    rows = []
    for x, y, a in product(LABELS, repeat=3):
        if not B(x, y):
            continue
        u, v = B(x, a), B(y, a)
        mid = turn(x, y)
        end = turn(mid, a)
        first, actor = turn(x, a), turn(y, a)
        assert turn(first, actor) == end
        assert B(first, actor) and B(mid, a) == (u ^ v)
        # Each silent result is already in W or in this construction.
        left = masks([mid, end])
        right = masks([first, actor, end])
        rows.append((masks([x, y, a]), left, right, u, v))
    assert len(rows) == 1800
    return rows


def compare(w, rows):
    """Direct equalities of the two sets, including repeated inputs."""
    unrestricted = positive_cross = active_targets = True
    for need, left, right, u, v in rows:
        if w & need != need:
            continue
        if w | left != w | right:
            unrestricted = False
            if v:
                positive_cross = False
            elif u:
                active_targets = False
            else:
                raise AssertionError("unexpected failure with u=v=0")
            if not positive_cross and not active_targets:
                break
    return unrestricted, positive_cross, active_targets


def isolated_defects(w):
    items = [x for x in LABELS if w & bit(x)]
    for x, y in combinations(items, 2):
        if B(x, y) and not w & bit(x ^ y):
            if any(z != x and z != y and (B(x, z) or B(y, z)) for z in items):
                return False
    return True


def successors(w):
    items = [x for x in LABELS if w & bit(x)]
    return {w | bit(x ^ y) for x, y in combinations(items, 2) if B(x, y)}


def components(w):
    """Types of connected components on the six sites, including isolates."""
    adjacent = [set() for _ in SITES]
    for (i, j), g in EDGE_LABEL.items():
        if w & bit(g):
            adjacent[i].add(j)
            adjacent[j].add(i)
    types = []
    todo = set(SITES)
    while todo:
        first = todo.pop()
        stack = [first]
        degrees = []
        while stack:
            i = stack.pop()
            degrees.append(len(adjacent[i]))
            unseen = adjacent[i] & todo
            todo -= unseen
            stack.extend(unseen)
        n = len(degrees)
        if min(degrees) == n - 1:
            types.append(("K", n))
        elif sorted(degrees) == [1] * (n - 1) + [n - 1]:
            types.append(("S", n))
        else:
            types.append(("?", n))
    return tuple(sorted(types))


def orbit_size(types):
    stabilizer = 1
    for (kind, n), count in Counter(types).items():
        internal = factorial(n) if kind == "K" else factorial(n - 1)
        stabilizer *= factorial(count) * internal ** count
    return factorial(6) // stabilizer


def symmetries():
    all_maps, bank = [], []
    for p in permutations(SITES):
        mapping = {g: POINTS[p[i]] ^ POINTS[p[j]] for (i, j), g in EDGE_LABEL.items()}
        assert set(mapping.values()) == set(LABELS)
        assert all(B(mapping[x], mapping[y]) == B(x, y) for x, y in combinations(LABELS, 2))
        assert all(mapping[x ^ y] == mapping[x] ^ mapping[y] for x, y in combinations(LABELS, 2))
        all_maps.append(mapping)
        if set(p[:3]) in ({0, 1, 2}, {3, 4, 5}):
            bank.append(mapping)
    assert len(all_maps) == 720 and len(bank) == 72
    return all_maps, bank


def orbits(worlds, maps):
    todo = set(worlds)
    seen = []
    while todo:
        w = min(todo)
        labels = [x for x in LABELS if w & bit(x)]
        orbit = {masks(p[x] for x in labels) for p in maps}
        assert w in orbit and orbit <= todo
        seen.append(orbit)
        todo -= orbit
    return seen


def describe(title, worlds, all_maps, bank):
    perms = orbits(worlds, all_maps)
    sub = orbits(worlds, bank)
    result = {}
    for orbit in perms:
        w = min(orbit)
        types = components(w)
        assert types not in result and len(orbit) == orbit_size(types)
        result[types] = len(orbit)
        assert all(components(z) == types for z in orbit)
    print(title, len(worlds), "sets,", len(perms), "site orbits,", len(sub), "bank orbits")
    print("  by size", sorted(Counter(w.bit_count() for w in worlds).items()))
    return result


def main():
    assert set(EDGE_LABEL.values()) == set(LABELS)
    for e, d in combinations(EDGES, 2):
        x, y = EDGE_LABEL[e], EDGE_LABEL[d]
        assert B(x, y) == (len(set(e) & set(d)) == 1)
        if B(x, y):
            assert x ^ y == EDGE_LABEL[tuple(sorted(set(e) ^ set(d)))]
    rows = tests()
    print("All 32768 subsets tested, with repeated choices allowed")
    print("Ordered triples for the full bank by (u,v)", sorted(Counter(r[3:] for r in rows).items()))
    full, crossed, active, closed = set(), set(), set(), set()
    for w in range(1 << 15):
        ok, cross, all_active = compare(w, rows)
        types = components(w)
        assert ok == cross == isolated_defects(w)
        assert ok == all(k == "K" or (k == "S" and n == 3) for k, n in types)
        assert all_active == all(k in ("K", "S") for k, n in types)
        if ok:
            full.add(w)
        if cross:
            crossed.add(w)
        if all_active:
            active.add(w)
        if all(k == "K" for k, _ in types):
            closed.add(w)
    assert closed < full == crossed < active
    assert [len(w) for w in (closed, full, active)] == [203, 593, 749]
    after, growth = set(), set()
    for w in range(1 << 15):
        nxt = successors(w)
        if nxt <= active:
            after.add(w)
        if nxt - {w} <= active:
            growth.add(w)
        if w in full:
            assert nxt <= full
    assert after == full == (growth & active)
    # Additional strict-growth cases arise by deleting one edge from
    # a complete component of at least four sites.
    almost = {w ^ bit(x) for w in closed for x in LABELS
              if w & bit(x) and sum(B(x, y) for y in LABELS if w & bit(y)) >= 4}
    assert growth - after == almost and len(almost) == 255
    print("All-active after every single firing", len(after), "sets, exactly the unrestricted class")
    print("Testing only proper growth and omitting the current test", len(growth), "sets")
    all_maps, bank = symmetries()
    describe("Closed under active sums", closed, all_maps, bank)
    strict = describe("All p=1, identical to p=v=1", full, all_maps, bank)
    weak = describe("All active targets (p=u=1, v=0)", active, all_maps, bank)
    assert len(strict) == 15 and len(weak) == 19
    print("Site orbits with component types, number of labeled sets, status")
    for types, count in sorted(weak.items()):
        names = " ".join(f"{kind}{n}" for kind, n in types)
        print(" ", names, count, "both" if types in strict else "all-active only")
    print("PASS")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Assertions required")
    main()
