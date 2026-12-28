"""All raw 4-bit supports of sizes 6,7,8 and every IID Walsh sign pattern.
No reductions by symmetry. Integer arithmetic throughout. Run with python3 -IB.
"""
from collections import Counter
from functools import reduce
from itertools import combinations, product
from math import comb
from operator import xor

V = range(16)
NONZERO = range(1, 16)


def check(test, details):
    if not test:
        raise ValueError(details)


def counts(s):
    return Counter(i ^ j for i, j in combinations(s, 2))


def geometry():
    perfect = set()
    extensions = Counter()
    for size, expected in [(6, 448), (7, 4480), (8, 10080)]:
        hits = Counter()
        for s in combinations(V, size):
            gaps = counts(s)
            if len(gaps) != 15:
                continue
            hits[tuple(sorted(Counter(gaps.values()).items()))] += 1
            if size == 6:
                check(reduce(xor, s) == 0, s)
                perfect.add(s)
                # Ten unordered partitions, enumerated by the triple containing s[0].
                outside = {s[0] ^ a ^ b for a, b in combinations(s[1:], 2)}
                check(outside == set(V) - set(s), s)
            elif size == 7:
                c = reduce(xor, s)
                d = tuple(i for i in s if i != c)
                check(c in s and d in perfect, s)
                extensions[d] += 1
                doubled = {g for g in NONZERO if gaps[g] == 2}
                check(doubled == {i ^ c for i in d}, s)
                planes = [set(t) for t in combinations(sorted(doubled), 3)
                          if reduce(xor, t) == 0]
                check(len(planes) == 2 and not (planes[0] & planes[1]), s)
                check(all(len(counts(tuple(j for j in s if j != i))) < 15 for i in d), s)
        check(hits.total() == expected and len(hits) == 1, hits)
        print(f"{size} points: {hits.total()} of {comb(16, size)} saturated,",
              "multiplicity -> gap count", dict(next(iter(hits))))
    check(extensions == Counter({d: 10 for d in perfect}), extensions)
    print("All extensions of every perfect six checked. Unique deletion in every saturated seven.")
    return perfect


def transform(values):
    out = list(values)
    for step in (1, 2, 4, 8):
        for i in V:
            if not i & step:
                a, b = out[i], out[i + step]
                out[i], out[i + step] = a + b, a - b
    return out


def one_orbit(rows):
    # Flip bit 0, add bit 1 to bit 0, and swap adjacent coordinate bits.
    generators = [[x ^ 1 for x in V], [x ^ ((x >> 1) & 1) for x in V]]
    for i in range(3):
        generators.append([x ^ ((3 << i) if ((x ^ (x >> 1)) >> i) & 1 else 0) for x in V])
    remaining = set(rows)
    queue = [remaining.pop()]
    while queue:
        x = queue.pop()
        for perm in generators:
            y = tuple(x[i] for i in perm)
            check(y in rows, (x, y))
            if y in remaining:
                queue.append(y)
                remaining.remove(y)
    check(not remaining, "multiple orbits")


def endpoints(perfect):
    classes = {}
    supports = set()
    for signs in product((-1, 1), repeat=15):
        h = transform((0, *signs))
        m = -min(h)
        weights = [m + a for a in h]
        check(m > 0 and m % 2 == 1 and sum(weights) == 16 * m, h)
        # At t=1/m, p(x)=(m+h(x))/(16m). Direct check against the convolution.
        for g in V:
            corr = sum(weights[i] * weights[i ^ g] for i in V)
            check(corr == 16 * (m * m + (15 if g == 0 else -1)), (h, g))
        d = tuple(i for i in V if weights[i])
        check(all(x % 4 == 0 for x in weights), weights)
        u = tuple(x // 4 for x in weights)
        key = (len(d), m, tuple(u.count(j) for j in range(5)))
        check(sum(key[2]) == 16, key)
        classes.setdefault(key, set()).add(u)
        if len(d) == 6:
            check(set(weights) == {0, 8}, weights)
            supports.add(d)
    check(supports == perfect, "six-set mismatch")
    check(sum(map(len, classes.values())) == 2**15, "missing patterns")
    check(len(classes) == 14, "class count")
    print("Boundary distributions by support size and m = reciprocal absolute parity mean")
    print("Each row is one affine orbit. Histogram of u=4m*p, entries 0 through 4.")
    for (k, m, counts_u), rows in sorted(classes.items()):
        one_orbit(rows)
        n = len(rows)
        print(f"k={k:2d} m={m:2d} count={n:5d}  {counts_u}" + ("  excluded, collision 1" if m == 1 else ""))
    print("Every six-point endpoint is uniform and every perfect six occurs.")


if __name__ == "__main__":
    endpoints(geometry())
    print("PASS")
