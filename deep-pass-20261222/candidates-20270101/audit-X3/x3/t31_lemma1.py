# X3-t31 (auditor). Lemma 1 of THEOREM-1-PROOF.md tested beyond Gaussian states, with the literal
# paper-03 index contraction (main.tex:32) as ground truth, and c_S computed from the state vector
# (not from Pfaffians). Also: Wick normalization c_S = Pf(Gamma_S) on Gaussian states; control with a
# state of indefinite parity (premise of step 1).
import numpy as np, itertools
from flib import *
rng = np.random.default_rng(31)
def C_from_state(psi, M, nA, nB, maj):
    a = 2 * nA; N = 2 * (nA + nB); dim = 2 ** M
    SA = list(subsets(range(a))); SB = list(subsets(range(a, N)))
    C = np.zeros((len(SA), len(SB)), complex)
    for i, s in enumerate(SA):
        for j, u in enumerate(SB):
            S = list(s) + list(u)
            C[i, j] = np.vdot(psi, gamma_tilde(maj, S, dim) @ psi)
    return C, SA, SB
worst = 0; worst_im = 0; n = 0
for (nA, nB, nC) in [(1, 1, 1), (2, 1, 1), (1, 2, 1), (1, 1, 2), (2, 2, 1), (1, 2, 2)]:
    M = nA + nB + nC; maj = majoranas(M)
    for t in range(4):
        psi = random_parity_state(M, t % 2, rng)
        C, SA, SB = C_from_state(psi, M, nA, nB, maj)
        worst_im = max(worst_im, np.abs(C.imag).max())
        C = C.real
        z = Z_literal(psi, 2 ** nA, 2 ** nB, 2 ** nC)
        lhs = np.sum((C @ C.T) ** 2) / 4 ** (nA + nB)
        worst = max(worst, abs(lhs / z.real - 1)); n += 1
print('Lemma 1 on random NON-Gaussian definite-parity states (%d states, 6 partitions, both parities): max rel diff %.2e; max |Im c_S| %.1e' % (n, worst, worst_im))
# Wick normalization on Gaussian states
wmax = 0; n = 0
for (nA, nB, nC) in [(1, 1, 1), (2, 1, 1), (1, 2, 2), (2, 2, 1)]:
    M = nA + nB + nC; maj = majoranas(M)
    for t in range(4):
        psi = gaussian_ground(M, rng, parity=t % 2); G = covariance(psi, M)
        C, SA, SB = C_from_state(psi, M, nA, nB, maj)
        for i, s in enumerate(SA):
            for j, u in enumerate(SB):
                S = list(s) + list(u)
                wmax = max(wmax, abs(C[i, j] - pf(G[np.ix_(S, S)])))
        n += 1
print('Wick normalization c_S = Pf(Gamma_S) with c_S = <psi| i^{|S|(|S|-1)/2} gamma_S |psi>: %d Gaussian states, max |diff| %.2e' % (n, wmax))
# control: indefinite parity (qubit state, not a fermionic state under superselection)
M = 3; maj = majoranas(M); gaps = []
for t in range(6):
    psi = rng.normal(size=8) + 1j * rng.normal(size=8); psi /= np.linalg.norm(psi)
    C, SA, SB = C_from_state(psi, M, 1, 1, maj)
    z = Z_literal(psi, 2, 2, 2).real
    lhs = np.sum(np.abs(C @ C.conj().T) ** 2) / 16
    gaps.append(abs(lhs / z - 1))
print('control, indefinite parity (1,1,1): Lemma 1 formula misses Z by up to %.3f (premise needed)' % max(gaps))
