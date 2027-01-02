import itertools
from fractions import Fraction as Fr
def mom(L, k): return tuple(Fr(sum(x**j for x in L), len(L)) for j in range(1, k + 1))
p, top = 5, 12
five = {}
for L in itertools.combinations_with_replacement(range(1, top + 1), p):
    five.setdefault(mom(L, 3), []).append(L)
for m in (1, 2, 3, 4, 6, 7, 8, 9):
    hit = None
    for L in itertools.combinations_with_replacement(range(1, top + 1), m):
        for a in five.get(mom(L, 3), []):
            if len(set(a) | set(L)) > 1 and mom(a, 4) != mom(L, 4): hit = (a, L); break
        if hit: break
    print(m, hit)
