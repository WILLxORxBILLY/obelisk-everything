# Agent-written, 2027-01-01. Checks for Square.lean, obl/56-Square.obl and contact/SQUARE.md (DERIVATION step 36): the actual
# fixtures, read with step 35. Own code, exact arithmetic. Charts (source pins in SQUARE.md): the rank-eight form
# J8 = (22, 41, 73, 134, 97, 146, 148, 104) and the rank-six form J6 = (36, 20, 11, 4, 2, 1) of Origin Report 57. Blueprint
# 16's cube chart (axes i, j other when i xor j is 1, 2 or 4) is the same form as J8, entry for entry. A grade is a bit
# vector; B(x, y) = x^T J y over F2. Each chart is carried to Pauli words by a basis change that keeps B (a symplectic
# basis). Pairs: the receipts of the two squares; Report 20's constructed silent second pair (r, h) (fixtures README §2:
# h = x + z, the radical of the square's first three vertices; r = the witness t projected off (x, y)), which is (36, 96) at
# rank eight (t = 35) and (10, 48) at rank six (t = 10); the held pair R = (3, 35) of Report 58, an actual hit, at rank eight
# only; PairFold's (1, 2) and (4, 8) (the ledger's K8). Revised 2027-01-02 after two independent reviews. Every line below is
# listed here:
#  1 the charts are symmetric with zero diagonal and nondegenerate; J8 is the cube chart; the basis change keeps B on every
#    pair of grades (all 65,536 at rank eight, all 4,096 at rank six);
#  2 the squares: rank eight 7 -> 39 -> 103 -> 71 -> 7 by the residents 32, 64, 32, 64; rank six 7 -> 39 -> 55 -> 23 -> 7 by
#    32, 16, 32, 16; each step is a hit; the two actors of each square are silent;
#  3 Report 20's construction gives (r, h) = (36, 96) and (10, 48); it is silent to the start (7, 39) (table 0000, four
#    independent grades) by construction;
#  4 each later receipt has four independent grades with (r, h) and exactly one port, and this too follows from the
#    construction: h is silent to every receipt (they lie in the span of x, y, z) and r meets the second actor; the middle
#    receipt ((103, 71), (55, 23)) is a step-35 meeting image of the start (the second actor acting on both parents) and
#    reaches 1111 by one own turn of (r, h) ((36, 96) -> (36, 68); (10, 48) -> (10, 58)); the other two need one own turn
#    on each side;
#  5 R at rank eight: its port counts with the four receipts (7, 39), (39, 103), (103, 71), (71, 7) are 2, 1, 2, 1 (the
#    twos through a shared charge); each of R's two own turns is built from R: turning R's first parent by its second gives
#    1111 with (39, 103) only, turning the second by the first gives 1111 with (71, 7) only; each turned R's line is silent
#    to the receipt's line 64;
#  6 exact algebra: in every 1111 case above, (x + y)(z + w) = -(z + w)(x + y) for every choice of signs and phases of the
#    four parents, and the turns by the two lines commute on every grade;
#  7 parities under a signed structure q (a refinement): under Blueprint 16's declared charge (every axis odd) the three
#    charges of R (3, 35, 32) and the receipts' parents are odd, the start (7, 39) too (a single contact's lift then squares
#    to -1 already, the ledger's K6), while Report 20's pair has 36 and 96 even and 68 odd; for every structure the parities
#    of 103 and 39 differ exactly when 64 is even (the ledger's K5 case). The real algebra is built in realturn_checks.py;
#  8 PairFold: (1, 2) and (4, 8) have independent grades and two ports (table 1001); no choice of parents and signs makes
#    the orders equal up to a sign; (x+y)(z+w) - (z+w)(x+y) has two terms whose grades differ by 15, the fusion of the two
#    lines, which is silent to all four parents: a bare port;
#  9 R carried to rank six, as the ledger's K9 does: with (39, 55) and (23, 7) it has independent grades and two ports.
#    (No source gives R at rank six; the rank-six pair of the sources is (10, 48), line 4.)
import itertools
from fractions import Fraction as Fr

J8 = [22, 41, 73, 134, 97, 146, 148, 104]
J6 = [36, 20, 11, 4, 2, 1]
JC = [sum(1 << j for j in range(8) if (i ^ j) in (1, 2, 4)) for i in range(8)]
def Bf(J):
    def B(x, y):
        acc = 0
        for i in range(len(J)):
            if x >> i & 1: acc ^= J[i]
        return bin(acc & y).count('1') % 2
    return B
B8, B6 = Bf(J8), Bf(J6)
def rank(vs, n=8):
    rows = list(vs); rk = 0
    for bit in range(n):
        piv = next((r for r in rows if r >> bit & 1), None)
        if piv is None: continue
        rows = [r ^ piv if r >> bit & 1 else r for r in rows if r != piv]; rk += 1
    return rk
def symplectic(B, n):
    rest = [1 << i for i in range(n)]; E, F = [], []
    while rest:
        e = rest.pop(0); j = next(k for k, v in enumerate(rest) if B(e, v)); f = rest.pop(j)
        rest = [v ^ (f if B(e, v) else 0) ^ (e if B(f, v) else 0) for v in rest]
        rest = [v for v in rest if v]; E.append(e); F.append(f)
    return E, F
def to_pauli(B, n):
    E, F = symplectic(B, n); m = n // 2
    return (lambda v: (tuple(B(v, F[i]) for i in range(m)), tuple(B(E[i], v) for i in range(m)))), m
def mul(a, b):
    return ((a[0] + b[0] + 2 * sum(u * v for u, v in zip(a[2], b[1]))) % 4,
            tuple(u ^ v for u, v in zip(a[1], b[1])), tuple(u ^ v for u, v in zip(a[2], b[2])))
def PB(a, b): return (sum(u * v for u, v in zip(a[1], b[2])) + sum(u * v for u, v in zip(a[2], b[1]))) % 2
I4 = [(1, 0), (0, 1), (-1, 0), (0, -1)]
def W(w):
    re, im = I4[w[0]]; return {(w[1], w[2]): (Fr(re), Fr(im))}
def sadd(A, Bs, s=1):
    out = dict(A)
    for k, (r, i) in Bs.items():
        o = out.get(k, (Fr(0), Fr(0))); out[k] = (o[0] + s * r, o[1] + s * i)
    return {k: v for k, v in out.items() if v != (0, 0)}
def smul(A, Bs):
    out = {}
    for (xa, za), (ar, ai) in A.items():
        for (xb, zb), (br, bi) in Bs.items():
            p, x, z = mul((0, xa, za), (0, xb, zb)); re, im = I4[p]
            cr, ci = ar * br - ai * bi, ar * bi + ai * br
            o = out.get((x, z), (Fr(0), Fr(0))); out[(x, z)] = (o[0] + cr * re - ci * im, o[1] + cr * im + ci * re)
    return {k: v for k, v in out.items() if v != (0, 0)}
def sscale(A, c): return {k: (v[0] * c, v[1] * c) for k, v in A.items()}
def table(B, p, q, r, s): return (B(p, r), B(p, s), B(q, r), B(q, s))
def rk2(M):
    if not any(M): return 0
    return 2 if (M[0] & M[3]) ^ (M[1] & M[2]) else 1
def turns(B, p, q, r, s):
    """the least number of own turns (0 or 1 on each side) that reaches 1111, with the parents reached, or None"""
    best = None
    for a, b in itertools.permutations((p, q, p ^ q), 2):
        for c, d in itertools.permutations((r, s, r ^ s), 2):
            if table(B, a, b, c, d) == (1, 1, 1, 1):
                t = ({a, b} != {p, q}) + ({c, d} != {r, s})
                if best is None or t < best[0]: best = (t, (a, b, c, d))
    return best
phi8, m8 = to_pauli(B8, 8); phi6, m6 = to_pauli(B6, 6)

# 1
ok1 = all(B(1 << i, 1 << j) == B(1 << j, 1 << i) and B(1 << i, 1 << i) == 0 for B, n in ((B8, 8), (B6, 6)) for i in range(n) for j in range(n))
ok1 &= rank([sum(B8(1 << i, 1 << j) << j for j in range(8)) for i in range(8)]) == 8 and rank([sum(B6(1 << i, 1 << j) << j for j in range(6)) for i in range(6)], 6) == 6
ok1 &= J8 == JC
for B, phi, n in ((B8, phi8, 8), (B6, phi6, 6)):
    ok1 &= all(PB((0,) + phi(u), (0,) + phi(v)) == B(u, v) for u in range(1 << n) for v in range(1 << n))
print('1 the charts are symmetric, zero on the diagonal, nondegenerate; J8 is the cube chart; the basis change keeps B on every pair:', ok1)

# 2
def walk(B, y, acts):
    path = [y]; hits = []
    for a in acts: hits.append(B(a, y)); y ^= a; path.append(y)
    return path, hits
p8, h8 = walk(B8, 7, (32, 64, 32, 64)); p6, h6 = walk(B6, 7, (32, 16, 32, 16))
ok2 = p8 == [7, 39, 103, 71, 7] and all(h8) and B8(32, 64) == 0 and p6 == [7, 39, 55, 23, 7] and all(h6) and B6(32, 16) == 0
print('2 the squares: rank eight 7, 39, 103, 71 by 32, 64; rank six 7, 39, 55, 23 by 32, 16; each step a hit; the actors silent:', ok2)

SQ8 = [(7, 39), (39, 103), (103, 71), (71, 7)]; SQ6 = [(7, 39), (39, 55), (55, 23), (23, 7)]
RET8, RET6, R = (36, 96), (10, 48), (3, 35)
# 3
def project(t, x, y, B): return t ^ (x if B(t, y) else 0) ^ (y if B(t, x) else 0)
ok3 = (project(35, 7, 39, B8), 7 ^ 103) == RET8 and (project(10, 7, 39, B6), 7 ^ 55) == RET6
ok3 &= B8(*RET8) == 1 and B6(*RET6) == 1
ok3 &= table(B8, 7, 39, *RET8) == (0, 0, 0, 0) and rank([7, 39, *RET8]) == 4
ok3 &= table(B6, 7, 39, *RET6) == (0, 0, 0, 0) and rank([7, 39, *RET6], 6) == 4
print('3 Report 20\'s construction gives (36, 96) and (10, 48); by construction silent to the start (7, 39), four independent grades:', ok3)

# 4
ok4 = True
for B, sq, ret, n, mid, newret in ((B8, SQ8, RET8, 8, (103, 71), (36, 68)), (B6, SQ6, RET6, 6, (55, 23), (10, 58))):
    for (p, q) in sq[1:]:
        M = table(B, p, q, *ret); t = turns(B, p, q, *ret)
        ok4 &= rank([p, q, *ret], n) == 4 and rk2(M) == 1 and t is not None
        ok4 &= t[0] == (1 if (p, q) == mid else 2)
        ok4 &= B(ret[1], p) == 0 and B(ret[1], q) == 0
    a2 = sq[1][1] ^ sq[1][0]
    ok4 &= B(ret[0], a2) == 1 and {mid[0], mid[1]} == {7 ^ a2 if B(a2, 7) else 7, 39 ^ a2 if B(a2, 39) else 39}
    ok4 &= table(B, *mid, *newret) == (1, 1, 1, 1) and newret == (ret[0], ret[0] ^ ret[1])
print('4 each later receipt has one port with (r, h), by construction (h silent to all, r meets the second actor); the middle one is a meeting image of the start and reaches 1111 by one own turn:', ok4)

# 5
ok5 = B8(*R) == 1 and [rk2(table(B8, p, q, *R)) for (p, q) in SQ8] == [2, 1, 2, 1]
ok5 &= all(bool({p, q, p ^ q} & {R[0], R[1], R[0] ^ R[1]}) for (p, q) in (SQ8[0], SQ8[2]))
Ra = (R[1], R[0] ^ R[1]); Rb = (R[0], R[0] ^ R[1])      # R's first parent turned by its second; its second turned by its first
ok5 &= [table(B8, q, p, *Ra) == (1, 1, 1, 1) for (p, q) in SQ8] == [False, True, False, False]
ok5 &= [table(B8, q, p, *Rb) == (1, 1, 1, 1) for (p, q) in SQ8] == [False, False, False, True]
ok5 &= B8(Ra[0] ^ Ra[1], 64) == 0 and B8(Rb[0] ^ Rb[1], 64) == 0 and Ra == (35, 32) and Rb == (3, 32)
print('5 R: port counts 2, 1, 2, 1 with the four receipts; each own turn, built from R, gives 1111 with one receipt only ((39, 103), then (71, 7)); lines silent to 64:', ok5)

# 6
CASES8 = [((103, 71), (36, 68)), ((103, 64), (36, 68)), ((71, 64), (36, 68)), ((103, 39), (35, 32)), ((7, 71), (3, 32))]
CASES6 = [((55, 23), (10, 58)), ((55, 16), (10, 58)), ((23, 16), (10, 58))]
ok6 = True
for B, phi, m, cases in ((B8, phi8, m8, CASES8), (B6, phi6, m6, CASES6)):
    for (p, q), (r, s) in cases:
        ok6 &= table(B, p, q, r, s) == (1, 1, 1, 1)
        for ph in itertools.product(range(4), repeat=4):
            ws = [(k,) + phi(v) for v, k in zip((p, q, r, s), ph)]
            U, V = sadd(W(ws[0]), W(ws[1])), sadd(W(ws[2]), W(ws[3]))
            ok6 &= smul(U, V) == sscale(smul(V, U), -1)
        T = lambda a, g: g ^ a if B(a, g) else g
        l1, l2 = p ^ q, r ^ s; nn = 256 if B is B8 else 64
        ok6 &= all(T(l1, T(l2, g)) == T(l2, T(l1, g)) for g in range(nn))
print('6 exact: in all 8 cases of table 1111 the lifts anticommute for all 256 signs and phases, and the turns by the lines commute:', ok6)

# 7
Jm = [[J8[j] >> i & 1 for j in range(8)] for i in range(8)]
def q(c, p): return (sum(c[i] for i in range(8) if p >> i & 1) + sum(Jm[i][j] for i in range(8) for j in range(i) if p >> i & 1 and p >> j & 1)) % 2
decl = (1,) * 8
ok7 = all(q(decl, v) == 1 for v in (3, 35, 32, 103, 39, 7, 71, 64))
ok7 &= q(decl, 36) == 0 and q(decl, 96) == 0 and q(decl, 68) == 1
ok7 &= all((q(c, 103) + q(c, 39)) % 2 == 1 - q(c, 64) for c in itertools.product((0, 1), repeat=8))
print('7 declared charge: R\'s charges 3, 35, 32 and the receipts\' parents odd (the start too, K6); Report 20\'s 36, 96 even and 68 odd; 103 and 39 differ in parity exactly when 64 is even (K5):', ok7)

# 8
BC = Bf(JC); phiC, mC = to_pauli(BC, 8)
ok8 = rank([1, 2, 4, 8]) == 4 and table(BC, 1, 2, 4, 8) == (1, 0, 0, 1) and BC(1, 2) == 1 and BC(4, 8) == 1
for (a, b) in itertools.permutations((1, 2, 3), 2):
    for (c, d) in itertools.permutations((4, 8, 12), 2):
        for ph in itertools.product((0, 2), repeat=4):
            ws = [(k,) + phiC(v) for v, k in zip((a, b, c, d), ph)]
            U, V = sadd(W(ws[0]), W(ws[1])), sadd(W(ws[2]), W(ws[3]))
            ok8 &= smul(U, V) != smul(V, U) and smul(U, V) != sscale(smul(V, U), -1)
ws = [(0,) + phiC(v) for v in (1, 2, 4, 8)]
U, V = sadd(W(ws[0]), W(ws[1])), sadd(W(ws[2]), W(ws[3])); D = sadd(smul(U, V), smul(V, U), -1)
gr = lambda k: sum(b << i for i, b in enumerate(k[0] + k[1]))
dgr = [gr(k) for k in D]
ok8 &= len(D) == 2 and phiC(15) == tuple(tuple(a ^ b for a, b in zip(u, v)) for u, v in zip(*[list(D)[0], list(D)[1]])) and all(BC(15, v) == 0 for v in (1, 2, 4, 8))
print('8 PairFold (1,2), (4,8): two ports; never equal up to a sign for any parents and signs; the difference has two terms 15 apart, 15 silent to all four:', ok8)

# 9
ok9 = all(rank([p, q, *R], 6) == 4 and table(B6, p, q, *R) == (1, 0, 0, 1) for (p, q) in ((39, 55), (23, 7)))
print('9 R carried to rank six (as the ledger\'s K9): with (39, 55) and (23, 7), independent grades and two ports:', ok9)
