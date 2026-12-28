"""My own check of the calculations that the thread document states. It uses no code from the collection.
Every line printed must end in OK. Exit code 0 only then."""
import itertools, random, sys
from fractions import Fraction as Fr
ok = True
def say(name, cond):
    global ok
    ok = ok and bool(cond)
    print(f'{name}: {"OK" if cond else "FAILED"}')
V = list(itertools.product((0, 1), repeat=2))                 # the four charges: 00 neither, 10 is, 01 is not, 11 both
add = lambda u, v: (u[0] ^ v[0], u[1] ^ v[1])
B = lambda u, v: (u[0] & v[1]) ^ (u[1] & v[0])                # the pairing of the register (F8)
q = lambda u: u[0] & u[1]                                      # AND of the two coordinates: the paid step "change"
# M1: the pairing is exactly how AND fails to be additive
say('M1 pairing = q(u+v)+q(u)+q(v) with q = AND, all 16 pairs', all(B(u, v) == q(add(u, v)) ^ q(u) ^ q(v) for u in V for v in V))
# M2: signed words (x, z, p) = i^p X^x Z^z on one cell, product rule of the dictionary
def mul(a, b): return (a[0] ^ b[0], a[1] ^ b[1], (a[2] + b[2] + 2 * (a[1] & b[0])) % 4)
W = [(x, z, p) for x in (0, 1) for z in (0, 1) for p in range(4)]
say('M2a the square of a real word (no factor i) has sign (-1)^AND(x,z); a factor i flips it', all(mul(w, w) == (0, 0, (2 * w[2] + 2 * (w[0] & w[1])) % 4) for w in W) and all(mul(w, w) == (0, 0, 2 * (w[0] & w[1])) for w in W if w[2] % 2 == 0) and mul((1, 1, 1), (1, 1, 1)) == (0, 0, 0))
say('M2b swapping two words changes the sign exactly when the pairing is 1', all(mul(a, b) == (lambda c: (c[0], c[1], (c[2] + 2 * B(a[:2], b[:2])) % 4))(mul(b, a)) for a in W for b in W))
# M3: the four sign tables that fit one pairing
refs = [(a, b) for a in (0, 1) for b in (0, 1)]
cnt = [sum((u[0] & u[1]) ^ (a & u[0]) ^ (b & u[1]) for u in V if u != (0, 0)) for a, b in refs]
say('M3 four quadratic refinements; three have one charge of sign -1, one has three: ' + str(sorted(cnt)), sorted(cnt) == [1, 1, 1, 3] and all(all(((lambda w: (w[0] & w[1]) ^ (a & w[0]) ^ (b & w[1]))(add(u, v))) ^ ((u[0] & u[1]) ^ (a & u[0]) ^ (b & u[1])) ^ ((v[0] & v[1]) ^ (a & v[0]) ^ (b & v[1])) == B(u, v) for u in V for v in V) for a, b in refs))
# M4: turns
T = lambda a: (lambda x: add(x, a) if B(a, x) else x)
IS, ISNT, BOTH, NEI = (1, 0), (0, 1), (1, 1), (0, 0)
say('M4a the turn by "both" exchanges "is" and "is not" and fixes "both" and "neither"', T(BOTH)(IS) == ISNT and T(BOTH)(ISNT) == IS and T(BOTH)(BOTH) == BOTH and T(BOTH)(NEI) == NEI)
say('M4b each turn undoes itself and keeps the pairing', all(T(a)(T(a)(x)) == x for a in V for x in V) and all(B(T(a)(x), T(a)(y)) == B(x, y) for a in V for x in V for y in V))
say('M4c for a pair with pairing 1: turn x, turn y, turn x = turn by x+y', all(T(x)(T(y)(T(x)(w))) == T(add(x, y))(w) for x in V for y in V if B(x, y) for w in V))
say('M4d the three turns act as the three swaps of {is, is not, both}', sorted(tuple(T(a)(x) for x in (IS, ISNT, BOTH)) for a in (IS, ISNT, BOTH)) == sorted([(IS, BOTH, ISNT), (BOTH, ISNT, IS), (ISNT, IS, BOTH)]))
# M5: the second exchange (both <-> neither, fixing is and is not) = turn by both, then fuse with both
E2 = lambda x: add(T(BOTH)(x), BOTH)
say('M5 second exchange = turn by "both" then fuse with "both"; the two exchanges commute as relabelings', E2(BOTH) == NEI and E2(NEI) == BOTH and E2(IS) == IS and E2(ISNT) == ISNT and all(E2(T(BOTH)(x)) == T(BOTH)(E2(x)) == add(x, BOTH) for x in V))
# M6: real matrices
def mm(A, C): return [[sum(A[i][k] * C[k][j] for k in range(2)) for j in range(2)] for i in range(2)]
def lin(*t):
    R = [[Fr(0)] * 2 for _ in range(2)]
    for c, A in t:
        for i in range(2):
            for j in range(2): R[i][j] += Fr(c) * A[i][j]
    return R
I2 = [[1, 0], [0, 1]]; X = [[0, 1], [1, 0]]; Z = [[1, 0], [0, -1]]; J = mm(X, Z)
det = lambda A: A[0][0] * A[1][1] - A[0][1] * A[1][0]
say('M6a X^2 = Z^2 = I, XZ = -ZX, (XZ)^2 = -I', mm(X, X) == I2 and mm(Z, Z) == I2 and mm(X, Z) == lin((-1, mm(Z, X))) and mm(J, J) == lin((-1, I2)))
random.seed(7); pts = [(Fr(random.randint(-9, 9), random.randint(1, 9)), Fr(random.randint(-9, 9), random.randint(1, 9)), Fr(random.randint(0, 9), 9)) for _ in range(300)]
say('M6b (xX+zZ)^2 = (x^2+z^2) I for the anticommuting pair', all(mm(lin((x, X), (z, Z)), lin((x, X), (z, Z))) == lin((x * x + z * z, I2)) for x, z, h in pts))
say('M6c 4 det D = (1-h)^2 - x^2 - z^2 for D = ((1-h) I + xX + zZ)/2', all(4 * det(lin(((1 - h) / 2, I2), (x / 2, X), (z / 2, Z))) == (1 - h) ** 2 - x * x - z * z for x, z, h in pts))
V2 = [[Fr(3, 5), Fr(4, 5)], [Fr(4, 5), Fr(-3, 5)]]      # a second reading with V^2 = I and ZV + VZ = 2k I, k = 3/5
say('M6d for two readings with UV + VU = 2k the square of a mix is (x^2 + z^2 + 2k xz) I: a plain number always; round only at k = 0', mm(V2, V2) == lin((1, I2)) and lin((1, mm(Z, V2)), (1, mm(V2, Z))) == lin((Fr(6, 5), I2)) and all(mm(lin((x, Z), (z, V2)), lin((x, Z), (z, V2))) == lin((x * x + z * z + Fr(6, 5) * x * z, I2)) for x, z, h in pts))
say('M6f control: two independent commuting readings give a square pyramid t >= |x| + |z|', all((min(t + a * x + b * z for a in (1, -1) for b in (1, -1)) >= 0) == (t >= abs(x) + abs(z)) for x, z, t in pts))
say('M6e r^2 - t^2 = 2[L(t) - L(r)] with L(u) = (1-u^2)/2, the linear entropy (true by algebra; not the Shannon difference)', all((x * x) - (h * h) == 2 * ((1 - h * h) / 2 - (1 - x * x) / 2) for x, z, h in pts))
# M10: ports of the exterior element J D are the directions where the form w^T D w is zero
def quad(D, w): return sum(w[i] * D[i][j] * w[j] for i in range(2) for j in range(2))
def wedge(a, b): return a[0] * b[1] - a[1] * b[0]
okp = True
for x, z, h in pts[:120]:
    D = lin(((1 - h) / 2, I2), (x / 2, X), (z / 2, Z)); A = mm(J, D)
    for w in [(Fr(a), Fr(b)) for a in range(-4, 5) for b in range(-4, 5) if (a, b) != (0, 0)]:
        Aw = (A[0][0] * w[0] + A[0][1] * w[1], A[1][0] * w[0] + A[1][1] * w[1])
        okp = okp and ((wedge(w, Aw) == 0) == (quad(D, w) == 0))
say('M10a a direction is kept by J D exactly when the form of D is zero on it (this line does not count ports)', okp)
def el(p, r):                                   # the traceless element with ports p and r (as a rational matrix)
    return [[-(p[0] * r[1] + p[1] * r[0]), 2 * p[0] * r[0]], [-2 * p[1] * r[1], p[0] * r[1] + p[1] * r[0]]]
def com(A, C): return lin((1, mm(A, C)), (-1, mm(C, A)))
P = [(Fr(1), Fr(0)), (Fr(0), Fr(1)), (Fr(1), Fr(1)), (Fr(1), Fr(-1)), (Fr(2), Fr(1)), (Fr(1), Fr(3))]
sh = True
for p, k, s, t in itertools.permutations(P, 4):
    N = com(el(p, k), el(k, s)); N2 = mm(N, N)                       # one shared port k
    sh = sh and N != [[0, 0], [0, 0]] and N2 == [[0, 0], [0, 0]] and (N[0][0] * k[0] + N[0][1] * k[1], N[1][0] * k[0] + N[1][1] * k[1]) == (0, 0)
    M0 = com(el(p, k), el(s, t)); sh = sh and mm(M0, M0) != [[0, 0], [0, 0]]   # no shared port
say('M10b two elements with exactly one shared port: commutator not zero, its square zero, the shared port is its kernel; no shared port: square not zero', sh)
# M7: the cancellation dual. X = cases, W = readings (functions X -> {0,1})
def span(vs, n):
    S = {tuple([0] * n)}
    for v in vs: S |= {tuple(a ^ b for a, b in zip(s, v)) for s in S}
    return S
random.seed(11); d1 = d2 = d3 = True; trials = 0
for _ in range(400):
    n = random.randint(3, 7); k = random.randint(1, 3)
    Wr = [tuple(random.randint(0, 1) for _ in range(n)) for _ in range(k)]; one = tuple([1] * n)
    Sp = span(Wr + [one], n)
    Dual = [s for s in itertools.product((0, 1), repeat=n) if all(sum(a & b for a, b in zip(s, w)) % 2 == 0 for w in Wr + [one])]   # even sets on which every reading cancels
    pairs = [s for s in Dual if sum(s) == 2]
    for qq in itertools.product((0, 1), repeat=n):
        det_ = all(qq[i] == qq[j] for i in range(n) for j in range(i + 1, n) if all(w[i] == w[j] for w in Wr))    # constant on the fibres of the record
        d1 = d1 and (det_ == all(sum(a & b for a, b in zip(s, qq)) % 2 == 0 for s in pairs))
        d2 = d2 and ((qq in Sp) == all(sum(a & b for a, b in zip(s, qq)) % 2 == 0 for s in Dual))
    for a_ in sorted(Sp):
        for b_ in sorted(Sp):
            prod = tuple(x & y for x, y in zip(a_, b_))
            if prod not in Sp:
                Dual2 = [s for s in Dual if sum(x & y for x, y in zip(s, prod)) % 2 == 0]; d3 = d3 and (len(Dual2) * 2 == len(Dual)); trials += 1
say('M7a an answer is fixed by the record exactly when no two-case member of the dual separates it', d1)
say('M7b an answer can be built with free steps only exactly when every member of the dual cancels on it', d2)
say(f'M7c one new paid product halves the dual (one dimension), {trials} cases', d3 and trials > 50)
# M8: the four force results and the four charges as sets
sub = {frozenset(): NEI, frozenset({1}): IS, frozenset({0}): ISNT, frozenset({0, 1}): BOTH}
say('M8 the four sets of possible answers map one to one onto the four charges; set inclusion becomes coordinate order', len(set(sub.values())) == 4 and all((a <= b) == (sub[a][0] <= sub[b][0] and sub[a][1] <= sub[b][1]) for a in sub for b in sub))

# M11: counts on a fibre. Y cases answer yes, N answer no.
import math
c11 = True
for Y in range(0, 6):
    for N in range(0, 6):
        cases = [1] * Y + [0] * N
        coll = sum(1 for i in range(len(cases)) for j in range(i + 1, len(cases)) if cases[i] != cases[j])
        c11 = c11 and coll == Y * N
        if Y + N:
            differ = Fr(sum(1 for a_ in cases for b_ in cases if a_ != b_), (Y + N) ** 2)        # two draws with replacement
            pr = Fr(Y, Y + N); r_ = abs(Fr(Y - N, Y + N))
            c11 = c11 and differ == 1 - pr * pr - (1 - pr) ** 2 == 2 * (pr * (1 - pr)) == (1 - r_ * r_) / 2
say('M11a the number of collisions in a fibre is (yes count) x (no count); the chance that two draws differ is the linear entropy, twice the determinant, (1 - r^2)/2', c11)
c11b = all((Y1 + Y2) * (N1 + N2) == Y1 * N1 + Y2 * N2 + (Y1 * N2 + N1 * Y2) for Y1 in range(5) for N1 in range(5) for Y2 in range(5) for N2 in range(5))
say('M11b merging two fibres adds the counts; the collisions that the merge creates are the cross term', c11b)
# M12: two shadows of the count pair: zero-or-not (force result) and even-or-odd (profile)
sup = lambda Y, N: (int(Y > 0), int(N > 0)); par = lambda Y, N: (Y % 2, N % 2)
rng = [(Y, N) for Y in range(5) for N in range(5)]
say('M12a zero-or-not: merging is OR; the value is the force result (none, yes only, no only, both)', all(sup(a[0] + b[0], a[1] + b[1]) == (sup(*a)[0] | sup(*b)[0], sup(*a)[1] | sup(*b)[1]) for a in rng for b in rng))
say('M12b even-or-odd: merging is XOR (fusion); AND of the value is the collision count mod 2; the pairing is the cross collisions mod 2', all(par(a[0] + b[0], a[1] + b[1]) == add(par(*a), par(*b)) and q(par(*a)) == (a[0] * a[1]) % 2 and B(par(*a), par(*b)) == (a[0] * b[1] + a[1] * b[0]) % 2 for a in rng for b in rng))
say('M12c the two shadows agree when a fibre holds at most one case of each answer, and differ otherwise (2 yes, 0 no)', all(sup(Y, N) == par(Y, N) for Y in (0, 1) for N in (0, 1)) and sup(2, 0) != par(2, 0))
# M13: the regions of the cone are the force results of the two weights of the remainder
c13 = True
for x, z, h in pts:
    t = 1 - h; D = lin((t / 2, I2), (x / 2, X), (z / 2, Z)); d = det(D); tr = D[0][0] + D[1][1]
    zero = (D == [[0, 0], [0, 0]])
    # weights (eigenvalues) l1 >= l2 with l1 + l2 = tr and l1 * l2 = d; classify by signs without square roots
    if zero: region, force = 'tip', 'none possible'
    elif d == 0: region, force = 'boundary', 'forced'
    elif d > 0: region, force = ('inside' if tr > 0 else 'inside (negative sheet)'), 'free'
    else: region, force = 'outside', 'opposite signs'
    posdef = D[0][0] > 0 and d > 0
    c13 = c13 and ((region == 'inside') == posdef) and ((region == 'boundary') == (d == 0 and not zero)) and ((region == 'outside') == (d < 0))
say('M13a inside = both weights positive (free); boundary = one weight zero (forced); outside = weights of opposite sign; tip = both zero', c13)
c13b = True
for (a_, b_, c_) in [(3, 4, 5), (5, 12, 13), (8, 15, 17), (7, 24, 25), (20, 21, 29)]:
    for sc in (Fr(1, 2), Fr(1, 3), Fr(9, 10)):
        x, z, r_ = Fr(a_, c_) * sc, Fr(b_, c_) * sc, sc
        rho = lin((Fr(1, 2), I2), (x / 2, X), (z / 2, Z)); hmax = 1 - r_
        rest = lin((1, rho), (-hmax / 2, I2))                                  # rho - hmax * (I/2)
        sigma = lin((1 / r_, rest))
        c13b = c13b and det(sigma) == 0 and sigma[0][0] + sigma[1][1] == 1 and det(lin((1, rho), (-(hmax + Fr(1, 100)) / 2, I2))) < 0
say('M13b every state = (1 - r) x the even state + r x a pure state; removing more than (1 - r) leaves the cone', c13b)

# ---- version 2: lines that restate, in my own script, results that the record has ----
BIT = (0, 1)
# N1: readings of a history that compose (joint-29199): unit laws leave only OR and XOR; OR = XOR + AND
gs = [g for g in itertools.product(BIT, repeat=4) if all(g[2 * 0 + b] == b and g[2 * b + 0] == b for b in BIT)]
say('N1 a rule g with g(0,b) = g(b,0) = b is OR or XOR, nothing else; and OR = XOR + AND', sorted(gs) == [(0, 1, 1, 0), (0, 1, 1, 1)] and all((x | y) == (x ^ y) ^ (x & y) for x in BIT for y in BIT))
# N2: the four force results join by OR; the four profiles fuse by XOR; no one-to-one map turns one into the other
orj = lambda u, v: (u[0] | v[0], u[1] | v[1])
say('N2 of the 24 one-to-one maps of the four values, none turns OR-joining into XOR-fusing (they differ in 7 of 16 pairs)', sum(1 for u in V for v in V if orj(u, v) != add(u, v)) == 7 and not any(all(dict(zip(V, perm))[orj(u, v)] == add(dict(zip(V, perm))[u], dict(zip(V, perm))[v]) for u in V for v in V) for perm in itertools.permutations(V)))
# N3: the four sign tables are AND, AND with one bit turned, AND with the other turned, OR; all have the same pairing
tabs = {'both': lambda u: u[0] & u[1], 'is only': lambda u: u[0] & (1 - u[1]), 'is not only': lambda u: (1 - u[0]) & u[1], 'at least one': lambda u: u[0] | u[1]}
say('N3 the four sign tables with 0 on "neither": both / is only / is not only / at least one; each has the same pairing; "at least one" marks all three', all(all(B(u, v) == t(add(u, v)) ^ t(u) ^ t(v) for u in V for v in V) and t((0, 0)) == 0 for t in tabs.values()) and sorted(sum(t(u) for u in V) for t in tabs.values()) == [1, 1, 1, 3] and len({tuple(t(u) for u in V) for t in tabs.values()}) == 4)
# N4: change is the pairing used on two live readings (register F9): B(pA, qZ) = pq when B(A, Z) = 1
sc = lambda p, u: (p & u[0], p & u[1])
say('N4 B(pA, qZ) = pq for every pair A, Z that crosses and all bits p, q', all(B(sc(p, a), sc(qq, z)) == (p & qq) for a in V for z in V if B(a, z) for p in BIT for qq in BIT))
# N5: from two replies (axiom-return-1220): rows (f(0), f(1)); S swaps the inputs, D compares each reply with its input, N reverses both
Sx = lambda r: (r[1], r[0]); Dx = lambda r: (r[0], 1 - r[1]); Nx = lambda r: (1 - r[0], 1 - r[1])
rowsall = list(itertools.product(BIT, repeat=2))
comp = lambda *fs: (lambda r: __import__('functools').reduce(lambda acc, f: f(acc), reversed(fs), r))
def nf(k, i, j): return comp(*([Nx] * k + [Sx] * i + [Dx] * j))
say('N5a SD = NDS and SDSD = N, on all four rows; S and NS commute', all(comp(Sx, Dx)(r) == comp(Nx, Dx, Sx)(r) and comp(Sx, Dx, Sx, Dx)(r) == Nx(r) and comp(Sx, Nx, Sx)(r) == comp(Nx, Sx, Sx)(r) for r in rowsall))
say('N5b the eight maps N^k S^i D^j are different and multiply by (k,i,j)(l,m,n) = (k+l+jm, i+m, j+n)', len({tuple(nf(k, i, j)(r) for r in rowsall) for k in BIT for i in BIT for j in BIT}) == 8 and all(tuple(comp(nf(k, i, j), nf(l, m, n))(r) for r in rowsall) == tuple(nf((k + l + j * m) % 2, (i + m) % 2, (j + n) % 2)(r) for r in rowsall) for k in BIT for i in BIT for j in BIT for l in BIT for m in BIT for n in BIT))
# N6: comparing every ordered pair of replies gives the square; pooled batches give the cone test
c6 = True
for ap in range(4):
    for am in range(4):
        for bp in range(3):
            for bm in range(3):
                like = ap * ap + am * am; unlike = 2 * ap * am
                c6 = c6 and like - unlike == (ap - am) ** 2 and (ap - am) * (bp - bm) == ap * bp + am * bm - ap * bm - am * bp
random.seed(11)
for _ in range(300):
    vs = [(random.randint(-4, 4), random.randint(-4, 4)) for _ in range(random.randint(1, 4))]
    A = sum(a * a for a, b in vs); Bq = sum(a * b for a, b in vs); Dq = sum(b * b for a, b in vs)
    t, x, z = A + Dq, 2 * Bq, A - Dq
    c6 = c6 and t * t - x * x - z * z == 4 * (A * Dq - Bq * Bq) == 4 * sum((vs[i][0] * vs[j][1] - vs[j][0] * vs[i][1]) ** 2 for i in range(len(vs)) for j in range(i + 1, len(vs))) and t * t - x * x - z * z >= 0
say('N6 like minus unlike over all ordered pairs of replies is the square of the net count; pooled tables satisfy t^2 - x^2 - z^2 = 4(AD - B^2) >= 0, zero exactly when all replies lie on one line', c6)
# N7: the same two vectors pooled (inside) and crossed (outside): one integer decides both
c7 = True
for _ in range(300):
    pv = (random.randint(-5, 5), random.randint(-5, 5)); kv = (random.randint(-5, 5), random.randint(-5, 5)); br = pv[0] * kv[1] - pv[1] * kv[0]
    pooled = (pv[0] ** 2 + kv[0] ** 2) * (pv[1] ** 2 + kv[1] ** 2) - (pv[0] * pv[1] + kv[0] * kv[1]) ** 2
    # F(w) = [p,w][k,w] as a symmetric form: coefficients of w1^2, w1 w2, w2^2
    f11 = pv[1] * kv[1]; f12 = -(pv[0] * kv[1] + pv[1] * kv[0]); f22 = pv[0] * kv[0]
    c7 = c7 and pooled == br * br and 4 * f11 * f22 - f12 * f12 == -br * br
say('N7 for the same two vectors p, k: det of the pooled table = [p,k]^2 and 4 det of the cross reading = -[p,k]^2', c7)
# N8: on four bits with a pairing, the maps that keep the pairing and fix everything silent to a are rest and the turn by a
n4 = 4
def B4(u, v): return (u[0] & v[1]) ^ (u[1] & v[0]) ^ (u[2] & v[3]) ^ (u[3] & v[2])
V4 = list(itertools.product(BIT, repeat=n4)); add4 = lambda u, v: tuple(a ^ b for a, b in zip(u, v))
basis = [(1, 0, 0, 0), (0, 1, 0, 0), (0, 0, 1, 0), (0, 0, 0, 1)]
def lmap(cols): return lambda x: tuple(__import__('functools').reduce(lambda acc, c: add4(acc, c), [cols[i] for i in range(n4) if x[i]], (0,) * n4))
SP = []
for cols in itertools.product(V4[1:], repeat=n4):
    if all(B4(cols[i], cols[j]) == B4(basis[i], basis[j]) for i in range(n4) for j in range(i + 1, n4)): SP.append(cols)
okn8 = len(SP) == 720
for a4 in [(1, 0, 0, 0), (1, 1, 0, 0), (1, 0, 1, 0), (1, 1, 1, 1)]:
    perp = [x for x in V4 if B4(a4, x) == 0]; Ta = lambda x, a4=a4: add4(x, a4) if B4(a4, x) else x
    fix = [cols for cols in SP if all(lmap(cols)(x) == x for x in perp)]
    okn8 = okn8 and len(fix) == 2 and all(any(lmap(c)(x) != x for x in V4) == (tuple(lmap(c)(x) for x in V4) == tuple(Ta(x) for x in V4)) for c in fix)
say('N8 among the 720 maps of four bits that keep the pairing, exactly two fix everything silent to a: rest, and the turn by a', okn8)
# N9: a positive pair singles out one charge (next-from-otherness): the only active q fixed by every symmetry that keeps the unordered pair is P + H
okn9 = True
for Pp, Hh in [((1, 0, 0, 0), (0, 1, 0, 0)), ((1, 0, 1, 0), (0, 1, 0, 0)), ((1, 1, 0, 1), (0, 1, 0, 0))]:
    if not B4(Pp, Hh): okn9 = False
    st = [c for c in SP if {lmap(c)(Pp), lmap(c)(Hh)} == {Pp, Hh}]
    fixed = [qv for qv in V4[1:] if all(lmap(c)(qv) == qv for c in st)]
    okn9 = okn9 and fixed == [add4(Pp, Hh)]
say('N9 for a pair P, H that crosses, the only non-zero thing fixed by every symmetry that keeps the unordered pair is P + H', okn9)
# N10: the rule at a symmetric fork (compose-contact-29199): take(x) = change(ready(x), other(b, m(x)))
say('N10 with both twins ready, take = ready AND (b XOR mark) picks exactly one twin for every pulse b exactly when the two marks differ', all((sum(1 & (b ^ m) for m in (m1, m2)) == 1) == (m1 != m2) for b in BIT for m1 in BIT for m2 in BIT))
# N11: fixed against free to build, with honest conditions
ok11 = True
cases6 = [(0,) * 5] + [tuple(1 if i == j else 0 for i in range(5)) for j in range(5)] + [(1,) * 5]
dual6 = [Sub for r in range(2, 8, 2) for Sub in itertools.combinations(range(7), r) if all(sum(cases6[c][i] for c in Sub) % 2 == 0 for i in range(5))]
ok11 = ok11 and [len(x) for x in dual6] == [6]
say('N11a on a partial table the smallest member of the dual can have six cases (the cases 0, e1..e5, e1+...+e5 with five readings)', ok11)
def rank2(vecs):
    vecs = [int(''.join(map(str, v)), 2) for v in vecs]; r = 0
    for bit in reversed(range(64)):
        piv = next((v for v in vecs if (v >> bit) & 1), None)
        if piv is None: continue
        vecs = [v ^ piv if (v >> bit) & 1 and v != piv else v for v in vecs if v != piv] ; r += 1
    return r
ok11b = True
random.seed(5)
for _ in range(200):
    ncase = random.randint(3, 9); nread = random.randint(1, 4)
    reads = [tuple(random.randint(0, 1) for _ in range(ncase)) for _ in range(nread)]
    classes = sorted({tuple(r[c] for r in reads) for c in range(ncase)}); ncl = len(classes)
    fn = lambda f: tuple(f(cl) for cl in classes)                       # a function of the record, as a vector over the record values
    free = [fn(lambda cl: 1)] + [fn(lambda cl, i=i: cl[i]) for i in range(nread)]
    have = list(free); paid = 0
    while rank2(have) < ncl:                                            # add products that are new, one at a time
        done = False
        for u in list(have):
            for v in list(have):
                w = tuple(a & b for a, b in zip(u, v))
                if rank2(have + [w]) > rank2(have): have.append(w); paid += 1; done = True; break
            if done: break
        if not done: ok11b = False; break
    ok11b = ok11b and paid == ncl - rank2(free)
say('N11b to make every answer that the record fixes buildable, the number of new paid products is (record values) minus (independent free readings, the constant 1 counted)', ok11b)
# N12: two turns commute exactly when the two things do not cross (on two bits and on four bits)
T4 = lambda a: (lambda x: add4(x, a) if B4(a, x) else x)
say('N12 two turns give the same result in both orders exactly when their pairing is 0', all((all(T(a)(T(b)(x)) == T(b)(T(a)(x)) for x in V) == (B(a, b) == 0)) for a in V for b in V) and all((all(T4(a)(T4(b)(x)) == T4(b)(T4(a)(x)) for x in V4) == (B4(a, b) == 0)) for a in V4 for b in V4))
# N13: a turn, read at an unchanged probe, is one sum and one product of two comparisons (four bits, all 4096 triples)
say('N13 the comparison of a turned thing with a probe = the old comparison, plus the product of the two comparisons with the actor', all(B4(T4(u)(v), z) == B4(v, z) ^ (B4(u, v) & B4(u, z)) for u in V4 for v in V4 for z in V4))
# N14: the rule for signed words against the real 2 by 2 tables: X swaps, Z gives opposite signs
def mat(w):
    x, z, p = w; ph = (1, 1j, -1, -1j)[p]
    Xm = ((0, 1), (1, 0)) if x else ((1, 0), (0, 1)); Zm = ((1, 0), (0, -1)) if z else ((1, 0), (0, 1))
    return tuple(tuple(ph * sum(Xm[r][k] * Zm[k][c] for k in (0, 1)) for c in (0, 1)) for r in (0, 1))
mm = lambda A, Bm: tuple(tuple(sum(A[r][k] * Bm[k][c] for k in (0, 1)) for c in (0, 1)) for r in (0, 1))
say('N14 for the words i^p X^x Z^z the two bits add, and the phase adds twice the AND of the left z with the right x (all 256 products, against the tables)', all(mm(mat(a), mat(b)) == mat(mul(a, b)) for a in W for b in W))
# N15: a count of two bits is a sum and one carry; "at least one" and the count part at the third bit
e2 = lambda t: (t[0] & t[1]) ^ (t[1] & t[2]) ^ (t[0] & t[2])
say('N15a for two bits: a + b = (a XOR b) + 2 (a AND b), and OR = XOR + AND', all(a + b == (a ^ b) + 2 * (a & b) and (a | b) == (a ^ b) ^ (a & b) for a in BIT for b in BIT))
say('N15b for three bits: the second digit of the count is the sum of the three pair products; OR minus XOR has one more term, the triple product; so the two differ exactly at 1,1,1', all((((sum(t) >> 1) & 1) == e2(t)) and (((t[0] | t[1] | t[2]) ^ (t[0] ^ t[1] ^ t[2])) == e2(t) ^ (t[0] & t[1] & t[2])) for t in itertools.product(BIT, repeat=3)))
# N16: row 3 with its condition: a change x -> x + f(x) a, with any function f at all, that keeps every comparison is rest or the turn by a
okn16 = True
import itertools as _it
for a in V4:
    if not any(a): continue
    cross = [B4(a, x) for x in V4]; good = 0
    for bits in range(1 << 16):
        f = [(bits >> k) & 1 for k in range(16)]
        F = [add4(x, a) if f[k] else x for k, x in enumerate(V4)]
        if all(B4(F[i], F[j]) == B4(V4[i], V4[j]) for i in range(16) for j in range(i + 1, 16)):
            good += 1; okn16 = okn16 and (not any(f) or f == cross)
    okn16 = okn16 and good == 2
say('N16 on four bits, for each of the 15 actors a: of the 65536 changes that move each thing by a or not at all, exactly two keep every comparison: rest, and the turn by a', okn16)
# N17: what repeating a step loses (a step T that undoes itself, a record P of what is kept); exact fractions, no rounding
def mmul(A, Bm): return [[sum(A[r][k] * Bm[k][c] for k in range(len(Bm))) for c in range(len(Bm[0]))] for r in range(len(A))]
def madd(A, Bm, sgn=1): return [[A[r][c] + sgn * Bm[r][c] for c in range(len(A[0]))] for r in range(len(A))]
def eye(n): return [[Fr(int(r == c)) for c in range(n)] for r in range(n)]
def tr(A): return [list(x) for x in zip(*A)]
random.seed(11); okn17 = True
for _ in range(200):
    n = random.randint(2, 5); v = [Fr(random.randint(-3, 3)) for _ in range(n)]
    if not any(v): continue
    vv = sum(x * x for x in v)
    Tm = [[Fr(int(r == c)) - 2 * v[r] * v[c] / vv for c in range(n)] for r in range(n)]          # a mirror: symmetric, and its own inverse
    k = random.randint(1, n - 1); Pm = [[Fr(int(r == c and r < k)) for c in range(n)] for r in range(n)]
    PTP = mmul(mmul(Pm, Tm), Pm); L = mmul(mmul(madd(eye(n), Pm, -1), Tm), Pm)
    D = madd(Pm, mmul(PTP, PTP), -1)
    okn17 = okn17 and mmul(Tm, Tm) == eye(n) and D == mmul(tr(L), L)
    zeroL = all(x == 0 for row in L for x in row); keeps = mmul(mmul(Pm, Tm), Pm) == mmul(Tm, Pm)
    okn17 = okn17 and (zeroL == keeps)
say('N17a for a step that undoes itself and a record of what is kept: the loss P - (PTP)^2 equals L*L with L = (1-P)TP, and it is zero exactly when the step sends what is kept into what is kept (200 random cases, exact fractions)', okn17)
P2 = [[Fr(1), Fr(0)], [Fr(0), Fr(0)]]; T2 = [[Fr(0), Fr(1)], [Fr(1), Fr(0)]]; J2 = madd(mmul([[Fr(2), Fr(0)], [Fr(0), Fr(2)]], P2), eye(2), -1); JT = mmul(J2, T2)
say('N17b when the step sends everything kept out of the record (PTP = 0), J = 2P - 1 and T anticommute, and (JT)^2 = -1: a quarter turn', mmul(mmul(P2, T2), P2) == [[0, 0], [0, 0]] and madd(mmul(J2, T2), mmul(T2, J2)) == [[0, 0], [0, 0]] and mmul(JT, JT) == [[-1, 0], [0, -1]])
# ---- checks added after the referee's report on version 4 (my own code; the referee's script was read as a guide) ----
# N18: one form in six places. t(w, w') = the sign bit of the left word AND the exchange bit of the right word; a word is (x, z)
tt = lambda w, v: w[1] & v[0]
say('N18a with t = left sign bit AND right exchange bit: the pairing is t in both orders, added; "both yes" is t of a word with itself; the carry of two bits and the gap between OR and XOR are t on single bits; the product pq is t on two axes that cross',
    all(B(u, v) == tt(u, v) ^ tt(v, u) for u in V for v in V) and all((u[0] & u[1]) == tt(u, u) for u in V)
    and all(a + b == (a ^ b) + 2 * tt((a, a), (b, b)) and (a | b) == a ^ b ^ tt((a, a), (b, b)) for a in BIT for b in BIT)
    and all((pp & qq) == tt((0, pp), (qq, 0)) == B((0, pp), (qq, 0)) for pp in BIT for qq in BIT))
aff1 = [(c, a, b) for c in BIT for a in BIT for b in BIT]; ev1 = lambda f, u: f[0] ^ (f[1] & u[0]) ^ (f[2] & u[1])
say('N18b no single product of a reading of one thing with a reading of the other gives the pairing on one cell (64 pairs of readings, with or without a constant added)',
    not any(all((ev1(f, u) & ev1(g, v)) ^ c == B(u, v) for u in V for v in V) for f in aff1 for g in aff1 for c in BIT))
# N19: two turns, read at a probe, bring one product of three comparisons (all 65536 cases on four bits)
ok19 = True; need3 = False
for u in V4:
    for w in V4:
        for v in V4:
            bwv = B4(w, v); buw = B4(u, w); buv = B4(u, v)
            x = T4(u)(T4(w)(v))
            for z in V4:
                two = B4(v, z) ^ (bwv & B4(w, z)) ^ (buv & B4(u, z)); three = bwv & buw & B4(u, z)
                got = B4(x, z); ok19 = ok19 and got == two ^ three; need3 = need3 or got != two
say('N19 two turns read at a probe: the old comparison, two products of two, and one product of three comparisons; the product of three cannot be left out', ok19 and need3)
# N20: the rule for signed words, as products
real = [w for w in W if w[2] % 2 == 0]
say('N20a for the eight real words (a sign, no factor i) the sign of a product = sign + sign + (left sign bit AND right exchange bit): one product; the real words are closed',
    all(mul(a, b) in real and (mul(a, b)[2] >> 1) == ((a[2] >> 1) ^ (b[2] >> 1) ^ (a[1] & b[0])) for a in real for b in real))
say('N20b with quarter turns a second product comes in, the carry of the two factors i: i times i is -1',
    all((mul(a, b)[2] >> 1) == ((a[2] >> 1) ^ (b[2] >> 1) ^ ((a[2] & 1) & (b[2] & 1)) ^ (a[1] & b[0])) for a in W for b in W) and mul((0, 0, 1), (0, 0, 1)) == (0, 0, 2))
# N21: when a product of two readings costs nothing (three input bits; a reading is a sum of input bits and a constant)
pts3 = list(itertools.product(BIT, repeat=3)); affs3 = [(c,) + a for c in BIT for a in itertools.product(BIT, repeat=3)]
val3 = lambda f: tuple(f[0] ^ (sum(f[k + 1] & x[k] for k in range(3)) % 2) for x in pts3)
affset3 = {val3(f) for f in affs3}; ok21 = True; livefree = 0
for f in affs3:
    for g in affs3:
        pf, pg = val3(f), val3(g); prod = tuple(a & b for a, b in zip(pf, pg)); const = lambda v_: len(set(v_)) == 1
        free_expected = const(pf) or const(pg) or pf == pg or pf == tuple(1 - a for a in pg)
        ok21 = ok21 and ((prod in affset3) == free_expected)
        if prod in affset3 and not const(pf) and not const(pg): livefree += 1
say('N21 a product of two readings is a sum again (so it costs nothing) exactly when one factor is fixed, or the two are equal, or they are opposite; some products of two live readings are free', ok21 and livefree > 0)
# N22: row 3, its two further conditions
V3s = list(itertools.product(BIT, repeat=3)); B3s = lambda u, v: (u[0] & v[1]) ^ (u[1] & v[0])        # the third direction crosses nothing
def keepers(Bf, vecs, a):
    n_ = 0
    for bits in range(1 << len(vecs)):
        F = [tuple(x ^ y for x, y in zip(v, a)) if (bits >> k) & 1 else v for k, v in enumerate(vecs)]
        if all(Bf(F[i_], F[j_]) == Bf(vecs[i_], vecs[j_]) for i_ in range(len(vecs)) for j_ in range(i_, len(vecs))): n_ += 1
    return n_
say('N22a if the actor crosses nothing, all 256 changes that move each thing by the actor or not at all keep every comparison; if it crosses something, exactly two do', keepers(B3s, V3s, (0, 0, 1)) == 256 and keepers(B3s, V3s, (1, 0, 1)) == 2)
basis4 = [(1, 0, 0, 0), (0, 1, 0, 0), (0, 0, 1, 0), (0, 0, 0, 1)]
def lin(cols):
    def f(x):
        r = (0, 0, 0, 0)
        for k in range(4):
            if x[k]: r = add4(r, cols[k])
        return r
    return f
SP4 = [cols for cols in itertools.product(V4[1:], repeat=4) if all(B4(cols[a_], cols[b_]) == B4(basis4[a_], basis4[b_]) for a_ in range(4) for b_ in range(a_ + 1, 4))]
ok22 = len(SP4) == 720
for a in V4[1:]:
    perp = [c for c in V4[1:] if B4(a, c) == 0]
    tabs = set()
    for cols in SP4:
        F = lin(cols)
        if all(F(T4(c)(x)) == T4(c)(F(x)) for c in perp for x in V4): tabs.add(tuple(F(x) for x in V4))
    ok22 = ok22 and tabs == {tuple(V4), tuple(T4(a)(x) for x in V4)}
say('N22b of the 720 changes that keep every comparison on four bits, those that give the same result before or after every turn that leaves the actor fixed are exactly rest and the turn by the actor (all 15 actors)', ok22)
# N23: bridge 1, its conditions
def dg(*d): return [[Fr(d[r]) if r == c else Fr(0) for c in range(len(d))] for r in range(len(d))]
def scal_on(Mx, Px):
    C = mmul(mmul(Px, Mx), Px); n_ = len(Px)
    ks = {C[r][c] / Px[r][c] for r in range(n_) for c in range(n_) if Px[r][c] != 0}
    return len(ks) <= 1 and all(C[r][c] == (list(ks)[0] if ks else 0) * Px[r][c] for r in range(n_) for c in range(n_))
is_num = lambda Mx: all(Mx[r][c] == (Mx[0][0] if r == c else 0) for r in range(len(Mx)) for c in range(len(Mx)))
anti = lambda A_, B_: madd(mmul(A_, B_), mmul(B_, A_))
U2 = dg(1, -1)
say('N23a without a condition the statement of bridge 1 fails: for the constant reading V = 1 each outcome of U gives the same chances, and UV + VU is not a plain number', scal_on(eye(2), dg(1, 0)) and scal_on(eye(2), dg(0, 1)) and not is_num(anti(U2, eye(2))))
m3 = [Fr(1, 3), Fr(2, 3), Fr(2, 3)]; V3m = [[2 * m3[r] * m3[c] - (1 if r == c else 0) for c in range(3)] for r in range(3)]
say('N23b one outcome is not enough: a case where one outcome of U gives the same chances for V, the other does not, and UV + VU is not a plain number', mmul(V3m, V3m) == eye(3) and scal_on(V3m, dg(1, 0, 0)) and not scal_on(V3m, dg(0, 1, 1)) and not is_num(anti(dg(1, -1, -1), V3m)))
X2m = [[Fr(0), Fr(1)], [Fr(1), Fr(0)]]; ok23c = True
for (a_, b_, c_) in [(3, 4, 5), (5, 12, 13), (8, 15, 17), (7, 24, 25), (20, 21, 29)]:
    k_ = Fr(a_, c_); s_ = Fr(b_, c_)
    Vm = [[k_ * U2[r][c] + s_ * X2m[r][c] for c in range(2)] for r in range(2)]
    Vp = [[(Vm[r][c] - k_ * U2[r][c]) / s_ for c in range(2)] for r in range(2)]
    ok23c = ok23c and mmul(Vm, Vm) == eye(2) and anti(U2, Vm) == [[2 * k_, 0], [0, 2 * k_]] and mmul(Vp, Vp) == eye(2) and anti(U2, Vp) == [[0, 0], [0, 0]]
say('N23c when UV + VU = 2k with k between -1 and 1, the reading (V - kU) / sqrt(1 - k^2) is sharp, and with U one order is minus the other (five exact cases)', ok23c)
# N24: what "live" means for the turn
ok24a = all(B(T((pp & A_[0], pp & A_[1]))((qq & C_[0], qq & C_[1])), z) == (qq & B(C_, z)) ^ (pp & qq & B(A_, C_) & B(A_, z)) for A_ in V for C_ in V for z in V for pp in BIT for qq in BIT)
say('N24a actor = a named thing switched by one input bit p, target = a named thing switched by one input bit q, probe named: the reading is one sum and one product, pq times two fixed comparisons', ok24a)
tab24 = tuple(B(T(u)((1, 0)), (0, 1)) for u in V); aff2set = {tuple(c ^ (a & u[0]) ^ (b & u[1]) for u in V) for c in BIT for a in BIT for b in BIT}
say('N24b if the two bits of the actor itself are the input, the turn of a named target read at a named probe is already a product, not a sum', tab24 not in aff2set)
# N25: the pairing of two things that are live in every bit, on one cell
pts4 = list(itertools.product(BIT, repeat=4)); aff4 = [(c,) + a for c in BIT for a in itertools.product(BIT, repeat=4)]
val4 = lambda f: tuple(f[0] ^ (sum(f[k + 1] & x[k] for k in range(4)) % 2) for x in pts4); affv4 = {val4(f) for f in aff4}
chi4 = tuple((x[0] & x[3]) ^ (x[1] & x[2]) for x in pts4)
say('N25 the pairing of two things that are live in every bit cannot be made with one paid product and sums (all 1024 pairs of readings); two products make it', not any(tuple(a ^ (b & c) for a, b, c in zip(chi4, pf, pg)) in affv4 for pf in affv4 for pg in affv4))
# ---- checks added after the last check of version 4 (my own code; the referee's script was read as a guide) ----
zero_ = lambda n_: [[Fr(0)] * n_ for _ in range(n_)]
scal_ = lambda c_, A_: [[Fr(c_) * x for x in row] for row in A_]
# N26: bridge 11 needs a step that is symmetric
Pn = dg(1, 0); Tn = [[Fr(1), Fr(0)], [Fr(5), Fr(-1)]]
PTPn = mmul(mmul(Pn, Tn), Pn); Dn = madd(Pn, mmul(PTPn, PTPn), -1); Ln = mmul(mmul(madd(eye(2), Pn, -1), Tn), Pn)
say('N26 for a step that undoes itself and is not symmetric, the loss P - (PTP)^2 can be zero while the step sends a kept state out of the record', mmul(Tn, Tn) == eye(2) and Dn == zero_(2) and Ln != zero_(2))
# N27: the quarter turn of bridge 11 holds on the smallest space only
P3n = dg(1, 0, 0); T3n = [[Fr(0), Fr(1), Fr(0)], [Fr(1), Fr(0), Fr(0)], [Fr(0), Fr(0), Fr(1)]]; J3n = madd(scal_(2, P3n), eye(3), -1)
a3n = madd(mmul(J3n, T3n), mmul(T3n, J3n)); JT3n = mmul(J3n, T3n); sq3 = mmul(JT3n, JT3n)
say('N27 on three dimensions the step can send everything kept out of the record while the sign of the record and the step do not anticommute; on the smallest space that holds what is kept and where the step sends it, they do, and their product squares to -1',
    mmul(mmul(P3n, T3n), P3n) == zero_(3) and a3n != zero_(3) and sq3 != scal_(-1, eye(3)) and all(a3n[r][c] == 0 for r in (0, 1) for c in (0, 1)) and all(sq3[r][c] == (-1 if r == c else 0) for r in (0, 1) for c in (0, 1)))
# N28: bridges 1 and 11 joined
ok28 = True
for (a_, b_, c_) in [(3, 4, 5), (5, 12, 13), (8, 15, 17), (0, 1, 1), (1, 0, 1)]:
    k_ = Fr(a_, c_); s_ = Fr(b_, c_); Tk = [[k_, s_], [s_, -k_]]; PTPk = mmul(mmul(Pn, Tk), Pn)
    ok28 = ok28 and mmul(Tk, Tk) == eye(2) and madd(Pn, mmul(PTPk, PTPk), -1) == scal_(1 - k_ * k_, Pn)
say('N28 take the two readings of bridge 1, with UV + VU = 2k, as record and step: the loss of bridge 11 is the plain number 1 - k^2, nothing at k = 1 or -1 and full at k = 0', ok28)
# N29: the controlled form of the ordered exchange
say('N29 with a bit x that switches the exchange on and a bit y that switches the sign on: sign, exchange, sign, exchange gives minus the start exactly when both bits are one',
    all(mm(mm(mat((0, y, 0)), mat((x, 0, 0))), mm(mat((0, y, 0)), mat((x, 0, 0)))) == mat((0, 0, 2 * (x & y))) for x in BIT for y in BIT))
# N30: the price of the sign of a product, with one choice of sign for each charge, used for both inputs and the output
pts4n = list(itertools.product(BIT, repeat=4))
aff4n = {tuple(c ^ (sum(f[k] & x[k] for k in range(4)) % 2) for x in pts4n) for c in BIT for f in itertools.product(BIT, repeat=4)}
def price(tab):
    if tab in aff4n: return 0
    for pf in aff4n:
        for pg in aff4n:
            if tuple(t_ ^ (a & b) for t_, a, b in zip(tab, pf, pg)) in aff4n: return 1
    return 2
def prices(lifts):
    out = set()
    for pick in itertools.product(BIT, repeat=3):
        sec = {(0, 0): 0}
        for ch, b in zip([(1, 0), (0, 1), (1, 1)], pick): sec[ch] = lifts[ch][b]
        tab = []
        for (x1, z1, x2, z2) in pts4n:
            c = mul((x1, z1, sec[(x1, z1)]), (x2, z2, sec[(x2, z2)])); d = (c[2] - sec[(c[0], c[1])]) % 4
            tab.append(d >> 1)
        out.add(price(tuple(tab)))
    return out
say('N30 the sign of a product of two signed charges costs one paid product for the real words and two for the words where every square is -1, for every choice of signs',
    prices({(1, 0): (0, 2), (0, 1): (0, 2), (1, 1): (0, 2)}) == {1} and prices({(1, 0): (1, 3), (0, 1): (1, 3), (1, 1): (0, 2)}) == {2})
# N31: choice is wider than the test for one answer
random.seed(3); ok31 = True
for _ in range(3000):
    nx = random.randint(1, 5); na = random.randint(1, 4); ny = random.randint(1, 3)
    read = [random.randrange(ny) for _ in range(nx)]; okm = [[random.random() < 0.6 for _ in range(na)] for _ in range(nx)]
    exists = any(all(okm[x][f[read[x]]] for x in range(nx)) for f in itertools.product(range(na), repeat=ny))
    crit = all(any(all(okm[x][a] for x in range(nx) if read[x] == y) for a in range(na)) for y in set(read))
    ok31 = ok31 and exists == crit
    ans = [random.randrange(na) for _ in range(nx)]                                  # each case allows exactly one answer
    one = any(all(f[read[x]] == ans[x] for x in range(nx)) for f in itertools.product(range(na), repeat=ny))
    ok31 = ok31 and one == all(ans[x] == ans[y] for x in range(nx) for y in range(nx) if read[x] == read[y])
menus = [{'A', 'B'}, {'A', 'C'}, {'B', 'C'}]
say('N31 a choice from the record exists exactly when each record value has one action that all its cases allow; with one allowed answer for each case this is the test of row 8; three menus AB, AC, BC agree in pairs and share nothing',
    ok31 and all(menus[i_] & menus[j_] for i_ in range(3) for j_ in range(3)) and not (menus[0] & menus[1] & menus[2]))
# N32: at the third input the sign table and the real signed words keep only products of two
qn = lambda u: u[0] & u[1]
say('N32 the sign table of a sum of three, and the sign of a product of three real words, hold only products of two: no product of three',
    all(qn(add(add(u, v), w)) == qn(u) ^ qn(v) ^ qn(w) ^ B(u, v) ^ B(u, w) ^ B(v, w) for u in V for v in V for w in V)
    and all((mul(mul(a, b), c)[2] >> 1) == (a[2] >> 1) ^ (b[2] >> 1) ^ (c[2] >> 1) ^ (a[1] & b[0]) ^ (a[1] & c[0]) ^ (b[1] & c[0]) for a in real for b in real for c in real))
# N33 to N38: the selection model at one receiver (two studies of the session that began on 19 December), from the definitions in the reports
import collections as _c
_W = {0: ([76, 84, 59, 181, 110, 156, 147, 104], [0, 0, 35, 161, 98, 128, 131, 0]),
      1: ([206, 213, 35, 161, 98, 156, 147, 107], [76, 84, 0, 0, 0, 28, 16, 104])}
def _sel_model(w):
    Mw, Lw = _W[w]
    legal = lambda i, s: (s >> i) & 1 == 1 and bin(s & Lw[i]).count('1') == 1      # the send i is allowed: its own contact is there, and exactly one lower neighbour
    Vs = set(range(256))
    while True:                                                                     # keep only preparations that can go on for ever
        V2 = {s for s in Vs if any(legal(i, s) and (s ^ Mw[i]) in Vs for i in range(8))}
        if V2 == Vs: break
        Vs = V2
    return Vs, {(s, i): s ^ Mw[i] for s in Vs for i in range(8) if legal(i, s) and (s ^ Mw[i]) in Vs}
def _sel_common(Vs, opts):                                                          # two preparations may share a record value only if one named send serves both and leads to such a pair again
    R = {(x, y) for x in Vs for y in Vs}; counts = [len(R)]
    while True:
        R2 = {(x, y) for (x, y) in R if any(i in opts[y] and (opts[x][i], opts[y][i]) in R for i in opts[x])}
        counts.append(len(R2))
        if R2 == R: return counts, R
        R = R2
def _sel_classes(Vs, R):
    eq = all((y, x) in R for (x, y) in R) and all((x, x) in R for x in Vs) and all((x, z) in R for (x, y) in R for z in Vs if (y, z) in R)
    cl = []; seen = set()
    for x in sorted(Vs):
        if x not in seen:
            c = sorted(y for y in Vs if (x, y) in R); cl.append(c); seen.update(c)
    return eq, cl
def _sel_run(w):
    Vs, E = _sel_model(w)
    opts = {s: {i: t for (s2, i), t in E.items() if s2 == s} for s in Vs}
    counts, R = _sel_common(Vs, opts); eq, cl = _sel_classes(Vs, R); cidx = {x: k for k, c in enumerate(cl) for x in c}
    acts = [[i for i in range(8) if all(i in opts[x] for x in c) and len({cidx[opts[x][i]] for x in c}) == 1] for c in cl]
    back = _c.defaultdict(set)
    for (s, i), t in E.items(): back[t].add(s)
    uniq = {(s, i) for (s, i), t in E.items() if back[t] == {s}}                    # the result of this send has one possible source
    amb = [(c, a, [sorted(x for x in c if (x, i) in uniq) for i in a]) for c, a in zip(cl, acts) if len(a) == 2]
    best = max(sum(1 for k, c in enumerate(cl) for x in c if (x, pick[k]) in uniq) for pick in itertools.product(*acts))
    opts2 = {s: ({i: t for i, t in o.items() if (s, i) in uniq} if any((s, i) in uniq for i in o) else dict(o)) for s, o in opts.items()}
    counts2, R2 = _sel_common(Vs, opts2); eq2, cl2 = _sel_classes(Vs, R2); cidx2 = {x: k for k, c in enumerate(cl2) for x in c}
    acts2 = [[i for i in range(8) if all(i in opts2[x] for x in c) and len({cidx2[opts2[x][i]] for x in c}) == 1] for c in cl2]
    return dict(V=len(Vs), E=len(E), counts=counts, eq=eq, cl=cl, acts=acts, amb=amb, chances=len({s for (s, i) in uniq}), best=best, counts2=counts2, eq2=eq2, cl2=cl2, acts2=acts2)
_s0, _s1 = _sel_run(0), _sel_run(1)
say('N33 in both wirings 97 preparations can go on for ever, with 119 allowed sends among them',
    all(s['V'] == 97 and s['E'] == 119 for s in (_s0, _s1)))
say('N34 the pairs that one record value may hold fall 9409, 2815, 981, 777, 765, 761 and stop; what is left is an equivalence with 29 classes, in both wirings',
    all(s['counts'] == [9409, 2815, 981, 777, 765, 761, 761] and s['eq'] and len(s['cl']) == 29 for s in (_s0, _s1)))
say('N35 in 24 of the 29 classes one named send is fixed, in five there are two: 32 policies, in both wirings',
    all(sorted(len(a) for a in s['acts']) == [1] * 24 + [2] * 5 for s in (_s0, _s1)))
_names = 'BCEFGHIJ'
_tab0 = {(69, 70, 77, 78, 85, 86, 93, 94): ('EI', [[], [70, 85, 86, 93]]), (150,): ('EG', [[150], []]), (164, 172): ('EH', [[172], [164, 172]]),
         (176, 184): ('GH', [[], [176, 184]]), (200, 204, 216, 220): ('FI', [[], [216]])}
say('N36 wiring 0: in each of the five open classes the sources that one choice lets be found again contain those of the other choice, strictly: the choices I, E, H, H, I, by inclusion alone',
    {tuple(c): (''.join(_names[i] for i in a), sets) for c, a, sets in _s0['amb']} == _tab0
    and all((set(sets[0]) < set(sets[1])) or (set(sets[1]) < set(sets[0])) for c, a, sets in _s0['amb'] + _s1['amb']))
say('N37 32 preparations have a send whose result has one possible source; the best policy on the 29 classes keeps 31 of them, in both wirings',
    all(s['chances'] == 32 and s['best'] == 31 for s in (_s0, _s1)))
say('N38 with each such preparation held to those sends the pairs fall 9409, 2401, 927, 769, 759, 755 and stop: 30 classes, one send in each; the new class is 220 alone in wiring 0 and 179 alone in wiring 1',
    all(s['counts2'] == [9409, 2401, 927, 769, 759, 755, 755] and s['eq2'] and len(s['cl2']) == 30 and all(len(a) == 1 for a in s['acts2']) for s in (_s0, _s1))
    and [220] in _s0['cl2'] and [200, 204, 216] in _s0['cl2'] and [179] in _s1['cl2'])
print('ALL OK' if ok else 'SOMETHING FAILED'); sys.exit(0 if ok else 1)
