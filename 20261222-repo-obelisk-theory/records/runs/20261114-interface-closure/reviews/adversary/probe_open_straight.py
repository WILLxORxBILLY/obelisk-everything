"""Probe of the question the files call open (I9 (d), REMAINING 2): with rates straight across, can fewer than
2D+3 numbers suffice?  Floating-point search (a probe, not a proof) over laws the same all along the surface,
n = 4, 5, 6: the depth chain with every depth total the board allows (up one, down one or two, straight across
from depth +-1), minimising the (2D+3)-th singular value of the Krylov matrix of the two sector indicators.
tracker #226 adversary."""
import numpy as np, sys
from scipy.optimize import minimize
rng = np.random.default_rng(1)

def pairs(n):
    P = []
    for m in range(-(n - 1), n):
        a = abs(m); sgn = 1 if m > 0 else -1
        if m == 0:
            P += [(0, 1), (0, -1)]
            continue
        if a < n - 1: P.append((m, m + sgn))          # away by one
        P.append((m, m - sgn))                         # toward by one
        if a >= 2: P.append((m, m - 2 * sgn))          # toward by two (paired), lands on surface when a == 2
        if a == 1: P.append((m, -m))                   # straight across
    return P

def W_of(n, P, r):
    N = 2 * n - 1
    W = np.zeros((N, N))
    for (m, m2), v in zip(P, r):
        W[m2 + n - 1, m + n - 1] += v; W[m + n - 1, m + n - 1] -= v
    return W

def sv(n, P, logr, k):
    W = W_of(n, P, np.exp(logr))
    N = 2 * n - 1
    hO = np.array([1.0 if m > 0 else 0 for m in range(-(n - 1), n)])
    hI = hO[::-1].copy()
    rows = []
    for h in (hO, hI):
        g = h.copy()
        for t in range(N):
            rows.append(g / np.linalg.norm(g) if np.linalg.norm(g) > 0 else g); g = g @ W
    s = np.linalg.svd(np.array(rows), compute_uv=False)
    return s[k - 1] / s[0]

if __name__ == '__main__':
  for n in (4, 5, 6):
      D = (n - 2) // 2
      target = 2 * D + 3
      P = pairs(n)
      best = 1.0
      for start in range(40):
          x0 = rng.normal(0, 1, len(P))
          res = minimize(lambda x: sv(n, P, np.clip(x, -6, 6), target), x0, method='Nelder-Mead',
                         options=dict(maxiter=4000, xatol=1e-9, fatol=1e-14))
          best = min(best, res.fun)
      # control: the same search for the number 2D+3 itself must be able to reach ~0 at n = 4 (cex (C) exists)
      print(f'n={n}: smallest relative {target}-th singular value found (would be 0 if {target-1} numbers sufficed): {best:.3e}')
