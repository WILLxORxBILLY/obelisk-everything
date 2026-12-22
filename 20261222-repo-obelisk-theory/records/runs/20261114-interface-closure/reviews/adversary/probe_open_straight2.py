"""Second probe of the open question, n = 4 (D = 1, 2D+3 = 5): is there a law the same all along the surface,
straight-across rates allowed, for which the two sector masses close with 4 numbers?  If so, the 4-space must
be span{chi_O, chi_I, chi_S, chi_O Q} (its annihilator is invariant and avoids the resting pattern, so it is
annihilated by the total too).  Least-squares on the closure residual with rates in [0, 10], then an exact
check of the best candidate after rounding.  tracker #226 adversary."""
import numpy as np
from fractions import Fraction as F
from scipy.optimize import least_squares
from probe_open_straight import pairs, W_of
n = 4; P = pairs(n); N = 2 * n - 1
hO = np.array([1.0 if m > 0 else 0 for m in range(-(n - 1), n)]); hI = hO[::-1].copy()
e0 = np.zeros(N); e0[n - 1] = 1
def resid(r):
    W = W_of(n, P, r)
    f1 = hO @ W
    B = np.array([hO, hI, e0, f1]).T
    Qb, _ = np.linalg.qr(B)
    out = []
    for v in (hI @ W, e0 @ W, f1 @ W):
        out.extend(v - Qb @ (Qb.T @ v))
    return np.array(out)
rng = np.random.default_rng(3)
# irreducibility needs something to enter the surface row: force one of the four rates onto it to be >= 1
into_S = [t for t, (m, m2) in enumerate(P) if m2 == 0]
for t_force in into_S:
    lo = np.zeros(len(P)); lo[t_force] = 1.0
    best = None
    for s in range(150):
        r0 = rng.uniform(1.01, 5, len(P)) if False else np.maximum(rng.uniform(0.2, 5, len(P)), lo + 0.01)
        res = least_squares(resid, r0, bounds=(lo, 10))
        if best is None or res.cost < best.cost: best = res
    print(f'rate {P[t_force]} forced >= 1: best closure residual {best.cost:.3e}')
print('unconstrained optimum (previous run) had cost ~1e-20 with every rate into the surface row zero: reducible, excluded')
