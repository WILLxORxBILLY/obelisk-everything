"""X4: core functions of t03 (parametrization and objectives), importable."""
import sys
import numpy as np
from scipy.linalg import expm
from scipy.optimize import minimize
from x4lib import normal_form, opnorm, Kmat, blocks, contraction_spectral, one_mode_mp



def hsqrt(M):
    w, V = np.linalg.eigh((M + M.conj().T) / 2)
    return (V * np.sqrt(np.clip(w, 0, None))) @ V.conj().T


def build(theta, nA, m):
    n = 2 * (nA + m)
    na = n * (n - 1) // 2
    A = np.zeros((n, n)); A[np.triu_indices(n, 1)] = theta[:na]; A = A - A.T
    O = expm(A)
    mus = np.abs(np.sin(theta[na:na + nA + m]))
    return O @ normal_form(mus) @ O.T


def square(G, nA):
    X, Y, W = blocks(G, nA)
    K = Kmat(G, nA); P = (K + K.T) / 2; B = (K - K.T) / 2
    e = np.linalg.eigvalsh(P + 1j * B)
    rel = e.min() / e.max()
    if rel < 1e-7 or np.linalg.eigvalsh(P).min() <= 0:
        return None, rel
    Ph = hsqrt(P).real; Pih = np.linalg.inv(Ph)
    Bt = Pih @ B @ Pih; Bt = (Bt - Bt.T) / 2
    Y1 = hsqrt(np.eye(P.shape[0]) - Bt @ Bt).real @ Ph
    return np.block([[Bt, Y1], [-Y1.T, W]]), rel


def obj_norm(theta, nA, m):
    G = build(theta, nA, m)
    G1, rel = square(G, nA)
    if G1 is None:
        return 10.0
    return -opnorm(G1)


def obj_loew(theta, nA, m):
    G = build(theta, nA, m)
    X, Y, W = blocks(G, nA)
    if opnorm(X) > 1 - 1e-9:
        return 10.0
    G1, rel = square(G, nA)
    if G1 is None:
        return 10.0
    X1, Y1, W1 = blocks(G1, m)
    calG = Y.T @ np.linalg.solve(np.eye(2 * nA) + 1j * X, Y)
    calG1 = Y1.T @ np.linalg.solve(np.eye(2 * m) + 1j * X1, Y1)
    D = calG - calG1
    return np.linalg.eigvalsh((D + D.conj().T) / 2).min() / np.abs(calG).max()


def mp_norm_m1(G, nA):
    res = one_mode_mp(G, nA)
    return None if res[0] is None else (float(res[0]), float(res[3]))


