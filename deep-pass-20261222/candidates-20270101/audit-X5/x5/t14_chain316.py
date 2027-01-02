"""Numerical check of the coordinating lane's 3/16 chain (stability II, section 1), used by the Status line."""
import numpy as np
from common import *
rng = np.random.default_rng(1914)
def f(p, k): return np.log(1 + p + 2 * k) - 2 * np.log(1 + k)
w1 = w2 = w3 = w4 = w5 = np.inf
for trial in range(20000):
    n = 2 * int(rng.integers(1, 6))
    p = rng.uniform(0, 1, n) ** rng.choice([1, 0.2, 5]); O = rand_orth(n, rng)
    P = O @ np.diag(p) @ O.T; E = O @ np.diag(np.sqrt(1 - p)) @ O.T
    Th = rand_complex_structure(n, rng) if trial % 2 else rand_antisym(n, rng, norm=rng.uniform(0, 1))
    W = E @ Th @ E; I = np.eye(n)
    Ph = msqrt(P); R = np.linalg.inv(I - W); N = Ph @ R @ Ph; S = (N + N.T) / 2; K = N @ N.T
    w1 = min(w1, np.linalg.eigvalsh(2 * S - P - K).min())
    w2 = min(w2, np.linalg.eigvalsh(P - K).min())
    g4 = 4 * G(P, W)
    ps = np.sort(np.linalg.eigvalsh(P))[::-1]; ks = np.sort(np.clip(np.linalg.eigvalsh((K + K.T) / 2), 0, None))[::-1]
    w3 = min(w3, g4 - np.sum(f(ps, ks)))
    w4 = min(w4, np.sum(f(ps, ks)) - np.sum(f(ps, ps ** 2)))
    w5 = min(w5, np.sum(f(ps, ps ** 2)) - 0.75 * np.sum(ps - ps ** 2))
print(f'3/16 chain on 20000 admissible pairs: min eig(2S-P-K) = {w1:.1e}; min eig(P-K) = {w2:.1e}; '
      f'min[4G - sum f(p_i,k_i)] = {w3:.1e}; min[sum f(p,k) - sum f(p,p^2)] = {w4:.1e}; min[sum f(p,p^2) - (3/4)Tr(P-P^2)] = {w5:.1e}')
