"""Finite checks for the Five Graphs Theorem. Python 3.9+, no packages."""
from itertools import product


def mul(a, b):
    # F_16 = F_2[T] / (T^4 + T + 1).
    out = 0
    while b:
        if b & 1:
            out ^= a
        b >>= 1
        a <<= 1
        if a & 16:
            a ^= 19
    return out


def power(a, n):
    p = 1
    for _ in range(n):
        p = mul(p, a)
    return p


def pairing(a, b):
    p = mul(a, power(b, 4)) ^ mul(power(a, 4), b)
    return p ^ mul(p, p)


def symp(a, b):
    return sum(((a >> k) & 1) * ((b >> (k ^ 1)) & 1) for k in range(4)) % 2


A = range(16)
assert {power(2, n) for n in range(15)} == set(range(1, 16))
F = [x for x in A if power(x, 4) == x]
U = [x for x in A if power(x, 5) == 1]
assert len(F) == 4 and len(U) == 5
for a, b in product(A, repeat=2):
    assert pairing(a, b) in (0, 1)
    assert all(pairing(mul(c, a), mul(c, b)) == pairing(a, b) for c in U)
    assert all(pairing(a ^ z, b) == pairing(a, b) ^ pairing(z, b) for z in A)
    assert pairing(a, b) == pairing(b, a)
    assert pairing(a, a) == 0
    assert not a or any(pairing(a, x) for x in A)
print("F4", F, " norm-one group", U)


def comb(basis, v):
    y = 0
    for i, col in enumerate(basis):
        if v >> i & 1:
            y ^= col
    return y


# Find an explicit symplectic basis for the spare Pauli labels.
basis = next(b for b in product(range(1, 16), repeat=4)
             if all(pairing(b[i], b[j]) == (j == (i ^ 1))
                    for i, j in product(range(4), repeat=2)))
decode = {comb(basis, x): x for x in A}
assert len(decode) == 16
assert all(pairing(x, y) == symp(decode[x], decode[y]) for x, y in product(A, repeat=2))
print("symplectic basis", basis)
graphs = [{(decode[x], decode[mul(c, x)]) for x in range(1, 16)} for c in U]
assert len(set.union(*graphs)) == 75
assert all(symp(a, c) == symp(b, d) for g in graphs for (a, b), (c, d) in product(g, repeat=2))
print("5 disjoint nonzero symplectic graphs. 75 label pairs.")

# F4^3 has five planes through its first axis.
def plane(i, q):
    x, y = F[q & 3], F[q >> 2]
    return (x, y, mul(i, y)) if i is not None else (x, 0, y)


slopes = F + [None]
P = [{plane(i, q): q for q in A} for i in slopes]
assert all(len(p) == 16 for p in P)
for i, a, b in product(slopes, A, A):
    assert plane(i, a ^ b) == tuple(x ^ y for x, y in zip(plane(i, a), plane(i, b)))
assert set().union(*P) == set(product(F, repeat=3))
for v in product(F, repeat=3):
    assert sum(v in p for p in P) == (5 if v[1:] == (0, 0) else 1)
print("5 linear planes cover all 63 nonzero outside coordinates.")

# Verify coordinate phase signs and graph selection on P_i(q).
for x, q in product(A, repeat=2):
    w = ((x & 5) << 1) | ((x & 10) >> 1)
    assert symp(q, w) == bin(q & x).count("1") % 2
for v in product(F, repeat=3):
    if v == (0, 0, 0):
        continue
    i = next(i for i, p in enumerate(P) if v in p)
    q = P[i][v]
    a, b = q, decode[mul(U[i], comb(basis, q))]
    assert [k for k in range(5) if (a, b) in graphs[k]] == [i]
assert 255**2 > 25 * 945
print("3 perfect masks and 252 of strength 1/5. Rank budget checked at 1/5.")



# Seven-question variant. Bits of q are z,d,p_0,p_1 in increasing significance.
ROWS = ((1, 2, 0, 0), (1, 2, 1, 1), (1, 3, 0, 1),
        (2, 3, 1, 0), (2, 3, 2, 0))


def fix(i, q):
    z, d, p = q & 1, (q >> 1) & 1, q >> 2
    a, b, r, k = ROWS[i]
    u = comb((a, b), p)
    return (z ^ symp(u, r) ^ k*d) | (d << 1) | ((u ^ d*r) << 2)


def reduced_plane(i, q):
    z, d, p = q & 1, (q >> 1) & 1, q >> 2
    axis, other = (p & 1, p >> 1) if i < 3 else (p >> 1, p & 1)
    v = plane(slopes[i], (d | (other << 1)) << 2)
    return z, axis, v[1], v[2]


for i in range(5):
    assert fix(i, 0) == 0 and fix(i, 1) == 1
    assert len({fix(i, q) for q in A}) == 16
    assert len({reduced_plane(i, q) for q in A}) == 16
    for a, b in product(A, repeat=2):
        assert fix(i, a ^ b) == fix(i, a) ^ fix(i, b)
        assert symp(fix(i, a), fix(i, b)) == symp(a, b)
        assert reduced_plane(i, a ^ b) == tuple(x ^ y for x, y in
                                                zip(reduced_plane(i, a), reduced_plane(i, b)))
    for q in A:
        actual = [k for k in range(5) if fix(i, q) == fix(k, q)]
        if q in (0, 1):
            expected = list(range(5))
        elif q in (4, 5) and i < 3:
            expected = [0, 1, 2]
            assert fix(i, q) == q
        elif q in (8, 9) and i >= 3:
            expected = [3, 4]
        else:
            expected = [i]
        assert actual == expected
        assert all(reduced_plane(i, q) == reduced_plane(k, q) for k in actual)

count = {1: 0, 3: 0, 5: 0}
for v in product(range(2), range(2), F, F):
    i, q = next((k, x) for k in range(5) for x in A if reduced_plane(k, x) == v)
    hits = [k for k in range(5) if fix(k, q) == fix(i, q)]
    assert all(reduced_plane(k, q) == v for k in hits)
    if len(hits) > 1:
        # All used overlaps are explicitly the same positive generators
        # I, ZI, IZ or ZI*IZ on the relevant branches.
        assert q in (0, 1, 4, 5) and all(fix(k, q) == q for k in hits)
    count[len(hits)] += 3 if v == (0, 0, 0, 0) else 4
assert count == {1: 240, 3: 8, 5: 7}
print("Seven-question variant. All 5 symplectic maps and 80 graph incidences checked.")
print("7 perfect masks, 8 of strength 3/5, 240 of strength 1/5.")

