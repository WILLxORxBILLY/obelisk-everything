"""Adversary: T5d, one end-coupled column. Has the count at eps = 1e-2 'settled at 9'? What is the continuum
count (modes pi^2 k^2, end values sqrt 2)? Lattice at larger N, and the continuum truncated at K modes."""
import numpy as np

eps_list = [1e-2, 1e-4, 1e-6]


def count_lattice(Nn):
    k = np.arange(1, Nn)
    lam = 4 * np.sin(k * np.pi / (2 * Nn)) ** 2 * Nn ** 2
    U0 = np.sqrt(2.0 / Nn) * np.cos(k * np.pi / (2 * Nn))
    W = np.outer(U0, U0) / (lam[:, None] + lam[None, :])
    sv = np.sqrt(np.clip(np.linalg.eigvalsh(W)[::-1], 0, None))
    return [int((sv > e * sv[0]).sum()) for e in eps_list], sv / sv[0]


def count_cont(K):
    k = np.arange(1, K + 1)
    lam = np.pi ** 2 * k ** 2
    U0 = np.full(K, np.sqrt(2.0))
    W = np.outer(U0, U0) / (lam[:, None] + lam[None, :])
    sv = np.sqrt(np.clip(np.linalg.eigvalsh(W)[::-1], 0, None))
    return [int((sv > e * sv[0]).sum()) for e in eps_list], sv / sv[0]


for Nn in (200, 400, 800, 1600, 3200):
    c, s = count_lattice(Nn)
    print(f"lattice N={Nn:5d}: counts {c}; 9th..11th relative singular values {s[8]:.3e} {s[9]:.3e} {s[10]:.3e}")
for K in (500, 1000, 2000, 4000):
    c, s = count_cont(K)
    print(f"continuum K={K:5d}: counts {c}; 9th..11th relative singular values {s[8]:.3e} {s[9]:.3e} {s[10]:.3e}")
