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
say('M2a square of a word has sign (-1)^AND(x,z)', all(mul(w, w) == (0, 0, (2 * w[2] + 2 * (w[0] & w[1])) % 4) for w in W))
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
say('M6b (xX+zZ)^2 = (x^2+z^2) I: the cross terms cancel because of the sign', all(mm(lin((x, X), (z, Z)), lin((x, X), (z, Z))) == lin((x * x + z * z, I2)) for x, z, h in pts))
say('M6c 4 det D = (1-h)^2 - x^2 - z^2 for D = ((1-h) I + xX + zZ)/2', all(4 * det(lin(((1 - h) / 2, I2), (x / 2, X), (z / 2, Z))) == (1 - h) ** 2 - x * x - z * z for x, z, h in pts))
say('M6d control: with two commuting exchanges the square is not a number times I (pyramid, not cone)', any(mm(lin((x, Z), (z, I2)), lin((x, Z), (z, I2))) != lin((x * x + z * z, I2)) for x, z, h in pts))
say('M6e r^2 - t^2 = 2[L(t) - L(r)] with L(u) = (1-u^2)/2', all((x * x) - (h * h) == 2 * ((1 - h * h) / 2 - (1 - x * x) / 2) for x, z, h in pts))
# M10: ports of the exterior element J D are the directions where the form w^T D w is zero
def quad(D, w): return sum(w[i] * D[i][j] * w[j] for i in range(2) for j in range(2))
def wedge(a, b): return a[0] * b[1] - a[1] * b[0]
okp = True
for x, z, h in pts[:120]:
    D = lin(((1 - h) / 2, I2), (x / 2, X), (z / 2, Z)); A = mm(J, D)
    for w in [(Fr(a), Fr(b)) for a in range(-4, 5) for b in range(-4, 5) if (a, b) != (0, 0)]:
        Aw = (A[0][0] * w[0] + A[0][1] * w[1], A[1][0] * w[0] + A[1][1] * w[1])
        okp = okp and ((wedge(w, Aw) == 0) == (quad(D, w) == 0))
say('M10a a direction is kept by J D exactly when the form of D is zero on it (ports are roots)', okp)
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
print('ALL OK' if ok else 'SOMETHING FAILED'); sys.exit(0 if ok else 1)
