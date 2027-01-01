# Agent-written, 2027-01-01. Checks for Contact.lean, obl/55-Contact.obl and contact/CONTACT.md (DERIVATION step 35).
# Own code, exact arithmetic: signed words i^p X^x Z^z as in .obl's `word`, and sums of words with Gaussian-rational
# coefficients (the lifts (x + y) are sums, not words). Two contacts: parents x, y (other) and z, w (other); M is the table
# of their four cross comparisons. Every line below is listed here:
#  1 the 16 tables on 3 wires: parents are questions, the relations are as stated, the four grades independent;
#  2 the criterion: (ax+by)(cz+dw) = lam (cz+dw)(ax+by) for some sign lam iff M is constant, lam = (-1)^M, all 16 sign choices;
#  3 the same iff both lines are private (each side's line silent to the other side's parents);
#  4 where the difference lives: 8 tables with the lines other (grades differ), 4 stripes (grades agree on all 64 words, a
#    parent's signed image differs),
#    2 checkerboards (the orders agree on every word made of the four parents, and differ on an outside word other to the
#    fusion of the two lines, a bare port of the joint side; there (x+y)(z+w) = c (z+w)(x+y) times that fusion), 1111
#    (scalar -1), 0000 (equal); checked on all 64 words of three wires;
#  5 ports (step 32's take-off, run) = rank of M; the joint side's inner pairs and bare ports (step 33);
#  6 the lift is the parent times the quarter turn by the line, and its action on words is that of the parent and the turn;
#  7 disjoint ends of one chart: sides holding ends share exactly one port, for every pair of sizes that fits in 8 ends, and
#    their end lifts anticommute (one pair) while lifts made of lines commute (one pair; in general by the port count 0);
#    sides holding only lines share no port;
#  8 meetings (a go-between acts on the parents of side 1 it is other to, and not on side 2): one from silence reaches exactly 0000 and the 9 one-port tables; in one meeting 1111 needs a go-between other to
#    all four parents acting on both; a go-between other to both parents breaks the pair iff it acts on one; two meetings
#    reach all 16, and 1111 also without a go-between other to all four; by construction, a turn by b on everything and
#    own turns keep 0000;
#  9 the rooted comparison: branch-conditioned x, z, x, z send the root's X to +X or -X by the constant table, and so do
#    x twice with z in both branches (one contact is enough); the branch-conditioned lift orders factor as
#    branch-conditioned parents times unconditioned line turns; a branch-conditioned word v is exactly three signed quarter
#    turns (by Z v with minus, by v, by Z), with signs, for every v the program uses (x, -x and both z); the general
#    identity (1 + iZ)(1 + iv)(1 - iZv) = (1 + i)((1 + Z) + (1 - Z) v) is Contact.lean's three_turns; a branch-conditioned quarter turn is not a turn; a root that never
#    meets is silent by construction, and both orders leave its X as it is;
# 10 controls: the reading depends only on comparisons, so the substituted source -x gives the same reading (it cannot be
#    told apart); the lift's own action does change; dependent grades can make a checkerboard scalar;
# 11 what the table depends on: each side may take any two of its three charges as parents, and turning one parent by the
#    other reaches all 24 signed ordered pairs. The number of ports between the two contacts never changes; silent contacts
#    always give 0000; each of the 9 one-port tables can become 1111, and then the orders differ by -1; with two ports (the
#    fixtures have independent grades, so the lines always differ in grade) no choice makes the orders equal up to a sign.
#    On ends of one chart the table is (parents of side 1 odd or not) x (parents of side 2 odd or not), for all 6,050
#    disjoint pairs of sets of ends, so 1111 needs all four parents odd;
# 12 the criterion needs only that the two lines have different grades: on all contacts on 2 wires (one sign per parent;
#    line 2 has the signs), it fails only when the lines have the same grade (equal, or opposite in sign), and then the
#    orders are always equal up to a sign; example x = X, y = Z, z = XX, w = -ZX: lines opposite, table 0110, two ports, and
#    the orders differ by -1;
# 13 all 112,896 ordered pairs of contacts on three wires (a contact: a plane of three charges, any two as parents), lift
#    products computed: a -1 for some choice of parents (and signs) exactly when the contacts share one port, or share a
#    charge (which forces two ports); with independent grades, exactly with one port.
import itertools
from fractions import Fraction as Fr

N = 3  # system wires; the root, when used, is wire N
def word(s):
    """A letter string as in .obl's `word`: X, Z, J = XZ, Y = iXZ, I; optional leading sign. Returns (p, x, z)."""
    p = 0
    if s[0] in '+-':
        p = 2 if s[0] == '-' else 0; s = s[1:]
    x = []; z = []
    for c in s:
        x.append(1 if c in 'XJY' else 0); z.append(1 if c in 'ZJY' else 0)
        if c == 'Y': p += 1
    return (p % 4, tuple(x), tuple(z))
def mul(a, b):
    pa, xa, za = a; pb, xb, zb = b
    return ((pa + pb + 2 * sum(u * v for u, v in zip(za, xb))) % 4,
            tuple(u ^ v for u, v in zip(xa, xb)), tuple(u ^ v for u, v in zip(za, zb)))
def inv(a):
    p, x, z = a
    r = (0, x, z); sq = mul(r, r)  # X^x Z^z squared is a sign
    return (((-p) + sq[0]) % 4, x, z)
def B(a, b):
    return (sum(u * v for u, v in zip(a[1], b[2])) + sum(u * v for u, v in zip(a[2], b[1]))) % 2
def grade(a): return a[1] + a[2]
def scalar(a): return not any(a[1]) and not any(a[2])
I4 = [(1, 0), (0, 1), (-1, 0), (0, -1)]  # i^p as Gaussian integers
# sums of words: dict grade -> Gaussian rational (re, im); a word's phase goes into the coefficient
def S(*terms):
    out = {}
    for c, w in terms:
        re, im = I4[w[0]]; cr, ci = c
        k = (w[1], w[2]); o = out.get(k, (Fr(0), Fr(0)))
        out[k] = (o[0] + cr * re - ci * im, o[1] + cr * im + ci * re)
    return {k: v for k, v in out.items() if v != (0, 0)}
def one(n): return S(((Fr(1), Fr(0)), (0, (0,) * n, (0,) * n)))
def smul(A, Bs):
    out = {}
    for (xa, za), (ar, ai) in A.items():
        for (xb, zb), (br, bi) in Bs.items():
            p, x, z = mul((0, xa, za), (0, xb, zb)); re, im = I4[p]
            cr, ci = ar * br - ai * bi, ar * bi + ai * br
            o = out.get((x, z), (Fr(0), Fr(0))); out[(x, z)] = (o[0] + cr * re - ci * im, o[1] + cr * im + ci * re)
    return {k: v for k, v in out.items() if v != (0, 0)}
def sadd(A, Bs, s=1):
    out = dict(A)
    for k, (r, i) in Bs.items():
        o = out.get(k, (Fr(0), Fr(0))); out[k] = (o[0] + s * r, o[1] + s * i)
    return {k: v for k, v in out.items() if v != (0, 0)}
def sscale(A, c): return {k: (v[0] * c, v[1] * c) for k, v in A.items()}
def W(w, c=1): return S(((Fr(c), Fr(0)), w))
def lift(a, p, b, q): return sadd(W(p, a), W(q, b))  # unnormalized: a p + b q, squares to 2
def act(U, g):
    """signed action of an unnormalized lift (U^2 = 2) on a word g, as a sum"""
    return sscale(smul(smul(U, W(g)), U), Fr(1, 2))
def as_word(A, n):
    """the sum as a signed word, or None if it is not one"""
    if len(A) != 1: return None
    (x, z), (r, i) = next(iter(A.items()))
    for p, (re, im) in enumerate(I4):
        if (r, i) == (re, im): return (p, x, z)
    return None
pad = lambda s, n: s + 'I' * (n - len(s))
def all_words(n):
    """every question on n wires, one per grade: i^k X^x Z^z with k the number of wires holding both, so it squares to +1"""
    for xs in itertools.product((0, 1), repeat=n):
        for zs in itertools.product((0, 1), repeat=n): yield (sum(u & v for u, v in zip(xs, zs)) % 4, xs, zs)
def rank2(M):
    m11, m12, m21, m22 = M
    if not any(M): return 0
    return 2 if (m11 & m22) ^ (m12 & m21) else 1
P1 = {(0, 0): 'I', (1, 0): 'Z', (0, 1): 'X', (1, 1): 'Y'}  # wire-1 letter with given (other to X, other to Z)
def fixture(M):
    """the 3-wire table for M: x = X, y = Z on wire 1; z, w carry the wire-1 letters of M's columns, X and Z on wire 2,
    and on wire 3 a correction so that z, w are other"""
    m11, m12, m21, m22 = M
    pz, pw = P1[(m11, m21)], P1[(m12, m22)]
    b = B(word(pz), word(pw))
    x, y = word('XII'), word('ZII')
    z = word(pz + 'X' + ('X' if b else 'I')); w = word(pw + 'Z' + ('Z' if b else 'I'))
    return x, y, z, w
PATS = list(itertools.product((0, 1), repeat=4))
def indep(vs):
    """binary independence of grades by elimination"""
    rows = [list(grade(v)) for v in vs]; r = 0; cols = len(rows[0])
    for c in range(cols):
        piv = next((i for i in range(r, len(rows)) if rows[i][c]), None)
        if piv is None: continue
        rows[r], rows[piv] = rows[piv], rows[r]
        for i in range(len(rows)):
            if i != r and rows[i][c]: rows[i] = [u ^ v for u, v in zip(rows[i], rows[r])]
        r += 1
    return r == len(vs)
def level(M):
    m11, m12, m21, m22 = M
    if (m11 + m12 + m21 + m22) % 2: return 'lines other'
    if len(set(M)) > 1: return 'checkerboard' if m11 == m22 and m12 == m21 else 'stripe'
    return 'scalar -1' if m11 else 'equal'

# 1 the fixtures
ok1 = True
for M in PATS:
    x, y, z, w = fixture(M)
    ok1 &= all(mul(v, v) == word('III') for v in (x, y, z, w)) and B(x, y) == 1 and B(z, w) == 1
    ok1 &= (B(x, z), B(x, w), B(y, z), B(y, w)) == M and indep([x, y, z, w])
print('1 the 16 tables on 3 wires: questions, relations as stated, four grades independent:', ok1)

# 2 and 3 the criterion, and lines private
ok2 = ok3 = True
for M in PATS:
    x, y, z, w = fixture(M)
    const = len(set(M)) == 1
    for a, b, c, d in itertools.product((1, -1), repeat=4):
        U, V = lift(a, x, b, y), lift(c, z, d, w); UV, VU = smul(U, V), smul(V, U)
        lams = [l for l in (1, -1) if UV == sscale(VU, l)]
        ok2 &= (lams == [(-1) ** M[0]]) if const else (lams == [])
    lx, lz = mul(x, y), mul(z, w)
    private = B(lx, z) == B(lx, w) == B(lz, x) == B(lz, y) == 0
    ok3 &= private == const
print('2 (ax+by)(cz+dw) = lam (cz+dw)(ax+by) iff M constant, lam = (-1)^M, all 16 sign choices:', ok2)
print('3 the same iff both lines are private:', ok3)

# 4 where the difference lives
count = {}; ok4 = True
for M in PATS:
    x, y, z, w = fixture(M); L = level(M); count[L] = count.get(L, 0) + 1
    U, V = lift(1, x, 1, y), lift(1, z, 1, w)
    lx, lz = mul(x, y), mul(z, w)
    # the generated algebra of the four parents: all products of subsets
    span = []
    for bits in itertools.product((0, 1), repeat=4):
        g = word('III')
        for bb, v in zip(bits, (x, y, z, w)):
            if bb: g = mul(g, v)
        span.append(g)
    def orders(g):
        A, Bq = act(U, as_word(act(V, g), N)), act(V, as_word(act(U, g), N))
        return as_word(A, N), as_word(Bq, N)
    grades_differ = any(grade(a) != grade(b) for a, b in (orders(g) for g in (x, y, z, w)))
    parent_differs = any(a != b for a, b in (orders(g) for g in (x, y, z, w)))
    span_differs = any(a != b for a, b in (orders(g) for g in span))
    any_differs = any(a != b for a, b in (orders(g) for g in all_words(N)))
    UV, VU = smul(U, V), smul(V, U)
    all_grades_same = all(grade(a) == grade(b) for a, b in (orders(g) for g in all_words(N)))
    if L == 'lines other': ok4 &= B(lx, lz) == 1 and grades_differ
    elif L == 'stripe': ok4 &= B(lx, lz) == 0 and all_grades_same and parent_differs
    elif L == 'checkerboard':
        delta = mul(lx, lz)
        ok4 &= not span_differs and any_differs and all(B(delta, v) == 0 for v in (x, y, z, w))
        ok4 &= all((a == b) == (B(delta, g) == 0) for g in all_words(N) for a, b in [orders(g)])
        cs = [c for c in (1, -1) if UV == sscale(smul(VU, W(delta)), c)]
        ok4 &= cs == [(-1) if M == (0, 1, 1, 0) else 1]
    elif L == 'scalar -1': ok4 &= not any_differs and UV == sscale(VU, -1)
    else: ok4 &= UV == VU
print('4 where the two orders differ: counts', dict(sorted(count.items())), 'each as stated, on all', 4 ** N, 'words:', ok4 and count == {'lines other': 8, 'stripe': 4, 'checkerboard': 2, 'scalar -1': 1, 'equal': 1})

# 5 ports (step 32) and the joint side (step 33)
def take_off_run(A, Bs, order_seed=0):
    """step 32: take off a port (a of A, b of B other), change the rest, repeat; returns the number taken off"""
    A, Bs = list(A), list(Bs); n = 0
    while True:
        pairs = [(i, j) for i in range(len(A)) for j in range(len(Bs)) if B(A[i], Bs[j])]
        if not pairs: return n
        i, j = pairs[order_seed % len(pairs)]; a, b = A.pop(i), Bs.pop(j)
        A = [mul(c, a) if B(c, b) else c for c in A]; Bs = [mul(c, b) if B(a, c) else c for c in Bs]; n += 1
def gram_rank(vs):
    n = len(vs); G = [[B(u, v) for v in vs] for u in vs]; r = 0
    for c in range(n):
        piv = next((i for i in range(r, n) if G[i][c]), None)
        if piv is None: continue
        G[r], G[piv] = G[piv], G[r]
        for i in range(n):
            if i != r and G[i][c]: G[i] = [u ^ v for u, v in zip(G[i], G[r])]
        r += 1
    return r
ok5 = True; joint = {}
for M in PATS:
    x, y, z, w = fixture(M)
    ok5 &= all(take_off_run([x, y], [z, w], s) == rank2(M) for s in range(4))
    r = gram_rank([x, y, z, w]); key = (r // 2, 4 - r); joint[key] = joint.get(key, 0) + 1
    det = (M[0] & M[3]) ^ (M[1] & M[2])
    ok5 &= key == ((1, 2) if det else (2, 0))
print('5 ports (step 32, any order) = rank of M; joint side (inner pairs, bare ports):', dict(sorted(joint.items())), ok5)

# 6 the lift is the parent times the quarter turn by the line
ok6 = True
for M in PATS:
    x, y, z, w = fixture(M)
    for (p, q) in ((x, y), (z, w)):
        L = mul(p, q)
        ok6 &= mul(L, L) == (2, (0,) * N, (0,) * N)  # the line squares to -1: a turn, not a reading
        ok6 &= lift(1, p, 1, q) == smul(W(p), sadd(one(N), W(L)))
        for g in all_words(N):
            turned = mul(L, g) if B(L, g) else g  # the signed quarter turn by the line
            ok6 &= as_word(act(lift(1, p, 1, q), g), N) == mul(mul(p, turned), inv(p))
print('6 lift = parent (1 + line); its action on all words = the parent after the signed turn by the line:', ok6)

# 7 disjoint ends of one chart
def ends(n):
    """2n mutually other ends on n wires (Jordan-Wigner)"""
    out = []
    for k in range(n):
        out.append(word('Z' * k + 'X' + 'I' * (n - k - 1))); out.append(word('Z' * k + 'Y' + 'I' * (n - k - 1)))
    return out
E = ends(4); ok7 = all(B(a, b) == 1 for a, b in itertools.combinations(E, 2))
for k1 in range(1, 8):
    for k2 in range(1, 9 - k1):
        A, Bs = E[:k1], E[k1:k1 + k2]
        ok7 &= all(take_off_run(A, Bs, s) == 1 for s in range(3))
        lines_A = [mul(A[0], a) for a in A[1:]]; lines_B = [mul(Bs[0], b) for b in Bs[1:]]
        ok7 &= take_off_run(lines_A, lines_B) == 0
e = E; Ue, Ve = lift(1, e[0], 1, e[1]), lift(1, e[2], 1, e[3])
ok7 &= smul(Ue, Ve) == sscale(smul(Ve, Ue), -1)
h = lambda a, b: mul((1, (0,) * 4, (0,) * 4), mul(a, b))  # i a b: the line made a question
la, la2, lb, lb2 = h(e[0], e[1]), h(e[0], e[2]), h(e[4], e[5]), h(e[4], e[6])
ok7 &= B(la, la2) == 1 and B(lb, lb2) == 1 and mul(la, la)[0] == 0
ok7 &= smul(lift(1, la, 1, la2), lift(1, lb, 1, lb2)) == smul(lift(1, lb, 1, lb2), lift(1, la, 1, la2))
print('7 disjoint ends: one port for every pair of sizes that fits in 8 ends, none between their lines; end lifts anticommute, line lifts commute:', ok7)

# 8 meetings
ok8 = True; reach1 = set(); broken = 0
x, y, z, w = fixture((0, 0, 0, 0))
for b in all_words(N):
    bw = b
    for Sx, Sy in itertools.product((0, 1), repeat=2):
        if (Sx and not B(bw, x)) or (Sy and not B(bw, y)): continue  # b acts only on what it is other to
        x1 = mul((1, (0,) * N, (0,) * N), mul(x, bw)) if Sx else x
        y1 = mul((1, (0,) * N, (0,) * N), mul(y, bw)) if Sy else y
        ok8 &= mul(x1, x1) == word('III') and mul(y1, y1) == word('III')
        if B(x1, y1) == 0:  # a go-between other to both parents that acts on one only: the pair goes silent (step 33)
            broken += 1; ok8 &= Sx != Sy and B(bw, x) == B(bw, y) == 1; continue
        if Sx != Sy and B(bw, x) == B(bw, y) == 1: ok8 = False  # the converse: it must have broken
        M1 = (B(x1, z), B(x1, w), B(y1, z), B(y1, w)); reach1.add(M1)
        if M1 == (1, 1, 1, 1): ok8 &= Sx and Sy and all(B(bw, v) for v in (x, y, z, w))
ok8 &= reach1 == {M for M in PATS if rank2(M) <= 1} and broken > 0
reach2 = set()
for b1, b2 in itertools.product(list(all_words(N)), repeat=2):
    for S1 in itertools.product((0, 1), repeat=2):
        for S2 in itertools.product((0, 1), repeat=2):
            v = [x, y]; kept = True
            for bb, Ss in ((b1, S1), (b2, S2)):
                v = [mul((1, (0,) * N, (0,) * N), mul(p, bb)) if s and B(bb, p) else p for p, s in zip(v, Ss)]
                kept &= B(v[0], v[1]) == 1
            if kept: reach2.add((B(v[0], z), B(v[0], w), B(v[1], z), B(v[1], w)))
ok8 &= reach2 == set(PATS)
# 1111 in two meetings, neither go-between other to all four parents when it acts
b1, b2 = word('ZYI'), word('YYI')
v = [mul((1, (0,) * N, (0,) * N), mul(x, b1)), y]
ok8 &= not all(B(b1, p) for p in (x, y, z, w)) and B(v[0], v[1]) == 1
ok8 &= not all(B(b2, p) for p in (v[0], v[1], z, w))
v = [mul((1, (0,) * N, (0,) * N), mul(p, b2)) if B(b2, p) else p for p in v]
ok8 &= B(v[0], v[1]) == 1 and (B(v[0], z), B(v[0], w), B(v[1], z), B(v[1], w)) == (1, 1, 1, 1)
# a turn by b on everything (both sides) keeps every comparison: no port
bb = word('YYI'); tb = lambda g: mul((1, (0,) * N, (0,) * N), mul(bb, g)) if B(bb, g) else g
ok8 &= all(B(tb(a), tb(c)) == B(a, c) for a in (x, y) for c in (z, w))
# own turns: side 1 turned by its own charges, side 2 by its own, in any order: the table stays 0000
own1 = [x, y, mul(x, y)]; own2 = [z, w, mul(z, w)]
def turn(a, g): return mul(a, g) if B(a, g) else g
for seq in itertools.product(range(6), repeat=4):
    v = [x, y, z, w]
    for s in seq:
        a = (own1 + own2)[s]
        v = [turn(a, p) if (s < 3) == (k < 2) else p for k, p in enumerate(v)]
    ok8 &= (B(v[0], v[2]), B(v[0], v[3]), B(v[1], v[2]), B(v[1], v[3])) == (0, 0, 0, 0)
print('8 meetings that keep both pairs: one from 0000 reaches exactly 0000 and the 9 one-port tables; in one meeting with no own turns after it, 1111 needs a go-between other to all four acting on both; other to both parents, it breaks the pair iff it acts on one; two reach all 16, and 1111 also without an all-four go-between; by construction a turn on everything and own turns keep 0000:', ok8, len(reach1), len(reach2), broken)

# 9 the rooted comparison (root = wire N of N+1)
def up(v): return (v[0], v[1] + (0,), v[2] + (0,))
n1 = N + 1
Xr, Zr = word('IIIX'), word('IIIZ')
P0 = sscale(sadd(one(n1), W(Zr)), Fr(1, 2)); P1s = sscale(sadd(one(n1), W(Zr), -1), Fr(1, 2))
def ctrl(Wsum): return sadd(P0, smul(P1s, Wsum))  # Wsum acts in branch 1
def conj(C, Cd, A): return smul(smul(C, A), Cd)
ok9 = True
for M in PATS:
    x, y, z, w = (up(v) for v in fixture(M))
    if len(set(M)) == 1:
        p, q = x, z
        C = [ctrl(W(p)), ctrl(W(q)), ctrl(W(p)), ctrl(W(q))]
        A = W(Xr)
        for c in C: A = conj(c, c, A)  # each branch-conditioned parent is its own inverse
        ok9 &= A == W(Xr, (-1) ** M[0])
        A = W(Xr)
        for c in [ctrl(W(p)), W(q), ctrl(W(p)), W(q)]: A = conj(c, c, A)  # one contact is enough
        ok9 &= A == W(Xr, (-1) ** M[0])
        Uu, Vv = lift(1, x, 1, y), lift(1, z, 1, w)  # a root that never meets: both orders leave its X as it is
        ok9 &= sscale(smul(smul(smul(Uu, Vv), W(Xr)), smul(Vv, Uu)), Fr(1, 4)) == W(Xr) == sscale(smul(smul(smul(Vv, Uu), W(Xr)), smul(Uu, Vv)), Fr(1, 4))
        # branch-conditioned lift orders = branch-conditioned parents times unconditioned line turns
        U, V = lift(1, x, 1, y), lift(1, z, 1, w); Lx, Lz = mul(x, y), mul(z, w)
        left = sadd(smul(P0, smul(U, V)), smul(P1s, smul(V, U)))
        right = smul(sadd(smul(P0, W(mul(p, q))), smul(P1s, W(mul(q, p)))), smul(sadd(one(n1), W(Lx)), sadd(one(n1), W(Lz))))
        ok9 &= left == right
    else:
        U, V = lift(1, x, 1, y), lift(1, z, 1, w); Lx, Lz = mul(x, y), mul(z, w)
        left = sadd(smul(P0, smul(U, V)), smul(P1s, smul(V, U)))
        right = smul(sadd(smul(P0, W(mul(x, z))), smul(P1s, W(mul(z, x)))), smul(sadd(one(n1), W(Lx)), sadd(one(n1), W(Lz))))
        ok9 &= left != right
# a branch-conditioned quarter turn is not a turn: it sends the root's X to a sum of two grades
x, y, z, w = (up(v) for v in fixture((1, 1, 1, 1)))
Q = sadd(one(n1), W(mul(x, y)))  # sqrt 2 times the quarter turn by the line, and its reverse
Qd = sadd(one(n1), W(mul(x, y)), -1)
ok9 &= smul(Q, Qd) == sscale(one(n1), 2)
# C = P0 + P1 Q / sqrt 2 sends X_r to X_r (P0 Q + P1 Qd) / sqrt 2, since X_r P0 = P1 X_r; here sqrt 2 times that image:
img = smul(W(Xr), sadd(smul(P0, Q), smul(P1s, Qd)))
ok9 &= as_word(img, n1) is None and img == sadd(W(Xr), W(mul(Xr, mul(Zr, mul(x, y)))))
# a branch-conditioned word v is exactly three signed quarter turns, with signs: T = (1 + i Z)(1 + i v)(1 - i Z v), and
# T g T^dagger / 8 = C_v g C_v for every word g of four wires
def Rq(m, sg): return sadd(one(n1), S(((Fr(0), Fr(sg)), m)))
xq = up(fixture((1, 1, 1, 1))[0])
for v in (xq, ((xq[0] + 2) % 4, xq[1], xq[2]), up(fixture((0, 0, 0, 0))[2]), up(fixture((1, 1, 1, 1))[2])):  # x, -x, both z
    T = smul(smul(Rq(Zr, 1), Rq(v, 1)), Rq(mul(Zr, v), -1)); Td = smul(smul(Rq(mul(Zr, v), 1), Rq(v, -1)), Rq(Zr, -1))
    Cv = ctrl(W(v))
    ok9 &= all(sscale(smul(smul(T, W(g)), Td), Fr(1, 8)) == smul(smul(Cv, W(g)), Cv) for g in all_words(n1))
# without the meetings: the root is silent to every system word, so no system step moves its X
ok9 &= all(B(Xr, up(g)) == 0 for g in all_words(N))
print('9 rooted comparison: root X -> (-1)^M X by branch-conditioned x, z, x, z, and by x twice with z in both branches; factorization exact for the 2 constant tables only; a branch-conditioned word is exactly three signed quarter turns; a branch-conditioned quarter turn is not a turn; a root that never meets keeps its X under both orders:', ok9)

# 10 controls
ok10 = True
for M in ((0, 0, 0, 0), (1, 1, 1, 1)):
    x, y, z, w = (up(v) for v in fixture(M)); xm = ((x[0] + 2) % 4, x[1], x[2])
    reads = []
    for p in (x, xm):
        A = W(Xr)
        for c in [ctrl(W(p)), W(z), ctrl(W(p)), W(z)]: A = conj(c, c, A)
        reads.append(A)
    ok10 &= reads[0] == reads[1] == W(Xr, (-1) ** M[0])  # the substitute -x: the same reading
    ok10 &= as_word(act(lift(1, x, 1, y), x), n1) != as_word(act(lift(1, xm, 1, y), x), n1)  # but the lift's action differs
# dependent grades: x = X1, y = Z1, z = X1 X2, w = Z1 X2: the lines coincide, M is a checkerboard, yet the orders are equal up to a sign
x, y, z, w = word('XII'), word('ZII'), word('XXI'), word('ZXI')
M = (B(x, z), B(x, w), B(y, z), B(y, w))
U, V = lift(1, x, 1, y), lift(1, z, 1, w)
ok10 &= M == (0, 1, 1, 0) and not indep([x, y, z, w]) and any(smul(U, V) == sscale(smul(V, U), l) for l in (1, -1))
print('10 the substituted source -x gives the same root reading, though the lift acts differently; equal lines make checkerboard 0110 scalar:', ok10)

# 11 what the table depends on
def reparents(p, q):
    ch = [p, q, mul((1, (0,) * len(p[1]), (0,) * len(p[1])), mul(p, q))]  # i p q, a question when p, q are other
    return list(itertools.permutations(ch, 2))
ok11 = True; seen = {0: set(), 1: set(), 2: set()}
for M in PATS:
    x, y, z, w = fixture(M); r = rank2(M)
    for a, b in reparents(x, y):
        for c, d in reparents(z, w):
            ok11 &= B(a, b) == 1 and B(c, d) == 1 and mul(a, a) == word('III') and mul(c, c) == word('III')
            t = (B(a, c), B(a, d), B(b, c), B(b, d)); seen[r].add(t); ok11 &= rank2(t) == r
ok11 &= seen[0] == {(0, 0, 0, 0)} and not any(len(set(t)) == 1 for t in seen[2])
# per table: each one-port table can become 1111, and then the orders differ by -1; two ports: the orders are never equal up to a sign
for M in PATS:
    x, y, z, w = fixture(M); r = rank2(M); minus = prop = False
    for a, b in reparents(x, y):
        for c, d in reparents(z, w):
            UV, VU = smul(lift(1, a, 1, b), lift(1, c, 1, d)), smul(lift(1, c, 1, d), lift(1, a, 1, b))
            if UV == sscale(VU, -1): minus = True
            if UV == VU or UV == sscale(VU, -1): prop = True
    ok11 &= (minus if r == 1 else not minus) and (not prop if r == 2 else True)
# turning one parent by the other reaches every choice: all 24 signed ordered pairs of the three charges
x, y = fixture((1, 0, 0, 1))[:2]
def tq(a, g): return mul((1, (0,) * N, (0,) * N), mul(a, g)) if B(a, g) else g
reach = set(); frontier = [(x, y)]
while frontier:
    a, b = frontier.pop()
    if (a, b) in reach: continue
    reach.add((a, b)); frontier += [(tq(b, a), b), (a, tq(a, b))]  # turns only
ok11 &= len(reach) == 24
# the go-between ZZI makes 1000 from 0000 (other to x and z only); own turns then make 1111
x, y, z, w = fixture((0, 0, 0, 0)); bz = word('ZZI'); i_ = (1, (0,) * N, (0,) * N)
x1 = mul(i_, mul(x, bz)); ok11 &= (B(x1, z), B(x1, w), B(y, z), B(y, w)) == (1, 0, 0, 0)
y1 = mul(i_, mul(x1, y)); w1 = mul(i_, mul(z, w))  # y turned by x1, w turned by z
ok11 &= B(x1, y1) == 1 and B(z, w1) == 1 and (B(x1, z), B(x1, w1), B(y1, z), B(y1, w1)) == (1, 1, 1, 1)
# ends of one chart: the table is parity x parity
E8 = ends(4); odd = lambda S_: len(S_) % 2
def prod(S_):
    g = word('IIII')
    for k in S_: g = mul(g, E8[k])
    return g  # a product of ends; its phase does not change any comparison
npairs = 0
for lab in itertools.product((0, 1, 2), repeat=8):  # each end: on side 1, on side 2, or on neither
    SA = [k for k in range(8) if lab[k] == 1]; SB = [k for k in range(8) if lab[k] == 2]
    if SA and SB: npairs += 1; ok11 &= B(prod(SA), prod(SB)) == (odd(SA) & odd(SB))
ok11 &= npairs == 6050
print('11 re-parenting (all 24 signed pairs reached by turns of one parent by the other alone) keeps the number of ports; 0 ports: always 0000; each 1-port table can become 1111, orders -1 (also by own turns after a meeting with ZZI); 2 ports: never constant, orders never equal up to a sign; on ends parity x parity, all 6050 pairs of sets:', ok11, {r: len(v) for r, v in seen.items()})

# 12 distinct lines suffice
n = 2
Q = [(sum(a & b for a, b in zip(xs, zs)) % 4, xs, zs) for xs in itertools.product((0, 1), repeat=n) for zs in itertools.product((0, 1), repeat=n) if any(xs) or any(zs)]
pairs = [(a, b) for a in Q for b in Q if B(a, b) == 1]
tot = fail = fail_distinct = same = same_prop = opp = 0
for x, y in pairs:
    for z, w in pairs:
        tot += 1; M = (B(x, z), B(x, w), B(y, z), B(y, w))
        U, V = lift(1, x, 1, y), lift(1, z, 1, w); UV, VU = smul(U, V), smul(V, U)
        prop = any(UV == sscale(VU, l) for l in (1, -1))
        if grade(mul(x, y)) == grade(mul(z, w)):
            same += 1; same_prop += prop; opp += mul(x, y) != mul(z, w)
        if prop != (len(set(M)) == 1):
            fail += 1; fail_distinct += grade(mul(x, y)) != grade(mul(z, w))
ok12 = fail > 0 and fail_distinct == 0 and same == same_prop == fail and 0 < opp < same
x, y, z, w = word('XI'), word('ZI'), word('XX'), word('-ZX')  # opposite lines, two ports, orders differ by -1
M = (B(x, z), B(x, w), B(y, z), B(y, w))
ok12 &= mul(x, y) == ((mul(z, w)[0] + 2) % 4, mul(z, w)[1], mul(z, w)[2]) and M == (0, 1, 1, 0) and rank2(M) == 2
ok12 &= smul(lift(1, x, 1, y), lift(1, z, 1, w)) == sscale(smul(lift(1, z, 1, w), lift(1, x, 1, y)), -1)
print('12 all', tot, 'contacts on 2 wires, one sign per parent: the criterion fails on', fail, 'of them, on', fail_distinct, 'with lines of different grade; all', same, 'with lines of one grade (', opp, 'opposite) have orders equal up to a sign; opposite lines give -1 with two ports:', ok12)

n13 = 3
pc = lambda v: bin(v).count('1')
def q13(x, z): return (pc(x & z) % 4, x, z)  # the question of this grade
def m13(a, b): return ((a[0] + b[0] + 2 * pc(a[2] & b[1])) % 4, a[1] ^ b[1], a[2] ^ b[2])
def B13(a, b): return (pc(a[1] & b[2]) + pc(a[2] & b[1])) % 2
I13 = [1, 1j, -1, -1j]
grades13 = [(x, z) for x in range(8) for z in range(8) if x or z]
planes = set()
for (x1, z1), (x2, z2) in itertools.combinations(grades13, 2):
    a, b = q13(x1, z1), q13(x2, z2)
    if B13(a, b): planes.add(frozenset({(x1, z1), (x2, z2), (x1 ^ x2, z1 ^ z2)}))
planes = sorted(tuple(sorted(p)) for p in planes)
ok13 = all(m13(q13(*g), q13(*g)) == (0, 0, 0) for p in planes for g in p)  # every charge used is a question
def lift_prod(p, q, r, s):
    out = {}
    for u in (p, q):
        for v in (r, s):
            w = m13(u, v); k = (w[1], w[2]); out[k] = out.get(k, 0) + I13[w[0]]
    return {k: c for k, c in out.items() if c != 0}
def rank13(P, Q):
    rows = [[B13(q13(*g), q13(*h)) for h in Q[:2]] for g in P[:2]]
    if not any(rows[0] + rows[1]): return 0
    return 2 if (rows[0][0] & rows[1][1]) ^ (rows[0][1] & rows[1][0]) else 1
tally = {}
for P in planes:
    for Q in planes:
        share = bool(set(P) & set(Q)); r = rank13(P, Q)
        # with independent grades no charge is shared, so the lines have different grades for every choice of parents; then the
        # four products have four grades, and whether the orders are equal up to a sign depends on the comparisons only (line 12)
        signs = (1, -1) if share else (1,)
        minus = False
        for a, b in itertools.combinations(P, 2):
            for c, d in itertools.combinations(Q, 2):
                for sa, sc in itertools.product(signs, signs):
                    pa, pb, pc_, pd = q13(*a), q13(*b), q13(*c), q13(*d)
                    if sa < 0: pa = ((pa[0] + 2) % 4, pa[1], pa[2])
                    if sc < 0: pc_ = ((pc_[0] + 2) % 4, pc_[1], pc_[2])
                    UV, VU = lift_prod(pa, pb, pc_, pd), lift_prod(pc_, pd, pa, pb)
                    if UV == {k: -v for k, v in VU.items()}: minus = True
        key = (share, r); tally.setdefault(key, [0, 0]); tally[key][0] += 1; tally[key][1] += minus
ok13 &= len(planes) == 336 and sum(v[0] for v in tally.values()) == 112896
ok13 &= tally[(False, 0)][1] == 0 and tally[(False, 1)][1] == tally[(False, 1)][0] and tally[(False, 2)][1] == 0
ok13 &= all(k[1] == 2 and v[1] == v[0] for k, v in tally.items() if k[0])
print('13 all 112896 ordered pairs of contacts on three wires, products computed: a -1 for some choice of parents exactly with one port or a shared charge (which forces two ports):', ok13,
      {('shares a charge' if k[0] else 'independent') + f', {k[1]} ports': v for k, v in sorted(tally.items())})
