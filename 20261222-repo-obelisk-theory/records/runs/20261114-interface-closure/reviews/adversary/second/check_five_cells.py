"""Second look, tracker #226: recompute I8 (c) from the rates in DERIVATION section 4 (typed in by hand).
Order o0, o1, s1, s2, i0."""
import sys, os, itertools
from fractions import Fraction as F
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..'))
from la import *
o0, o1, s1, s2, i0 = range(5)
R = {(o1, o0): 2, (o0, o1): 3, (o0, s1): 1, (o0, s2): 1, (s1, o0): 3, (s2, o0): 1, (s1, s2): 1, (s2, s1): 1,
     (s1, i0): 1, (s2, i0): 1, (i0, s1): 1, (i0, s2): 2}
R = {k: F(v) for k, v in R.items()}
Q = generator(5, R)
lab = ['O', 'O', 'S', 'S', 'I']
O, I = [0, 1], [4]
chiO = [F(1), F(1), 0, 0, 0]; chiI = [0, 0, 0, 0, F(1)]
chiO = [F(x) for x in chiO]; chiI = [F(x) for x in chiI]
B, K = krylov([chiO, chiI], Q)
v = [F(1), F(-1), F(1), F(-1), F(0)]
Qv = [sum(Q[y][x] * v[x] for x in range(5)) for y in range(5)]
ann = [r for r in [[F(int(i == j)) for j in range(5)] for i in range(5)]]
print('irreducible', irreducible(5, R), '; D_O, D_I =', exit_radius(5, R, O)[0], exit_radius(5, R, I)[0],
      '; least closed observation for both masses:', len(B))
print('Qv =', [str(x) for x in Qv], '; -5v =', [str(-5 * x) for x in v], '; chiO v =', sum(a * b for a, b in zip(chiO, v)))
print('every K reading misses v:', all(sum(a * b for a, b in zip(r, v)) == 0 for _, r in B.rows))
# all 10 merges of two cells (any two, regardless of sector), and the sector-respecting ones
closed = []
for a, b in itertools.combinations(range(5), 2):
    groups = [[a, b]] + [[c] for c in range(5) if c not in (a, b)]
    rows = [[F(int(c in g)) for c in range(5)] for g in groups]
    closed.append(((a, b), is_closed(rows, Q), lab[a] == lab[b]))
print('groupings into four groups (merged pair, closed?, inside one sector?):', closed)
print('pairs of cells with a move between them:', sorted(set(tuple(sorted(k)) for k in R)), 'of 10')
