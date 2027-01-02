# Agent-written, 2027-01-01, revised 2027-01-02 after two independent reviews. Checks for RealTurns.lean and
# contact/REALTURNS.md (DERIVATION step 37). Own code, exact. A real charge algebra is built for each signed structure: the
# twisted group algebra over the grades of J8 (Origin Report 57), real coefficients, g_v g_w = (-1)^beta(v, w) g_(v+w), with
# beta bilinear, beta(v, w) + beta(w, v) = B(v, w) and beta(v, v) = q(v). So g_v g_v = (-1)^q(v) and g_v g_w = (-1)^B g_w g_v.
# A real turn is a map that keeps products and fixes 1 and -1; the one used is conjugation by 1 + g. Revised again on
# 2027-01-02 after a third review. Every line below is listed here:
#  1 one instance, in the real 2 x 2 matrices: for h with h h = 1, (1 + h)(1 - h) = 0 (dead); for g with g g = -1,
#    (1 + g)(1 - g) = 2, (1 + g) x (1 - g) = 2 g x for x other to g, and (g x)(g x) = x x (the general case: RealTurns.lean);
#  2 the 256 refinements q_c of J8 obey q(x + a) = q(x) + q(a) + B(x, a) on every pair, for every c (the quadratic part is
#    checked on all 65,536 pairs; the linear part on all 256 x 65,536); so on every hit an odd actor keeps the parity and an
#    even one flips it;
#  3 64 of the 256 make the square's actors 32 and 64 odd; R's own turn (by 35) is live in 32 of them, and there R's third
#    charge 3 is odd and (103, 39), (7, 71) have equal parities; the start 7 is odd in 16 of those 32 and even in 16; the
#    declared charge is among them; R as given, (3, 35), has equal parities in all 64; in all 64, Report 20's h = 96 is even
#    and (36, 68) has opposite parities; every pair of charges of the silent pair's plane {36, 96, 68} that has table 1111
#    with a pair of charges of any receipt's plane has parents {36, 68}; Report 20's all-one choice (4, 64) has table 1111
#    with the start and equal parities in 32 of the 64; Report 20's derived pair (4, 68) has table 1111 with R and equal
#    parities in all 64; at rank six, in all 16 structures (of 64) with 32 and 16 odd, h = 48 is even and (10, 58) has opposite
#    parities, and {10, 58} is the only pair of the silent plane {10, 48, 58} with table 1111 with a pair of any receipt's
#    plane; Report 20's rank-six all-one choice (42, 16) is a pair with table 1111 with the start and independent grades;
#  4 the axis words separate every nonzero grade (so the centre of each real algebra is the real scalars); in the real
#    algebra of each of the 32 where R's own turn is live: the turns by 35, 3, 32 fix every silent grade's word, move every
#    other grade's word by one real unit, and keep products (checked on every grade, and on products of pairs of axis words);
#    the turn by 35 moves 3 to a real multiple of g_32, and the turn by 3 moves 35 there too; the turn by 32 moves 7 to 39;
#    R's lift after either turn squares to -2 (invertible); the receipt's lift squares to +2 or -2; each R lift anticommutes
#    with its receipt's lift. Report 20's route, in all 64 structures with 32 and 64 odd: the turn by 96 is dead
#    ((1 + g)(1 - g) = 0); wherever the turn by 36 is live (32 of the 64), it moves 96 to a real multiple of g_68 and fixes
#    the silent words, and the lift of (36, turned 96) squares to 0 (nilpotent; the lift before the turn, (36, 96), is
#    nilpotent too, since 96 and 68 are both even).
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
real = [c for c in C if q(c, 32) and q(c, 64)]
turning = [c for c in real if q(c, 35)]
ok3 = len(real) == 64 and len(turning) == 32 and 255 in turning
ok3 &= all(q(c, 3) == 1 and q(c, 103) == q(c, 39) and q(c, 7) == q(c, 71) for c in turning)
ok3 &= sum(q(c, 7) for c in turning) == 16
ok3 &= all(q(c, 3) == q(c, 35) for c in real)
ok3 &= all(q(c, 96) == 0 and q(c, 36) != q(c, 68) for c in real)
SQ8 = [(7, 39), (39, 103), (103, 71), (71, 7)]
def plane(a, b): return (a, b, a ^ b)
found = set()
for (p_, r_) in SQ8:
    for a, b in itertools.permutations(plane(36, 96), 2):
        for c_, d_ in itertools.permutations(plane(p_, r_), 2):
            if (B(a, c_), B(a, d_), B(b, c_), B(b, d_)) == (1, 1, 1, 1): found.add(frozenset((a, b)))
ok3 &= found == {frozenset((36, 68))}
ok3 &= (B(4, 7), B(4, 39), B(64, 7), B(64, 39)) == (1, 1, 1, 1) and sum(q(c, 4) == q(c, 64) for c in real) == 32
ok3 &= (B(3, 4), B(3, 68), B(35, 4), B(35, 68)) == (1, 1, 1, 1) and all(q(c, 4) == q(c, 68) for c in real)
real6 = [c for c in range(64) if q(c, 32, Q6) and q(c, 16, Q6)]
ok3 &= len(real6) == 16 and all(q(c, 48, Q6) == 0 and q(c, 10, Q6) != q(c, 58, Q6) for c in real6)
SQ6 = [(7, 39), (39, 55), (55, 23), (23, 7)]
found6 = set()
for (p_, r_) in SQ6:
    for a, b in itertools.permutations(plane(10, 48), 2):
        for c_, d_ in itertools.permutations(plane(p_, r_), 2):
            if (B6(a, c_), B6(a, d_), B6(b, c_), B6(b, d_)) == (1, 1, 1, 1): found6.add(frozenset((a, b)))
ok3 &= found6 == {frozenset((10, 58))}
def rank6(vs):
    rows = list(vs); rk = 0
    for bit in range(6):
        piv = next((v for v in rows if v >> bit & 1), None)
        if piv is None: continue
        rows = [v ^ piv if v >> bit & 1 else v for v in rows if v != piv]; rk += 1
    return rk
ok3 &= B6(42, 16) == 1 and (B6(42, 7), B6(42, 39), B6(16, 7), B6(16, 39)) == (1, 1, 1, 1) and rank6([42, 16, 7, 39]) == 4
print('3 of 64 structures with the square\'s actors odd, R\'s turn is live in 32 (there 3 odd, the receipts\' lifts equal); R as given equal in 64; the silent pair: h even, (36, 68) mixed in all 64, the only 1111 pair of its plane; the all-one choice (4, 64) equal in 32; rank six alike:', ok3)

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
def turn_ok(mul, c, g):
    """the turn by g fixes every silent grade's word, moves the others by one real unit, and keeps products"""
    ok = True
    for v in range(256):
        t = turn(mul, G(g), G(v))
        ok &= (t == G(v)) if not B(g, v) else (set(t) == {v ^ g} and abs(t[v ^ g]) == 1)
    for i in range(8):
        for j in range(8):
            u, w = G(1 << i), G(1 << j)
            ok &= turn(mul, G(g), mul(u, w)) == mul(turn(mul, G(g), u), turn(mul, G(g), w))
    return ok
ok4 = all(any(B(v, 1 << i) for i in range(8)) for v in range(1, 256))
for c in turning:
    mul = algebra(c)
    ok4 &= all(mul(G(v), G(v)) == G(0, -1 if q(c, v) else 1) for v in (32, 64, 35, 3, 103, 39, 7, 71))
    ok4 &= turn_ok(mul, c, 35) and turn_ok(mul, c, 3) and turn_ok(mul, c, 32)
    t = turn(mul, G(35), G(3)); t2 = turn(mul, G(3), G(35))
    ok4 &= set(t) == {32} and set(t2) == {32} and set(turn(mul, G(32), G(7))) == {39}
    U, V = add(G(35), t), add(G(103), G(39))
    VV = mul(V, V)
    ok4 &= mul(U, U) == G(0, -2) and scal(VV) and VV.get(0, 0) in (2, -2) and add(mul(U, V), mul(V, U)) == {}
    U2, V2 = add(G(3), t2), add(G(71), G(7))
    VV2 = mul(V2, V2)
    ok4 &= mul(U2, U2) == G(0, -2) and scal(VV2) and VV2.get(0, 0) in (2, -2) and add(mul(U2, V2), mul(V2, U2)) == {}
n36 = 0
for c in real:
    mul = algebra(c)
    ok4 &= mul(add(ONE, G(96)), add(ONE, G(96), -1)) == {}                        # the turn by 96 is dead
    if q(c, 36):
        ok4 &= turn_ok(mul, c, 36)
        w = turn(mul, G(36), G(96)); ok4 &= set(w) == {68}
        W = add(G(36), w); ok4 &= mul(W, W) == {}; n36 += 1                       # the lift of (36, turned 96) is nilpotent
ok4 &= n36 == 32
print('4 the axis words separate every grade; in each of the 32: the turns by 35, 3, 32 fix silent words and keep products, R\'s lifts square to -2, the receipts\' to +2 or -2, they anticommute; the silent pair: the turn by 96 dead, the lift after the turn by 36 nilpotent (32 of 64):', ok4)
