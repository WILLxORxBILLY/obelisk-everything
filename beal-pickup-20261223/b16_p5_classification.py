"""p = 5, four power means: the complete list of lengths m (not multiples of 5) for which
the record forces the length.

No collision:  m = 1..4, 6..9  (the record's theorem, m < 10)
               m = 11          (parity test, by hand)
               m = 16          (exact 2-adic test at level 7, b16_local2.py)
Collision:     every other m.  Reason: explicit pairs at 12, 13, 14, 21, and if (a, b) is a
               collision then (a, b + a) is one too (length m + 5): the union of two lists
               with the same means has those means.
This file rechecks the four pairs exactly and builds a collision for every other length
up to 200.
"""
from fractions import Fraction as Fr
base = {
    12: ([0, 0, 5, 5, 10], [-1, -1, 1, 1, 3, 3, 3, 4, 7, 8, 10, 10]),
    13: ([0, 10, 10, 25, 40], [0, 1, 3, 6, 7, 9, 15, 18, 21, 25, 36, 37, 43]),
    14: ([0, 5, 10, 10, 20], [0, 0, 3, 3, 4, 6, 6, 11, 12, 12, 15, 15, 16, 23]),
    21: ([0, 0, 5, 10, 15], [-2, -2, 0, 1, 2, 2, 2, 2, 2, 2, 3, 4, 6, 12, 12, 12, 12, 12, 12, 16, 16]),
}
means = lambda L: [Fr(sum(x**j for x in L), len(L)) for j in range(1, 5)]
for m, (a, b) in base.items():
    assert len(a) == 5 and len(b) == m and len(set(a)) > 1 and means(a) == means(b)
    print(f"length {m}: {a} and {b} share the means {[str(x) for x in means(a)]}")
forced = [1, 2, 3, 4, 6, 7, 8, 9, 11, 16]
built = 0
for m in range(1, 201):
    if m % 5 == 0 or m in forced: continue
    m0 = next(b0 for b0 in (12, 13, 14, 21) if b0 % 5 == m % 5)
    assert m >= m0
    a, b = base[m0]
    big = b + a * ((m - m0) // 5)
    assert len(big) == m and means(big) == means(a)
    built += 1
print(f"collisions built and rechecked for all {built} other lengths up to 200 (not multiples of 5)")
print("so the four means force the length 5 against m exactly for m in", forced)
