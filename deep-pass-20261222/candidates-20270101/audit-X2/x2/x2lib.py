# Auditor's X2 helpers (independent of the collection's checks/)
import numpy as np
from scipy.linalg import expm
from fermi import gaussian_ground, covariance, Z_explicit, purities, ratio_thmA
J2 = np.array([[0.0, 1.0], [-1.0, 0.0]])
def J0(M): return np.kron(np.eye(M), J2)
def purify(G):
    # pure covariance on (AB | C) with C = as many Majoranas as AB:  [[G, S],[-S, -G]],  S = (I + G^2)^(1/2)
    N = G.shape[0]; w, V = np.linalg.eigh(np.eye(N) + G @ G)
    S = V @ np.diag(np.sqrt(np.clip(w, 0, None))) @ V.T
    return np.block([[G, S], [-S, -G]])
def state_from_gamma(G, M, rng):
    for s in (1, -1):
        psi = gaussian_ground(M, rng, parity=None, h=s * G)
        if np.allclose(covariance(psi, M), G, atol=1e-7): return psi
    raise RuntimeError('state not found')
def gm2_vec(psi, m):
    dA, dB, dC = (2**k for k in m)
    Z = np.real(Z_explicit(psi, dA, dB, dC)); E = purities(psi, dA, dB, dC)
    return -0.5 * np.log(Z / (E[0] * E[1] * E[2]))
def gm2_formula(G, mA, mB):
    N = 2 * (mA + mB); return -0.5 * np.log(ratio_thmA(G[:N, :N], mA, mB))
def blocks(G, m):
    a, b, c = (2 * k for k in m)
    iA, iB, iC = slice(0, a), slice(a, a + b), slice(a + b, a + b + c)
    return G[iA, iA], G[iA, iB], G[iA, iC], G[iB, iB], G[iB, iC], G[iC, iC]
def defect_T(G, m):
    # non-decomposability: cross-covariances must have pairwise orthogonal supports in each party
    X, Yab, Yac, W, Ybc, V = blocks(G, m)
    return np.linalg.norm(Yab.T @ Yac) + np.linalg.norm(Yab @ Ybc) + np.linalg.norm(Yac @ Ybc.T)
def randO(n, rng, allow_reflection=True):
    q, r = np.linalg.qr(rng.normal(size=(n, n))); q = q * np.sign(np.diag(r))
    if allow_reflection and rng.uniform() < 0.5: q[:, 0] = -q[:, 0]
    return q
def pure_block(n, rng):
    O = randO(n, rng, allow_reflection=False); return O @ J0(n // 2) @ O.T
