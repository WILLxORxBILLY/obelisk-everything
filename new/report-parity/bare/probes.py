"""Cyclic products from two Latin squares. Run python3 -IB probes.py."""
from collections import Counter
from itertools import permutations, product
from math import factorial


def latin(n):
    rows = tuple(permutations(range(n)))

    def extend(square):
        if len(square) == n:
            yield square
            return
        for row in rows:
            if all(row[j] != prev[j] for prev in square for j in range(n)):
                yield from extend(square + (row,))

    return list(extend(()))


def evaluate(p, q):
    n = len(p)
    indices = set(range(n))
    assert all(set(row) == indices for t in (p, q) for row in (*t, *zip(*t)))
    # Encode X_i, Y_j, Z_k as i, n+j, 2n+k. Fill by cyclic return.
    op = {}

    def triangle(a, b, c):
        for x, y, z in ((a, b, c), (b, c, a), (c, a, b)):
            assert (x, y) not in op
            op[x, y] = z

    for i, j in product(range(n), repeat=2):
        triangle(i, n + j, 2*n + p[i][j])
        triangle(n + j, i, 2*n + q[i][j])
    assert len(op) == 6*n*n
    assert all(op[x, y] != op[y, x] and op[y, op[x, y]] == x for x, y in op)

    x, y = 0, n
    targets = []
    for a, b in ((x, y), (y, x), (y, op[x, y]), (x, op[y, x])):
        z = a
        for _ in range(4):
            z = op[z, b]
        assert z // n == a // n
        targets.append(z % n)
    starts = {x, y}
    while True:
        more = {z for (i, j), z in op.items() if i in starts and j in starts} - starts
        if not more:
            break
        starts.update(more)
    return tuple(targets), len(starts)


def pattern(targets):
    return "".join("1" if z == 0 else "0" for z in targets)


def enumerate_patterns(n):
    squares = latin(n)
    first = tuple(range(n))
    reduced = [p for p in squares if p[0] == first and tuple(r[0] for r in p) == first]
    counts = Counter()
    for p in reduced:
        for q in squares:
            if any(p[i][j] == q[i][j] for i, j in product(range(n), repeat=2)):
                continue
            targets, size = evaluate(p, q)
            key = pattern(targets)
            assert size == (6 if key == "1111" else 3*n)
            counts[key] += 1
    factor = factorial(n - 1) * factorial(n)
    assert len(squares) == len(reduced) * factor
    print("fibre", n, "Latin squares", len(squares), "reduced first squares", len(reduced))
    print("normalized pairs", sum(counts.values()), "labelled pairs", sum(counts.values()) * factor)
    print("patterns", dict(sorted(counts.items())))
    assert len(counts) == (16 if n == 4 else 1)


def witnesses():
    def square(f):
        return tuple(tuple(f(i, j) for j in range(4)) for i in range(4))

    a = square(lambda i, j: (i + j) % 4)
    b = square(lambda i, j: i ^ j)
    pairs = [(a, square(lambda i, j: (1 + i - j) % 4)),
             (a, square(lambda i, j: (1 - i + j) % 4)),
             (a, square(lambda i, j: 1 ^ i ^ j)),
             (b, square(lambda i, j: (1 - i - j) % 4))]
    for r, (p, q) in enumerate(pairs):
        targets, size = evaluate(p, q)
        assert p[0][0] == 0 and q[0][0] == 1 and size == 12
        assert targets == tuple(2 if z == r else 0 for z in range(4))
        print("omit", r + 1, "final indices", targets, "generated", size)


if __name__ == "__main__":
    for n in (2, 3, 4):
        enumerate_patterns(n)
    witnesses()
