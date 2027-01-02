"""X4 t10: (a) every factor of R is >= 1 on the closed ball (det(I + UU^T), det(I + W), det(I - U)), including
||Gamma|| = 1 exactly; (b) the recorded failed route: R is not quasiconvex (segments where R exceeds both ends)."""
import numpy as np
from x4lib import contraction_spectral, blocks, opnorm

rng = np.random.default_rng(1010)
mins = [np.inf, np.inf, np.inf]
for trial in range(20000):
    nA = int(rng.integers(1, 5)); nB = int(rng.integers(1, 4))
    mus = rng.uniform(0, 1, size=nA + nB)
    mus[:int(rng.integers(0, nA + nB + 1))] = 1.0
    G = contraction_spectral(nA, nB, rng, mus)
    X, Y, W = blocks(G, nA)
    U = W - Y.T @ np.linalg.solve(np.eye(2 * nA) - X, Y)
    I = np.eye(2 * nB)
    f = [np.linalg.det(I + U @ U.T), np.linalg.det(I + W), np.linalg.det(I - U)]
    mins = [min(a, b) for a, b in zip(mins, f)]
print(f'(a) 20000 contractions (many with ||Gamma|| = 1): min det(I+UU^T) {mins[0]:.6f}, min det(I+W) {mins[1]:.6f}, '
      f'min det(I-U) {mins[2]:.6f}')


def R(G, nA):
    X, Y, W = blocks(G, nA)
    U = W - Y.T @ np.linalg.solve(np.eye(2 * nA) - X, Y)
    I = np.eye(W.shape[0])
    return np.linalg.det(I + U @ U.T) / (np.linalg.det(I + W) * np.linalg.det(I - U))


viol = 0; worst = 0.0
for trial in range(5000):
    nA, nB = int(rng.integers(1, 3)), int(rng.integers(1, 3))
    G1 = contraction_spectral(nA, nB, rng); G2 = contraction_spectral(nA, nB, rng)
    r1, r2 = R(G1, nA), R(G2, nA)
    rs = [R(t * G1 + (1 - t) * G2, nA) for t in np.linspace(0.02, 0.98, 49)]
    ex = max(rs) - max(r1, r2)
    if ex > 1e-12:
        viol += 1; worst = max(worst, ex)
print(f'(b) R exceeds both endpoint values on {viol} of 5000 random segments (largest excess {worst:.3f}): not quasiconvex')
