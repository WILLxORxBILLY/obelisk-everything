"""Claim 4: for orthogonal Theta, G(P, E Th E) = G(I - P, P^1/2 Th P^1/2), E = (I-P)^1/2.
(a) numerics, including degenerate P (eigenvalues exactly 0 and 1, repeated), n up to 10;
(b) my explicit purification (a proof): with Y = P^1/2 (square), Gamma_AC = E, Gamma_BC = E Th^T P^1/2, Gamma_CC = P^1/2 Th P^1/2,
    the full covariance is pure (Gamma^2 = -I) for every P in [0, I] when Th^T Th = I; its C-side data is (I - P, P^1/2 Th P^1/2),
    so B <-> C symmetry of GM2 (Theorem G's proof; t01 (iii)) gives the duality;
(c) controls: non-orthogonal Theta (||Theta|| = 0.6 and Theta orthogonal on a subspace only)."""
import numpy as np
from common import *
rng = np.random.default_rng(190104)

def spec(n):
    kind = rng.integers(0, 5)
    if kind == 0: p = rng.uniform(0, 1, n)
    elif kind == 1: p = rng.choice([0.0, 1.0], n)                                      # projector
    elif kind == 2: p = np.repeat(rng.uniform(0, 1, n // 2), 2)                          # doubly degenerate
    elif kind == 3:
        p = rng.uniform(0, 1, n); p[rng.uniform(size=n) < 0.4] = 0.0; p[rng.uniform(size=n) < 0.3] = 1.0
    else: p = np.clip(rng.choice([1e-12, 1 - 1e-12, 0.5], n) + rng.normal(0, 1e-13, n), 0, 1)
    return p

err = 0; err_pure = 0; err_C = 0; cnt = 0
for trial in range(6000):
    n = 2 * int(rng.integers(1, 6))
    p = spec(n); O = rand_orth(n, rng)
    P = O @ np.diag(p) @ O.T; E = O @ np.diag(np.sqrt(1 - p)) @ O.T; Ph = O @ np.diag(np.sqrt(p)) @ O.T
    Th = rand_complex_structure(n, rng)
    a = G(P, E @ Th @ E); b = G(np.eye(n) - P, Ph @ Th @ Ph)
    err = max(err, abs(a - b)); cnt += 1
    # explicit purification
    Z = E; V = E @ Th.T @ Ph; T = Ph @ Th @ Ph; W = E @ Th @ E; Y = Ph
    Full = np.block([[np.zeros((n, n)), Y, Z], [-Y.T, W, V], [-Z.T, -V.T, T]])
    err_pure = max(err_pure, np.linalg.norm(Full @ Full + np.eye(3 * n)), np.linalg.norm(Full + Full.T))
    err_C = max(err_C, np.linalg.norm(Z.T @ Z - (np.eye(n) - P)), np.linalg.norm(T - Ph @ Th @ Ph))
print(f'(a) {cnt} cases, n=2..10, degenerate spectra (0/1, repeated, 1e-12 from 0/1): max |G(P,E Th E) - G(I-P,P^1/2 Th P^1/2)| = {err:.2e}')
print(f'(b) explicit purification: max ||Gamma^2 + I||, ||Gamma + Gamma^T|| = {err_pure:.2e}; C-side data equals (I-P, P^1/2 Th P^1/2) to {err_C:.2e}')

d1 = 0; d2 = 0
for trial in range(3000):
    n = 2 * int(rng.integers(1, 6))
    p = rng.uniform(0, 1, n); P = np.diag(p); E = np.diag(np.sqrt(1 - p)); Ph = np.diag(np.sqrt(p))
    Th = rand_complex_structure(n, rng)
    d1 = max(d1, abs(G(P, E @ (0.6 * Th) @ E) - G(np.eye(n) - P, Ph @ (0.6 * Th) @ Ph)))
    if n >= 4:
        Th2 = np.zeros((n, n)); Th2[:2, :2] = [[0, 1], [-1, 0]]                          # orthogonal on a 2-plane only
        O = rand_orth(n, rng); Th2 = O @ Th2 @ O.T
        d2 = max(d2, abs(G(P, E @ Th2 @ E) - G(np.eye(n) - P, Ph @ Th2 @ Ph)))
print(f'(c) controls: ||Theta|| = 0.6 -> max difference {d1:.3f}; Theta a partial isometry (rank 2) -> max difference {d2:.3f}')
