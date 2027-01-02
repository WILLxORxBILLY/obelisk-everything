import itertools
from fractions import Fraction as Fr
def moments(L, p): return tuple(Fr(sum(x**j for x in L), len(L)) for j in range(1, p))
p = 5
for top in (8, 10):
    five = {}
    for L in itertools.combinations_with_replacement(range(1, top + 1), p):
        five.setdefault(moments(L, p), []).append(L)
    for m in (11, 12, 13, 14):
        hit = None
        for L in itertools.combinations_with_replacement(range(1, top + 1), m):
            for a in five.get(moments(L, p), []):
                if len(set(a) | set(L)) > 1: hit = (a, L); break
            if hit: break
        print("top", top, "m", m, hit)
