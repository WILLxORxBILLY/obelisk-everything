"""S8: the 1/sqrt(n) wobble of a pattern over n places, the minimum size, and its growth near the loop threshold.

Agent-written (package p08). Run:
  cd <this folder>; PYTHONDONTWRITEBYTECODE=1 /Users/will/Developer/obelisk/package/.venv/bin/python wobble.py

Part 1: independent units of expression on a ring of places with supply s_i, loss lam, symmetric hops k.
Exact stationary law (proved in RESULT.md): independent Poisson counts with means m solving the mean
equation. Simulated here with an exact event-by-event (Gillespie) run to check variance = mean and
relative wobble of a region sum = 1/sqrt(sum of means).
Part 2: minimum size n_min = z^2 (m_p + m_b) / (m_p - m_b)^2 checked by simulation of detection rates.
Part 3: linear loop with gain g on an overlap matrix M (S7 shape): stationary variance of the
pattern mode = D / (lam - g mu) (noise intensity 2D per place), so the effective number of independent places falls as
n_eff = n (1 - g mu / lam).
"""
import numpy as np

rng = np.random.default_rng(11)

# ---------------- Part 1: Gillespie on a ring
L = 40
s = np.where(np.arange(L) < 10, 3.0, 1.0)          # supply: stronger over the first 10 places (a pattern)
lam, k = 0.5, 1.0
G = -np.eye(L) * (2 * k + lam)
for i in range(L):
    G[i, (i + 1) % L] += k
    G[i, (i - 1) % L] += k
mean = np.linalg.solve(-G.T, s)
N = rng.poisson(mean).astype(int)
t, Tend, burn = 0.0, 3000.0, 100.0
rates_s = s.sum()
samples = []
next_sample = burn
while t < Tend:
    tot_units = N.sum()
    R = rates_s + tot_units * (lam + 2 * k)
    t += rng.exponential(1.0 / R)
    while next_sample < t and next_sample < Tend:
        samples.append(N.copy())
        next_sample += 1.0
    u = rng.random() * R
    if u < rates_s:
        N[rng.choice(L, p=s / rates_s)] += 1
    else:
        i = rng.choice(L, p=N / tot_units)
        v = rng.random() * (lam + 2 * k)
        N[i] -= 1
        if v >= lam:
            N[(i + (1 if v < lam + k else -1)) % L] += 1
S = np.array(samples)
print(f"[1] samples = {len(S)}; per-place var/mean: min {np.min(S.var(0)/S.mean(0)):.3f}, "
      f"max {np.max(S.var(0)/S.mean(0)):.3f} (Poisson: 1)")
print(f"    mean count error vs exact mean: max rel {np.max(np.abs(S.mean(0)-mean)/mean):.3f}")
for n in (1, 4, 10, 30):
    reg = S[:, 10:10 + n].sum(1) if n <= 30 else None
    pred = 1 / np.sqrt(mean[10:10 + n].sum())
    print(f"    region of n = {n:2d} places: relative wobble {reg.std()/reg.mean():.4f}, "
          f"1/sqrt(sum of means) = {pred:.4f}, 1/sqrt(n*mbar) uses mbar = {mean[10:10+n].mean():.3f}")
C = np.corrcoef(S.T)
off = C[~np.eye(L, dtype=bool)]
print(f"    max |correlation| between distinct places = {np.abs(off).max():.3f} (independent: 0 up to sampling)")

# ---------------- Part 2: minimum size for a pattern to be told from background
z = 2.0
for mp, mb in ((3.0, 2.0), (1.2, 1.0), (30.0, 20.0)):
    nmin = z ** 2 * (mp + mb) / (mp - mb) ** 2
    for n in (int(np.floor(nmin)), int(np.ceil(4 * nmin))):
        n = max(n, 1)
        a = rng.poisson(mp, size=(20000, n)).sum(1)
        b = rng.poisson(mb, size=(20000, n)).sum(1)
        zz = (a - b) / np.sqrt(a + b + 1e-12)
        print(f"[2] m_p={mp}, m_b={mb}: n_min={nmin:.1f}; at n={n}: fraction with z-score > {z} = {(zz > z).mean():.3f}")

# ---------------- Part 3: wobble near the loop threshold
n = 60
x = np.linspace(0, 1, n)
M = np.exp(-((x[:, None] - x[None, :]) ** 2) / 0.05)    # an overlap matrix (symmetric, positive)
mu, V = np.linalg.eigh(M)
mu1, v1 = mu[-1], V[:, -1]
lam, D = 1.0, 1.0
for frac in (0.0, 0.5, 0.9, 0.99):
    g = frac * lam / mu1
    A = -lam * np.eye(n) + g * M
    # Lyapunov: A S + S A^T + 2D I = 0 ; A symmetric -> S = -D A^{-1}
    Sig = -D * np.linalg.inv(A)
    var_mode = v1 @ Sig @ v1
    var_sum = np.ones(n) @ Sig @ np.ones(n)
    n_eff = n * (D / lam) / var_sum * n / n  # variance of the sum relative to independent case
    print(f"[3] gain fraction g mu1/lam = {frac:4.2f}: mode variance = {var_mode:8.3f} "
          f"(formula D/(lam - g mu1) = {D/(lam-g*mu1):8.3f}); variance of sum / independent = "
          f"{var_sum/(n*D/lam):7.3f}; n_eff = {n*(n*D/lam)/var_sum:6.2f}")
