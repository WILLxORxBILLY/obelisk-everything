"""Independent checker script for p03 S4 (verifier-written).  Methods deliberately differ from
s4_dalembert.py: kernel dimension by SVD, exhaustive path search for the domain of dependence,
fields built by marching from diagonal data (not from F+G), spectral (Fourier) wave solver for the
continuum, convergent Goursat solver for the Riemann function, closed binomial sums for the
discrete massive rule.

Run: cd verify; PYTHONDONTWRITEBYTECODE=1 /Users/will/Developer/obelisk/package/.venv/bin/python -I v1_wave.py
"""
from fractions import Fraction as Fr
from math import comb
import numpy as np
from scipy.special import j0
from scipy.integrate import quad

rng = np.random.default_rng(424242)
log = []


def say(*a):
    s = " ".join(str(x) for x in a)
    print(s)
    log.append(s)


# A. kernel of the lattice rule: dimension should be 2n-1 (= dim of {F(i)+G(j)})
for n in (6, 11, 17):
    rows = []
    for i in range(n - 1):
        for j in range(n - 1):
            row = np.zeros(n * n)
            row[(i + 1) * n + (j + 1)] += 1
            row[(i + 1) * n + j] -= 1
            row[i * n + (j + 1)] -= 1
            row[i * n + j] += 1
            rows.append(row)
    A = np.array(rows)
    sv = np.linalg.svd(A, compute_uv=False)
    rank = int((sv > 1e-9).sum())
    say(f"A. n={n}: kernel dim of lattice rule = {n*n - rank}, expected 2n-1 = {2*n-1}")

# B. march the rule from arbitrary data on the diagonals i+j=N and i+j=N+1 (exact Fractions),
#    then test mirror identity and separability on the law region.
N = 24
val = {}
for i in range(0, N + 1):
    val[(i, N - i)] = Fr(int(rng.integers(-999, 999)), int(rng.integers(1, 50)))
for i in range(0, N + 2):
    j = N + 1 - i
    if 0 <= j <= N + 1:
        val[(i, j)] = Fr(int(rng.integers(-999, 999)), int(rng.integers(1, 50)))
for s in range(N + 2, 2 * N + 1):
    for i in range(0, N + 1):
        j = s - i
        if 1 <= i and 1 <= j <= N and i <= N and (i - 1, j - 1) in val:
            val[(i, j)] = val[(i, j - 1)] + val[(i - 1, j)] - val[(i - 1, j - 1)]
# march DOWN into A's interior with the same rule (phi(i-1,j-1) = phi(i,j-1)+phi(i-1,j)-phi(i,j));
# the mirror identity needs values at p*, which lie inside A: it holds only for this extension.
outside_only = dict(val)
for s_ in range(N - 1, -1, -1):
    for i in range(0, N + 1):
        j = s_ - i
        if 0 <= j and (i + 1, j) in val and (i, j + 1) in val and (i + 1, j + 1) in val:
            val[(i, j)] = val[(i + 1, j)] + val[(i, j + 1)] - val[(i + 1, j + 1)]
law = [(i, j) for i in range(N + 1) for j in range(N + 1) if i + j >= N]
needs_inside = sum(1 for (i, j) in law if (N - j, N - i) not in outside_only)
say(f"B0. law-region places whose mirror point is not covered by the outside field alone: {needs_inside} of {len(law)}")
missing = [p for p in law if p not in val]
mirror_fail = sum(1 for (i, j) in law if val[(i, j)] + val[(N - j, N - i)] != val[(i, N - i)] + val[(N - j, j)])
# separability: phi(i,j) - phi(i,N-i) must not depend on i for fixed j  -> G(j)-G(N-i) form
sep_fail = 0
for (i, j) in law:
    for (i2, j2) in law:
        if j2 == j and i2 != i and (i, N - i) in val and (i2, N - i2) in val:
            # (phi(i,j)-phi(i2,j)) must equal F(i)-F(i2) = phi(i,k)-phi(i2,k) for any common k
            k = max(N - i, N - i2)
            if (i, k) in val and (i2, k) in val:
                sep_fail += int(val[(i, j)] - val[(i2, j)] != val[(i, k)] - val[(i2, k)])
say(f"B. field marched from arbitrary data on two diagonals (N={N}): law points {len(law)},"
    f" missing {len(missing)}, mirror failures {mirror_fail}, separability failures {sep_fail}")
# number of law-region lattice points for N=40 (package reported 861)
N40 = 40
say("   law-region lattice points for N=40:", sum(1 for i in range(N40 + 1) for j in range(N40 + 1) if i + j >= N40))

# C. domain of dependence by exhaustive recursion over all past monotone lattice paths, under two
#    conventions for the edges r=0 (axis, i=0) and h=0 (base plane, j=0):
#    'end'   : a past path that reaches an edge point off the surface ends there (open quadrant);
#    'slide' : a past path may continue along the edge (closed quadrant).
N = 40
L = 2 * N
for conv in ("end", "slide"):
    good = {}
    for s in range(0, 2 * L):
        for i in range(0, L):
            j = s - i
            if j < 0 or j >= L:
                continue
            if i + j < N:
                good[(i, j)] = False
            elif i + j == N:
                good[(i, j)] = (0 <= i <= N and 0 <= j <= N)
            elif conv == "end" and (i == 0 or j == 0):
                good[(i, j)] = False
            else:
                preds = [q for q in ((i - 1, j), (i, j - 1)) if q[0] >= 0 and q[1] >= 0]
                good[(i, j)] = bool(preds) and all(good[q] for q in preds)
    pts = [(i, j) for (i, j) in good if i + j >= N]
    mism = sum(1 for p in pts if good[p] != (p[0] <= N and p[1] <= N))
    say(f"C. exhaustive D+(surface segment) vs law region, convention '{conv}', {len(pts)} points with i+j>=N: mismatches = {mism}")

# D. continuum: spectral solver of u_tt = u_xx (periodic in xi, period 8) from Cauchy data on tau=0,
#    data f, g NOT derived from F+G; compare with d'Alembert by quadrature at random places.
P = 8.0
M = 4096
x = np.arange(M) * P / M - P / 2
f = lambda s: np.exp(-3 * s ** 2) * np.cos(2 * s) + 0.3 * np.exp(-8 * (s - 0.4) ** 2)
g = lambda s: np.sin(3 * s) * np.exp(-2 * s ** 2)
fh, gh = np.fft.fft(f(x)), np.fft.fft(g(x))
k = 2 * np.pi * np.fft.fftfreq(M, d=P / M)
worst = 0.0
for _ in range(40):
    h = rng.uniform(0, 1)
    r = rng.uniform(1 - h, 1)
    tau, xi = r + h - 1, h - r
    sinc = np.where(k == 0, tau, np.sin(k * tau) / np.where(k == 0, 1, k))
    uh = fh * np.cos(k * tau) + gh * sinc
    u = np.real(np.sum(uh * np.exp(1j * k * (xi + P / 2))) / M)
    dal = 0.5 * (f(1 - 2 * r) + f(2 * h - 1)) + 0.5 * quad(g, 1 - 2 * r, 2 * h - 1, epsabs=1e-13)[0]
    worst = max(worst, abs(u - dal))
say(f"D. spectral wave solver vs d'Alembert with cast-point endpoints, 40 places: max diff = {worst:.1e}")
# domain of dependence: add a smooth bump to the data outside one place's strip -> value unchanged
r, h = 0.8, 0.6
tau, xi = r + h - 1, h - r
lo, hi = 1 - 2 * r, 2 * h - 1
bump = lambda s: np.where(np.abs(s - (hi + 0.5)) < 0.3, np.exp(-1 / np.maximum(1e-300, 0.09 - (s - hi - 0.5) ** 2)), 0.0)
vals = []
for add in (0.0, 1.0):
    fh2 = np.fft.fft(f(x) + add * 50 * bump(x))
    sinc = np.where(k == 0, tau, np.sin(k * tau) / np.where(k == 0, 1, k))
    vals.append(np.real(np.sum((fh2 * np.cos(k * tau) + gh * sinc) * np.exp(1j * k * (xi + P / 2))) / M))
say(f"   bump in surface data outside the strip [{lo:.2f},{hi:.2f}] (support [{hi+0.2:.2f},{hi+0.8:.2f}]): value change = {abs(vals[1]-vals[0]):.1e}")

# E. Riemann function: solve the Goursat problem u_ab + (m^2/4) u = 0, u=1 on a=0 and b=0, by a
#    second-order scheme, refine, compare with J0(m sqrt(ab)).
m = 2.7
for n in (100, 200, 400):
    hstep = 1.0 / n
    U = np.ones((n + 1, n + 1))
    c = (m * m / 4) * hstep * hstep
    for i in range(n):
        # vectorised along j is not possible (recurrence); loop
        for j in range(n):
            # average-of-four discretisation, solved for U[i+1,j+1]
            U[i + 1, j + 1] = (U[i + 1, j] + U[i, j + 1] - U[i, j] - c / 4 * (U[i + 1, j] + U[i, j + 1] + U[i, j])) / (1 + c / 4)
    err = max(abs(U[n, n] - j0(m)), abs(U[n, n // 2] - j0(m * np.sqrt(0.5))))
    say(f"E. Goursat solver n={n}: max |U - J0(m sqrt(ab))| at (1,1),(1,0.5) = {err:.2e}")

# F. discrete massive / tachyonic lattice rule, closed form u(i,j) = sum_k (-+c)^k C(i,k) C(j,k)
c = Fr(1, 20)
mass = sum((-c) ** kk * comb(24, kk) ** 2 for kk in range(25))
tach = sum((c) ** kk * comb(24, kk) ** 2 for kk in range(25))
say(f"F. discrete massive rule (c=0.05) at (24,24), closed binomial sum: {float(mass):.4f};"
    f" tachyonic: {float(tach):.4f}; continuum J0(2 sqrt(c*24*24)) = {j0(2*np.sqrt(0.05*576)):.4f}")

# G. leapfrog at Courant number 1 in (n,k) reproduces sampled F+G exactly (integers)
Fv = rng.integers(-100, 100, 200)
Gv = rng.integers(-100, 100, 200)
phi = lambda i, j: int(Fv[i] + Gv[j])
# levels n = i+j; k = j-i; start from levels n0, n0+1 and march
bad = 0
n0 = 60
for n in range(n0 + 1, n0 + 60):
    for kk in range(-40, 41):
        if (n + kk) % 2:
            continue
        # point at level n+1, position kk:  i=(n+1-kk)/2, j=(n+1+kk)/2 must be integer -> parity
    for kk in range(-40, 41):
        if (n + 1 + kk) % 2:
            continue
        i1, j1 = (n + 1 - kk) // 2, (n + 1 + kk) // 2
        lhs = phi(i1, j1)
        rhs = phi((n - kk - 1) // 2, (n + kk + 1) // 2) + phi((n - kk + 1) // 2, (n + kk - 1) // 2) - phi((n - 1 - kk) // 2, (n - 1 + kk) // 2)
        bad += int(lhs != rhs)
say(f"G. leapfrog u(n+1,k)=u(n,k+1)+u(n,k-1)-u(n-1,k) on sampled F(i)+G(j): failures = {bad}")

# H. interaction statistic, own random fields (magnitudes only; package values depend on its draws)
def stat(z):
    mix = z[1:, 1:] - z[1:, :-1] - z[:-1, 1:] + z[:-1, :-1]
    d2 = np.concatenate([(z[2:, :] - 2 * z[1:-1, :] + z[:-2, :]).ravel(), (z[:, 2:] - 2 * z[:, 1:-1] + z[:, :-2]).ravel()])
    return np.sqrt(np.mean(mix ** 2)) / np.sqrt(np.mean(d2 ** 2))
res = []
for seed in range(5):
    rg = np.random.default_rng(100 + seed)
    n = 41
    Fw = np.cumsum(rg.normal(size=n)) * 0.2
    Gw = np.cumsum(rg.normal(size=n)) * 0.2
    wave = Fw[:, None] + Gw[None, :]
    lap = np.zeros((n, n))
    lap[0, :] = wave[0, :]; lap[-1, :] = wave[-1, :]; lap[:, 0] = wave[:, 0]; lap[:, -1] = wave[:, -1]
    for _ in range(20000):
        lap[1:-1, 1:-1] = 0.25 * (lap[2:, 1:-1] + lap[:-2, 1:-1] + lap[1:-1, 2:] + lap[1:-1, :-2])
    res.append((stat(wave), stat(wave + 0.01 * rg.normal(size=wave.shape)), stat(lap)))
res = np.array(res)
say("H. interaction statistic over 5 own seeds: wave max", f"{res[:,0].max():.1e};",
    "wave+noise range", f"{res[:,1].min():.3f}-{res[:,1].max():.3f};", "diffusion range", f"{res[:,2].min():.3f}-{res[:,2].max():.3f}")

# I. W12-eta energy-flux pairing.  For phi_rh = 0 the currents V=(0, phi_r^2) and W=(phi_h^2, 0) are
#    divergence-free; V crosses horizontal segments only, W vertical ones.  Flux through p's arms vs the
#    mirror triangle's arms, plus the flux through the strip itself (closed-triangle conservation check).
Fp = lambda r: np.cos(4 * r) + 2 * r          # F'
Gp = lambda h: np.exp(h) * np.sin(3 * h)      # G'
worst = 0.0
for _ in range(100):
    h = rng.uniform(0, 1); r = rng.uniform(1 - h, 1)
    p_arms = quad(lambda t: Gp(t) ** 2, 1 - r, h)[0] + quad(lambda t: Fp(t) ** 2, 1 - h, r)[0]
    # mirror arms: vertical r'=1-h for h' in [1-r,h] (W), horizontal h'=1-r for r' in [1-h,r] (V)
    m_arms = quad(lambda t: Gp(t) ** 2, 1 - r, h)[0] + quad(lambda t: Fp(t) ** 2, 1 - h, r)[0]
    # strip r'+h'=1, parametrised by r' in [1-h, r]: flux of V and W through it (normal (1,1))
    strip = quad(lambda t: Fp(t) ** 2 + Gp(1 - t) ** 2, 1 - h, r)[0]
    worst = max(worst, abs(p_arms - m_arms), abs(p_arms - strip))
say(f"I. energy flux through p's two arms = through mirror arms = through the strip: max diff {worst:.1e}")

with open("v1_wave.out", "w") as fh_:
    fh_.write("\n".join(log) + "\n")
