"""Symbolic comparison of all signed crossing equations, up to input signs.

The reference solution is oriented concatenation. Each bit of a mask is
one unordered pair of incident edges, so there are 60 independent bits.
A mask represents a homogeneous linear form on every possible correction.
"""
from collections import Counter, defaultdict
from importlib.util import module_from_spec, spec_from_file_location
from itertools import combinations, product
from pathlib import Path

spec = spec_from_file_location("paths", Path(__file__).resolve().parents[1] / "makers/paths.py")
p = module_from_spec(spec)
spec.loader.exec_module(p)
V = p.V
faces = list(combinations(V, 3))
tets = list(combinations(V, 4))
variable = {(x, y): 1 << j for j, (x, y) in enumerate((a, b) for a, b in p.pairs if a < b)}
assert len(variable) == 60


def coeff(x, y):
    return variable.get(tuple(sorted((x, y))), 0)


def term(face, j):
    # Product of the two edges meeting at j, output opposite j.
    x, y = (p.edge(i, j) for i in face if i != j)
    return coeff(x, y)


def signature(x, y, a):
    if not coeff(x, y):
        assert not coeff(p.move(x, a), p.move(y, a))
        return 0
    return (coeff(x, y) ^ coeff(x ^ y, a) ^ coeff(x, a)
            ^ coeff(y, a) ^ coeff(p.move(x, a), p.move(y, a)))


observed = defaultdict(Counter)
testrows = [p.test(x, y, a) for x, y in p.pairs for a in p.E]
assert p.ok(p.four(0, 0), p.order + testrows)
for x, y, a in product(p.E, repeat=3):
    row = signature(x, y, a)
    if row:
        sites = tuple(i for i in V if (x | y | a) & (1 << i))
        observed[sites][row] += 1
assert set(observed) == set(faces + tets)
for face in faces:
    want = Counter({term(face, i) ^ term(face, j): 2 for i, j in combinations(face, 2)})
    assert want == observed[face]
    assert sum(want.values()) == 6


def tetra(t):
    def entry(i, j):
        return term([a for a in t if a != i], j)
    want = Counter()
    for i, j in combinations(t, 2):
        u, v = [a for a in t if a != i and a != j]
        pair = entry(i, j) ^ entry(j, i)
        want[pair ^ entry(u, i) ^ entry(v, i)] += 2
        want[pair ^ entry(u, j) ^ entry(v, j)] += 2
        want[pair ^ entry(u, i) ^ entry(v, j)] += 4
        want[pair ^ entry(u, j) ^ entry(v, i)] += 4
    return want


for t in tets:
    assert tetra(t) == observed[t]
    assert sum(observed[t].values()) == 72

print("All 3375 label triples checked as linear forms on 60 independent bits.")
print("Support: 20 triangles x 6 tests, 15 tetrahedra x 72 tests, 2175 zero forms.")
histogram = defaultdict(Counter)
t = tets[0]
local = [[term(f, j) for j in f] for f in combinations(t, 3)]
for m in range(4096):
    v = sum(b for j, b in enumerate(sum(local, [])) if m & (1 << j))
    ones = [sum(p.bit(v, b) for b in face) for face in local]
    mixed = sum(n in (1, 2) for n in ones)
    parity = sum(n >= 2 for n in ones) % 2
    cost = sum(n * p.bit(v, row) for row, n in observed[t].items())
    histogram[mixed, parity][cost] += 1
    assert cost >= 4 * mixed and (mixed == 0 or cost + 6 * mixed >= 30)
    if mixed == 0:
        assert cost == 72 * parity
    if mixed == 1:
        assert cost == 24 + 24 * parity
for key in sorted(histogram):
    print("(mixed, parity)", key, "cost:frequency", dict(sorted(histogram[key].items())))

allforms = sum(observed.values(), Counter())
for b in variable.values():
    assert sum(n * p.bit(b, row) for row, n in allforms.items()) == 76
print("All 60 single-pair edits give 76 failing label triples, hence 608 signed.")
print("PASS")
