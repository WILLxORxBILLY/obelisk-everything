"""Exact checks for T4 (balanced laws, loops and descent). Agent-written; tracker #163.

Python standard library only. Rational arithmetic (fractions) wherever no logarithm is involved;
the two entropy checks use floats and say so. Run: python3 t4_checks.py
Index convention, as in Obelisk.DriftDiffusion: k[i][j] is the rate from i to j;
netFlow(k,u)[i] = sum_j (k[j][i]*u[j] - k[i][j]*u[i]); flowStep = u + tau*netFlow.
"""
from fractions import Fraction as F
import math
import random

random.seed(163)


def net(k, u):
    n = len(u)
    return [sum(k[j][i] * u[j] - k[i][j] * u[i] for j in range(n)) for i in range(n)]


def step(tau, k, u):
    g = net(k, u)
    return [u[i] + tau * g[i] for i in range(len(u))]


def table(tau, k, n_steps=1):
    """Column convention: T[i][j] = what n steps put at i from one unit at j."""
    n = len(k)
    cols = []
    for j in range(n):
        u = [F(1) if l == j else F(0) for l in range(n)]
        for _ in range(n_steps):
            u = step(tau, k, u)
        cols.append(u)
    return [[cols[j][i] for j in range(n)] for i in range(n)]


def check(name, cond):
    print(("PASS " if cond else "FAIL ") + name)
    assert cond


# --- Candidate 1: Kolmogorov, both directions, by the path construction -----------------------
def random_reversible(n):
    pi = [F(random.randint(1, 9), random.randint(1, 9)) for _ in range(n)]
    k = [[F(0)] * n for _ in range(n)]
    for i in range(n):
        for j in range(i + 1, n):
            if random.random() < 0.6 or j == i + 1:
                s = F(random.randint(1, 9), random.randint(1, 5))  # symmetric flux k_ij pi_i
                k[i][j] = s / pi[i]
                k[j][i] = s / pi[j]
    return k, pi


def path_pattern(k):
    """pi_j = product of k[a][b]/k[b][a] along a breadth-first path from place 0."""
    n = len(k)
    pi = [None] * n
    pi[0] = F(1)
    queue = [0]
    while queue:
        a = queue.pop(0)
        for b in range(n):
            if k[a][b] > 0 and pi[b] is None:
                pi[b] = pi[a] * k[a][b] / k[b][a]
                queue.append(b)
    return pi


for trial in range(20):
    n = random.randint(3, 7)
    k, _ = random_reversible(n)
    pi = path_pattern(k)
    ok = all(k[i][j] * pi[i] == k[j][i] * pi[j] for i in range(n) for j in range(n))
    check(f"Kolmogorov path construction balances (trial {trial}, n={n})", ok)
    # loop products agree on random closed walks along links
    for _ in range(5):
        L = random.randint(2, 8)
        p = [0]
        for _ in range(L - 1):
            nb = [b for b in range(n) if k[p[-1]][b] > 0]
            p.append(random.choice(nb))
        if k[p[-1]][0] == 0:
            continue
        p.append(0)
        fw = math.prod(k[p[t]][p[t + 1]] for t in range(len(p) - 1))
        bw = math.prod(k[p[t + 1]][p[t]] for t in range(len(p) - 1))
        assert fw == bw

# change of units: unitRate k^ i j = c_i k_ij keeps fluxes; loop ratios unchanged
k, _ = random_reversible(5)
k[0][1] *= 2  # break balance
c = [F(random.randint(1, 9), random.randint(1, 9)) for _ in range(5)]
kh = [[c[i] * k[i][j] for j in range(5)] for i in range(5)]
kt = [[k[i][j] * c[i] / c[j] for j in range(5)] for i in range(5)]
walk = [0, 1, 2, 3, 4, 0]
links = all(k[walk[t]][walk[t + 1]] > 0 and k[walk[t + 1]][walk[t]] > 0 for t in range(5))
if links:
    ratio = lambda kk: math.prod(kk[walk[t]][walk[t + 1]] / kk[walk[t + 1]][walk[t]] for t in range(5))
    check("loop ratio unchanged under unitRate (c_i k_ij)", ratio(kh) == ratio(k))
    check("loop ratio unchanged under simRate (k_ij c_i/c_j)", ratio(kt) == ratio(k))
w = [F(random.randint(1, 9)) for _ in range(5)]
lhs = net(k, [c[j] * w[j] for j in range(5)])
rhs = net(kh, w)
check("netFlow k (c*w) = netFlow (c_i k_ij) w", lhs == rhs)

# --- Candidate 2: fields read at the two ends -------------------------------------------------
cub = lambda x, y: x * x * y - x * y * y
for (a, b, cc), want in [((0, 1, 2), -2), ((1, 3, 7), -48), ((F(1, 2), -2, 4), F(105, 2))]:
    s = cub(a, b) + cub(b, cc) + cub(cc, a)
    check(f"cubic loop sum at {(a, b, cc)} is {want}", s == want == -(a - b) * (b - cc) * (cc - a))
G = lambda d: 1 + max(d, 0)
check("lead's rate 1+max(d,0) on (0,1,2): loop products 4 and 3",
      G(1) * G(1) * G(-2) == 4 and G(-1) * G(-1) * G(2) == 3)

# --- Candidate 3: tables ------------------------------------------------------------------------
two = [[F(0), F(1)], [F(2), F(0)]]
pi2 = [F(2, 3), F(1, 3)]
tau = F(1, 4)
P = table(tau, two)
check("two places balanced against (2/3,1/3)", two[0][1] * pi2[0] == two[1][0] * pi2[1])
check("right side: P_ij pi_j symmetric", P[0][1] * pi2[1] == P[1][0] * pi2[0])
check("wrong side: pi_i P_ij not symmetric (4tau/3 vs tau/3)",
      pi2[0] * P[0][1] == 4 * tau / 3 and pi2[1] * P[1][0] == tau / 3)

one = [[F(0), F(1), F(0)], [F(0), F(0), F(1)], [F(1), F(0), F(0)]]
P1 = table(F(1, 2), one, 1)
P3 = table(F(1, 2), one, 3)
check("one-way loop, tau=1/2: one-step table not symmetric", P1 != [list(r) for r in zip(*P1)])
check("one-way loop, tau=1/2: three-step table = (2I+3S+3S^2)/8, symmetric",
      P3 == [[F(2, 8) if i == j else F(3, 8) for j in range(3)] for i in range(3)])
check("one-way loop, tau=1: three-step table is the identity",
      table(F(1), one, 3) == [[F(int(i == j)) for j in range(3)] for i in range(3)])

ring = [[F(int((j - i) % 4 in (1, 3))) for j in range(4)] for i in range(4)]


def psd(M):
    """Exact positive semi-definiteness test by symmetric Gaussian elimination."""
    A = [r[:] for r in M]
    n = len(A)
    for p in range(n):
        if A[p][p] < 0:
            return False
        if A[p][p] == 0:
            if any(A[p][q] != 0 for q in range(p, n)):
                return False
            continue
        for r in range(p + 1, n):
            f = A[r][p] / A[p][p]
            for q in range(p, n):
                A[r][q] -= f * A[p][q]
    return True


for t, want in [(F(1, 4), True), (F(1, 4) + F(1, 100), False), (F(49, 100), False), (F(1, 5), True)]:
    W = [list(r) for r in zip(*table(t, ring))]  # row convention; pi = 1
    check(f"ring of four weighted table PSD at tau={t}: {want}", psd(W) == want)
alt = [1, -1, 1, -1]
W = [list(r) for r in zip(*table(F(49, 100), ring))]
q = sum(alt[i] * W[i][j] * alt[j] for i in range(4) for j in range(4))
check("ring at 0.49: form at alternating pattern = 4(1-1.96) = -96/25", q == F(-96, 25))
check("ring at 0.49: alternating factor -24/25", step(F(49, 100), ring, [F(a) for a in alt]) ==
      [F(-24, 25) * a for a in alt])

# --- Candidate 4: decreasing quantities -----------------------------------------------------------
tri = [[0, 1.5, 1], [1, 0, 1.5], [1.5, 1, 0]]  # C-050's driven triangle, settled even pattern
v = [1.0, 1.0, 1.0]
u = [2.0, 0.5, 0.5]
H = lambda u: sum(x * math.log(x / y) for x, y in zip(u, v))
prev = H(u)
ok = True
for _ in range(30):
    u = step(0.3, tri, u)  # 0.3 * 2.5 = 0.75 <= 1
    h = H(u)
    ok = ok and h <= prev + 1e-15
    prev = h
check("driven triangle: relative entropy to the settled pattern never rises (floats)", ok)

# exact fall of sum (u-pi)^2/pi under balance (two places), against the Lean identity
u = [F(5, 7), F(2, 7)]
t = F(1, 5)
U = step(t, two, u)
Wt = [list(r) for r in zip(*table(t, two))]
lhs = sum((u[i] - pi2[i]) ** 2 / pi2[i] for i in range(2)) - sum((U[i] - pi2[i]) ** 2 / pi2[i] for i in range(2))
rhs = sum(pi2[i] * sum(Wt[i][j] * (u[j] / pi2[j] - U[i] / pi2[i]) ** 2 for j in range(2)) for i in range(2))
check("exact fall of the weighted square distance in one step", lhs == rhs and lhs > 0)

# --- Candidate 5: entropy production rate ---------------------------------------------------------
sig = 0.5 * sum((tri[i][j] - tri[j][i]) * math.log(tri[i][j] / tri[j][i])
                for i in range(3) for j in range(3) if i != j)
check("driven triangle at the even pattern: sigma = (3/2) log(3/2) > 0 (floats)",
      abs(sig - 1.5 * math.log(1.5)) < 1e-12 and sig > 0)

# --- Candidate 6: traffic bounds the dual transport form -----------------------------------------
for trial in range(50):
    n = 6
    edges = [(i, (i + 1) % n) for i in range(n)] + [((i + 1) % n, i) for i in range(n)]
    J = {e: F(random.randint(0, 5), random.randint(1, 3)) for e in edges}
    u = [F(random.randint(0, 9)) for _ in range(n)]
    u2 = [u[i] + sum(J.get((j, i), 0) - J.get((i, j), 0) for j in range(n)) for i in range(n)]
    phi = [F(0)]
    for i in range(1, n):
        phi.append(phi[-1] + F(random.randint(-4, 4), 4))  # steps of at most one
    if abs(phi[-1] - phi[0]) > 1:
        continue
    assert sum(phi[i] * (u2[i] - u[i]) for i in range(n)) <= sum(J.values())
print("PASS traffic dual bound on random flows round a ring of six")

# --- Candidate 7 (supporting): one-way ring of n at the boundary step has period exactly n -------
for n in range(3, 9):
    kr = [[F(int(j == (i + 1) % n)) for j in range(n)] for i in range(n)]
    e0 = [F(int(i == 0)) for i in range(n)]
    u = e0
    periods = []
    for m in range(1, n + 1):
        u = step(F(1), kr, u)
        if u == e0:
            periods.append(m)
    check(f"one-way ring of {n}: first return after exactly {n} steps", periods == [n])
print("all checks passed")
