"""Exact rank and calibration certificate for the existing twisted witness."""
from itertools import combinations
from pathlib import Path
import sys

if not __debug__:
    raise RuntimeError("Run with assertions enabled.")

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "balance"))
from audit import twisted

names = range(64)
rows = [sum(twisted(divmod(i, 8), divmod(p, 8)) << p for p in names) for i in names]
probes = (1, 2, 4, 5, 6, 8, 9, 12, 16, 20)


def xor_mask(mask):
    value = 0
    for i in names:
        if mask >> i & 1:
            value ^= rows[i]
    return value


def insert(basis, value):
    """Insert into a binary echelon basis. Return whether the rank grew."""
    while value:
        leading = value.bit_length() - 1
        if leading not in basis:
            basis[leading] = value
            return True
        value ^= basis[leading]
    return False


row_basis = {}
for row in rows:
    insert(row_basis, row)
assert len(row_basis) == 10 and len(set(rows)) == 64 and rows[0] == 0
universe = {0}
for row in row_basis.values():
    universe |= {x ^ row for x in universe}
assert len(universe) == 1024


def projection(row):
    return sum((row >> p & 1) << i for i, p in enumerate(probes))


assert len({projection(row) for row in universe}) == len(universe)

representatives = {}
relations = {}
certificate = []
for depth in range(4):
    for word in combinations(names, depth):
        mask = sum(1 << i for i in word)
        row = xor_mask(mask)
        if row in representatives:
            if depth <= 2:
                first = representatives[row]
                relation = mask ^ first
                assert bin(first).count("1") <= 2 and xor_mask(relation) == 0
                if insert(relations, relation):
                    certificate.append((mask, first))
        else:
            representatives[row] = mask
    if depth == 2:
        shallow = set(representatives)
    print(f"Depth at most {depth}: {len(representatives)} profiles")

assert set(representatives) == universe
assert len(shallow) == 574
assert len(certificate) == len(relations) == 64 - len(row_basis) == 54
print("Two-name collisions certify all 54 generator relations")
for mask, first in certificate:
    print(f"{mask:016x} = {first:016x} as readings")

u = rows[1] ^ rows[4] ^ rows[5]
v = rows[1] ^ rows[4] ^ rows[6]
assert u != v and {u, v} <= universe - shallow
assert (projection(u), projection(v)) == (992, 512)


def swap(profile):
    return {u: v, v: u}.get(profile, profile)


def rival(x, y):
    return swap(swap(x) ^ swap(y))


assert all(rival(a, b) == a ^ b for a in rows for b in rows)
assert all(rival(x, x) == 0 and rival(0, x) == x for x in universe)
assert rival(rows[1] ^ rows[4], rows[5]) == v
assert (u >> 8 & 1, v >> 8 & 1) == (1, 0)
q = 30
assert all((row >> q & 1) == 0 for row in (rows[1] ^ rows[4], rows[5], u))
assert v >> q & 1 and rows[q] != 0
print(f"Triple (1,4,5): {u:016x}   Triple (1,4,6): {v:016x}")
print("Common probe 8 reads 1 for the first output and 0 for the exchanged output")
print("Comparison symmetry through probe 30 fixes both inputs and moves the rival output")
print(f"Unseen profiles: {len(universe - shallow)}")
