"""Claim 1 refinement: binned by distance of P's top eigenvalue to 1; exact singular value 1 cases with W v = 0."""
import numpy as np
from common import *
rng = np.random.default_rng(190102)
bins = {'1-pmax>1e-6': [0, 0.0], '1e-12<1-pmax<=1e-6': [0, 0.0], 'p=1 (<=1e-12)': [0, 0.0]}
kerW = 0.0
for trial in range(20000):
    a = 2 * int(rng.integers(1, 5)); d = 2 * int(rng.integers(1, 5))
    Y = rng.normal(size=(a, d)); W = rand_antisym(d, rng) * rng.choice([0.0, 0.2, 1, 5])
    if trial % 3 == 0:
        v = rng.normal(size=d); v /= np.linalg.norm(v); u = rng.normal(size=a); u /= np.linalg.norm(u)
        Pv = np.eye(d) - np.outer(v, v); Pu = np.eye(a) - np.outer(u, u)
        Yr = Pu @ rng.normal(size=(a, d)) @ Pv; Wr = Pv @ rand_antisym(d, rng) @ Pv
        Gr = np.block([[np.zeros((a, a)), Yr], [-Yr.T, Wr]]); sc = rng.uniform(0, 1) / np.linalg.norm(Gr, 2)
        Y = np.outer(u, v) + sc * Yr; W = sc * Wr
    else:
        Gm = np.block([[np.zeros((a, a)), Y], [-Y.T, W]]); sc = rng.choice([1.0, rng.uniform(0, 1)]) / np.linalg.norm(Gm, 2)
        Y *= sc; W *= sc
    Gm = np.block([[np.zeros((a, a)), Y], [-Y.T, W]]); assert np.linalg.norm(Gm, 2) <= 1 + 1e-12
    P = Y.T @ Y; w, V = np.linalg.eigh(P); gap = 1 - w.max()
    keep = w < 1 - 1e-12
    Vk = V[:, keep]; Einv = np.diag(1 / np.sqrt(1 - w[keep]))
    Th = Einv @ Vk.T @ W @ Vk @ Einv
    nt = np.linalg.norm(Th, 2) if Th.size else 0.0
    key = '1-pmax>1e-6' if gap > 1e-6 else ('1e-12<1-pmax<=1e-6' if gap > 1e-12 else 'p=1 (<=1e-12)')
    bins[key][0] += 1; bins[key][1] = max(bins[key][1], nt - 1)
    if (~keep).any(): kerW = max(kerW, np.linalg.norm(W @ V[:, ~keep]))
for k, (c, m) in bins.items(): print(f'{k}: {c} cases, max(||Theta|| - 1) = {m:.2e}')
print(f'max ||W v|| over the p = 1 eigenspace: {kerW:.2e}')
