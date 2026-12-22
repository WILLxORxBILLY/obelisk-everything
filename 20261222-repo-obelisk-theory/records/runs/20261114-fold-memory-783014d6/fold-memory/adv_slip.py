"""Adversary test for Theorem 3 item 3: is the O(eps^2) 'genuine memory' of G5 anything more than the
initial slip?  Compare P exp(tG) R with exp(t Ls) and with exp(t Ls) (P Pi_s R), the slow law started
from the slipped initial folded density.  Same lattice cone as the report's G-checks (M = 3, kh = 1).
Agent-written, adversary pass, 2026-11-14; scratch only."""
import numpy as np
from scipy.linalg import expm


def lattice(Mlev, kh, kv):
    cells = [(i, j) for i in range(-Mlev, Mlev + 1) for j in range(abs(i), Mlev + 1)]
    idx = {c: k for k, c in enumerate(cells)}
    n = len(cells)
    G = np.zeros((n, n))

    def rate(s, t, r):
        G[idx[t], idx[s]] += r; G[idx[s], idx[s]] -= r
    for (i, j) in cells:
        if (i + 1, j) in idx:
            rate((i, j), (i + 1, j), kh); rate((i + 1, j), (i, j), kh)
        if (i, j + 1) in idx:
            rate((i, j), (i, j + 1), kv); rate((i, j + 1), (i, j), kv)
    P = np.zeros((2 * Mlev + 1, n)); P[[i + Mlev for (i, j) in cells], np.arange(n)] = 1
    return G, P


print("kv    max_t|P e^tG R - e^tLs|   max_{t>=T}|P e^tG R - e^tLs (P Pi_s R)|  (T = 10/fast rate)")
for kv in (50, 100, 200, 400, 800.0):
    G, P = lattice(3, 1.0, kv)
    n, m = G.shape[0], P.shape[0]
    R = P.T / P.sum(1)[None, :]
    w, V = np.linalg.eigh(G)
    order = np.argsort(-w)
    Vs = V[:, order[:m]]
    fast = -w[order[m]]
    Ls = P @ G @ Vs @ np.linalg.inv(P @ Vs)
    S = P @ (Vs @ Vs.T) @ R
    ts = np.linspace(0, 12, 97)
    a = max(abs(P @ expm(t * G) @ R - expm(t * Ls)).max() for t in ts)
    T = 10 / fast
    b = max(abs(P @ expm(t * G) @ R - expm(t * Ls) @ S).max() for t in ts if t >= T)
    print(f"{kv:5.0f}   {a:.2e}                   {b:.2e}")
