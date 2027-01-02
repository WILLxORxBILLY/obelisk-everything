"""General (projected-gradient, 60 starts) versus paired minimum at a few interior spectra."""
import numpy as np
from opt import paired_min, pgd_theta
from common import *
rng = np.random.default_rng(5)
for p in ([0.9, 0.85, 0.8, 0.75], [0.99, 0.98, 0.97, 0.96], [0.8, 0.8, 0.8, 0.8, 0.8, 0.8], [0.6, 0.6, 0.58, 0.55]):
    p = np.array(p); n = len(p); v, m, Th = paired_min(p); t = np.sum(p - p * p) / 4
    best = np.inf; bT = None
    for k in range(60):
        T0 = rand_complex_structure(n, rng) if k % 2 else rand_antisym(n, rng, norm=rng.uniform(0, 1))
        g, T = pgd_theta(p, T0, iters=3000)
        if g < best: best, bT = g, T
    print(f'p = {p}: general min/target = {best / t:.6f} (||Theta|| = {np.linalg.norm(bT, 2):.4f}), paired min/target = {v / t:.6f} (||Theta*|| = {np.linalg.norm(Th, 2):.3f})')
