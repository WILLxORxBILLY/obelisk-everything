"""Independent affine rank check on every family of watched final gaps."""
from collections import Counter
from importlib.util import module_from_spec, spec_from_file_location
from itertools import combinations
from pathlib import Path

spec = spec_from_file_location("paths", Path(__file__).resolve().parents[1] / "makers/paths.py")
p = module_from_spec(spec)
spec.loader.exec_module(p)

E = p.E
tests = {z: [] for z in E}
for x, y in p.pairs:
    for a in E:
        tests[p.move(x ^ y, a)].append(p.test(x, y, a))
assert all(len(rows) == 120 for rows in tests.values())
all_rows = sum(tests.values(), [])
gauge = p.gauge()
assert len(gauge) == 1024 and p.dim(all_rows) == 10
assert all(p.ok(w, all_rows + p.order) for w in gauge)
reduced = {z: list(p.reduce_rows(rows).values()) for z, rows in tests.items()}


def orthogonal(z, r):
    return (z & r).bit_count() != 1


def spans(watch):
    return all(any(not orthogonal(z, r) for z in watch) for r in E)


print("watched gaps | sufficient | insufficient | dimensions with multiplicities")
for k in range(16):
    dims = Counter()
    for watch in combinations(E, k):
        d = p.dim([row for z in watch for row in reduced[z]])
        assert (d == 10) == spans(watch)
        if k == 7 and d > 10:
            assert d == 11
        dims[d] += 1
    if k in (1, 4, 7):
        assert {1: dims[38] == 15, 4: dims[10] == 840, 7: dims[11] == 15}[k]
    print(k, dims[10], sum(dims.values()) - dims[10], sorted(dims.items()))

for r in E:
    twist = sum(p.C[x, y] for x, y in p.pairs if (x ^ y) == r)
    assert p.ok(twist, p.order) and twist not in gauge
    counts = {z: sum(p.bit(twist, row) for row in tests[z]) for z in E}
    assert all(counts[z] == (0 if orthogonal(z, r) else 20) for z in E)
    accessible = {p.move(r, a) for a in E}
    assert len(accessible) == 9 and spans(accessible)
    bases = [w for w in combinations(accessible - {r}, 4) if spans(w)]
    assert bases
    if r == p.edge(0, 1):
        def label(z):
            return "".join(str(i) for i in p.V if (z >> i) & 1)
        print("Watching 01 only, four single turns by", sorted(label(z ^ r) for z in bases[0]),
              "see signs over", sorted(label(z) for z in bases[0]))
    assert len(bases) == 56

print("Minimum visible failure support 8. At equality 15 classes of 1024 named tables each.")
print("For each single visible gap, 56 unordered sets of four active actor gaps suffice.")
print("PASS")
