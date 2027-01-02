"""Exact exploration for Obelisk/FieldWave.lean (tracker #160).

Agent-written (Claude Code, alpha-trion, 2026-11-11). ADDED candidate encoding, adopts nothing.
Pure Python with fractions; no numpy. Run: python3 FieldWave-explore.py

Model (the one encoded in Lean). Places 0..N on a line. State: R[x] (heading right), L[x]
(heading left). One step: at each place switch heading (right->left with chance aR[x],
left->right with chance aL[x]), then move one place in the heading now held. Reflecting ends:
what would move right off place N stays at N and heads left; what would move left off place 0
stays at 0 and heads right.
"""
from fractions import Fraction as F
import random

random.seed(160)


def turn(N, aR, aL, R, L):
    r = [(1 - aR[x]) * R[x] + aL[x] * L[x] for x in range(N + 1)]
    l = [aR[x] * R[x] + (1 - aL[x]) * L[x] for x in range(N + 1)]
    return r, l


def step(N, aR, aL, u):
    R, L = u
    r, l = turn(N, aR, aL, R, L)
    R2 = [l[0] if y == 0 else r[y - 1] for y in range(N + 1)]
    L2 = [r[N] if y == N else l[y + 1] for y in range(N + 1)]
    return R2, L2


def walk(N, aR, aL, u, t):
    for _ in range(t):
        u = step(N, aR, aL, u)
    return u


def occ(u):
    return [a + b for a, b in zip(*u)]


def rand_frac(lo=0, hi=1, den=7):
    return F(random.randint(lo * den, hi * den), den)


def nullspace(rows, ncols):
    """Exact nullspace basis of a matrix given as list of rows (Fractions)."""
    m = [r[:] for r in rows]
    piv = []
    r = 0
    for c in range(ncols):
        p = next((i for i in range(r, len(m)) if m[i][c] != 0), None)
        if p is None:
            continue
        m[r], m[p] = m[p], m[r]
        inv = 1 / m[r][c]
        m[r] = [v * inv for v in m[r]]
        for i in range(len(m)):
            if i != r and m[i][c] != 0:
                f = m[i][c]
                m[i] = [a - f * b for a, b in zip(m[i], m[r])]
        piv.append(c)
        r += 1
    free = [c for c in range(ncols) if c not in piv]
    basis = []
    for fc in free:
        v = [F(0)] * ncols
        v[fc] = F(1)
        for i, pc in enumerate(piv):
            v[pc] = -m[i][fc]
        basis.append(v)
    return basis


def step_matrix(N, aR, aL):
    n = 2 * (N + 1)
    cols = []
    for k in range(n):
        e = [F(0)] * n
        e[k] = F(1)
        R2, L2 = step(N, aR, aL, (e[: N + 1], e[N + 1:]))
        cols.append(R2 + L2)
    return [[cols[c][r] for c in range(n)] for r in range(n)]


def settled_space(N, aR, aL):
    M = step_matrix(N, aR, aL)
    n = len(M)
    rows = [[M[i][j] - (1 if i == j else 0) for j in range(n)] for i in range(n)]
    return nullspace(rows, n)


report = []

# (1) conservation
for trial in range(200):
    N = random.randint(0, 6)
    aR = [rand_frac(-1, 2) for _ in range(N + 1)]  # any reals: conservation needs no range
    aL = [rand_frac(-1, 2) for _ in range(N + 1)]
    u = ([rand_frac(-3, 3) for _ in range(N + 1)], [rand_frac(-3, 3) for _ in range(N + 1)])
    for t in range(5):
        assert sum(occ(walk(N, aR, aL, u, t))) == sum(occ(u))
report.append("(1) total conserved for any real switching chances: 200 random cases, 5 steps")


# (2) settled condition: bond R[x+1] = L[x], place (1-aR)R = (1-aL)L
def settled_by_condition(N, aR, aL, u):
    R, L = u
    return all(R[x + 1] == L[x] for x in range(N)) and all(
        (1 - aR[x]) * R[x] == (1 - aL[x]) * L[x] for x in range(N + 1))


for trial in range(300):
    N = random.randint(0, 5)
    aR = [rand_frac(0, 1, 4) for _ in range(N + 1)]  # includes 0 and 1
    aL = [rand_frac(0, 1, 4) for _ in range(N + 1)]
    basis = settled_space(N, aR, aL)
    for v in basis:
        u = (v[: N + 1], v[N + 1:])
        assert step(N, aR, aL, u) == u
        assert settled_by_condition(N, aR, aL, u)
    # converse: build solutions of the condition and check they are fixed
    # dimension of condition-solution space equals dimension of fixed space
    rows = []
    n = 2 * (N + 1)
    for x in range(N):
        row = [F(0)] * n
        row[x + 1] = F(1)
        row[N + 1 + x] = F(-1)
        rows.append(row)
    for x in range(N + 1):
        row = [F(0)] * n
        row[x] = 1 - aR[x]
        row[N + 1 + x] = -(1 - aL[x])
        rows.append(row)
    cb = nullspace(rows, n)
    assert len(cb) == len(basis), (N, aR, aL, len(cb), len(basis))
    for v in cb:
        u = (v[: N + 1], v[N + 1:])
        assert step(N, aR, aL, u) == u
report.append("(2) settled  <=>  R[x+1]=L[x] on every link and (1-aR[x])R[x]=(1-aL[x])L[x] at every "
              "place: 300 random cases with chances in {0,1/4,..,1}, both directions, equal dimensions")

# (2b) closed form when aL != 1: R[x] = c prod_{k<x} rho_k, L[x] = c prod_{k<=x} rho_k
for trial in range(200):
    N = random.randint(0, 5)
    aR = [rand_frac(0, 1, 5) for _ in range(N + 1)]
    aL = [F(random.randint(0, 4), 5) for _ in range(N + 1)]  # aL < 1
    rho = [(1 - aR[x]) / (1 - aL[x]) for x in range(N + 1)]
    c = rand_frac(1, 3)
    R, L, P = [], [], F(1)
    for x in range(N + 1):
        R.append(c * P)
        P *= rho[x]
        L.append(c * P)
    assert step(N, aR, aL, (R, L)) == (R, L)
    assert len(settled_space(N, aR, aL)) == 1
report.append("(2b) closed form R[x]=c*prod_{k<x} rho_k, L[x]=c*prod_{k<=x} rho_k with "
              "rho=(1-aR)/(1-aL); fixed space one-dimensional when every aL<1: 200 cases")

# (3) equal chances: settled is even, independent of the chances
for trial in range(200):
    N = random.randint(0, 6)
    a = [F(random.randint(0, 6), 7) for _ in range(N + 1)]  # a < 1
    basis = settled_space(N, a, a)
    assert len(basis) == 1
    v = basis[0]
    assert len(set(v)) == 1, v
report.append("(3) aR=aL=a(x)<1 at every place: settled pattern is constant in both headings, "
              "so the settled total is EVEN, not weighted by a: 200 cases")
# counterexample at a = 1
N = 1
a = [F(1), F(0)]
u = ([F(1), F(0)], [F(0), F(0)])
assert step(N, a, a, u) == u and occ(u) == [1, 0]
report.append("(3') with a(0)=1 (certain switch) the pattern R=(1,0), L=(0,0) is settled and "
              "uneven: totals (1,0)")

# (4) biased turning: total ratio p[x+1](1+rho_x) = rho_x (1+rho_{x+1}) p[x]
for trial in range(200):
    N = random.randint(1, 6)
    aR = [F(random.randint(0, 6), 7) for _ in range(N + 1)]
    aL = [F(random.randint(0, 6), 7) for _ in range(N + 1)]
    rho = [(1 - aR[x]) / (1 - aL[x]) for x in range(N + 1)]
    v = settled_space(N, aR, aL)[0]
    p = occ((v[: N + 1], v[N + 1:]))
    for x in range(N):
        assert p[x + 1] * (1 + rho[x]) == rho[x] * (1 + rho[x + 1]) * p[x]
    # peak bound p[x] <= p[x-1] + p[x+1] for nonneg settled patterns
    if all(t >= 0 for t in v) or all(t <= 0 for t in v):
        for x in range(1, N):
            assert abs(p[x]) <= abs(p[x - 1]) + abs(p[x + 1])
report.append("(4) settled total obeys p[x+1](1+rho_x) = rho_x(1+rho_{x+1}) p[x]; constant rho gives "
              "a geometric total; nonnegative settled totals obey p[x] <= p[x-1]+p[x+1]: 200 cases")
# a field whose exp profile cannot be a settled total: totals (1,10,1)
# p[1] = L[0] + R[2] < p[0] + p[2] = 2 < 10 for positive amounts.
report.append("(4') the profile (1,10,1) (e.g. exp(beta*Phi), Phi=(0,1,0), beta=log 10) is not the "
              "settled total of any nonnegative settled pattern under any switching chances")

# (5) no switching: pure transport with reflection, period 2(N+1)
for N in range(0, 6):
    z = [F(0)] * (N + 1)
    u = ([rand_frac(-3, 3) for _ in range(N + 1)], [rand_frac(-3, 3) for _ in range(N + 1)])
    assert walk(N, z, z, u, 2 * (N + 1)) == u
    w = walk(N, z, z, u, N + 1)
    assert w == (u[1][::-1], u[0][::-1])
report.append("(5) no switching: after N+1 steps R,L become mirrored L,R; after 2(N+1) steps the "
              "state returns exactly: N=0..5")


# (5b) second-order law with place-dependent chances, interior 2 <= x <= N-2
def sigma(aR, aL, y):
    return 1 - aR[y] - aL[y]


for trial in range(300):
    N = random.randint(4, 8)
    aR = [rand_frac(0, 1) for _ in range(N + 1)]
    aL = [rand_frac(0, 1) for _ in range(N + 1)]
    u = ([rand_frac(0, 3) for _ in range(N + 1)], [rand_frac(0, 3) for _ in range(N + 1)])
    u0, u1, u2 = u, step(N, aR, aL, u), step(N, aR, aL, step(N, aR, aL, u))
    p0, p1, p2 = occ(u0), occ(u1), occ(u2)
    r, l = turn(N, aR, aL, *u0)
    for x in range(2, N - 1):
        rhs = ((1 - aR[x - 1]) * p1[x - 1] + (1 - aL[x + 1]) * p1[x + 1]
               - sigma(aR, aL, x - 1) * l[x] - sigma(aR, aL, x + 1) * r[x])
        assert p2[x] == rhs
report.append("(5b) interior law p2[x] = (1-aR[x-1])p1[x-1] + (1-aL[x+1])p1[x+1] "
              "- s[x-1]*l0[x] - s[x+1]*r0[x], s = 1-aR-aL, r0,l0 the post-switch amounts: 300 cases")

# (5c) no closed second-order law in the total alone when s[x-1] != s[x+1]
N = 4
aR = [F(0), F(0), F(0), F(0), F(0)]
aL = [F(0), F(0), F(0), F(1, 2), F(0)]  # s[1] = 1, s[3] = 1/2 (found by exhaustive search
# over chances in {0, 1/2, 1} for N = 4)
n = 2 * (N + 1)
rows = []
for x in range(N + 1):  # p0 = 0
    row = [F(0)] * n
    row[x] = F(1)
    row[N + 1 + x] = F(1)
    rows.append(row)
S = step_matrix(N, aR, aL)
for x in range(N + 1):  # p1 = 0
    rows.append([S[x][j] + S[N + 1 + x][j] for j in range(n)])
ker = nullspace(rows, n)
found = None
for v in ker:
    d = (v[: N + 1], v[N + 1:])
    p2 = occ(walk(N, aR, aL, d, 2))
    if p2[2] != 0:
        found = d
        break
assert found is not None
base = F(3)
uu = ([base + t for t in found[0]], [base + t for t in found[1]])
vv = ([base] * (N + 1), [base] * (N + 1))
assert min(uu[0] + uu[1]) >= 0
assert occ(uu) == occ(vv)
assert occ(step(N, aR, aL, uu)) == occ(step(N, aR, aL, vv))
assert occ(walk(N, aR, aL, uu, 2))[2] != occ(walk(N, aR, aL, vv, 2))[2]
report.append(f"(5c) N=4, aR=(0,0,0,0,0), aL=(0,0,0,1/2,0): states u={uu} and v={vv} have equal totals at "
              f"steps 0 and 1 everywhere but totals {occ(walk(N, aR, aL, uu, 2))[2]} vs "
              f"{occ(walk(N, aR, aL, vv, 2))[2]} at place 2 at step 2: no law in the total alone")

if __name__ == "__main__":
    for line in report:
        print(line)
    print("ALL CHECKS PASSED")
