# X3-t35 (auditor). A genuinely different route to Z: the reflected-entropy bridge
#   Z = Tr[(R R^dag)^2] = (Tr rho^2)^2 * Tr[rho_{AA*}^2],  rho_{AA*} from the canonical purification |rho>/||rho||,
# evaluated with the standard Gaussian canonical purification of sigma = rho^2/Tr rho^2:
#   Gamma_s = 2 Gamma (I - Gamma^2)^-1,  F = (I + Gamma^2)(I - Gamma^2)^-1,  G_pur = [[Gamma_s, F], [-F, -Gamma_s]],
#   Tr rho_{AA*}^2 = 2^{-2 nA} det(I + G_{AA*}),  Tr rho^2 = 2^{-(nA+nB)} det(I + Gamma).
# Compared with the literal contraction and with det K'.  Also tested on arbitrary antisymmetric
# contractions (not only marginals), as an identity between the two determinant forms.
import numpy as np, itertools
from flib import *
rng = np.random.default_rng(35)
def Z_pur(Gab, nA, nB):
    N = Gab.shape[0]; a = 2 * nA; I = np.eye(N)
    Gs = 2 * Gab @ np.linalg.inv(I - Gab @ Gab); F = (I + Gab @ Gab) @ np.linalg.inv(I - Gab @ Gab)
    GAA = np.block([[Gs[:a, :a], F[:a, :a]], [-F[:a, :a], -Gs[:a, :a]]])
    trr2 = 2.0 ** (-(nA + nB)) * np.linalg.det(I + Gab)
    return trr2 ** 2 * 2.0 ** (-2 * nA) * np.linalg.det(np.eye(2 * a) + GAA)
w1 = w2 = 0; n = 0
for dims in [(1, 1, 1), (2, 1, 1), (1, 2, 1), (1, 1, 2), (2, 2, 1), (1, 2, 2), (3, 1, 2)]:
    M = sum(dims); offs = np.cumsum([0] + [2 * d for d in dims])
    for t in range(4):
        psi = gaussian_ground(M, rng, parity=t % 2); G = covariance(psi, M); T = psi.reshape([2 ** d for d in dims])
        for pa, pb in itertools.permutations(range(3), 2):
            pc = 3 - pa - pb; idx = list(range(offs[pa], offs[pa + 1])) + list(range(offs[pb], offs[pb + 1]))
            Gab = G[np.ix_(idx, idx)]; nA, nB = dims[pa], dims[pb]
            z = Z_literal(np.transpose(T, (pa, pb, pc)).reshape(-1), 2 ** nA, 2 ** nB, 2 ** dims[pc]).real
            w1 = max(w1, abs(Z_pur(Gab, nA, nB) / z - 1)); n += 1
print('canonical-purification route vs literal contraction: %d cases, max rel diff %.2e' % (n, w1))
# arbitrary antisymmetric contractions (random, then scaled into the open unit ball)
for (nA, nB) in [(1, 1), (2, 1), (1, 2), (2, 2), (3, 2)]:
    N = 2 * (nA + nB); PA, PB = projs(nA, nB)
    for t in range(50):
        A = rng.normal(size=(N, N)); A = A - A.T; A *= rng.uniform(0.05, 0.999) / np.linalg.norm(A, 2)
        w2 = max(w2, abs(Z_pur(A, nA, nB) / (np.linalg.det(Kp(A, PA, PB)) / 4 ** (nA + nB)) - 1))
print('canonical-purification determinant vs 2^{-2(nA+nB)} det K\' on 250 arbitrary antisymmetric contractions: max rel diff %.2e' % w2)
