# X3-t39 (auditor). Algebraic bridge between the canonical-purification determinant (Liu et al. App. C;
# Anegawa-Miyata-Suzuki-Tamaoka Eq. (4.65)+(4.104), in real form) and det K'. Each step checked numerically
# on arbitrary antisymmetric contractions:
#  (i)   det(I + G_AA*) = det(I + p p^T),  p = 2[(I - Gamma)^-1]_AA - I = (I+V)(I-V)^-1,  V = X - Y(I-W)^-1 Y^T
#  (ii)  det(I + p p^T) = 2^{2nA} det(I + V V^T) / det(I - V)^2
#  (iii) det(I + Gamma) = det(I + W) det(I - V)
#  (iv)  det K' = det(I + W)^2 det(I + V V^T)   (eliminate the B blocks of K'; Schur complement I + Omega,
#        Omega antisymmetric, det(I+Omega)^2 = det(I+VV^T) det(I+V^TV))
#  => Z_pur = 2^{-2(nA+nB)} det(I+Gamma)^2 2^{-2nA} det(I+G_AA*) = 2^{-2(nA+nB)} det K'.
import numpy as np
from flib import Kp, projs
rng = np.random.default_rng(39)
w = [0.0] * 6
for (nA, nB) in [(1, 1), (2, 1), (1, 2), (2, 2), (3, 2), (2, 3)]:
    a, b = 2 * nA, 2 * nB; N = a + b; I = np.eye(N)
    for t in range(40):
        G = rng.normal(size=(N, N)); G = G - G.T; G *= rng.uniform(0.05, 0.999) / np.linalg.norm(G, 2)
        X, Y, W = G[:a, :a], G[:a, a:], G[a:, a:]; Ia, Ib = np.eye(a), np.eye(b)
        T = np.linalg.inv(I - G @ G); Gs = 2 * G @ T; F = 2 * T - I
        GAA = np.block([[Gs[:a, :a], F[:a, :a]], [-F[:a, :a], -Gs[:a, :a]]])
        V = X - Y @ np.linalg.solve(Ib - W, Y.T)
        p = 2 * np.linalg.inv(I - G)[:a, :a] - Ia
        w[0] = max(w[0], abs(np.linalg.det(np.eye(2 * a) + GAA) / np.linalg.det(Ia + p @ p.T) - 1))
        w[1] = max(w[1], np.abs(p - (Ia + V) @ np.linalg.inv(Ia - V)).max())
        w[2] = max(w[2], abs(np.linalg.det(Ia + p @ p.T) / (2 ** a * np.linalg.det(Ia + V @ V.T) / np.linalg.det(Ia - V) ** 2) - 1))
        w[3] = max(w[3], abs(np.linalg.det(I + G) / (np.linalg.det(Ib + W) * np.linalg.det(Ia - V)) - 1))
        PA, PB = projs(nA, nB); dK = np.linalg.det(Kp(G, PA, PB))
        w[4] = max(w[4], abs(dK / (np.linalg.det(Ib + W) ** 2 * np.linalg.det(Ia + V @ V.T)) - 1))
        Zpur = 2.0 ** (-2 * (nA + nB)) * np.linalg.det(I + G) ** 2 * 2.0 ** (-2 * nA) * np.linalg.det(np.eye(2 * a) + GAA)
        w[5] = max(w[5], abs(Zpur / (dK / 4 ** (nA + nB)) - 1))
print('(i) det(I+G_AA*) = det(I+pp^T): %.1e | p = Cayley(V): %.1e | (ii): %.1e | (iii): %.1e | (iv) det K\' = det(I+W)^2 det(I+VV^T): %.1e | Z_pur = 4^{-n} det K\': %.1e' % tuple(w))
