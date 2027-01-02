"""Integer and rational certificate for Blind.md, independent of charge.py."""
from collections import Counter
from fractions import Fraction as Q
from pathlib import Path
import json
import sys

assert __debug__
src = Path(sys.argv[1] if len(sys.argv) > 1 else "../gate/native/Nine.obl")
table = json.loads(next(line.split("=", 1)[1] for line in src.read_text().splitlines()
                        if line.strip().startswith("compare =")))
J = [sum(bit << i for i, bit in enumerate(row)) for row in table]
assert J == [22, 41, 73, 134, 97, 146, 148, 104]


def B(x, y):
    return sum((y & r).bit_count() for i, r in enumerate(J) if x >> i & 1) % 2


def charge(x):
    return (x.bit_count() + sum((x & r).bit_count() for i, r in enumerate(J)
                                if x >> i & 1) // 2) % 2


bank = {1 << i for i in range(8)}
for n in (20, 68, 120):
    bank |= {x ^ y for x in bank for y in bank if B(x, y)}
    assert len(bank) == n
M = sorted(bank)
assert M == list(filter(charge, range(256)))
I = range(120)
turns = [[M.index(x ^ (a if B(x, a) else 0)) for x in M] for a in (1 << i for i in range(8))]
assert all(sorted(t) == list(I) for t in turns)
A = [[B(x, y) for y in M] for x in M]
pairs = {(i, j) for i in I for j in I}
orbits = {}
while pairs:
    i, j = pairs.pop()
    kind = 'equal' if i == j else 'hit' if A[i][j] else 'silent'
    assert kind not in orbits
    todo = [(i, j)]
    for a, b in todo:
        assert (i == j) == (a == b) and A[i][j] == A[a][b]
        for t in turns:
            pair = t[a], t[b]
            if pair in pairs:
                pairs.remove(pair)
                todo.append(pair)
    orbits[kind] = len(todo)
assert orbits == dict(equal=120, hit=6720, silent=7560)
print('Ordered pair orbit sizes', sorted(orbits.items()))


def dot(a, b):
    return sum(x*y for x, y in zip(a, b, strict=True))


def apply(p, v):
    return [dot(row, v) for row in p]


# Projectors scaled by 120. The constant projector scales to all ones.
H = [[10*A[i][j] + 40*(i == j) - 5 for j in I] for i in I]
K = [[120*(i == j) - 1 - H[i][j] for j in I] for i in I]
assert all(sum(row) == 56 for row in A)
for p, rank, val in ((H, 35, 8), (K, 84, -4)):
    assert all(sum(p[i]) == 0 and p[i][i] == rank for i in I)
    for row in p:
        assert apply(p, row) == [120*x for x in row]
        assert apply(A, row) == [val*x for x in row]
print('Spectral dimensions 1 + 35 + 84, adjacency 56, 8, -4')
observed = Counter()
for d in range(1, 256):
    z = [1 - 2*B(x, d) for x in M]
    y = apply(H, z)
    c, h, k = sum(z)**2, dot(z, y), dot(z, apply(K, z))
    assert c == 64 and c + h + k == 14400
    if charge(d):
        W = [-v for v in H[M.index(d)]]
        assert dot(W, W) == 120*35 and sum(W) == 0
        assert sum(z) == 8 and y == [16*v for v in W]
        zw = [s*v for s, v in zip(z, W, strict=True)]
        assert sum(zw) == 560 and apply(H, zw) == [40*v for v in W]
        assert h == 8960
    else:
        assert sum(z) == -8 and not any(y)
    assert c + Q(4, 7)*h + Q(13, 28)*k == 14400*Q(120+sum(z), 240)
    observed[(charge(d), Q(c+h, 14400), Q(c+k, 14400))] += 1
assert observed == {(1, Q(47, 75), Q(17, 45)): 120, (0, Q(1, 225), Q(1)): 135}
for (q, r, s), n in sorted(observed.items()):
    print('charge', q, 'questions', n, 'nominal false at rank 36 and 85', r, s)

# x = sqrt(35)*tau gives an exactly rational frontier and actual unit inputs up to scale.
for x in (Q(1, 20), Q(1, 2), Q(99, 100)):
    t = x*x/35
    factor = 225*(1+t)
    p = (1 + 2*x)**2 / factor
    q = Q(5, 7)*(14+x)**2 / factor
    assert p + q == 1 - (28 - 8*x + 20*t)/(75*(1+t))
    scale = [35+x*v for v in W]
    assert min(scale) > 0
    signed = [v*(1 - 2*B(m, M[-1])) for m, v in zip(M, scale, strict=True)]
    denominator = 120*dot(signed, signed)
    assert sum(signed)**2/denominator == p
    assert dot(signed, apply(H, signed))/denominator == q
    for miss in (Q(0), Q(3, 7)*t/(1+t), t/2/(1+t), t/(1+t), Q(1, 2), Q(1)):
        cost = (1-miss)*(1+t)
        a = min(Q(1), cost)
        b = (cost-a)/t
        assert 0 <= b <= a <= 1 and a >= 1-miss
        assert a + b*t == cost and p*t < q
        assert a*p+b*q <= (1-miss)*(p+q)
        assert (b <= Q(4, 7)) == (miss >= Q(3, 7)*t/(1+t))
        if x == Q(1, 2):
            print('sqrt(35)*tau', x, 'miss', miss, 'effect', a, b, 'worst false', a*p+b*q)
