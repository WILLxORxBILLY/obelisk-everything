# Agent-written, 2027-01-01, revised 2027-01-02 after two independent reviews. Checks for RealTurns.lean and
# contact/REALTURNS.md (DERIVATION step 37). Own code, exact. A real charge algebra is built for each signed structure: the
# twisted group algebra over the grades of J8 (Origin Report 57), real coefficients, g_v g_w = (-1)^beta(v, w) g_(v+w), with
# beta bilinear, beta(v, w) + beta(w, v) = B(v, w) and beta(v, v) = q(v). So g_v g_v = (-1)^q(v) and g_v g_w = (-1)^B g_w g_v.
# A turn is a map that keeps products; the one used is conjugation by 1 + g. Every line below is listed here:
#  1 one instance, in the real 2 x 2 matrices: for h with h h = 1, (1 + h)(1 - h) = 0 (dead); for g with g g = -1,
#    (1 + g)(1 - g) = 2, (1 + g) x (1 - g) = 2 g x for x other to g, and (g x)(g x) = x x (the general case: RealTurns.lean);
#  2 the 256 refinements q_c of J8 obey q(x + a) = q(x) + q(a) + B(x, a) on every pair, for every c (the quadratic part is
#    checked on all 65,536 pairs; the linear part on all 256 x 65,536); so on every hit an odd actor keeps the parity and an
#    even one flips it;
#  3 exactly 32 of the 256 make the square's actors 32, 64 and R's turning charge 35 odd; in each, R's third charge 3 is odd,
#    (103, 39) and (7, 71) have equal parities; the start 7 is odd in 16 and even in 16; residents even makes 32 and 64 even;
#    the declared charge is among the 32; at rank eight and at rank six, the square's actors odd make Report 20's h (96, 48)
#    even, and (36, 68) or (10, 58) then has opposite parities in every structure where the turn by 36 or 10 is live;
#  4 in the real algebra of each of the 32: the turn by 35 (R's own turn) moves 3 to a real multiple of g_32, and the turn by
#    3 moves 35 there too; the turn by 32 moves 7 to 39 (the square's step); R's lift after either turn squares to -2
#    (invertible); the receipt's lift (103, 39) squares to +2 or -2; each R lift anticommutes with its receipt's lift;
#    Report 20's route, in every structure with 32 and 64 odd: the turn by 96 is dead ((1 + g)(1 - g) = 0), and wherever the
#    turn by 36 is live, the lift of (36, turned 96) squares to 0 (nilpotent).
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
print('1 one instance in real 2 x 2 matrices: a turn by h (h h = 1) is dead; by g (g g = -1) it lives, acts as 2 g x and keeps squares:', ok1)

J8 = [22, 41, 73, 134, 97, 146, 148, 104]
J6 = [36, 20, 11, 4, 2, 1]
def Bf(J):
    def B(a, b):
        acc = 0
        for i in range(len(J)):
            if a >> i & 1: acc ^= J[i]
        return bin(acc & b).count('1') % 2
    return B
B = Bf(J8); B6 = Bf(J6)
def quad(J, n):
    Jm = [[J[j] >> i & 1 for j in range(n)] for i in range(n)]
    return [sum(Jm[i][j] for i in range(n) for j in range(i) if p >> i & 1 and p >> j & 1) % 2 for p in range(1 << n)]
Q8, Q6 = quad(J8, 8), quad(J6, 6)
def lin(c, p): return bin(c & p).count('1') % 2
def q(c, p, Q=Q8): return lin(c, p) ^ Q[p]
ok2 = all(Q8[a ^ b] == Q8[a] ^ Q8[b] ^ B(a, b) for a in range(256) for b in range(256))
ok2 &= all(lin(c, a ^ b) == lin(c, a) ^ lin(c, b) for c in range(256) for a in range(256) for b in range(256))
print('2 every one of the 256 structures is a refinement of J8 on every pair: an odd actor keeps a hit\'s parity, an even one flips it:', ok2)

C = range(256)
turning = [c for c in C if q(c, 32) == q(c, 64) == q(c, 35) == 1]
ok3 = len(turning) == 32 and 255 in turning
ok3 &= all(q(c, 3) == 1 and q(c, 103) == q(c, 39) and q(c, 7) == q(c, 71) for c in turning)
ok3 &= sum(q(c, 7) for c in turning) == 16
ok3 &= q(0, 32) == 0 and q(0, 64) == 0
ok3 &= all(q(c, 96) == 0 for c in C if q(c, 32) and q(c, 64))
live36 = [c for c in C if q(c, 32) and q(c, 64) and q(c, 36)]
ok3 &= len(live36) == 32 and all(q(c, 36) != q(c, 68) for c in live36)
live10 = [c for c in range(64) if q(c, 32, Q6) and q(c, 16, Q6) and q(c, 10, Q6)]
ok3 &= len(live10) == 8 and all(q(c, 48, Q6) == 0 and q(c, 10, Q6) != q(c, 58, Q6) for c in live10)
print('3 32 structures allow the needed turns; in each R\'s third charge 3 is odd and the receipts\' lifts have equal parities; the start is odd in 16, even in 16; Report 20\'s h is even and (36, 68), (10, 58) mixed wherever the turn is live:', ok3)

# 4: the real twisted group algebra of structure c
def algebra(c):
    bits = [[B(1 << i, 1 << j) if i < j else 0 for j in range(8)] for i in range(8)]
    for i in range(8): bits[i][i] = c >> i & 1
    def beta(v, w): return sum(bits[i][j] for i in range(8) if v >> i & 1 for j in range(8) if w >> j & 1) % 2
    def mul(A, Bx):
        out = {}
        for v, a in A.items():
            for w, b in Bx.items():
                k = v ^ w; out[k] = out.get(k, 0) + (-1 if beta(v, w) else 1) * a * b
        return {k: t for k, t in out.items() if t != 0}
    return mul
def add(A, Bx, s=1):
    out = dict(A)
    for k, t in Bx.items(): out[k] = out.get(k, 0) + s * t
    return {k: t for k, t in out.items() if t != 0}
G = lambda v, a=1: {v: Fr(a)}
ONE = G(0)
def turn(mul, gv, xv):
    """conjugation of x by 1 + g: (1 + g) x (1 + g)^-1, for g g = -1, with (1 + g)^-1 = (1 - g)/2"""
    u, ui = add(ONE, gv), {k: t / 2 for k, t in add(ONE, gv, -1).items()}
    return mul(mul(u, xv), ui)
def scal(A): return set(A) <= {0}
ok4 = True
for c in turning:
    mul = algebra(c)
    ok4 &= all(mul(G(v), G(v)) == G(0, -1 if q(c, v) else 1) for v in (32, 64, 35, 3, 103, 39, 7, 71))
    t = turn(mul, G(35), G(3)); ok4 &= set(t) == {32} and abs(t[32]) == 1       # 3 turned by 35: a real multiple of g_32
    t2 = turn(mul, G(3), G(35)); ok4 &= set(t2) == {32} and abs(t2[32]) == 1    # 35 turned by 3
    ok4 &= set(turn(mul, G(32), G(7))) == {39}                                    # the square's step 7 -> 39 by 32
    U, V = add(G(35), t), add(G(103), G(39))
    VV = mul(V, V)
    ok4 &= mul(U, U) == G(0, -2) and scal(VV) and VV.get(0, 0) in (2, -2) and add(mul(U, V), mul(V, U)) == {}
    U2, V2 = add(G(3), t2), add(G(71), G(7))
    VV2 = mul(V2, V2)
    ok4 &= mul(U2, U2) == G(0, -2) and scal(VV2) and VV2.get(0, 0) in (2, -2) and add(mul(U2, V2), mul(V2, U2)) == {}
n36 = 0
for c in [c for c in C if q(c, 32) and q(c, 64)]:
    mul = algebra(c)
    ok4 &= mul(add(ONE, G(96)), add(ONE, G(96), -1)) == {}                        # the turn by 96 is dead
    if q(c, 36):
        w = turn(mul, G(36), G(96)); ok4 &= set(w) == {68}
        W = add(G(36), w); ok4 &= mul(W, W) == {}; n36 += 1                       # the lift of (36, turned 96) is nilpotent
ok4 &= n36 == 32
print('4 in the real algebra of each of the 32: R\'s turns live, each R lift squares to -2, the receipt\'s to +2 or -2, they anticommute; Report 20\'s route: the turn by 96 dead, the lift after the turn by 36 nilpotent (32 of 32):', ok4)
