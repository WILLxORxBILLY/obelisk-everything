"""Bridge from states to paper 03's Lean variables (b, j, l1, l2) for a one-mode party B.
K = Y^T (I-X)^{-1} Y = P + b_m J, W = wJ, U = W - K. In the eigenbasis of P (rotation in SO(2),
which fixes J): l1, l2 = eig(P); Lean b := w; Lean j := -b_m.
Checks: (i) the hypotheses of schur_psd_implies_4x4_contraction hold (they are the one-mode
contraction condition c(conj K) <= I + iW of Theorem M); (ii) the two sides of the chained Lean
inequality equal det(I + U U^T) and det(I + W) det(I - U)."""
import numpy as np
rng = np.random.default_rng(31)
J = np.array([[0., 1.], [-1., 0.]])
def sqrtm_psd(M):
    w, V = np.linalg.eigh((M + M.T) / 2); return V @ np.diag(np.sqrt(np.clip(w, 0, None))) @ V.T
hyp_min = np.inf; side_err = 0.0; n = 0
for _ in range(30000):
    nA = int(rng.integers(1, 6)); O, _ = np.linalg.qr(rng.normal(size=(2*nA, 2*nA))); D = np.zeros((2*nA, 2*nA))
    s = rng.uniform(0, 0.999)
    for k in range(nA):
        t = rng.uniform(-1, 1) * s; D[2*k, 2*k+1] = t; D[2*k+1, 2*k] = -t
    X = O @ D @ O.T; IA = np.eye(2*nA)
    C = rng.normal(size=(2*nA, 2)); C *= rng.uniform(0.01, 1) / np.linalg.norm(C, 2)
    Y = sqrtm_psd(IA + X @ X) @ C; Dm = sqrtm_psd(np.eye(2) - C.T @ C)
    W = Dm @ (rng.uniform(-1, 1) * J) @ Dm - C.T @ X @ C; w = W[0, 1]
    K = Y.T @ np.linalg.solve(IA - X, Y); P = (K + K.T) / 2; bm = (K[0, 1] - K[1, 0]) / 2
    l, R = np.linalg.eigh(P)
    if np.linalg.det(R) < 0: R[:, 0] *= -1
    l1, l2 = l; b, j = w, -bm
    if min(l1, l2) <= 1e-9 or j*j >= l1*l2 * (1 - 1e-9): continue
    lam = (1 + j*j/(l1*l2)) / (1 - j*j/(l1*l2))
    h = [l1, l2, l1*l2 - j*j, 1 - lam*l1, 1 - lam*l2, (1 - lam*l1)*(1 - lam*l2) - (b - lam*j)**2]
    hyp_min = min(hyp_min, min(h))
    U = W - K; I2 = np.eye(2)
    lhs = (1 + l1**2)*(1 + l2**2) + 2*(b + j)**2*(1 + l1*l2) + (b + j)**4
    rhs = (1 + b**2)*((1 + l1)*(1 + l2) + (b + j)**2)
    e1 = abs(lhs - np.linalg.det(I2 + U @ U.T)) / lhs; e2 = abs(rhs - np.linalg.det(I2 + W)*np.linalg.det(I2 - U)) / rhs
    side_err = max(side_err, e1, e2); n += 1
print(f'cases {n}: least Lean-hypothesis value {hyp_min:.3e} (>= 0 means all six hold); '
      f'max relative mismatch of the Lean sides with det(I+UU^T) and det(I+W)det(I-U): {side_err:.2e}')
