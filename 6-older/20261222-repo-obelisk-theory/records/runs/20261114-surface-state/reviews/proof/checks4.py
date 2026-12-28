# tracker #226 proof review scratch: section 1.8 wider moves, reviewer's own count
from fractions import Fraction as F
import solver
orig=solver.moves
def wide(n):
    m=orig(n)
    for k in range(n):
        for d in (1,-1):
            if 0<=k+d<n: m.append(((k,k),(k+d,k+d)))
    return m
solver.moves=wide
for name,w in [('T',F(1,2)),('T',F(1,3)),('S',F(1,2)),('ac',F(1,2))]:
    print(name,w,[solver.closing_space(name,n,w,False)[0] for n in range(3,7)])
