"""Exact stationary fluctuations of the Schlogl second model (one-variable birth-death chain).

Tests S8(d): "a regularity over n units wobbles by about 1/sqrt(n)".
Prigogine (Nobel lecture 1977, pp. 274-275) says the law of large numbers (relative
fluctuation ~ N^-1/2) breaks down near the critical point of the Schlogl reaction.

Reactions (volume V, n = number of X):  A + 2X <-> 3X,  B <-> X
  birth  lam(n) = k1a * n(n-1)/V + k3b * V
  death  mu(n)  = k2 * n(n-1)(n-2)/V^2 + k4 * n
Deterministic rate for x = n/V:  dx/dt = k1a x^2 - k2 x^3 - k4 x + k3b.
Critical point (triple root at x=1): k2=1, k1a=3, k4=3, k3b=1  -> dx/dt = -(x-1)^3.
Off-critical (single simple root):    k2=1, k1a=3, k4=4, k3b=2  -> dx/dt = -(x-1)(x^2-2x+2)... (checked below)
Stationary distribution of a 1-D birth-death chain: P(n) ∝ prod_{m=1..n} lam(m-1)/mu(m).
"""
import numpy as np

def stationary(V, k1a, k2, k3b, k4, nmax_factor=6):
    nmax = int(nmax_factor * V) + 50
    n = np.arange(1, nmax + 1, dtype=float)
    lam_prev = k1a * (n - 1) * (n - 2) / V + k3b * V   # lam(n-1)
    mu = k2 * n * (n - 1) * (n - 2) / V**2 + k4 * n
    logp = np.concatenate([[0.0], np.cumsum(np.log(lam_prev) - np.log(mu))])
    logp -= logp.max()
    p = np.exp(logp); p /= p.sum()
    ns = np.arange(0, nmax + 1)
    assert p[-1] < 1e-12, "truncation too small"
    m = (p * ns).sum(); var = (p * (ns - m) ** 2).sum()
    return m / V, np.sqrt(var) / m

def det_roots(k1a, k2, k3b, k4):
    return np.roots([-k2, k1a, -k4, k3b])

cases = {"critical (triple root)": (3.0, 1.0, 1.0, 3.0),
         "off-critical (one simple root)": (3.0, 1.0, 2.0, 4.0)}
Vs = np.array([50, 100, 200, 400, 800, 1600, 3200, 6400])
for name, (k1a, k2, k3b, k4) in cases.items():
    print(name, "deterministic roots:", np.round(det_roots(k1a, k2, k3b, k4), 4))
    rel = []
    for V in Vs:
        mean, r = stationary(V, k1a, k2, k3b, k4)
        rel.append(r)
        print(f"  V={V:5d}  mean x={mean:.4f}  relative std={r:.5f}")
    slope = np.polyfit(np.log(Vs[3:]), np.log(rel[3:]), 1)[0]
    print(f"  fitted exponent of relative std vs V (V>=400): {slope:.3f}\n")
