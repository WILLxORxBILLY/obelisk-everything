import numpy as np
from scipy.linalg import expm
from detform import ratio_det
rng = np.random.default_rng(12)
def rand_contraction(N):
    W = rng.normal(size=(N, N)); W = W - W.T; O = expm(W)
    Bm = np.zeros((N, N))
    for k in range(N // 2):
        nu = rng.uniform(-1, 1); Bm[2 * k, 2 * k + 1] = nu; Bm[2 * k + 1, 2 * k] = -nu
    return O @ Bm @ O.T
def ratio_U(G, mA, mB):
    a = 2 * mA; X = G[:a, :a]; Y = G[:a, a:]; W = G[a:, a:]; I = np.eye(2 * mB)
    K = Y.T @ np.linalg.solve(np.eye(a) - X, Y); U = W - K
    return np.linalg.det(I + U @ U.T) / (np.sqrt(np.linalg.det(I + W @ W.T)) * abs(np.linalg.det(I - U))), U, X, Y, W
worst = 0; cnt = 0
for mA, mB in ((1, 1), (2, 1), (1, 2), (2, 2), (3, 2), (2, 3), (3, 3), (4, 3)):
    for t in range(200):
        G = rand_contraction(2 * (mA + mB))
        r1 = ratio_det(G, mA, mB); r2, U, X, Y, W = ratio_U(G, mA, mB)
        worst = max(worst, abs(np.log(r1) - np.log(r2))); cnt += 1
        # structural facts used in the proof sketch
        S = Y.T @ np.linalg.inv(np.eye(2 * mA) + X.T @ X) @ Y
        assert np.allclose((U + U.T) / 2, -S, atol=1e-10)          # symmetric part of U is -S
        assert np.linalg.eigvalsh(S).min() > -1e-12 and np.linalg.eigvalsh(S).max() < 1 + 1e-12   # 0 <= S <= I
print('U-reduction vs manuscript determinant: %d contractions, max |log ratio difference| = %.2e' % (cnt, worst))
