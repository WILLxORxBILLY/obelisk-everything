"""X4 t02b: diagnose family F4 (near rank-1 Y): is ||Gamma1|| > 1 real or rounding?
Recompute the worst F4 cases in 60-digit arithmetic (mpmath), starting from the same double-precision Gamma."""
import numpy as np
import mpmath as mp
from x4lib import contraction_spectral, one_mode, opnorm, blocks, Kmat

mp.mp.dps = 60
rng = np.random.default_rng(4401)


def mp_one_mode(G, nA):
    Gm = mp.matrix(G.tolist())
    a = 2 * nA
    X = Gm[0:a, 0:a]; Y = Gm[0:a, a:a + 2]; W = Gm[a:a + 2, a:a + 2]
    K = Y.T * mp.inverse(mp.eye(a) - X) * Y
    P = (K + K.T) / 2
    b = (K[0, 1] - K[1, 0]) / 2
    dP = mp.det(P)
    gap = dP - b * b
    if gap <= 0:
        return None, gap, None, None
    tau = b / mp.sqrt(dP)
    # P^(1/2) via eigen-decomposition
    E, Q = mp.eigsy(P)
    Rh = Q * mp.diag([mp.sqrt(max(e, 0)) for e in E]) * Q.T
    Y1 = mp.sqrt(1 + tau * tau) * Rh
    G1 = mp.matrix(4, 4)
    G1[0, 1] = tau; G1[1, 0] = -tau
    for i in range(2):
        for j in range(2):
            G1[i, 2 + j] = Y1[i, j]; G1[2 + j, i] = -Y1[i, j]
            G1[2 + i, 2 + j] = W[i, j]
    # operator norm of real antisymmetric G1: sqrt of the largest eigenvalue of G1^T G1
    E2, _ = mp.eigsy(G1.T * G1)
    return mp.sqrt(max(E2)), gap, tau, dP


worst = []
for trial in range(6000):
    nA = int(rng.integers(1, 7))
    G = contraction_spectral(nA, 1, rng)
    X, Y, W = blocks(G, nA)
    u, s_, vt = np.linalg.svd(Y)
    eps = 10.0 ** rng.uniform(-9, -1)
    Y2 = s_[0] * np.outer(u[:, 0], vt[0]) + eps * rng.normal(size=Y.shape) * (trial % 2) \
        + eps * s_[1] * np.outer(u[:, 1], vt[1]) * (1 - trial % 2)
    G2 = np.block([[X, Y2], [-Y2.T, W]])
    nrm = opnorm(G2)
    if nrm > 1:
        G2 = G2 / nrm
    G1, tau, P, b, gap = one_mode(G2, nA)
    if G1 is None:
        continue
    worst.append((opnorm(G1), trial, nA, eps, gap, tau, G2))
worst.sort(key=lambda t: -t[0])
print('double-precision worst ||Gamma1|| in F4, recomputed at 60 digits from the same Gamma:')
print(f"{'dbl ||G1||':>12s} {'nA':>3s} {'eps':>9s} {'dbl gap':>10s} {'dbl tau':>10s} | {'mp ||G1||':>22s} {'mp gap':>10s} {'mp tau':>12s} {'||Gamma||-1':>12s}")
n_bad_dbl = sum(1 for w in worst if w[0] > 1 + 1e-9)
for w in worst[:12]:
    nrm_mp, gap_mp, tau_mp, dP_mp = mp_one_mode(w[6], w[2])
    gn = opnorm(w[6]) - 1
    if nrm_mp is None:
        print(f"{w[0]:12.9f} {w[2]:3d} {w[3]:9.1e} {w[4]:10.2e} {w[5]:10.6f} | {'undefined (gap<=0)':>22s} {float(gap_mp):10.2e}")
    else:
        print(f"{w[0]:12.9f} {w[2]:3d} {w[3]:9.1e} {w[4]:10.2e} {w[5]:10.6f} | {mp.nstr(nrm_mp, 18):>22s} {float(gap_mp):10.2e} {mp.nstr(tau_mp, 8):>12s} {gn:12.1e}")
print(f'double-precision cases with ||Gamma1|| > 1 + 1e-9: {n_bad_dbl} of {len(worst)}')
