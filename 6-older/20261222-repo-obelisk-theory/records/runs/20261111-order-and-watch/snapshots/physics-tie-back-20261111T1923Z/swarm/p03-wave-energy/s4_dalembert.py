"""S4 checks: the right-angle cast as d'Alembert's formula (agent-written, package p03).

Meridian half-plane coordinates (r, h): r = distance from the axis, h = height.
Cone surface Sigma: r + h = 1.  A place p = (r, h) outside: r + h > 1.
Down cast lands at (r, 1 - r); across cast lands at (1 - h, h); arm length d = r + h - 1.
Mirror of p through Sigma: p* = (1 - h, 1 - r).

Run:  cd <this folder>; PYTHONDONTWRITEBYTECODE=1 <venv python> s4_dalembert.py
"""
import numpy as np
from scipy.special import j0
from scipy.integrate import quad

rng = np.random.default_rng(20261111)
out = []


def say(*a):
    s = " ".join(str(x) for x in a)
    print(s)
    out.append(s)


# ---------------------------------------------------------------- 1. lattice identity, integers
N = 40                      # lattice spacing 1/N; surface is i + j = N
F = rng.integers(-10**6, 10**6, size=2 * N + 2)
G = rng.integers(-10**6, 10**6, size=2 * N + 2)
phi = F[:, None] + G[None, :]          # phi(i, j) = F(i) + G(j), exact integers
mixed = phi[1:, 1:] - phi[1:, :-1] - phi[:-1, 1:] + phi[:-1, :-1]
say("1. lattice rule phi(i+1,j+1)-phi(i+1,j)-phi(i,j+1)+phi(i,j) on F(i)+G(j): max |.| =",
    int(np.abs(mixed).max()))

# converse: any lattice field obeying the rule is F(i)+G(j).  Build one by the rule from
# arbitrary boundary values on the two lattice axes, then check separability.
M = 30
psi = np.zeros((M, M), dtype=np.int64)
psi[0, :] = rng.integers(-1000, 1000, M)
psi[:, 0] = rng.integers(-1000, 1000, M)
psi[0, 0] = psi[0, 0]
for i in range(M - 1):
    for j in range(M - 1):
        psi[i + 1, j + 1] = psi[i + 1, j] + psi[i, j + 1] - psi[i, j]
sep_err = psi - (psi[:, [0]] + psi[[0], :] - psi[0, 0])
say("   converse: field built by the rule minus (psi(i,0)+psi(0,j)-psi(0,0)): max |.| =",
    int(np.abs(sep_err).max()))

# ---------------------------------------------------------------- 2. mirror (parallelogram) identity
bad = 0
cnt = 0
for i in range(0, N + 1):
    for j in range(0, N + 1):
        if i + j < N:
            continue
        down, across, star = (i, N - i), (N - j, j), (N - j, N - i)
        lhs = phi[i, j] + phi[star]
        rhs = phi[down] + phi[across]
        bad += int(lhs != rhs)
        cnt += 1
say("2. mirror identity phi(p)+phi(p*) = phi(down)+phi(across) on all", cnt,
    "lattice places of the law region: failures =", bad)

# ---------------------------------------------------------------- 3. one-sided discrete d'Alembert
# phi(p) = phi(down) + sum_{m=N-i}^{j-1} [phi(N-m, m+1) - phi(N-m, m)]
# uses only the lit strip on the two diagonals i+j = N and i+j = N+1.
bad = 0
for i in range(0, N + 1):
    for j in range(0, N + 1):
        if i + j < N:
            continue
        s = phi[i, N - i]
        for m in range(N - i, j):
            s += phi[N - m, m + 1] - phi[N - m, m]
        bad += int(s != phi[i, j])
say("3. one-sided discrete d'Alembert from the strip on diagonals N, N+1: failures =", bad)

# ---------------------------------------------------------------- 4. CFL=1 leapfrog is the same rule
# (tau, xi) = (i + j, j - i): phi(n+1,k) = phi(n,k+1) + phi(n,k-1) - phi(n-1,k).
bad = 0
for i in range(1, 2 * N):
    for j in range(1, 2 * N):
        # centre (i, j); n = i+j; neighbours (i+1,j+1) [n+1], (i,j+1),(i+1,j) [n], ...
        pass
# the leapfrog stencil centred at lattice point c=(i,j): n+1 -> (i+1,j+1); n at k+-1 -> (i,j+1),(i+1,j);
# n-1 -> (i,j).  That is literally the lattice rule; nothing more to compute.
say("4. CFL=1 leapfrog stencil in (tau=i+j, xi=j-i) coordinates is the same four points: identity by relabelling")

# ---------------------------------------------------------------- 5. continuum d'Alembert, quadrature
# tau = r + h - 1 (= d), xi = h - r.  f(xi) = phi on Sigma, q(xi) = d phi/d tau on Sigma = (phi_r+phi_h)/2.
Fc = lambda r: np.sin(3.1 * r) + r ** 3
dF = lambda r: 3.1 * np.cos(3.1 * r) + 3 * r ** 2
Gc = lambda h: np.exp(-h) * np.cos(5 * h)
dG = lambda h: -np.exp(-h) * np.cos(5 * h) - 5 * np.exp(-h) * np.sin(5 * h)
phic = lambda r, h: Fc(r) + Gc(h)


def on_sigma(xi):
    r, h = (1 - xi) / 2, (1 + xi) / 2
    return r, h


f = lambda xi: phic(*on_sigma(xi))
q = lambda xi: 0.5 * (dF(on_sigma(xi)[0]) + dG(on_sigma(xi)[1]))
worst = 0.0
for _ in range(200):
    h = rng.uniform(0, 1)
    r = rng.uniform(1 - h, 1)
    d, xi = r + h - 1, h - r
    lo, hi = xi - d, xi + d
    # endpoints are the cast points:
    assert np.allclose(on_sigma(lo), (r, 1 - r)) and np.allclose(on_sigma(hi), (1 - h, h))
    val = 0.5 * (f(lo) + f(hi)) + 0.5 * quad(q, lo, hi, epsabs=1e-13, epsrel=1e-13)[0]
    worst = max(worst, abs(val - phic(r, h)))
say("5. continuum d'Alembert on 200 random places; interval endpoints = cast points (asserted);"
    " max |formula - phi| =", f"{worst:.2e}")

# ---------------------------------------------------------------- 6. domain of dependence = law region
# Lattice: a place (i,j) with i,j >= 0 is in D+(Sigma segment) iff every monotone (down/across)
# lattice path from it meets i+j = N with 0<=i,j<=N before leaving the quadrant.
# Monotone paths decrease i+j by one per step, so it meets the diagonal unless it exits first.
# It suffices to test the two extreme paths (all down, all across).  Compare with law region.
L = 2 * N
mismatch = 0
for i in range(0, L):
    for j in range(0, L):
        if i + j < N:
            continue
        down_ok = (N - i) >= 0          # all-down path reaches (i, N-i) with height >= 0
        across_ok = (N - j) >= 0        # all-across path reaches (N-j, j) with r >= 0
        dod = down_ok and across_ok
        law = (i <= N) and (j <= N)
        mismatch += int(dod != law)
say("6. domain of dependence of the surface vs law region (i<=N, j<=N) on", L * L, "points: mismatches =",
    mismatch)

# ---------------------------------------------------------------- 7. massive case: Riemann function
# phi_rh + (m^2/4) phi = 0 ; R(a,b) = J0(m sqrt(a b)) solves it with R = 1 on a=0 and b=0.
m = 2.7
eps = 1e-4
worst = 0.0
for _ in range(50):
    a, b = rng.uniform(0.05, 1.0, 2)
    R = lambda a, b: j0(m * np.sqrt(a * b))
    mixed = (R(a + eps, b + eps) - R(a + eps, b - eps) - R(a - eps, b + eps) + R(a - eps, b - eps)) / (4 * eps * eps)
    worst = max(worst, abs(mixed + m * m / 4 * R(a, b)))
say("7. Riemann function J0(m sqrt(ab)) for phi_rh + m^2/4 phi = 0: max residual (FD, eps=1e-4) =",
    f"{worst:.2e}")
# discrete massive rule (mixed difference + c phi = 0): phi(i+1,j+1) = phi(i+1,j)+phi(i,j+1)-(1+c)phi(i,j)
# the value then depends on the whole strip, not only on the two arm ends; tachyonic sign uses (1-c)
c = 0.05
P = np.zeros((25, 25))
P[0, :] = 1.0
P[:, 0] = 1.0
for i in range(24):
    for j in range(24):
        P[i + 1, j + 1] = P[i + 1, j] + P[i, j + 1] - (1 + c) * P[i, j]
# with c=0 it would be 1 everywhere (only the two arm ends matter); with c>0 it is not
Q = np.zeros((25, 25))
Q[0, :] = 1.0
Q[:, 0] = 1.0
for i in range(24):
    for j in range(24):
        Q[i + 1, j + 1] = Q[i + 1, j] + Q[i, j + 1] - (1 - c) * Q[i, j]
say("   discrete tachyonic rule (c=0.05), same data: value at (24,24) =", f"{Q[24,24]:.4f}")
say("   discrete massive rule (c=0.05), unit data on both arms: value at (24,24) =", f"{P[24,24]:.4f}",
    "(c=0 would give 1.0000)")

# ---------------------------------------------------------------- 8. H-S4a: interaction statistic
# Separability test: in one direction theta, compare a wave-law field F(r)+G(h) with a diffusion
# (Laplace) steady state on the same grid.  Statistic: rms of the mixed second difference divided by
# rms of the field's second differences.
n = 41
rr = np.linspace(0, 1, n)
Fw = np.cumsum(rng.normal(size=n)) * 0.2
Gw = np.cumsum(rng.normal(size=n)) * 0.2
wave = Fw[:, None] + Gw[None, :]
lap = np.zeros((n, n))
lap[0, :] = Fw[0] + Gw            # same boundary values as the wave field on the four sides
lap[-1, :] = Fw[-1] + Gw
lap[:, 0] = Fw + Gw[0]
lap[:, -1] = Fw + Gw[-1]
for _ in range(20000):
    lap[1:-1, 1:-1] = 0.25 * (lap[2:, 1:-1] + lap[:-2, 1:-1] + lap[1:-1, 2:] + lap[1:-1, :-2])


def stat(z):
    mix = z[1:, 1:] - z[1:, :-1] - z[:-1, 1:] + z[:-1, :-1]
    d2 = np.concatenate([(z[2:, :] - 2 * z[1:-1, :] + z[:-2, :]).ravel(),
                         (z[:, 2:] - 2 * z[:, 1:-1] + z[:, :-2]).ravel()])
    return np.sqrt(np.mean(mix ** 2)) / np.sqrt(np.mean(d2 ** 2))


noise = 0.01
say("8. interaction statistic (rms mixed diff / rms second diff): wave field =",
    f"{stat(wave):.3e}", "; wave + noise 0.01 =", f"{stat(wave + noise * rng.normal(size=wave.shape)):.3f}",
    "; diffusion field, same boundary =", f"{stat(lap):.3f}")

# ---------------------------------------------------------------- 9. mirror map law region <-> A's section
# p = (r,h) -> p* = (1-h, 1-r).  Law region {r<=1, h<=1, r+h>=1} vs cone section {r>=0, h>=0, r+h<=1}.
pts = rng.uniform(-0.5, 1.5, size=(200000, 2))
r_, h_ = pts[:, 0], pts[:, 1]
law = (r_ >= 0) & (r_ <= 1) & (h_ <= 1) & (r_ + h_ >= 1)
rs, hs = 1 - h_, 1 - r_
cone = (rs >= 0) & (hs >= 0) & (rs + hs <= 1)
law_h0 = law & (h_ >= 0)
say("9. mirror p -> p*: points where [p in law region with r>=0] differs from [p* in cone section with h*<=1]:",
    int(np.sum(law != (cone & (hs <= 1)))), "of", len(pts))
# eta preserved, time orientation reversed: d(p*) = (-v_h, -v_r)
vr, vh = rng.normal(size=2)
say("   eta(v) =", f"{2*vr*vh:.6f}", " eta(dp*(v)) =", f"{2*(-vh)*(-vr):.6f}",
    "; future (v_r,v_h>=0) maps to past (both <= 0)")

with open("s4_dalembert.out", "w") as fh:
    fh.write("\n".join(out) + "\n")
