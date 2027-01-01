# Agent-written, 2027-01-01. Checks for Square.lean, obl/56-Square.obl and contact/SQUARE.md (DERIVATION step 36): the actual
# fixtures, read with step 35. Own code, exact arithmetic. Charts (source pins in SQUARE.md): the rank-eight form
# J8 = (22, 41, 73, 134, 97, 146, 148, 104) and the rank-six form J6 = (36, 20, 11, 4, 2, 1) of Origin Report 57; the cube
# chart of Blueprint 16 (axes i, j other when i xor j is 1, 2 or 4). A grade is a bit vector; B(x, y) = x^T J y over F2.
# Each chart is carried to Pauli words by a basis change that keeps B (a symplectic basis), so the lifts can be computed as
# exact sums of signed words. Every line below is listed here:
#  1 the three charts are symmetric with zero diagonal; J8 and the cube chart are nondegenerate (rank 8), J6 is too (rank 6);
#    the basis change keeps B on every pair of grades;
#  2 the actual squares: rank eight 7 -> 39 -> 103 -> 71 -> 7 by residents 64, 32, 64, 32; rank six 7 -> 39 -> 55 -> 23 -> 7
#    by 32, 16, 32, 16; every step is a hit (the actor is other to what it acts on); the two actors of each square are silent;
#  3 rank eight: of the held pair R = (3, 35) with each receipt, exactly two pairs have independent grades, (39, 103) and
#    (71, 7), and they share exactly one port (tables 0101 and 1010); every other pair shares a charge;
#  4 one own turn of R (3 turned by 35, whose grade is 35 xor 3 = 32, the resident) re-parents R to (35, 32), and the
#    tables become 1111; R's fusion is the resident 32, and after the turn the line of R is 3; the lines 3 and 64 are silent;
#  5 exact algebra: for the re-parented contacts, (x + y)(z + w) = -(z + w)(x + y) for every choice of the parents' signs and
#    phases (the order sign depends on the comparisons only), while the turns by the two lines commute on every grade;
#  6 signed structure: under Blueprint 16's declared charge (every axis odd) the four parents square to -1, the two lifts
#    divided by sqrt 2 square to -1 and anticommute, so they and their product generate the quaternion group, whose -1 is
#    central: the double-cover bit on actual receipts; under residents even, (103, 39) has one even and one odd parent and
#    its real lift is nilpotent (the ledger's K5); with the phase i on the odd parent it squares to 2;
#  7 rank six: R with (39, 55) and with (23, 7) has independent grades (so an independent four-mark witness does exist at
#    rank six), but they share two ports (table 1001); no choice of parents and signs makes the orders equal up to a sign;
#    the difference of the orders is the fusion of the two lines, 48, silent to all four parents: a bare port;
#  8 PairFold (Blueprint 16): the receipts (1, 2) and (4, 8) have independent grades and two ports (table 1001); no choice
#    makes the orders equal up to a sign; the difference is the fusion of the lines, 15, silent to the four parents.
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
B8, B6, BC = Bf(J8), Bf(J6), Bf(JC)
def rank(vs, n):
    rows = list(vs); rk = 0
    for bit in range(n):
        piv = next((r for r in rows if r >> bit & 1), None)
        if piv is None: continue
        rows = [r ^ piv if r >> bit & 1 else r for r in rows if r != piv]; rk += 1
    return rk
def form_rank(B, n):
    return rank([sum(B(1 << i, 1 << j) << j for j in range(n)) for i in range(n)], n)
def symplectic(B, n):
    """a symplectic basis e1, f1, ..., as grades: B(e_i, f_i) = 1, all other pairs silent"""
    rest = [1 << i for i in range(n)]; E, F = [], []
    while rest:
        e = rest.pop(0); j = next(k for k, v in enumerate(rest) if B(e, v)); f = rest.pop(j)
        rest = [v ^ (f if B(e, v) else 0) ^ (e if B(f, v) else 0) for v in rest]
        rest = [v for v in rest if v]
        E.append(e); F.append(f)
    return E, F
def to_pauli(B, n):
    """phi: grade -> (x bits, z bits) on n/2 wires, keeping B: e_i -> X_i, f_i -> Z_i"""
    E, F = symplectic(B, n)
    basis = E + F; m = n // 2
    # solve: write each unit grade in the basis (linear algebra over F2)
    def coords(v):
        # coordinate of e_i is B(v, f_i); of f_i is B(e_i, v)  (symplectic duality)
        return [B(v, F[i]) for i in range(m)], [B(E[i], v) for i in range(m)]
    def phi(v):
        x, z = coords(v); return (tuple(x), tuple(z))
    return phi, m
# signed words and sums (as in contact_checks.py)
def mul(a, b):
    return ((a[0] + b[0] + 2 * sum(u * v for u, v in zip(a[2], b[1]))) % 4,
            tuple(u ^ v for u, v in zip(a[1], b[1])), tuple(u ^ v for u, v in zip(a[2], b[2])))
def PB(a, b): return (sum(u * v for u, v in zip(a[1], b[2])) + sum(u * v for u, v in zip(a[2], b[1]))) % 2
I4 = [(1, 0), (0, 1), (-1, 0), (0, -1)]
def W(w, c=(1, 0)):
    re, im = I4[w[0]]; cr, ci = Fr(c[0]), Fr(c[1])
    return {(w[1], w[2]): (cr * re - ci * im, cr * im + ci * re)}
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
def one(m): return W((0, (0,) * m, (0,) * m))
def word_of(phi, v, k=0):
    """the signed word i^k X^x Z^z of grade v; k = 0 or 1 (or 2, 3 for the minus signs)"""
    x, z = phi(v); return (k % 4, x, z)
def square_sign(w):
    s = mul(w, w); return s[0]  # 0: +1, 2: -1
def table(B, p, q, r, s): return (B(p, r), B(p, s), B(q, r), B(q, s))
def rk2(M):
    if not any(M): return 0
    return 2 if (M[0] & M[3]) ^ (M[1] & M[2]) else 1

# 1
phi8, m8 = to_pauli(B8, 8); phi6, m6 = to_pauli(B6, 6); phiC, mC = to_pauli(BC, 8)
ok1 = all(B(1 << i, 1 << j) == B(1 << j, 1 << i) and B(1 << i, 1 << i) == 0 for B, n in ((B8, 8), (B6, 6), (BC, 8)) for i in range(n) for j in range(n))
ok1 &= form_rank(B8, 8) == 8 and form_rank(B6, 6) == 6 and form_rank(BC, 8) == 8
for B, phi, n in ((B8, phi8, 8), (B6, phi6, 6), (BC, phiC, 8)):
    ok1 &= all(PB((0,) + phi(u), (0,) + phi(v)) == B(u, v) for u in range(1 << n) for v in range(0, 1 << n, 7))
print('1 the three charts are symmetric, zero on the diagonal, nondegenerate; the basis change to Pauli words keeps B:', ok1)

# 2
def square(B, start, acts):
    path = [start[1]]; y = start[1]; hits = []
    for a in acts:
        hits.append(B(a, y)); y ^= a; path.append(y)
    return path, hits
p8, h8 = square(B8, (7, 39), (64, 32, 64, 32)); p6, h6 = square(B6, (7, 39), (16, 32, 16, 32))
ok2 = p8 == [39, 103, 71, 7, 39] and all(h8) and B8(7, 39) == 1 and B8(32, 64) == 0
ok2 &= p6 == [39, 55, 23, 7, 39] and all(h6) and B6(7, 39) == 1 and B6(32, 16) == 0 and (7 ^ 39) == 32
print('2 the actual squares: rank eight 7, 39, 103, 71 by 64, 32; rank six 7, 39, 55, 23 by 16, 32; each step a hit; the actors silent:', ok2)

# 3
R = (3, 35)
rec8 = {'(7,39)': (7, 39), '(39,103)': (39, 103), '(103,71)': (103, 71), '(71,7)': (71, 7)}
ok3 = B8(*R) == 1
indep = {}
for name, (p, q) in rec8.items():
    M = table(B8, p, q, *R); shares = bool({p, q, p ^ q} & {3, 35, 32})
    if rank([p, q, 3, 35], 8) == 4: indep[name] = (M, rk2(M))
    else: ok3 &= shares
ok3 &= indep == {'(39,103)': ((0, 1, 0, 1), 1), '(71,7)': ((1, 0, 1, 0), 1)}
print('3 rank eight: R with (39,103) and (71,7) has independent grades and exactly one port (tables 0101, 1010); the other pairs share a charge:', ok3)

# 4
ok4 = (3 ^ 35) == 32 and B8(35, 3) == 1
M1 = table(B8, 103, 39, 35, 32); M2 = table(B8, 7, 71, 32, 3)
ok4 &= M1 == (1, 1, 1, 1) and M2 == (1, 1, 1, 1) and (35 ^ 32) == 3 and B8(3, 64) == 0 and B8(3, 7 ^ 71) == 0 and (7 ^ 71) == 64
print('4 one own turn of R (3 by 35 gives the resident 32) makes the tables 1111; after it R\'s line is 3, silent to the line 64:', ok4)

# 5 exact algebra on 4 wires
def lifts(phi, parents, phases):
    ws = [word_of(phi, v, k) for v, k in zip(parents, phases)]
    U = sadd(W(ws[0]), W(ws[1])); V = sadd(W(ws[2]), W(ws[3])); return ws, U, V
ok5 = True
for parents in ((35, 32, 103, 39), (32, 3, 7, 71)):
    for phases in itertools.product(range(4), repeat=4):
        ws, U, V = lifts(phi8, parents, phases)
        ok5 &= smul(U, V) == sscale(smul(V, U), -1)
    # the turns by the two lines commute on every grade
    l1, l2 = parents[0] ^ parents[1], parents[2] ^ parents[3]
    T = lambda a, g: g ^ a if B8(a, g) else g
    ok5 &= all(T(l1, T(l2, g)) == T(l2, T(l1, g)) for g in range(256))
print('5 exact: for both re-parented pairs, (x+y)(z+w) = -(z+w)(x+y) for all 256 choices of signs and phases; the turns by the lines commute on all grades:', ok5)

# 6 signed structure
Jm = [[J8[j] >> i & 1 for j in range(8)] for i in range(8)]
def q_c(c, p): return (sum(c[i] for i in range(8) if p >> i & 1) + sum(Jm[i][j] for i in range(8) for j in range(i) if p >> i & 1 and p >> j & 1)) % 2
def pauli_q(phi, v):
    x, z = phi(v); return sum(a & b for a, b in zip(x, z)) % 2  # X^x Z^z squares to (-1)^{x.z}
def word_with_square(phi, v, odd):
    """the word of grade v with square (-1)^odd: phase k with (-1)^(k + x.z) = (-1)^odd"""
    k = (odd + pauli_q(phi, v)) % 2; return word_of(phi, v, k)
declared = (1,) * 8; even = (0,) * 8
ok6 = all(q_c(declared, v) == 1 for v in (35, 32, 103, 39))
ws = [word_with_square(phi8, v, q_c(declared, v)) for v in (35, 32, 103, 39)]
ok6 &= all(square_sign(w) == 2 for w in ws)
U, V = sadd(W(ws[0]), W(ws[1])), sadd(W(ws[2]), W(ws[3]))
ok6 &= smul(U, U) == sscale(one(m8), -2) and smul(V, V) == sscale(one(m8), -2) and smul(U, V) == sscale(smul(V, U), -1)
UV = smul(U, V); ok6 &= smul(UV, UV) == sscale(one(m8), -4)  # (U V / 2)^2 = -1: quaternions
# residents even: (103, 39) mixes parity, nilpotent real lift; with i on the odd parent, it squares to 2
ok6 &= q_c(even, 103) == 0 and q_c(even, 39) == 1 and q_c(even, 35) == 0 and q_c(even, 32) == 0
w103, w39 = word_with_square(phi8, 103, 0), word_with_square(phi8, 39, 1)
Vn = sadd(W(w103), W(w39)); ok6 &= smul(Vn, Vn) == {}
Vi = sadd(W(w103), W(w39, (0, 1))); ok6 &= smul(Vi, Vi) == sscale(one(m8), 2)
print('6 declared charge: the four parents square to -1, the lifts / sqrt2 square to -1 and anticommute (quaternions, central -1); residents even: (103, 39) real lift nilpotent, with i it squares to 2:', ok6)

# 7 rank six
rec6 = {'(39,55)': (39, 55), '(23,7)': (23, 7)}
ok7 = True
for name, (p, q) in rec6.items():
    M = table(B6, p, q, *R)
    ok7 &= rank([p, q, 3, 35], 6) == 4 and M == (1, 0, 0, 1) and rk2(M) == 2
    ch1, ch2 = (p, q, p ^ q), (3, 35, 32)
    for (a, b) in itertools.permutations(ch1, 2):
        for (c, d) in itertools.permutations(ch2, 2):
            for phases in itertools.product((0, 2), repeat=2):  # signs on one parent of each side
                ws = [word_of(phi6, a, phases[0]), word_of(phi6, b), word_of(phi6, c, phases[1]), word_of(phi6, d)]
                U, V = sadd(W(ws[0]), W(ws[1])), sadd(W(ws[2]), W(ws[3]))
                ok7 &= smul(U, V) != smul(V, U) and smul(U, V) != sscale(smul(V, U), -1)
    delta = (p ^ q) ^ 32
    ok7 &= delta == 48 and all(B6(delta, v) == 0 for v in (p, q, 3, 35))
print('7 rank six: R with (39,55) and (23,7): independent grades, two ports (1001), never equal up to a sign for any parents and signs; the difference 48 is silent to all four parents:', ok7)

# 8 PairFold
ok8 = rank([1, 2, 4, 8], 8) == 4 and table(BC, 1, 2, 4, 8) == (1, 0, 0, 1) and BC(1, 2) == 1 and BC(4, 8) == 1
for (a, b) in itertools.permutations((1, 2, 3), 2):
    for (c, d) in itertools.permutations((4, 8, 12), 2):
        ws = [word_of(phiC, v) for v in (a, b, c, d)]
        U, V = sadd(W(ws[0]), W(ws[1])), sadd(W(ws[2]), W(ws[3]))
        ok8 &= smul(U, V) != smul(V, U) and smul(U, V) != sscale(smul(V, U), -1)
ok8 &= all(BC(15, v) == 0 for v in (1, 2, 4, 8))
print('8 PairFold (1,2), (4,8): independent grades, two ports (1001), never equal up to a sign; the difference 15 is silent to the four parents:', ok8)
