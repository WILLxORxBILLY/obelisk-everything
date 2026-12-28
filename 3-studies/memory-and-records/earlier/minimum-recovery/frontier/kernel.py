"""Exact global closure audit. Run with Python 3.9+, assertions enabled.

The 64 masks enumerate alternating twists supported on the four non-basis,
nonzero three-bit words. They are not a search over arbitrary order-64 graphs.
"""
from collections import Counter
from itertools import combinations, product
from math import isqrt
from pathlib import Path
from runpy import run_path

if not __debug__:
    raise RuntimeError("Enable assertions.")

baseline = run_path(str(Path(__file__).resolve().parents[1] / "balance" / "audit.py"))
weight, hit = baseline["weight"], baseline["hit"]
points = tuple(product(range(8), repeat=2))


def binary_rank(rows):
    pivots = {}
    for x in rows:
        while x:
            i = x.bit_length()
            if i not in pivots:
                pivots[i] = x
                break
            x ^= pivots[i]
    return len(pivots)


def analyze(labels, compare):
    n = len(labels)
    rows = [sum(compare(x, y) << t for t, y in enumerate(labels)) for x in labels]
    A = set(rows)
    assert n == isqrt(n)**2 == len(A)
    assert rows[0] == 0 and not any(hit(rows, i, i) for i in range(n))
    failures = edges = failed_edges = 0
    bad = [0] * n
    for i, j in combinations(range(n), 2):
        pos = hit(rows, i, j)
        assert pos == hit(rows, j, i)
        diff = rows[i] ^ rows[j]
        assert weight(diff) * 2 == n
        edges += pos
        if diff not in A:
            failures += 1
            failed_edges += pos
            bad[i] += 1
            bad[j] += 1

    indices = tuple(i for i, d in enumerate(bad) if d == 0)
    K = {rows[i] for i in indices}
    k = len(K)
    rank = binary_rank(A)
    assert K == {x for x in A if {y ^ x for y in A} == A}
    assert 2 ** binary_rank(K) == k
    assert all(d % k == 0 for d in bad)
    assert n % k == 0 and rank % 2 == 0 and 2**rank >= n
    m = n // k
    assert rank <= binary_rank(K) + m - 1
    assert (failures == 0) == (k == n) == (n == 2**rank)
    assert (failures == 0) == (8*k > n)
    assert edges == n * (n - 1) // 4

    # Reduce the row set modulo K and independently recompute missing sums.
    representative = {r: min(r ^ s for s in K) for r in A}
    classes = set(representative.values())
    assert len(classes) == m
    missing = sum(a ^ b not in A for a, b in combinations(classes, 2))
    assert failures == missing * k**2
    if m == 8:
        assert 5 <= rank - binary_rank(K) <= 7
        triples = sum(a ^ b ^ c in K for a, b, c in combinations(classes - {0}, 3))
        assert triples <= 2 and missing == 21 - 3 * triples
    return (rank, k, failures, failed_edges), indices


def pairing(p, q):
    x, y = p
    u, v = q
    return weight((x & v) ^ (y & u)) % 2


def quadratic(p, q):
    def g(t):
        # In low-to-high bit order, (t0 t1, t1 t2).
        return t & (t >> 1) & 3
    return pairing(p, q) ^ baseline["symplectic"](g(p[1]), g(q[1]))


def switched(mask):
    # Mask 1 exchanges the sign on both blocks (3,5) and (5,3).
    twist = [0] * 8
    for bit, (a, b) in enumerate(combinations((3, 5, 6, 7), 2)):
        if (mask >> bit) & 1:
            twist[a] |= 1 << b
            twist[b] |= 1 << a
    def compare(p, q):
        switch = hit(twist, p[1], q[1]) if p[1] < 8 else 0
        return pairing(p, q) ^ switch
    return compare


def main():
    print("table, n, binary rank, kernel size, failed unordered pairs, failed positive pairs")
    examples = [
        ("Plane", range(4), baseline["symplectic"], (2, 4, 0, 0)),
        ("Two planes", range(16), baseline["symplectic"], (4, 16, 0, 0)),
        ("Latin", tuple(product(range(6), repeat=2)), baseline["latin"], (34, 1, 595, 315)),
        ("Twisted", points, baseline["twisted"], (10, 2, 1440, 720)),
        ("Quadratic", points, quadratic, (8, 8, 1152, 576)),
        ("One switched pair of blocks", points, switched(1), (8, 8, 960, 480)),
    ]
    for name, labels, compare, expected in examples:
        row, indices = analyze(labels, compare)
        assert row == expected
        if name in ("Quadratic", "One switched pair of blocks"):
            assert indices == tuple(range(0, 64, 8))
        print(name, len(labels), *row, sep=", ")

    counts = Counter()
    for mask in range(64):
        row, indices = analyze(points, switched(mask))
        if mask:
            assert indices == tuple(range(0, 64, 8)) and row[2] == 2 * row[3]
        counts[row] += 1
    assert counts == {(6, 64, 0, 0): 1, (8, 8, 960, 480): 21,
                      (8, 8, 1152, 576): 7, (8, 8, 1344, 672): 7,
                      (10, 8, 1344, 672): 28}
    print("64 masks by (rank, kernel, failed pairs, failed positive pairs):",
          dict(sorted(counts.items())))
    # A single switched pair of blocks works in every dimension 2r, r >= 3.
    # Three unordered label pairs per line through at least one of 3 and 5.
    for r in (3, 4):
        m = 2**r
        row, indices = analyze(tuple(product(range(m), repeat=2)), switched(1))
        failures = 3 * (m - 3) * m**2
        assert row == (2*r + 2, m, failures, failures//2)
        assert indices == tuple(range(0, m**2, m))
        print("Switched n=%d: %d/%d positive pairs fail, %d rows compose universally"
              % (m**2, failures//2, m**2*(m**2-1)//4, m))
    # Exact compression by second word. The first words of any two distinct
    # nonzero labels contribute m² pairs, half with a positive comparison.
    # Discrepancy is supported on {3,5}, hence cannot be a nonzero linear
    # form (weight m/2). An XOR is missing exactly for nonzero discrepancy.
    print("Larger switched tables by label pairs: n, kernel, failed/total positive pairs")
    for r in (5, 6, 8, 10):
        m = 2**r
        switch = switched(1)
        masks = [sum(switch((0, y), (0, v)) << v for v in (3, 5)) for y in range(m)]
        assert m//2 > 2
        failure_counts = [0] * m
        for y, v in combinations(range(1, m), 2):
            if masks[y] ^ masks[v] ^ masks[y ^ v]:
                failure_counts[y] += 1
                failure_counts[v] += 1
        assert failure_counts[0] == 0 and all(failure_counts[1:])
        assert sum(failure_counts) == 6 * (m - 3)
        failed = sum(failure_counts) * m**2 // 4
        total = m**2 * (m**2 - 1) // 4
        assert failed * (m**2 - 1) == 6 * (m - 3) * total
        print("%d, %d, %d/%d" % (m**2, m, failed, total))


if __name__ == "__main__":
    main()
