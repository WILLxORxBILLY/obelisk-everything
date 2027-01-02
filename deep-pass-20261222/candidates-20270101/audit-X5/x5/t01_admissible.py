"""Claim 1.  (i) Admissible set at X = 0 equals {(P, W): 0 <= P <= I, W = E Theta E, E = (I-P)^1/2, Theta antisym, ||Theta|| <= 1}.
(ii) For a pure state with X = 0: Tr(P - P^2) = ||Gamma_AB^T Gamma_AC||_F^2, and the same from C's side.
(iii) B <-> C symmetry of G (used by the duality): G(P_B, W_B) = G(P_C, W_C) on purifications."""
import numpy as np
from common import *

rng = np.random.default_rng(190101)

def pinv_sqrt_psd(M, tol=1e-12):
    w, V = np.linalg.eigh((M + M.T) / 2)
    inv = np.array([1 / np.sqrt(x) if x > tol else 0.0 for x in w])
    return (V * inv) @ V.T

# ---- (i) inclusion "admissible => parametrized": random contractions with X = 0, by scaling
worst_theta = 0.0; worst_P = 0.0; worst_kerW = 0.0
for trial in range(20000):
    nA = int(rng.integers(1, 5)); nB = int(rng.integers(1, 5))
    a, d = 2 * nA, 2 * nB
    Y = rng.normal(size=(a, d)) * rng.choice([0.2, 1, 5])
    W = rand_antisym(d, rng) * rng.choice([0.0, 0.2, 1, 5])
    if trial % 5 == 0:
        # force a singular value of Y equal to 1 after scaling: make Y dominant in one direction
        u = rng.normal(size=a); v = rng.normal(size=d)
        Y = Y * 0.01 + 100 * np.outer(u / np.linalg.norm(u), v / np.linalg.norm(v))
    Gam = np.block([[np.zeros((a, a)), Y], [-Y.T, W]])
    s = np.linalg.norm(Gam, 2)
    scale = 1.0 / s if trial % 2 == 0 else rng.uniform(0, 1) / s
    Y *= scale; W *= scale
    P = Y.T @ Y
    worst_P = max(worst_P, np.linalg.eigvalsh(P).max() - 1)
    E2 = np.eye(d) - P
    Eplus = pinv_sqrt_psd(E2, tol=1e-9)
    Th = Eplus @ W @ Eplus
    worst_theta = max(worst_theta, np.linalg.norm(Th, 2) - 1)
    # W must vanish on the eigenvalue-1 eigenspace of P
    w, V = np.linalg.eigh(P)
    K = V[:, w > 1 - 1e-9]
    if K.shape[1]:
        worst_kerW = max(worst_kerW, np.linalg.norm(W @ K))
        # and then W = E Theta E exactly
    worst_recon = np.linalg.norm(msqrt(E2) @ Th @ msqrt(E2) - W)
print(f'(i-a) contractions with X=0 (20000, some with a singular value 1): max(lambda_max(P)-1) = {worst_P:.2e}, '
      f'max(||E^+ W E^+|| - 1) = {worst_theta:.2e}, max ||W v|| on p=1 eigenspace = {worst_kerW:.2e}')

# ---- (i) inclusion "parametrized => admissible", including p exactly 0 or 1, non-square Y
worst_norm = 0.0; cnt = 0
for trial in range(20000):
    d = 2 * int(rng.integers(1, 5)); extra = 2 * int(rng.integers(0, 3))
    p = rng.uniform(0, 1, d) ** rng.choice([1, 0.1, 10])
    mask = rng.uniform(size=d)
    p[mask < 0.1] = 0.0; p[mask > 0.9] = 1.0
    O = rand_orth(d, rng); P = O @ np.diag(p) @ O.T
    if trial % 3 == 0:
        Th = rand_complex_structure(d, rng)
    else:
        Th = rand_antisym(d, rng, norm=rng.uniform(0, 1) ** 0.2)
    E = O @ np.diag(np.sqrt(1 - p)) @ O.T
    W = E @ Th @ E
    Ph = O @ np.diag(np.sqrt(p)) @ O.T
    a = d + extra
    Q = rand_orth(a, rng)[:, :d]                     # isometric embedding: Y = Q P^1/2, Y^T Y = P
    Y = Q @ Ph
    Gam = np.block([[np.zeros((a, a)), Y], [-Y.T, W]])
    worst_norm = max(worst_norm, np.linalg.norm(Gam, 2) - 1); cnt += 1
print(f'(i-b) parametrized pairs ({cnt}, p in {{0,1}} included, Theta orthogonal in 1/3): max(||Gamma_AB|| - 1) = {worst_norm:.2e}')

# ---- (i) sharpness: Theta slightly outside the ball gives a non-contraction (so the set is exactly the ball)
viol = 0; tot = 0
for trial in range(3000):
    d = 2 * int(rng.integers(1, 4))
    p = rng.uniform(0.05, 0.95, d); P = np.diag(p)
    Th = rand_antisym(d, rng, norm=1.02)
    E = np.diag(np.sqrt(1 - p)); W = E @ Th @ E; Y = np.diag(np.sqrt(p))
    Gam = np.block([[np.zeros((d, d)), Y], [-Y.T, W]])
    tot += 1; viol += np.linalg.norm(Gam, 2) > 1 + 1e-12
print(f'(i-c) ||Theta|| = 1.02: Gamma_AB is not a contraction in {viol}/{tot} cases')

# ---- (ii) and (iii) on purifications Gamma_full = [[G, S], [-S, -G]], S = (I + G^2)^1/2
worst_tr = 0.0; worst_trC = 0.0; worst_sym = 0.0; worst_pure = 0.0
for trial in range(3000):
    d = 2 * int(rng.integers(1, 4)); a = 2 * int(rng.integers(1, 4))
    Y = rng.normal(size=(a, d)); W = rand_antisym(d, rng)
    Gam = np.block([[np.zeros((a, a)), Y], [-Y.T, W]])
    s = np.linalg.norm(Gam, 2); f = rng.uniform(0.3, 1.0) / s
    Gam *= f; Y = Gam[:a, a:]; W = Gam[a:, a:]
    m = a + d
    S = msqrt(np.eye(m) + Gam @ Gam)
    Full = np.block([[Gam, S], [-S, -Gam]])
    worst_pure = max(worst_pure, np.linalg.norm(Full @ Full + np.eye(2 * m)))
    Z = Full[:a, m:]                         # Gamma_AC
    P = Y.T @ Y; PC = Z.T @ Z; WC = Full[m:, m:]
    lhs = np.trace(P - P @ P); rhs = np.linalg.norm(Y.T @ Z) ** 2
    worst_tr = max(worst_tr, abs(lhs - rhs)); worst_trC = max(worst_trC, abs(np.trace(PC - PC @ PC) - lhs))
    worst_sym = max(worst_sym, abs(G(P, W) - G(PC, WC)))
print(f'(ii) purity residual {worst_pure:.1e}; |Tr(P-P^2) - ||Y^T Z||_F^2| <= {worst_tr:.1e}; |Tr(P_C-P_C^2) - Tr(P-P^2)| <= {worst_trC:.1e}')
print(f'(iii) B<->C symmetry on purifications (C of size a+d): max |G(P_B,W_B) - G(P_C,W_C)| = {worst_sym:.1e}')
