import itertools
from fractions import Fraction as Fr
def moments(L, p): return tuple(Fr(sum(x**j for x in L), len(L)) for j in range(1, p))
p, top = 5, 12
five = {}
for L in itertools.combinations_with_replacement(range(1, top + 1), p):
    five.setdefault(moments(L, p), []).append(L)
found = []
for m in (10, 15):
    if m == 15: top2 = 8
    else: top2 = top
    for L in itertools.combinations_with_replacement(range(1, top2 + 1), m):
        for a in five.get(moments(L, p), []):
            if len(set(a) | set(L)) > 1: found.append((m, a, L)); break
        if any(f[0] == m for f in found): break
print(found[:3])
