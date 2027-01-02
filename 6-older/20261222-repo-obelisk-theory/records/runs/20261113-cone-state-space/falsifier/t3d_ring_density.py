"""Companion to t3d_ring.py (tracker #203; agent-written, adopts nothing).

t3d_ring.py measures hidden information on amounts per ring. Rings further out hold more room (volume grows
with the ring radius), so part of what it finds could be that weight itself. Here the same isotropic
round-the-axis law runs on amounts, but hidden information is measured on densities (amount / ring radius),
starting from folded products in density. Reports the largest rise along the run and the value late on.

Usage: python -I t3d_ring_density.py <absolute path of this falsifier folder>"""
import sys
import random
from fractions import Fraction as F
import numpy as np
from scipy.linalg import expm

sys.path.insert(0, sys.argv[1])
from cone_lib import halfRate4, places, generator, to_np, fold_matrix, H_from_U

random.seed(29)
for n in (3, 4, 6, 8):
    pR = [F(2 * (i + 1), 2 * i + 1) for i in range(n - 1)]
    qR = [F(2 * (i + 1), 2 * i + 3) for i in range(n - 1)]
    one = [F(1)] * (n - 1)
    M = to_np(generator(halfRate4(pR, qR, one, one, n))); A = fold_matrix(n); P = places(n)
    r = np.array([(2 * d + 1) / (2 * n) for (d, a) in P])
    worst = 0.0; rest = None
    for trial in range(20):
        u = np.array([random.uniform(.2, 2) for _ in range(n)])
        dens = np.array([u[d] * u[a] * (1 if d == a else 2) for (d, a) in P])
        v0 = dens * r
        prev = None
        for t in (0, .01, .03, .1, .3, 1, 3, 10, 30):
            v = expm(t * M) @ v0; Hd = H_from_U(A @ (v / r), n)
            if prev is not None:
                worst = max(worst, Hd - prev)
            prev = Hd
        rest = Hd
    print(f"n={n}: density measure from folded density products: largest rise {worst:.2e}; value at t=30 {rest:.2e}")
