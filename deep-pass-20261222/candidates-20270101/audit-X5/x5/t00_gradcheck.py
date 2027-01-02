"""Gradient check of opt.G_and_grads against finite differences; 2 x 2 closed-form minimum against a grid."""
import numpy as np
from common import *
from opt import *
rng = np.random.default_rng(1)
worst_p = 0; worst_T = 0
for trial in range(200):
    n = 2 * int(rng.integers(1, 6))
    p = rng.uniform(0.02, 0.98, n)
    Th = rand_antisym(n, rng, norm=rng.uniform(0, 0.999))
    g, gp, gTh = G_and_grads(p, Th)
    assert abs(g - Gdiag(p, Th)) < 1e-12
    h = 1e-6
    fd_p = np.array([(Gdiag(p + h * np.eye(n)[i], Th) - Gdiag(p - h * np.eye(n)[i], Th)) / (2 * h) for i in range(n)])
    worst_p = max(worst_p, np.max(np.abs(fd_p - gp)))
    i, j = rng.choice(n, 2, replace=False)
    D = np.zeros((n, n)); D[i, j] = 1; D[j, i] = -1
    fd = (Gdiag(p, Th + h * D) - Gdiag(p, Th - h * D)) / (2 * h)
    worst_T = max(worst_T, abs(fd - np.sum(gTh * D)))
print('gradient check: max |fd - analytic| in p:', worst_p, ' in Theta:', worst_T)
worst = 0
for trial in range(2000):
    p, q = rng.uniform(0, 1, 2); xmax = (1 - p) * (1 - q)
    v, x = g2_min(p, q)
    xs = np.linspace(0, xmax, 2001)
    direct = min(Gdiag(np.array([p, q]), np.array([[0, np.sqrt(xx / xmax)], [-np.sqrt(xx / xmax), 0]])) for xx in xs) if xmax > 0 else Gdiag(np.array([p, q]), np.zeros((2, 2)))
    worst = max(worst, v - direct)
print('2x2 closed-form min minus grid min (should be <= 0):', worst)
