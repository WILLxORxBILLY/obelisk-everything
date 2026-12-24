"""Checks for the section "Following the math" of WRITE-UP.md. Written here, from the statements in the
sources; it runs no code from the collection. Plain Python 3, exact arithmetic (fractions), fixed seeds.
Run: python3 -I quarter_turn_check.py > quarter_turn_check.log"""
from fractions import Fraction as Fr
from itertools import product
import random

ok = {}
# --- 1. The reply cycle T(a,b) = (b, 1 xor a): orbit, square, order.
T = lambda s: (s[1], 1 ^ s[0])
orbit = [(0, 0)]
for _ in range(4):
    orbit.append(T(orbit[-1]))
ok['1a orbit (0,0)->(0,1)->(1,1)->(1,0)->(0,0)'] = orbit == [(0, 0), (0, 1), (1, 1), (1, 0), (0, 0)]
ok['1b T applied twice = complement both'] = all(T(T(s)) == (1 ^ s[0], 1 ^ s[1]) for s in product((0, 1), repeat=2))
ok['1c T has order 4'] = all(T(T(T(T(s)))) == s for s in product((0, 1), repeat=2)) and any(T(T(s)) != s for s in product((0, 1), repeat=2))

# --- 2. Write each bit as a sign, +1 for 0 and -1 for 1. T becomes (u,v) -> (v,-u): a quarter turn of the square.
sg = lambda b: 1 - 2 * b
R = lambda u, v: (v, -u)
ok['2a T in signs is (u,v)->(v,-u)'] = all(tuple(map(sg, T(s))) == R(*map(sg, s)) for s in product((0, 1), repeat=2))
ok['2b each state is orthogonal to the next (dot product 0)'] = all(sg(s[0]) * sg(T(s)[0]) + sg(s[1]) * sg(T(s)[1]) == 0 for s in product((0, 1), repeat=2))

# --- 3. The two replies as 2x2 matrices. X swaps, Z compares. Their product XZ is the rotation by a quarter turn.
def mul(A, B):
    return [[sum(A[i][k] * B[k][j] for k in range(2)) for j in range(2)] for i in range(2)]
I = [[1, 0], [0, 1]]; X = [[0, 1], [1, 0]]; Z = [[1, 0], [0, -1]]
neg = lambda A: [[-x for x in r] for r in A]
XZ = mul(X, Z)
ok['3a X^2 = Z^2 = I'] = mul(X, X) == I and mul(Z, Z) == I
ok['3b XZ = -ZX (order matters)'] = XZ == neg(mul(Z, X))
ok['3c (XZ)^2 = -I'] = mul(XZ, XZ) == neg(I)
ok['3d XZ is the quarter-turn matrix [[0,-1],[1,0]]'] = XZ == [[0, -1], [1, 0]]
# left multiplication by XZ on aX + bZ gives bX - aZ: the same map as step 2
def comb(a, b):
    return [[a * X[i][j] + b * Z[i][j] for j in range(2)] for i in range(2)]
ok['3e XZ (aX+bZ) = bX - aZ, i.e. (a,b) -> (b,-a)'] = all(mul(XZ, comb(a, b)) == comb(b, -a) for a in range(-3, 4) for b in range(-3, 4))

# --- 4. The cone. For M = xX + zZ + t XZ, M^2 = (x^2 + z^2 - t^2) I. Inside the cone (t^2 > x^2+z^2) the square is
# negative (a scaled quarter turn), on the cone it is zero, outside it is positive.
def M(x, z, t):
    return [[x * X[i][j] + z * Z[i][j] + t * XZ[i][j] for j in range(2)] for i in range(2)]
rng = random.Random(7)
good = True
for _ in range(2000):
    x, z, t = (Fr(rng.randint(-20, 20), rng.randint(1, 9)) for _ in range(3))
    good &= mul(M(x, z, t), M(x, z, t)) == [[x * x + z * z - t * t, 0], [0, x * x + z * z - t * t]]
ok['4a M^2 = (x^2+z^2-t^2) I for 2000 exact random cases'] = good
ok['4b on the cone M is not zero but M^2 = 0'] = M(3, 4, 5) != [[0, 0], [0, 0]] and mul(M(3, 4, 5), M(3, 4, 5)) == [[0, 0], [0, 0]]
# pooled counts: t = A + D, x = 2B, z = A - D gives t^2 - x^2 - z^2 = 4(AD - B^2) >= 0 (Cauchy-Schwarz)
good = True
for _ in range(2000):
    n = rng.randint(1, 6)
    a = [rng.randint(-5, 5) for _ in range(n)]; b = [rng.randint(-5, 5) for _ in range(n)]
    A = sum(u * u for u in a); B = sum(u * v for u, v in zip(a, b)); D = sum(v * v for v in b)
    t, x, z = A + D, 2 * B, A - D
    good &= t * t - x * x - z * z == 4 * (A * D - B * B) and A * D - B * B >= 0
ok['4c pooled counts lie in the cone: t^2-x^2-z^2 = 4(AD-B^2) >= 0'] = good

# --- 5. Entropy 1 -> 0 -> 1 with a reversible law. Prepare (a,0) with a a fair bit; observe the first place only.
obs = {a: [] for a in (0, 1)}
for a in (0, 1):
    s = (a, 0)
    for _ in range(3):
        obs[a].append(s[0]); s = T(s)
def H(col):  # entropy in bits of the observed bit over the fair preparation
    p = Fr(sum(col), len(col))
    import math
    return 0.0 if p in (0, 1) else -(float(p) * math.log2(float(p)) + float(1 - p) * math.log2(float(1 - p)))
Hs = [H([obs[a][t] for a in (0, 1)]) for t in range(3)]
ok['5a observed entropy is 1, 0, 1'] = Hs == [1.0, 0.0, 1.0]
# the middle reading is the same for both preparations, the last differs: no stochastic map K from the middle reading
# to the last can work, because K applied to two equal inputs gives equal outputs.
ok['5b middle columns equal, last columns differ'] = obs[0][1] == obs[1][1] and obs[0][2] != obs[1][2]

# --- 6. F17: determination = derivation, and the constant 1. Over 6 cases, a question is a 0/1 row of length 6.
CASES = range(6)
def closure(S, with_one):
    gen = set(S) | ({tuple([1] * 6)} if with_one else set())
    seen = set(gen)
    while True:
        new = set()
        L = list(seen)
        for p in L:
            for q in L:
                for r in (tuple(x ^ y for x, y in zip(p, q)), tuple(x & y for x, y in zip(p, q))):
                    if r not in seen:
                        new.add(r)
        if not new:
            return seen
        seen |= new
def perpperp(S):  # all questions constant on every fibre of the record of S
    rec = {x: tuple(s[x] for s in S) for x in CASES}
    out = set()
    for q in product((0, 1), repeat=6):
        if all(q[x] == q[y] for x in CASES for y in CASES if rec[x] == rec[y]):
            out.add(q)
    return out
rng = random.Random(33)
with_eq = short = short_iff_zero = only_zero_missing = 0
N = 400
for _ in range(N):
    k = rng.randint(1, 3)
    S = [tuple(rng.randint(0, 1) for _ in CASES) for _ in range(k)]
    target = perpperp(S)
    c1, c0 = closure(S, True), closure(S, False)
    with_eq += (c1 == target)
    zero_cases = [x for x in CASES if all(s[x] == 0 for s in S)]
    is_short = c0 != target
    short += is_short
    short_iff_zero += (is_short == bool(zero_cases))
    missing = target - c0
    only_zero_missing += all(any(q[x] == 1 for x in zero_cases) for q in missing)
ok['6a with the constant: closure = S-perp-perp in 400 of 400'] = with_eq == N
ok['6b without it: short exactly when some case reads 0 on every kept question'] = short_iff_zero == N
ok['6c every missing question is one that says 1 at such an all-zero case'] = only_zero_missing == N
print('6 shortfall without the constant: %d of %d (the register reports 324 of 400 on its own draw)' % (short, N))

# --- 7. Real case: same reading = difference orthogonal to what is read. A target is forced iff it is in the span.
rng = random.Random(5)
def solve_proj(L, q):  # orthogonal projection of q onto span(L), exact (Gram-Schmidt in fractions)
    basis = []
    for v in L:
        w = list(v)
        for b in basis:
            c = sum(x * y for x, y in zip(w, b)) / sum(y * y for y in b)
            w = [x - c * y for x, y in zip(w, b)]
        if any(w):
            basis.append(w)
    p = [Fr(0)] * len(q)
    for b in basis:
        c = sum(Fr(x) * y for x, y in zip(q, b)) / sum(y * y for y in b)
        p = [x + c * y for x, y in zip(p, b)]
    return p
good = True
for _ in range(300):
    n = rng.randint(2, 6); k = rng.randint(1, n)
    L = [[Fr(rng.randint(-3, 3)) for _ in range(n)] for _ in range(k)]
    q = [Fr(rng.randint(-3, 3)) for _ in range(n)]
    h = [x - y for x, y in zip(q, solve_proj(L, q))]     # residual of q, orthogonal to every read
    in_span = not any(h)
    if not in_span:
        x0 = [Fr(rng.randint(-3, 3)) for _ in range(n)]
        xp = [a + b for a, b in zip(x0, h)]; xm = [a - b for a, b in zip(x0, h)]
        same = all(sum(a * b for a, b in zip(l, xp)) == sum(a * b for a, b in zip(l, xm)) for l in L)
        diff = sum(a * b for a, b in zip(q, xp)) != sum(a * b for a, b in zip(q, xm))
        good &= same and diff
ok['7 when q is outside the span of the reads, x+h and x-h read the same and answer differently'] = good

for k2, v in ok.items():
    print(('PASS ' if v else 'FAIL ') + k2)
print('all pass' if all(ok.values()) else 'SOME FAIL')
