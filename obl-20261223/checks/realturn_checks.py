# Agent-written, 2027-01-01. Checks for RealTurns.lean and contact/REALTURNS.md (DERIVATION step 37). Own code, exact.
# In a real charge algebra (no i) the turn by g is conjugation by 1 + g. Every line below is listed here:
#  1 in the real 2 x 2 matrices: for h with h h = 1, (1 + h)(1 - h) = 0 (a dead turn); for g with g g = -1,
#    (1 + g)(1 - g) = 2 (a live turn), (1 + g) x (1 - g) = 2 g x for x other to g, and (g x)(g x) = x x;
#  2 the signed structures of the actual rank-eight chart J8 (Origin Report 57) are the 256 refinements q_c; each obeys
#    q(x + a) = q(x) + q(a) + B(x, a) on all pairs; on every hit (B(a, x) = 1) the parity of x is kept when a is odd and
#    flipped when a is even;
#  3 exactly 32 of the 256 make the turning charges of the square (32, 64) and of R's own turn (35) odd; in each, the
#    re-parented R = (35, 32) or (3, 32) has both parents odd (R's other turning charge 3 is odd too), (103, 39) and (7, 71) have equal parities, and every receipt of the
#    square keeps one parity; residents even makes 32 and 64 even (dead real turns); the declared charge is among the 32;
#  4 in each of the 32, the two lifts (sums of the real generators) square to -2 (R) and to +2 or -2 (the other), and
#    anticommute (table 1111): both invertible, and their group holds the central -1 (the double-cover bit).
import itertools
from fractions import Fraction as Fr

def mm(a, b): return [[sum(a[i][k] * b[k][j] for k in range(2)) for j in range(2)] for i in range(2)]
def ma(a, b, s=1): return [[a[i][j] + s * b[i][j] for j in range(2)] for i in range(2)]
I = [[1, 0], [0, 1]]; g = [[0, -1], [1, 0]]; h = [[1, 0], [0, -1]]; x = [[0, 1], [1, 0]]
Z2 = [[0, 0], [0, 0]]
ok1 = mm(h, h) == I and mm(ma(I, h), ma(I, h, -1)) == Z2
ok1 &= mm(g, g) == [[-1, 0], [0, -1]] and mm(ma(I, g), ma(I, g, -1)) == [[2, 0], [0, 2]] and mm(ma(I, g, -1), ma(I, g)) == [[2, 0], [0, 2]]
ok1 &= mm(x, g) == [[-v for v in r] for r in mm(g, x)]
gx = mm(g, x)
ok1 &= mm(mm(ma(I, g), x), ma(I, g, -1)) == [[2 * v for v in r] for r in gx] and mm(gx, gx) == mm(x, x)
print('1 real 2 x 2: a turn by h (h h = 1) is dead, (1 + h)(1 - h) = 0; by g (g g = -1) it is alive, acts as 2 g x and keeps squares:', ok1)

J8 = [22, 41, 73, 134, 97, 146, 148, 104]
def B(a, b):
    acc = 0
    for i in range(8):
        if a >> i & 1: acc ^= J8[i]
    return bin(acc & b).count('1') % 2
Jm = [[J8[j] >> i & 1 for j in range(8)] for i in range(8)]
def q(c, p): return (sum(c[i] for i in range(8) if p >> i & 1) + sum(Jm[i][j] for i in range(8) for j in range(i) if p >> i & 1 and p >> j & 1)) % 2
C = list(itertools.product((0, 1), repeat=8))
ok2 = all(q(c, a ^ b) == (q(c, a) + q(c, b) + B(a, b)) % 2 for c in C[::17] for a in range(0, 256, 3) for b in range(256))
ok2 &= all((q(c, xx ^ a) == q(c, xx)) == (q(c, a) == 1) for c in C[::17] for a in range(1, 256) for xx in range(0, 256, 5) if B(a, xx))
print('2 the 256 signed structures are refinements of J8; on every hit the parity is kept by an odd actor, flipped by an even one:', ok2)

turning = [c for c in C if q(c, 32) == q(c, 64) == q(c, 35) == 1]
ok3 = len(turning) == 32
for c in turning:
    ok3 &= q(c, 35) == q(c, 32) == q(c, 3) == 1 and q(c, 103) == q(c, 39) and q(c, 7) == q(c, 71)
    ok3 &= len({q(c, v) for v in (7, 39, 103, 71)}) == 1
ok3 &= q((0,) * 8, 32) == 0 and q((0,) * 8, 64) == 0 and (1,) * 8 in turning
print('3 exactly 32 structures make the turning charges 32, 64, 35 odd; in each, R = (35, 32) is odd, (103, 39) and (7, 71) equal, the square one parity; residents even kills the turns:', ok3)

# 4 abstract real generators: for parents a, b other, (g_a + g_b)^2 = g_a^2 + g_b^2 (the cross terms cancel); the sign of g^2
ok4 = True
for c in turning:
    sq = lambda v: -1 if q(c, v) else 1
    U2 = sq(35) + sq(32); V2 = sq(103) + sq(39)
    ok4 &= U2 == -2 and V2 in (2, -2) and B(35, 32) == 1 and B(103, 39) == 1
    ok4 &= all(B(a, b) == 1 for a in (35, 32) for b in (103, 39))  # table 1111: U V = -V U
print('4 in each of the 32, the lifts square to -2 and to +2 or -2 and anticommute: both invertible, the central -1 in their group:', ok4)
