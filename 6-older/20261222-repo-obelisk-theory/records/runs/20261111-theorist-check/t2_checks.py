"""Exact checks for group T2 of the theorist check (agent-written 2026-11-11; tracker #163).

Python standard library only, rational arithmetic (fractions.Fraction) throughout.
Run: python3 -I t2_checks.py   (prints one line per check and exits non-zero on any failure)

The round trip is C-044's loopM: M[x][y] = sum_s K[x][s] * w[s] * rho[s] * K[y][s].
Nothing here adopts anything; the numbers are test cases, not candidates for the theory.
"""
from fractions import Fraction as F
import random
import sys

random.seed(20261111)
FAIL = []


def check(name, ok):
    print(("PASS " if ok else "FAIL ") + name)
    if not ok:
        FAIL.append(name)


def rnd(lo=0, hi=5, den=4):
    return F(random.randint(lo * den, hi * den), den)


def matmul(A, B):
    return [[sum(A[i][k] * B[k][j] for k in range(len(B))) for j in range(len(B[0]))]
            for i in range(len(A))]


def transpose(A):
    return [list(r) for r in zip(*A)]


def loopM(K, w, rho):
    X, S = len(K), len(K[0])
    return [[sum(K[x][s] * w[s] * rho[s] * K[y][s] for s in range(S)) for y in range(X)]
            for x in range(X)]


def rank(A):
    A = [row[:] for row in A]
    r = 0
    rows, cols = len(A), len(A[0]) if A else 0
    for c in range(cols):
        piv = next((i for i in range(r, rows) if A[i][c] != 0), None)
        if piv is None:
            continue
        A[r], A[piv] = A[piv], A[r]
        for i in range(rows):
            if i != r and A[i][c] != 0:
                f = A[i][c] / A[r][c]
                A[i] = [a - f * b for a, b in zip(A[i], A[r])]
        r += 1
    return r


def inertia_above(M, t):
    """Number of characteristic values of the symmetric rational M strictly above t, exactly,
    by symmetric Gaussian elimination (Sylvester's law of inertia) on M - tI."""
    n = len(M)
    A = [[M[i][j] - (t if i == j else 0) for j in range(n)] for i in range(n)]
    pos = 0
    idx = list(range(n))
    while idx:
        # pick a pivot with non-zero diagonal; otherwise use a 2x2 block
        p = next((i for i in idx if A[i][i] != 0), None)
        if p is not None:
            d = A[p][p]
            if d > 0:
                pos += 1
            rest = [i for i in idx if i != p]
            for i in rest:
                for j in rest:
                    A[i][j] -= A[i][p] * A[p][j] / d
            idx = rest
            continue
        # all remaining diagonals zero: find an off-diagonal non-zero
        pair = next(((i, j) for i in idx for j in idx if i < j and A[i][j] != 0), None)
        if pair is None:
            break  # the rest is zero
        i, j = pair
        # the 2x2 block [[0,a],[a,0]] has one positive and one negative value
        pos += 1
        a = A[i][j]
        rest = [k for k in idx if k not in (i, j)]
        # eliminate with the block inverse [[0,1/a],[1/a,0]]
        for k in rest:
            for l in rest:
                A[k][l] -= (A[k][i] * A[j][l] + A[k][j] * A[i][l]) / a
        idx = rest
    return pos


def charpoly(A):
    """Coefficients c_0..c_n of det(xI - A), c_n = 1, by Faddeev-LeVerrier (exact)."""
    n = len(A)
    I = [[F(int(i == j)) for j in range(n)] for i in range(n)]
    c = [F(0)] * (n + 1)
    c[n] = F(1)
    Mk = [[F(0)] * n for _ in range(n)]
    for k in range(1, n + 1):
        Mk = [[sum(A[i][l] * Mk[l][j] for l in range(n)) + c[n - k + 1] * I[i][j]
               for j in range(n)] for i in range(n)]
        AM = matmul(A, Mk)
        c[n - k] = -sum(AM[i][i] for i in range(n)) / k
    return c


def polymul_xpow(c, p):
    return [F(0)] * p + c


# ---------------------------------------------------------------- candidates 1 and 2
for trial in range(30):
    X, S = random.randint(2, 4), random.randint(1, 4)
    K = [[rnd() for _ in range(S)] for _ in range(X)]
    w = [rnd() for _ in range(S)]
    rho = [rnd(0, 1, 6) for _ in range(S)]
    rho2 = [r + rnd(0, 1, 6) for r in rho]  # rho <= rho2
    M, M2 = loopM(K, w, rho), loopM(K, w, rho2)
    # quadratic form identity and non-negativity
    u = [rnd(-3, 3) for _ in range(X)]
    q = sum(u[x] * M[x][y] * u[y] for x in range(X) for y in range(X))
    q2 = sum(w[s] * rho[s] * sum(K[x][s] * u[x] for x in range(X)) ** 2 for s in range(S))
    ok_q = (q == q2) and q >= 0
    # Weyl, exactly: for every threshold t, #values of M above t <= #values of M2 above t
    ts = [F(k, 4) for k in range(-4, 200)]
    ok_w = all(inertia_above(M, t) <= inertia_above(M2, t) for t in ts)
    # no negative value: none below 0 means #above(-eps) ... use #above(t) for t<0 equals X
    ok_psd = inertia_above(M, F(-1, 10 ** 6)) == X
    # trace
    ok_tr = sum(M[x][x] for x in range(X)) <= sum(M2[x][x] for x in range(X))
    if not (ok_q and ok_w and ok_psd and ok_tr):
        check(f"cand 1-2 trial {trial}", False)
check("cand 1: uM u = sum_s w rho (K^T u)_s^2 >= 0 (30 random rational cases)", not FAIL)
check("cand 2: k-th value monotone in rho, every k, via exact inertia counts", not FAIL)

# ---------------------------------------------------------------- candidate 3
ok3 = True
for trial in range(30):
    X, S = random.randint(1, 4), random.randint(1, 4)
    K = [[rnd() for _ in range(S)] for _ in range(X)]
    w = [rnd() for _ in range(S)]
    rho = [rnd(0, 1, 6) if random.random() < 0.7 else F(0) for _ in range(S)]
    M = loopM(K, w, rho)
    D = [[w[s] * rho[s] if s == t else F(0) for t in range(S)] for s in range(S)]
    # A = K, C = D K^T: A C = M, C A = D K^T K (similar to D^1/2 K^T K D^1/2)
    CA = matmul(D, matmul(transpose(K), K))
    lhs = polymul_xpow(charpoly(M), S)
    rhs = polymul_xpow(charpoly(CA), X)
    ok3 &= (lhs == rhs)
    lit = sum(1 for s in range(S) if w[s] * rho[s] > 0)
    ok3 &= rank(M) <= lit
check("cand 3: x^|S| charpoly(place side) = x^|X| charpoly(patch side); rank <= lit patches", ok3)

# ---------------------------------------------------------------- candidate 4
ok4 = True
for trial in range(30):
    X, S = 4, 2
    K = [[rnd(0, 3) for _ in range(S)] for _ in range(X)]
    w = [F(1), F(1)]
    rho = [F(1, 2), F(0)]  # patch 1 sends nothing back
    # u with sum_x K[x][0] u[x] = 0 but generally sum_x K[x][1] u[x] != 0
    u = [rnd(-3, 3) for _ in range(X)]
    if K[0][0] == 0:
        continue
    u[0] = -sum(K[x][0] * u[x] for x in range(1, X)) / K[0][0]
    M = loopM(K, w, rho)
    Mu = [sum(M[x][y] * u[y] for y in range(X)) for x in range(X)]
    ok4 &= all(v == 0 for v in Mu)
    # converse: a u with (K^T u)_0 != 0 does come back somewhere
    u2 = u[:]
    u2[0] += 1
    Mu2 = [sum(M[x][y] * u2[y] for y in range(X)) for x in range(X)]
    ok4 &= any(v != 0 for v in Mu2)
check("cand 4: cancel at every patch with w rho > 0 => never comes back; and only then", ok4)

# ---------------------------------------------------------------- candidate 5
dirX = [0, 0, 1, 1, 2]
dirS = [0, 1, 1, 2, 2, 0]
K = [[rnd(1, 3) if dirS[s] == dirX[x] else F(0) for s in range(6)] for x in range(5)]
w = [rnd(1, 2) for _ in range(6)]
rho = [rnd(0, 1, 6) for _ in range(6)]
M = loopM(K, w, rho)
ok5 = all(M[x][y] == 0 for x in range(5) for y in range(5) if dirX[x] != dirX[y])
rho2 = rho[:]
for s in range(6):
    if dirS[s] == 1:
        rho2[s] += 1
M2 = loopM(K, w, rho2)
ok5 &= all(M[x][y] == M2[x][y] for x in range(5) for y in range(5) if dirX[x] != 1)
# values of M = union of block values: inertia counts add over blocks
blocks = {d: [x for x in range(5) if dirX[x] == d] for d in set(dirX)}
for t in [F(k, 4) for k in range(-4, 120)]:
    tot = sum(inertia_above([[M[i][j] for j in b] for i in b], t) for b in blocks.values())
    ok5 &= (tot == inertia_above(M, t))
check("cand 5: own-direction K => block-diagonal; other blocks unchanged; values = blocks' values",
      ok5)

# ---------------------------------------------------------------- candidate 6
ok6 = True
for trial in range(30):
    m, n, r = random.randint(2, 5), random.randint(2, 5), random.randint(1, 3)
    P = [[rnd(-2, 2) for _ in range(r)] for _ in range(m)]
    C = [[rnd(-2, 2) for _ in range(r)] for _ in range(r)]
    Q = [[rnd(-2, 2) for _ in range(n)] for _ in range(r)]
    ok6 &= rank(matmul(matmul(P, C), Q)) <= r
check("cand 6: rank(P C Q) <= r", ok6)

# ---------------------------------------------------------------- candidate 7
# one place with response g(y) = gamma y/(1+y), self-return lam, drive f: the state solves
# lam e^2 + (f + 1 - gamma lam) e - gamma f = 0; product of roots -gamma f/lam < 0, so exactly one
# positive root, the same for both uncoupled places; it rises with f (checked by the sign of the
# quadratic at the earlier root).
ok7 = True
gamma, lam = F(3), F(1, 2)
prev = None
for k in range(1, 40):
    f = F(k, 7)
    a, b, c = lam, f + 1 - gamma * lam, -gamma * f
    ok7 &= (c / a) < 0  # one positive root
    if prev is not None:
        # quadratic at the previous state is negative => the new positive root is larger
        ok7 &= a * prev * prev + b * prev + c < 0
    # bracket the root exactly by bisection to 1e-12 and keep the lower end
    lo, hi = F(0), F(100)
    for _ in range(60):
        mid = (lo + hi) / 2
        if a * mid * mid + b * mid + c > 0:
            hi = mid
        else:
            lo = mid
    prev = lo
check("cand 7: both uncoupled places have the one positive state, rising with the shared drive",
      ok7)

# ---------------------------------------------------------------- candidate 8
def g8(y):
    if y <= 0:
        return F(0)
    if y <= 2:
        return y * (8 - (y - 1) ** 3)
    return F(14)


def g8_poly_deriv(y):  # derivative of y(8-(y-1)^3) on (0, 2)
    return 8 - (y - 1) ** 3 - 3 * y * (y - 1) ** 2


grid = [F(k, 50) for k in range(-20, 300)]
ok8 = all(g8(a) <= g8(b) for a, b in zip(grid, grid[1:]))            # non-decreasing
pos = [y for y in grid if y > 0]
ok8 &= all(g8(b) / b < g8(a) / a for a, b in zip(pos, pos[1:]))       # g(y)/y strictly falling
ok8 &= g8(F(1)) == 8 and g8_poly_deriv(F(1)) == 8                     # slope = secant at y* = 1
lam8 = F(1, 8)
ok8 &= g8(lam8 * 8) == 8 and F(9) * lam8 > 1 and g8_poly_deriv(F(1)) * lam8 == 1
check("cand 8: g8 in the class, lit state e=8 at lam=1/8, local gain exactly 1", ok8)

ok8b = True
for gamma in [F(2), F(3), F(5, 2), F(7)]:
    for lam in [F(1), F(1, 2), F(3, 4)]:
        if gamma * lam <= 1:
            continue
        e = (gamma * lam - 1) / lam
        y = lam * e
        ok8b &= gamma * y / (1 + y) == e
        d = gamma / (1 + y) ** 2
        ok8b &= d * lam == 1 / (gamma * lam) and d * lam < 1
        ok8b &= e - d * y > 0  # the fitted straight line infers a positive outside drive
check("cand 8: gamma y/(1+y): local gain 1/(gamma lam) < 1, fitted drive > 0", ok8b)

print("ALL PASS" if not FAIL else f"{len(FAIL)} FAILED: {FAIL}")
sys.exit(1 if FAIL else 0)
