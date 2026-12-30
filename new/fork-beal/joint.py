"""Column order 12,13,14,23,24,34. Direct truth tables on sixteen raw cases."""
from itertools import combinations, product
from collections import Counter

full = (1 << 16) - 1
X = [sum(1 << i for i in range(16) if i >> j & 1) for j in range(4)]
pairs = list(combinations(range(4), 2))
G = []
for ij in pairs:
    k, l = sorted(set(range(4)) - set(ij))
    G.append(X[k] & X[l])


def response(c):
    return sum(((c & h).bit_count() % 2) << i for i, h in enumerate(G))


def simple(m):
    a, b, c, d, e, f = (m >> j & 1 for j in range(6))
    return (a * f ^ b * e ^ c * d) == 0


free = {0, full}
for x in X:
    free |= {q ^ x for q in free}
assert len(free) == 32 and all(response(q) == 0 for q in free)
counts = Counter()
for u, v, a in product(free, repeat=3):
    q = a ^ (u & v)
    m = response(q)
    assert response(q ^ full) == m
    counts[m] += 1
assert sum(counts.values()) == 32768
assert set(counts) == {m for m in range(64) if simple(m)}
assert len(counts) == 36 and counts[33] == 0
two = {i ^ j for i, j in product(counts, repeat=2)}
assert two == set(range(64))
print('one output, one change', sum(counts.values()), 'representations', len(counts), 'vectors')
print('within two changes', len(two), 'vectors. First attained at two:', len(two - counts.keys()))

# At width two, both outputs can depend on the very same paid product.
# Reuse the 1,152 distinct affine translates to avoid redundant checks.
products = {u & v for u, v in product(free, repeat=2)}
banks = {tuple(sorted(free | {a ^ p for a in free})) for p in products}
seen = set()
for bank in banks:
    for q, r in product(bank, repeat=2):
        m = tuple(response(i & j) for i, j in product([q ^ full, q], [r ^ full, r]))
        assert all(simple(a ^ b) for a, b in combinations(m, 2))
        seen.add(m)
goal = (1, 32, 32, 1)
assert all((m, m, m, m) in seen for m in goal)
assert goal not in seen
a, b, c, d = X
v = ((full ^ a) & b) ^ ((full ^ c) & (full ^ d))
q, r = v, v ^ a
cells = [i & j for i, j in product([q ^ full, q], [r ^ full, r])]
assert tuple(map(response, cells)) == goal
assert all(cells)
print('two outputs, at most one change', len(banks), 'banks', len(seen), 'four-record tables')
print('two-change witness', goal, 'cell sizes', [i.bit_count() for i in cells])

# Every individual response and every two-record sum is simple.
# Three distinct nonzero marginal directions still require a second gate.
z1, z2, z3, z4 = [full ^ x for x in X]
V = (z1 & z2) ^ z4 ^ z2
U = (z1 & z3) ^ z1
target = (7, 6, 5, 4)
assert tuple(response(i & j) for i, j in product([V ^ full, V], [U ^ full, U])) == target
assert all(simple(m) and (m,)*4 in seen for m in target)
assert all(simple(i ^ j) for i, j in combinations(target, 2))
assert target not in seen
assert all(len(set(m)) <= 2 for m in seen)
print('all separate and line tests feasible, jointly impossible at one change', target)
print('PASS')
