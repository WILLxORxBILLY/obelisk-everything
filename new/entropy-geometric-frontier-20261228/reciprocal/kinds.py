"""Exact finite certificates for Kind.md, using the enacted comparison frame.

Run with python3 -I kinds.py. No simulation of the asymptotic process.
The extension beyond the six-dimensional seed is a written argument.
"""
from fractions import Fraction as Q
from hashlib import sha256
from itertools import product
from math import isqrt, prod
from pathlib import Path
import json
import re

if not __debug__:
    raise RuntimeError("Enable assertions")

src = Path(__file__).resolve().parent.parent / "enact" / "Incidence.obl"
raw = src.read_bytes()
print("Incidence.obl", sha256(raw).hexdigest())
text = raw.decode()
ports = re.search(r"port \[([^\]]+)\]", text)[1].split(",")
matrix = json.loads(re.search(r"compare = (\[.*?\])\s*\}", text, re.S)[1])
assert ports == [c + str(j) for c in "erst" for j in range(9)] + [
    "pkt" + str(j) for j in range(26)
]
assert len(matrix) == 62 and all(len(row) == 62 for row in matrix)
assert all(n in (0, 1) for row in matrix for n in row)


def bits(indices):
    return sum(1 << j for j in indices)


def row_bits(row):
    return bits(j for j, value in enumerate(row) if value)


def rank(rows):
    pivots = {}
    for r in rows:
        while r:
            p = r.bit_length()
            if p not in pivots:
                pivots[p] = r
                break
            r ^= pivots[p]
    return len(pivots)


def connected(rows):
    seen = 1
    while True:
        nxt = seen
        for i, r in enumerate(rows):
            if (seen >> i) & 1:
                nxt |= r
        if nxt == seen:
            return seen == (1 << len(rows)) - 1
        seen = nxt


# Reconstruct the 310 columns independently, collapse only identical profiles.
cols = [bits(map(int, key)) for key, n in [
    ("012", 269), ("345", 1), ("015", 17), ("234", 1), ("678", 1)
] for _ in range(n)]
early = []
for i in range(9):
    z = bits([i, 9 + i, 18 + (i - 1) % 9])
    b = bits([9 + i, 18 + i, 27 + i])
    cols.extend([z, b])
    early.append(z)
for i in range(3):
    c = bits(range(27 + 3*i, 30 + 3*i))
    cols.append(c)
    early.append(c)
profiles = list(dict.fromkeys(cols))
assert len(cols) == 310 and len(profiles) == 26
assert all(r.bit_count() == 3 for r in cols)
assert len(early) == 12 and sum(early) == (1 << 36) - 1
assert all(sum((r >> j) & 1 for r in early) == 1 for j in range(36))
assert rank(profiles[:5]) == 4
for C in [profiles, cols]:
    rows = [bits(36+j for j, r in enumerate(C) if (r >> i) & 1)
            for i in range(36)] + C
    assert len(set(rows[:36])) == 36
    assert connected(rows) and (rank(C), rank(rows)) == (24, 48)
    if C == profiles:
        assert rows == list(map(row_bits, matrix))
    print("packets", len(C), "connected, ranks", rank(C), rank(rows),
          "radical", len(rows)-rank(rows))

# Reduced comparison on the seed uses z0,E0,R0,S8,b0,b8.
seed = [36 + profiles.index(cols[289]), 0, 9, 26,
        36 + profiles.index(cols[290]), 36 + profiles.index(cols[306])]
G = [[matrix[i][j] for j in seed] for i in seed]
assert rank(map(row_bits, G)) == 6
edges = [(i, j) for i in range(6) for j in range(i+1, 6) if G[i][j]]
assert edges == [(0, 1), (0, 2), (0, 3), (2, 4), (3, 5)]


def q(x):
    return (x.bit_count() + sum(((x >> i) & (x >> j) & 1) for i, j in edges)) % 2


def B(x, y):
    return sum(((x >> i) & (y >> j) & 1) +
               ((x >> j) & (y >> i) & 1) for i, j in edges) % 2


assert all(B(x, y) == q(x) ^ q(y) ^ q(x ^ y)
           for x, y in product(range(64), repeat=2))
roots = {1 << i for i in range(6)}
sizes = []
while True:
    sizes.append(len(roots))
    enlarged = roots | {x ^ y for x in roots for y in roots if B(x, y)}
    if enlarged == roots:
        break
    roots = enlarged
assert sizes == [6, 11, 20, 33, 36]
assert roots == {x for x in range(64) if q(x)}
print("seed", [ports[i] for i in seed], "rank 6, sizes", sizes)
# Check the two auxiliary existence claims at the smallest induction dimension.
for x in range(1, 64):
    for target in (0, 1):
        assert any(y != x and q(y) == target and not B(x, y) for y in range(1, 64))
    for y in range(1, 64):
        if x != y and q(x) == q(y) and not B(x, y):
            assert any(B(z, x) and B(z, y) and q(z) == q(x) for z in range(64))
print("seed transitivity and mixed-lift witnesses checked")

# Orthogonal extension by one plane, including the case of a pure second lift.
for a, b, pure in product(range(2), repeat=3):
    if pure and b == 0:
        continue
    def quad(x):
        i, j = (x >> 6) & 1, (x >> 7) & 1
        return q(x & 63) ^ (i * a) ^ (j * b) ^ (i * j)
    x = next(z for z in range(1, 64) if q(z) != a)
    y = 0 if pure else next(z for z in range(1, 64) if q(z) != b)
    out = roots | {64+x, 128+y}
    while True:
        nxt = out | {x ^ y for x in out for y in out if quad(x ^ y)}
        if nxt == out:
            break
        out = nxt
    assert out == {x for x in range(256) if quad(x)}
print("six plane-extension controls passed")

# Verify dot-product cardinalities and positive neighbor counts at small ranks.
for r in range(1, 7):
    root = [(x, y) for x, y in product(range(2**r), repeat=2)
            if (x & y).bit_count() % 2]
    assert len(root) == 2**(r-1)*(2**r-1)
    x, y = root[0]
    assert sum(((x & t) ^ (s & y)).bit_count() % 2 for s, t in root) == (
        len(root) - 2**(2*r-2)
    )

factors = [3, 3, 5, 7, 13, 17, 241, 47, 178481]
assert all(all(p % i for i in range(2, isqrt(p)+1)) for p in factors)
assert prod(factors[:7]) == 2**24-1 and prod(factors[7:]) == 2**23-1
kinds = 2**23 * (2**24-1)
degree = kinds - 2**46
assert degree == 2**23 * (2**23-1)
print("degree", degree, "odd factors of product", factors)
for label, n in [("kind", kinds), ("ordered positive pair", kinds * degree)]:
    assert n % 7 == 0 and n % 49 != 0
    assert (n * n) % (294 * 512) == 0
    ceiling = Q(n // 294, n)
    assert ceiling < Q(1, 294)
    assert (n * Q(4, 147)).denominator == 7
    print(label, "count", n, "mod 49", n % 49, "mod 294", n % 294,
          "best arbitrary partition", ceiling, "gap", Q(1, 294) - ceiling)
print("PASS")
