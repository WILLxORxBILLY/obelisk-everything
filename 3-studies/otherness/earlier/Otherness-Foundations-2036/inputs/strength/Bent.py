"""Exact standalone check for the Bent Sign Theorem. Python 3.9+, no packages."""
from collections import Counter
from fractions import Fraction

# Coordinates are bits of integers, least significant bit first.
# Each row gives l, w, r, s, t, B(1), B(2), C(1), C(2), C(4).
DATA = (
    (3,1,3,2,1,2,0,0,1,3),
    (7,2,1,2,3,1,2,2,0,0),
    (4,4,1,2,3,3,1,2,3,1),
    (3,6,3,2,1,2,2,3,3,1),
    (3,1,3,1,2,1,2,0,1,1),
    (2,7,2,1,3,2,3,0,3,1),
    (3,5,2,3,1,2,1,2,2,3),
    (5,4,3,1,2,1,0,2,3,0),
    (6,2,1,3,2,0,3,1,0,2),
)


def dot(x, y):
    return bin(x & y).count("1") % 2


def sign(x, y):
    return 1 - 2 * dot(x, y)


def apply(cols, v):
    result = 0
    for k, col in enumerate(cols):
        if v >> k & 1:
            result ^= col
    return result


def dual(cols, v):
    return sum(dot(col, v) << k for k, col in enumerate(cols))


def gf8(a, b):
    # F_2[X] mod (X^3 + X + 1).
    out = 0
    while b:
        if b & 1:
            out ^= a
        b >>= 1
        a <<= 1
        if a & 8:
            a ^= 0b1011
    return out


def line(i, y):
    return (y << 3) if i == 8 else y | (gf8(i, y) << 3)


def build():
    assert {line(i, y) for i in range(9) for y in range(1, 8)} == set(range(1, 64))
    programs = []
    queries = [(h, h, h, 1, Fraction(1)) for h in (1, 2, 3)]
    primary = [set() for _ in range(8)]
    nuisance = [set() for _ in range(8)]
    for i, row in enumerate(DATA):
        l, w, r, s, t = row[:5]
        B, C = row[5:7], row[7:]
        assert sorted([r, s, t]) == [1, 2, 3] and dot(w, l)
        p, q, _ = [v for v in range(1, 8) if not dot(w, v)]
        F = []
        for v in range(8):
            a, = [z for z in range(4) if dot(z, r) == dot(v, l)
                  and dot(z, s) == dot(v, p) * dot(v, q)]
            F.append(a)
        programs.append((B, C, F, [line(i, k) for k in (1, 2, 4)]))
        for y in range(1, 8):
            z = r if y == l else t if dot(w, y) else s
            coeff = {a: sum(sign(a, F[v]) * sign(y, v) for v in range(8))
                     for a in range(4)}
            assert {a for a in coeff if coeff[a]} == ({r, t} if y == l else {z})
            assert abs(coeff[z]) == (8 if y == l else 4)
            primary[y].add((z, apply(B, z) ^ apply(C, y)))
            if y == l:
                nuisance[y].add((t, apply(B, t) ^ apply(C, y)))
            for h in range(4):
                mask = h | (line(i, y) << 2)
                left = (h ^ apply(B, z)) | (z << 2)
                right = (h ^ apply(C, y)) | (y << 2)
                correction = 1 if coeff[z] > 0 else -1
                queries.append((mask, left, right, correction,
                                Fraction(1, 9 if y == l else 18)))
    for y in range(1, 8):
        assert len(primary[y]) == 9 and primary[y].isdisjoint(nuisance[y])
    assert {q[0] for q in queries} == set(range(1, 256))
    assert len({(q[1], q[2]) for q in queries}) == len(queries) == 255
    print("9 lines partition 63 nonzero vectors. 63 primary tags avoid all nuisance tags.")
    return programs, queries


def check():
    programs, queries = build()
    # A common pad translation reduces every (x,y) to (0,x XOR y).
    # Evaluate the written records themselves, independently of the tag test.
    outcomes = []
    for B, C, F, L in programs:
        zero = [(P | ((F[Q] ^ dual(B, P)) << 2), P | ((Q ^ dual(C, P)) << 2))
                for P in range(4) for Q in range(8)]
        delta = []
        for d in range(256):
            u, v = d & 3, dual(L, d >> 2)
            delta.append(u | ((v ^ dual(C, u)) << 2))
        assert all(0 <= a < 16 and 0 <= b < 32 for a, b in zero)
        assert all(0 <= e < 32 for e in delta)
        outcomes.append((zero, delta))
    counts = Counter()
    for mask, left, right, correction, strength in queries:
        counts[strength] += 1
        total = [0] * 256
        for zero, delta in outcomes:
            score = correction * sum(sign(left, a) * sign(right, b) for a, b in zero)
            for d in range(256):
                total[d] += score * sign(right, delta[d])
        for d, score in enumerate(total):
            assert score * strength.denominator == 9 * 32 * strength.numerator * sign(mask, d)
    assert counts == {Fraction(1): 3, Fraction(1, 9): 36, Fraction(1, 18): 216}
    print("255 distinct observable pairs. Checked 65,280 mask and difference pairs.")
    print("Calibrated strengths:", ", ".join(f"{counts[b]} at {b}" for b in sorted(counts, reverse=True)))
    print("4 + 5 classical bits. 15 * 31 >= 255. Rank forbids 8 total bits.")


if __name__ == "__main__":
    check()

