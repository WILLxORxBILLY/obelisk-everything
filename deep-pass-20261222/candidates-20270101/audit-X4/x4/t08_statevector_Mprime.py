"""X4 t08: end-to-end state-vector test of Theorem M' (square choice), independent of the determinant formula.
Random pure Gaussian states on (n_A, m, n_C) with n_A >= m = 2: GM2 from the state vector versus GM2 of the
(m, m, 2m) state obtained by purifying the square-choice Gamma1 (also from its state vector)."""
import sys
import numpy as np
from x4lib import rand_orth, normal_form, ratio, Kmat, blocks, opnorm
from x4sv import state_from_cov, gm2_from_psi, purify

rng = np.random.default_rng(int(sys.argv[1]) if len(sys.argv) > 1 else 8808)


def hsqrt(M):
    w, V = np.linalg.eigh((M + M.conj().T) / 2)
    return (V * np.sqrt(np.clip(w, 0, None))) @ V.conj().T


def square_choice(G, nA):
    X, Y, W = blocks(G, nA)
    K = Kmat(G, nA)
    P = (K + K.T) / 2; B = (K - K.T) / 2
    Ph = hsqrt(P).real; Pih = np.linalg.inv(Ph)
    Bt = Pih @ B @ Pih; Bt = (Bt - Bt.T) / 2
    Y1 = hsqrt(np.eye(P.shape[0]) - Bt @ Bt).real @ Ph
    return np.block([[Bt, Y1], [-Y1.T, W]])


parts = [(2, 2, 1), (2, 2, 3), (3, 2, 1), (3, 2, 2), (3, 2, 3), (4, 2, 1), (4, 2, 2)]
worst = worst_f = worst_cov = 0.0; minG = np.inf; maxnorm = 0.0; n = 0
for trial in range(70):
    nA, m, nC = parts[trial % len(parts)]
    Mtot = nA + m + nC
    O = rand_orth(2 * Mtot, rng)
    Gfull = O @ normal_form(np.ones(Mtot)) @ O.T
    psi, err, _ = state_from_cov(Gfull)
    gm, r_state = gm2_from_psi(psi, nA, m, nC)
    GAB = Gfull[:2 * (nA + m), :2 * (nA + m)]
    worst_f = max(worst_f, abs(ratio(GAB, nA) - r_state) / r_state)
    G1 = square_choice(GAB, nA)
    maxnorm = max(maxnorm, opnorm(G1))
    G1p = purify(G1)
    psi1, err1, _ = state_from_cov(G1p)
    worst_cov = max(worst_cov, err, err1)
    gm1, _ = gm2_from_psi(psi1, m, m, 2 * m)
    worst = max(worst, abs(gm1 - gm)); minG = min(minG, gm); n += 1
print(f'{n} states in partitions {parts}, reduced to (2,2,4):')
print(f'  state covariances match targets to {worst_cov:.1e}; ratio formula vs state vector {worst_f:.1e}')
print(f'  max ||Gamma1|| {maxnorm:.12f}')
print(f'  GM2(original) vs GM2(purified square-choice (2,2,4) state), both from state vectors: max |diff| {worst:.1e}')
print(f'  least GM2 seen {minG:.3e}')
