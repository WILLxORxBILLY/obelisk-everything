"""Checks of the Beal session's symplectic results, Dec 21, UI about 6:44 to 7:16 AM (my own script; reads nothing from
the collection). Sources: 5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!
01-previous/Beal-arc.md (B00 to B02, B11, B13) and 5-conversations/20261222-codex-recovery-additions/new-in-1.69GB-version.zip!
12-sprint30h/Beal-native-rate-fill-ins.md (G00503); reconstructions from screen recordings, cited by line.
Vectors are bit masks; T_a(x) = x + B(a,x) a is the F18 turn (a transvection)."""
import itertools
from collections import deque
ok_all = True
def report(name, ok):
    global ok_all; ok_all &= ok; print(f"{name}: {ok}")
def make_B(n, pairs):
    G = [[0] * n for _ in range(n)]
    for i, j in pairs: G[i][j] = G[j][i] = 1
    def B(x, y): return sum(G[i][j] for i in range(n) for j in range(n) if x >> i & 1 and y >> j & 1) % 2
    return B
def T(B, a, x): return x ^ a if B(a, x) else x
def rank(vs):
    basis = []
    for v in vs:
        for b in basis: v = min(v, v ^ b)
        if v: basis.append(v)
    return len(basis)
# ---- B00, line 21: a positive pair a, b: turns of order 2 permuting a, b, a+b, product of order 3 ----
B2 = make_B(2, [(0, 1)])
a, b = 1, 2
perm = lambda f: tuple(f(v) for v in (a, b, a ^ b))
Ta = lambda v: T(B2, a, v); Tb = lambda v: T(B2, b, v)
def order(f):
    k, cur = 1, f
    while any(cur(v) != v for v in range(4)):
        k += 1; prev = cur; cur = (lambda g: (lambda v: f(g(v))))(prev)
    return k
report("B00 line 21: for a positive pair, T_a and T_b permute a, b, a+b, each has order 2, and T_a T_b has order 3 (so order four is not compulsory)",
       sorted(perm(Ta)) == sorted((a, b, a ^ b)) and order(Ta) == 2 and order(Tb) == 2 and order(lambda v: Ta(Tb(v))) == 3)
# ---- B01, line 36: two fixed actors; words of one length parity give 2 maps if silent, 3 if positive ----
def words(B, a, b, n, length):
    N = 1 << n; maps = set()
    for w in itertools.product((a, b), repeat=length):
        img = []
        for x in range(N):
            for s in w: x = T(B, s, x)
            img.append(x)
        maps.add(tuple(img))
    return maps
B4 = make_B(4, [(0, 2), (1, 3)])          # standard form on F2^4: e0.e2 = e1.e3 = 1
sil = (1, 2)                                # B(e0, e1) = 0
pos = (1, 4)                                # B(e0, e2) = 1
cnts = [(len(words(B4, *sil, 4, L)), len(words(B4, *pos, 4, L))) for L in (6, 7)]
report("B01 line 36: with two fixed actors, the words of one length parity give 2 distinct maps when they are silent and 3 when they compare positively (I, AB, BA or A, B, ABA), so at most 2 or 3 starts share an end",
       cnts == [(2, 3), (2, 3)])
# ---- B02, lines 64 and 66: the 720 symplectic maps of F2^4, displacement rank against fewest turns ----
n = 4; N = 16
def apply(M, x):   # M as tuple of images of basis vectors
    y = 0
    for i in range(n):
        if x >> i & 1: y ^= M[i]
    return y
Sp = []
for imgs in itertools.product(range(1, N), repeat=n):
    if rank(list(imgs)) < n: continue
    if all(B4(imgs[i], imgs[j]) == B4(1 << i, 1 << j) for i in range(n) for j in range(n)):
        Sp.append(imgs)
ident = tuple(1 << i for i in range(n))
trans = [tuple(T(B4, a, 1 << i) for i in range(n)) for a in range(1, N)]
dist = {ident: 0}; dq = deque([ident])
while dq:
    g = dq.popleft()
    for t in trans:
        h = tuple(apply(g, t[i]) for i in range(n))     # g after t
        if h not in dist: dist[h] = dist[g] + 1; dq.append(h)
disp = {g: rank([g[i] ^ (1 << i) for i in range(n)]) for g in Sp}
table = {}
for g in Sp:
    r = disp[g]
    tot, att = table.get(r, (0, 0)); table[r] = (tot + 1, att + (dist[g] == r))
report(f"B02 lines 64 and 66: |Sp(4,2)| = 720, all reachable by turns; by displacement rank 0 to 4 the counts and those reached in exactly rank-many turns are {dict(sorted(table.items()))}",
       len(Sp) == 720 and len(dist) == 720)
rest = {r: table[r] for r in (1, 2, 3, 4)}
report("B02 line 66: the record's 15/15, 85/85, 210/300, 184/304 (704 maps, 494 attaining) appear exactly as ranks 1, 3 and 4 and the attaining part of rank 2",
       rest[1] == (15, 15) and rest[3] == (300, 210) and rest[4] == (304, 184) and rest[2][1] == 85)
print(f"  (rank 2 has {rest[2][0]} maps, of which {rest[2][1]} attain; the record's 704 = 720 - 16 leaves out the identity and {rest[2][0] - 85} rank-2 maps)")
pos_hyp = {g for g in Sp if any(B4(x, apply(g, x)) == 1 for x in range(N))}
nonatt2 = {g for g in Sp if disp[g] == 2 and dist[g] != 2}
excl = [g for g in Sp if g not in pos_hyp]
report("B02, my reading of the 'positive-comparison hypothesis' as 'some x has B(x, g(x)) = 1': it holds for exactly 704 maps, and the 16 it leaves out are the identity and exactly the 15 rank-2 maps that two turns cannot reach",
       len(pos_hyp) == 704 and ident in excl and {g for g in excl if disp[g] == 2} == nonatt2 and sorted(disp[g] for g in excl) == [0] + [2] * 15)
# ---- G00503: the dimension-six counterexample ----
B6 = make_B(6, [(0, 1), (0, 2), (2, 4), (3, 5)])      # positive pairs (1,2), (1,4), (4,16), (8,32)
pres = {1: 9, 2: 12, 4: 10, 8: 8, 48: 50}
def lin(images):   # images of basis 1,2,4,8,16,32
    def f(x):
        y = 0
        for i in range(6):
            if x >> i & 1: y ^= images[i]
        return y
    return f
exts = []
for g16 in range(64):
    g32 = 50 ^ g16
    imgs = (9, 12, 10, 8, g16, g32)
    f = lin(imgs)
    if rank(list(imgs)) < 6: continue
    if not all(B6(f(x), f(y)) == B6(x, y) for x in (1, 2, 4, 8, 16, 32) for y in (1, 2, 4, 8, 16, 32)): continue
    if all(f(k) == v for k, v in pres.items()):
        exts.append(imgs)
rk = {e: rank([e[i] ^ (1 << i) for i in range(6)]) for e in exts}
mr = min(rk.values())
minimal = sorted(e for e in exts if rk[e] == mr)
report("G00503: the prescription has exactly two minimum-rank symplectic extensions, images (9,12,10,8,25,43) and (9,12,10,8,23,37), of displacement rank 4",
       mr == 4 and minimal == sorted([(9, 12, 10, 8, 25, 43), (9, 12, 10, 8, 23, 37)]))
# fewest turns for each, by meet in the middle over the 63 nonzero actors
basis = (1, 2, 4, 8, 16, 32)
def compose(seq):
    def f(x):
        for a in seq: x = T(B6, a, x)
        return x
    return tuple(f(e) for e in basis)
acts = range(1, 64)
two = {}
for s in itertools.product(acts, repeat=2): two.setdefault(compose(s), s)
one = {compose((a,)): (a,) for a in acts}
def apply6(M, x):
    y = 0
    for i in range(6):
        if x >> i & 1: y ^= M[i]
    return y
# faster exact test for lengths 3 and 4 via meet in the middle: target = second o first
def min_turns(target):
    if target == basis: return 0
    if target in one: return 1
    if target in two: return 2
    tgt = target
    inv = None
    # build map from images to tuple for "second" parts and check first part composed
    for k1, k2 in ((1, 2), (2, 2)):
        firsts = one if k1 == 1 else two
        for g in firsts:                       # g = first part images; need h with h o g = target, h of length k2
            # h is determined on the image of g: h(g(e_i)) = target(e_i); g is invertible, so h = target o g^-1
            ginv = {apply6(g, x): x for x in range(64)}
            h = tuple(apply6(tgt, ginv[e]) for e in basis)
            if h in two: return k1 + k2
    return None   # needs at least 5
five_ok = all(min_turns(e) is None for e in minimal)
seq = (13, 7, 6, 2, 1)
c = compose(seq)
report("G00503: neither minimum-rank extension is a product of 4 or fewer turns, and the actors 13, 7, 6, 2, 1 realize one of them in 5: the conjecture fails in dimension six",
       five_ok and (c in minimal or compose(tuple(reversed(seq))) in minimal))
# ---- B11, lines 568 to 580: affine binary permutations, periods and an order-12 example ----
def affine_maps(d):
    N = 1 << d
    def rk(vs):
        basis = []
        for v in vs:
            for b in basis: v = min(v, v ^ b)
            if v: basis.append(v)
        return len(basis)
    for cols in itertools.product(range(1, N), repeat=d):
        if rk(list(cols)) < d: continue
        for t in range(N):
            def f(x, cols=cols, t=t):
                y = t
                for i in range(d):
                    if x >> i & 1: y ^= cols[i]
                return y
            yield [f(x) for x in range(N)]
def cycle_type(p):
    seen = set(); out = []
    for s in range(len(p)):
        if s in seen: continue
        L, x = 0, s
        while x not in seen: seen.add(x); x = p[x]; L += 1
        out.append(L)
    return sorted(out)
lengths = {}; found412 = None
for d in range(1, 5):
    S = set()
    for p in affine_maps(d):
        ct = cycle_type(p); S |= set(ct)
        if d == 4 and found412 is None and ct == [4, 12]: found412 = p
    lengths[d] = S
mind = {n: min(d for d in lengths if n in lengths[d]) for n in range(2, 8)}
ordp = lambda p: next(k for k in range(1, p) if pow(2, k, p) == 1)
report("B11 lines 572 to 576: the smallest dimension with an affine binary permutation having a cycle of length 2 to 7 is 1, 2, 2, 4, 3, 3, and for the primes 3, 5, 7 it equals ord_p(2) = 2, 4, 3 (the table's extra changes)",
       [mind[n] for n in range(2, 8)] == [1, 2, 2, 4, 3, 3] and [ordp(p) for p in (3, 5, 7)] == [2, 4, 3] == [mind[3], mind[5], mind[7]])
fixed = lambda p, j: sum(1 for x in range(len(p)) if (lambda y: y)(__import__('functools').reduce(lambda y, _: p[y], range(j), x)) == x)
zeta_ok = found412 is not None and [fixed(found412, j) for j in (1, 2, 3, 4, 6, 12)] == [0, 0, 0, 4, 0, 16]
# zeta(z) = exp(sum N_j z^j / j) against 1/((1 - z^4)(1 - z^12)), as power series to degree 30
from fractions import Fraction as Fq
deg = 30
Nj = [fixed(found412, j) if found412 else 0 for j in range(deg + 1)]
logz = [Fq(0)] + [Fq(Nj[j], j) for j in range(1, deg + 1)]
expz = [Fq(1)] + [Fq(0)] * deg
for n_ in range(1, deg + 1):            # exp of a power series: n e_n = sum_k k l_k e_{n-k}
    expz[n_] = sum(k * logz[k] * expz[n_ - k] for k in range(1, n_ + 1)) / n_
target = [Fq(sum(1 for a4 in range(deg // 4 + 1) for a12 in range(deg // 12 + 1) if 4 * a4 + 12 * a12 == n_)) for n_ in range(deg + 1)]
report("B11 line 578: an affine permutation of F2^4 with one 4-cycle and one 12-cycle exists; its fixed counts at j = 1, 2, 3, 4, 6, 12 are 0, 0, 0, 4, 0, 16, and its zeta function is 1/((1 - z^4)(1 - z^12)) (series to degree 30)",
       zeta_ok and expz == target)
import math as _m
th = _m.radians(5)
bound = lambda e, f, t: (e + f + 2 * _m.cos(t) * _m.sqrt(e * f)) / _m.sin(t)**2   # the record's qubit bound
report("B13 line 610: with equal errors the bound's factor is 2/(1 - cos theta), about 525.6 at 5 degrees; at 90 degrees the bound is e + f; overlaps .5, .25, .125, .0625 for registers of dimension 1, 2, 4, 8",
       f"{2 / (1 - _m.cos(th)):.1f}" == "525.6"
       and all(abs(bound(e, e, t) - 2 * e / (1 - _m.cos(t))) < 1e-9 for e in (0.01, 0.1, 0.3) for t in (th, 0.7, 1.2))
       and all(abs(bound(e, f, _m.pi / 2) - (e + f)) < 1e-12 for e in (0.01, 0.2) for f in (0.05, 0.3))
       and [0.5 / d for d in (1, 2, 4, 8)] == [.5, .25, .125, .0625])
print("PASS" if ok_all else "FAIL")
