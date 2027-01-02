# Paper 03's Lean 'schur_block_contraction' implies the Schur block Y_p = W + K^T = -U^T is a contraction: ||U|| <= 1.
import numpy as np
rng = np.random.default_rng(1)
mx = 0; mxS = 0
for t in range(20000):
    mA, mB = rng.integers(1, 5), rng.integers(1, 5); a, b = 2 * mA, 2 * mB
    A = rng.normal(size=(a + b, a + b)); G = A - A.T; G = G / np.linalg.norm(G, 2) * rng.uniform(0, 1)
    X, Y, W = G[:a, :a], G[:a, a:], G[a:, a:]
    K = Y.T @ np.linalg.solve(np.eye(a) - X, Y); U = W - K
    mx = max(mx, np.linalg.norm(U, 2)); S = -(U + U.T) / 2; mxS = max(mxS, np.linalg.eigvalsh(S).max())
print('over 20000 random antisymmetric contractions: max ||U|| = %.6f ; max eigenvalue of S = %.6f' % (mx, mxS))
