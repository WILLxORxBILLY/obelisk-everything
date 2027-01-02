# X3-t32 (auditor). Theorem 1 against paper 03's literal replica contraction (main.tex:32), with
# Gaussian states built differently from the session (ground states of random quadratic Hamiltonians
# within a parity sector), for every ordered choice (A,B) of two of the three JW blocks.
# Also: det K' = det Q, and the A<->B symmetric form det K'' (gluing along A instead of B).
import numpy as np, itertools
from flib import *
rng = np.random.default_rng(32)
w_thm = w_q = w_sym = w_ratio = 0; n = 0
for dims in [(1, 1, 1), (2, 1, 1), (1, 2, 1), (1, 1, 2), (2, 2, 1), (1, 2, 2), (2, 1, 2), (3, 1, 1), (2, 2, 2), (1, 3, 2)]:
    M = sum(dims); offs = np.cumsum([0] + [2 * d for d in dims])
    for t in range(4):
        psi = gaussian_ground(M, rng, parity=t % 2); G = covariance(psi, M)
        T = psi.reshape([2 ** d for d in dims])
        for pa, pb in itertools.permutations(range(3), 2):
            pc = 3 - pa - pb
            idx = list(range(offs[pa], offs[pa + 1])) + list(range(offs[pb], offs[pb + 1]))
            Gab = G[np.ix_(idx, idx)]; nA, nB = dims[pa], dims[pb]; PA, PB = projs(nA, nB)
            Tt = np.transpose(T, (pa, pb, pc)).reshape(-1)
            z = Z_literal(Tt, 2 ** nA, 2 ** nB, 2 ** dims[pc]).real
            dK = np.linalg.det(Kp(Gab, PA, PB))
            w_thm = max(w_thm, abs(dK / 4 ** (nA + nB) / z - 1))
            w_q = max(w_q, abs(np.linalg.det(Qp(Gab, PA, PB)) / dK - 1))
            w_sym = max(w_sym, abs(np.linalg.det(Kpp(Gab, PA, PB)) / dK - 1))
            # Schur ratio (section 4 of the proof)
            a = 2 * nA; X = Gab[:a, :a]; Y = Gab[:a, a:]; W = Gab[a:, a:]; I = np.eye(2 * nB)
            U = W - Y.T @ np.linalg.solve(np.eye(a) - X, Y)
            ratio_formula = np.linalg.det(I + U @ U.T) / (np.linalg.det(I + W) * np.linalg.det(I - U))
            EA, EB, EC = purities_blocks(Tt, 2 ** nA, 2 ** nB, 2 ** dims[pc])
            w_ratio = max(w_ratio, abs(ratio_formula / (z / (EA * EB * EC)) - 1)); n += 1
print('Theorem 1 vs literal contraction: %d cases (10 partitions up to 6 modes, both parities, all 6 ordered (A,B)): max rel diff %.2e' % (n, w_thm))
print('det K\' = det Q: max rel diff %.2e' % w_q)
print('det K\' = det K\'\' (A and B roles swapped; gluing along A): max rel diff %.2e' % w_sym)
print('Schur ratio det(I+UU^T)/(det(I+W)det(I-U)) vs Z/(E_A E_B E_C) from the state: max rel diff %.2e' % w_ratio)
