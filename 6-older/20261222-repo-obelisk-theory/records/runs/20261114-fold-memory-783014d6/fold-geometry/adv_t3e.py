"""Adversary: T3e (randomly missing links). Is 'no continuum memory law' real, or first-order theory failing?
Compares, on the same graphs: the first-order (A-only hidden propagator) ratio the report uses; the exact
zero-frequency memory PGQ(-QGQ)^-1 QGR (full hidden generator, all orders in B); and the exact slowest
folded relaxation rate against the naive averaged law. Two geometries: 12 columns fixed in lattice units
(as T3e) and M columns (fixed physical width 1)."""
import numpy as np
from scipy.linalg import null_space


def graph(Lc, M, seed):
    h = 1.0 / M
    rr = np.random.default_rng(seed)
    keep = rr.uniform(size=(Lc, M)) > 0.3
    n = Lc * M
    G = np.zeros((n, n))
    ix = lambda i, j: i * M + j
    def link(a, b, r):
        G[b, a] += r; G[a, a] -= r; G[a, b] += r; G[b, b] -= r
    for i in range(Lc):
        for j in range(M):
            if keep[i, j]:
                link(ix(i, j), ix((i + 1) % Lc, j), 1 / h ** 2)
            if j < M - 1:
                link(ix(i, j), ix(i, j + 1), 10 / h ** 2)
    P = np.zeros((Lc, n))
    for i in range(Lc):
        P[i, i * M:(i + 1) * M] = 1
    col = np.repeat(np.arange(Lc), M)
    same = col[:, None] == col[None, :]
    A = np.where(same, G, 0.0); A -= np.diag(A.sum(0))
    B = G - A
    return G, A, B, P


def measures(Lc, M, seed):
    G, A, B, P = graph(Lc, M, seed)
    R = P.T / M
    K0 = null_space(P)
    Gbar = P @ G @ R
    v = np.cos(2 * np.pi * np.arange(Lc) / Lc)
    TA = K0.T @ A @ K0
    TG = K0.T @ G @ K0
    Nq = P @ B @ K0
    Mq = K0.T @ B @ R
    c1 = Nq @ np.linalg.solve(-TA, Mq)          # first order (report's kubo)
    kf = Nq @ np.linalg.solve(-TG, Mq)          # exact zero-frequency memory, full hidden generator
    g = v @ Gbar @ v
    # exact slowest nonzero folded rate vs naive law's slowest nonzero rate
    lamG = np.sort(np.linalg.eigvalsh((G + G.T) / 2))[::-1]
    lamB = np.sort(np.linalg.eigvalsh((Gbar + Gbar.T) / 2))[::-1]
    return (v @ c1 @ v) / g, (v @ kf @ v) / g, lamG[1] / lamB[1] - 1


for label, Lc_of in (("12 columns fixed (as T3e)", lambda M: 12), ("M columns, physical width 1", lambda M: M)):
    print("==", label)
    for M in (6, 12, 24, 48):
        Lc = Lc_of(M)
        if Lc * M > 2400:
            continue
        rows = np.array([measures(Lc, M, 1000 * M + d) for d in range(3)])
        m = rows.mean(0)
        print(f"M={M:3d} cells={Lc*M:5d}: first-order ratio {m[0]:+.3e} | exact zero-freq memory ratio {m[1]:+.3e}"
              f" | exact slowest folded rate / naive - 1 {m[2]:+.3e}")
