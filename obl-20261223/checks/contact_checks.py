# Agent-written, 2027-01-01. Checks for Contact.lean, obl/55-Contact.obl and contact/CONTACT.md (DERIVATION step 35).
# Own code, exact arithmetic: signed words i^p X^x Z^z as in .obl's `word`, and sums of words with Gaussian-rational
# coefficients (the lifts (x + y) are sums, not words). Two contacts: parents x, y (other) and z, w (other); M is the table
# of their four cross comparisons. Every line below is listed here:
#  1 the 16 tables on 3 wires: parents are questions, the relations are as stated, the four grades independent;
#  2 the criterion: (ax+by)(cz+dw) = lam (cz+dw)(ax+by) for some sign lam iff M is constant, lam = (-1)^M, all 16 sign choices;
#  3 the same iff both lines are private (each side's line silent to the other side's parents);
#  4 where the difference lives: 8 tables with the lines other (grades differ), 4 stripes (a parent's signed image differs),
#    2 checkerboards (the orders agree on every word made of the four parents, and differ on an outside word other to the
#    fusion of the two lines, a bare port of the joint side), 1111 (scalar -1), 0000 (equal); checked on all 256 words;
#  5 ports (step 32's take-off, run) = rank of M; the joint side's inner pairs and bare ports (step 33);
#  6 the lift is the parent times the quarter turn by the line, and its action on words is that of the parent and the turn;
#  7 disjoint ends of one chart: sides holding ends share exactly one port, whatever the sizes, and their line lifts commute
#    while their end lifts anticommute; sides holding only lines share no port;
#  8 one meeting from silence reaches exactly the 9 one-port tables; 1111 needs a go-between other to all four parents that
#    acts on both parents of one side; two meetings reach all 16; own turns never leave 0000;
#  9 the rooted comparison: four branch-conditioned parent meetings send the root's X to +X or -X by the constant table;
#    the branch-conditioned lift orders factor as branch-conditioned parents times unconditioned line turns; a
#    branch-conditioned quarter turn is not a turn; without the meetings the root learns nothing;
# 10 controls: the opposite-signed parent gives the same verdicts; dependent grades can make a checkerboard scalar.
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
    if L == 'lines other': ok4 &= B(lx, lz) == 1 and grades_differ
    elif L == 'stripe': ok4 &= B(lx, lz) == 0 and not grades_differ and parent_differs
    elif L == 'checkerboard':
        delta = mul(lx, lz)
        ok4 &= not span_differs and any_differs and all(B(delta, v) == 0 for v in (x, y, z, w))
        ok4 &= all((a == b) == (B(delta, g) == 0) for g in all_words(N) for a, b in [orders(g)])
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
print('7 disjoint ends: one port for all sizes 1..7 by 1..7, none between their lines; end lifts anticommute, line lifts commute:', ok7)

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
# own turns: side 1 turned by its own charges, side 2 by its own, in any order: the table stays 0000
own1 = [x, y, mul(x, y)]; own2 = [z, w, mul(z, w)]
def turn(a, g): return mul(a, g) if B(a, g) else g
for seq in itertools.product(range(6), repeat=4):
    v = [x, y, z, w]
    for s in seq:
        a = (own1 + own2)[s]
        v = [turn(a, p) if (s < 3) == (k < 2) else p for k, p in enumerate(v)]
    ok8 &= (B(v[0], v[2]), B(v[0], v[3]), B(v[1], v[2]), B(v[1], v[3])) == (0, 0, 0, 0)
print('8 meetings that keep both pairs: one from 0000 reaches exactly 0000 and the 9 one-port tables, 1111 only by a go-between other to all four acting on both; two reach all 16; a go-between other to both parents acting on one breaks the pair; own turns keep 0000:', ok8, len(reach1), len(reach2), broken)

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
# a branch-conditioned word v is three turns, by v, by the root's Z and by the meeting charge Z v: on grades, for every word
def tr(a, g): return (g[0], tuple(u ^ v for u, v in zip(g[1], a[1])), tuple(u ^ v for u, v in zip(g[2], a[2]))) if B(a, g) else g
for v in (up(fixture((1, 1, 1, 1))[0]), up(fixture((1, 1, 1, 1))[2])):
    for g in all_words(n1):
        three = tr(mul(Zr, v), tr(Zr, tr(v, g)))
        rule = mul(g, v) if B(g, Zr) else g  # X of the root picks up v ...
        rule = mul(rule, Zr) if B(g, v) and not B(g, Zr) else rule  # ... a system word other to v picks up Z
        if B(g, Zr) and B(g, v): rule = mul(rule, Zr)
        ok9 &= grade(three) == grade(rule)
# without the meetings: the root is silent to every system word, so no system step moves its X
ok9 &= all(B(Xr, up(g)) == 0 for g in all_words(N))
print('9 rooted comparison: root X -> (-1)^M X by four branch-conditioned parents; factorization holds exactly for the 2 constant tables; a branch-conditioned word is three turns (on grades); a branch-conditioned quarter turn is not a turn; no meeting, no reading:', ok9)

# 10 controls
ok10 = True
for M in PATS:
    x, y, z, w = fixture(M); xm = ((x[0] + 2) % 4, x[1], x[2])
    const = len(set(M)) == 1
    for (p, pp) in ((x, xm),):
        U1, U2, V = lift(1, p, 1, y), lift(1, pp, 1, y), lift(1, z, 1, w)
        l1 = [l for l in (1, -1) if smul(U1, V) == sscale(smul(V, U1), l)]
        l2 = [l for l in (1, -1) if smul(U2, V) == sscale(smul(V, U2), l)]
        ok10 &= l1 == l2
        ok10 &= all(mul(mul(p, g), inv(p)) == mul(mul(pp, g), inv(pp)) for g in all_words(N))
# dependent grades: x = X1, y = Z1, z = X1 X2, w = Z1 X2: the lines coincide, M is a checkerboard, yet the orders differ by a sign only
x, y, z, w = word('XII'), word('ZII'), word('XXI'), word('ZXI')
M = (B(x, z), B(x, w), B(y, z), B(y, w))
U, V = lift(1, x, 1, y), lift(1, z, 1, w)
ok10 &= M == (0, 1, 1, 0) and not indep([x, y, z, w]) and any(smul(U, V) == sscale(smul(V, U), l) for l in (1, -1))
print('10 the opposite-signed parent gives the same verdicts and the same action; dependent grades make checkerboard 0110 scalar:', ok10)
