"""Exact enumeration for First.two_probe and four finite comparison tables.

All probe IDs start at 0. Row bit t is the answer at column t. Pattern
counts are in the order 000,001,...,111 for the displayed ordered triple.
This script constructs tables from scratch and needs only Python 3.9+.
"""
from collections import Counter
from itertools import combinations, permutations, product


if not __debug__:
    raise RuntimeError("Enable assertions to run the audit.")


def weight(x):
    return bin(x).count("1")


def hit(rows, x, y):
    return (rows[x] >> y) & 1


def all_tables(n):
    pairs = list(combinations(range(n), 2))
    for mask in range(1 << len(pairs)):
        rows = [0] * n
        for k, (x, y) in enumerate(pairs):
            if mask >> k & 1:
                rows[x] |= 1 << y
                rows[y] |= 1 << x
        yield rows


def two_probe():
    print("First.two_probe: n, labeled tables, qualifying tables, anchors, ordered (a,b,c,z)")
    for n in range(7):
        scanned = qualified = anchors = witnesses = 0
        for rows in all_tables(n):
            scanned += 1
            if rows.count(0) > 1:
                continue
            valid = False
            for a, row in enumerate(rows):
                if weight(row) < 2 or weight(row) == n - 1:
                    continue
                if any(weight(row ^ other) > 2 for other in rows):
                    continue
                valid = True
                anchors += 1
                neighbors = [b for b in range(n) if hit(rows, a, b)]
                outsiders = [z for z in range(n) if z != a and not hit(rows, a, z)]
                for b, c in permutations(neighbors, 2):
                    for z in outsiders:
                        witnesses += 1
                        assert len({a, b, c, z}) == n == 4
                        assert hit(rows, b, c) and rows[z] == 0
            qualified += valid
        assert scanned == 1 << (n * (n - 1) // 2)
        assert (qualified, anchors, witnesses) == ((4, 12, 24) if n == 4 else (0, 0, 0))
        print(n, scanned, qualified, anchors, witnesses, sep=", ")


def symplectic(x, y):
    # Each consecutive pair contributes its binary determinant.
    swapped = ((y & 5) << 1) | ((y & 10) >> 1)
    return weight(x & swapped) % 2


def latin(x, y):
    def adjacent(p, q):
        return int(p != q and (p[0] == q[0] or p[1] == q[1]
                               or sum(p) % 6 == sum(q) % 6))
    o = (0, 0)
    return adjacent(x, y) ^ adjacent(x, o) ^ adjacent(o, y)


def twisted(x, y):
    # Apply a 3-cycle to the second 3-bit word inside the dot product.
    def f(u, v):
        pi = (0, 2, 3, 1, 4, 5, 6, 7)
        return weight(u & pi[v]) % 2
    return f(*x) ^ f(*y) ^ f(x[0] ^ y[0], x[1] ^ y[1])


def check(name, points, comparison, expected):
    n = len(points)
    rows = [sum(comparison(x, y) << t for t, y in enumerate(points)) for x in points]
    assert rows[0] == 0 and rows.count(0) == 1
    assert all(not hit(rows, x, x) for x in range(n))
    assert len(set(rows)) == n
    for x, y in combinations(range(n), 2):
        assert hit(rows, x, y) == hit(rows, y, x)
        diff = rows[x] ^ rows[y]
        assert 2 * weight(diff) == n
        rest = diff & ~((1 << x) | (1 << y))
        assert n - 2 - 2 * weight(rest) == (2 if hit(rows, x, y) else -2)

    active = range(1, n)
    available = set(rows)
    pair_count = represented = edges = edge_sums = 0
    for x, y in combinations(active, 2):
        exists = (rows[x] ^ rows[y]) in available
        pair_count += 1
        represented += exists
        if hit(rows, x, y):
            edges += 1
            edge_sums += exists
        biases = [n - 2 * weight(rows[x] ^ rows[y] ^ r) for r in rows]
        assert sum(biases) == n and sum(b * b for b in biases) == n * n
        assert (min(biases) >= 0) == exists
    assert edges == n * (n - 1) // 4

    hist = Counter()
    triangles = Counter()
    worst = None
    for x, y, z in combinations(active, 3):
        if not (hit(rows, x, y) or hit(rows, x, z) or hit(rows, y, z)):
            continue
        bias = n - 2 * weight(rows[x] ^ rows[y] ^ rows[z])
        hist[bias] += 1
        if hit(rows,x,y) and hit(rows,y,z) and hit(rows,z,x):
            triangles[bias] += 1
        if worst is None or bias < worst[0]:
            # First lexicographic triple attaining the minimum, edge first.
            triple = next(t for t in permutations((x, y, z)) if hit(rows, t[0], t[1]))
            worst = bias, triple
    assert (edge_sums == edges) == (min(hist) >= 0) == (represented == pair_count)
    assert (edge_sums, represented, min(hist)) == expected
    print(f"{name} n={n}, silent=0, pair distance={n//2}, margins exact, "
          f"positive pairs closed={edge_sums}/{edges}, active pairs closed={represented}/{pair_count}")
    print("  edge-containing active triples, raw sign bias:", dict(sorted(hist.items())))
    print("  triangles only:", dict(sorted(triangles.items())))
    if name == "Twisted":
        assert triangles == Counter({0:4800, 32:480, 64:96})
        assert represented < pair_count and min(triangles) >= 0 > min(hist)
    if name == "Latin":
        assert sum(1 for a,b in combinations(active,2) if hit(rows,a,b)
                   and weight(rows[a]&rows[b])==9)==315
    if worst[0] < 0:
        bias, triple = worst
        xyz = tuple(points[i] for i in triple)
        counts = [0] * 8
        for t in range(n):
            pattern = sum(hit(rows, i, t) << (2 - k) for k, i in enumerate(triple))
            counts[pattern] += 1
        assert sum(counts) == n
        assert sum((-1) ** weight(j) * count for j, count in enumerate(counts)) == bias
        print(f"  minimum={bias}, IDs={triple}, coordinates={xyz}, patterns 000..111={counts}")


if __name__ == "__main__":
    two_probe()
    check("Symplectic", list(range(4)), symplectic, (3, 3, 4))
    check("Symplectic", list(range(16)), symplectic, (60, 105, 0))
    check("Latin", list(product(range(6), repeat=2)), latin, (0, 0, -28))
    check("Twisted", list(product(range(8), repeat=2)), twisted, (288, 513, -32))
