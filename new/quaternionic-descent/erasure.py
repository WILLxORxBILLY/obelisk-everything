"""Derive the line input to erasure.cpp from the common chart."""
from itertools import combinations
import json
from bank import eta, B, q, span, here

assert __debug__
bridge = json.loads((here/"bridge.json").read_text())

A,C = (span(v) for v in ([1,2,6,33],[9,18,97,134]))
assert all(not B(a,c) for a in A for c in C)
points = [[s for s in cell if s and not q(s)] for cell in (A,C)]
assert all(len(p)==5 and all(B(x,y) for x,y in combinations(p,2)) for p in points)
H = {x^y for x in A for y in C if q(x) and q(y)}
assert len(H)==100 and all(not q(g) for g in H)
lines = sorted({tuple(sorted((x,y,x^y))) for x,y in combinations(H,2) if x^y in H})
assert len(lines)==600
assert sorted(H)==bridge["hidden"] and [list(row) for row in lines]==bridge["lines"]
for x,y,z in lines:
    assert not B(x,y) and eta(x,y)==eta(y,z)==eta(z,x)
    print(x,y,z,eta(x,y))
