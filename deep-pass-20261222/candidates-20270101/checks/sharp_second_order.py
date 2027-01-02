import numpy as np
from mpmath import mp
rng = np.random.default_rng(3)
def msqrt(M):
    w, V = np.linalg.eigh((M + M.T) / 2); return (V * np.sqrt(np.clip(w, 0, None))) @ V.T
def G(P, W):
    I = np.eye(len(P)); U = W - P
    return -0.5 * (np.linalg.slogdet(I + U @ U.T)[1] - np.linalg.slogdet(I + W)[1] - np.linalg.slogdet(I - U)[1])
worst = np.inf; wcase = None
for _ in range(4000):
    n = 2 * int(rng.integers(1, 4)); A = rng.normal(size=(n, n)); Q = A @ A.T / n
    B = rng.normal(size=(n, n)); Th = B - B.T; Th *= rng.uniform(0, 1) ** 0.3 / np.linalg.norm(Th, 2)
    Qh = msqrt(Q); c = []
    for eps in (4e-3, 2e-3, 1e-3):
        P = np.eye(n) - eps * Q
        c.append((G(P, eps * Qh @ Th @ Qh) - np.trace(P - P @ P) / 4) / eps**2)
    # Richardson: remove the O(eps) term
    est = 2 * c[2] - c[1]
    if est < worst: worst, wcase = est, (n, np.round(np.linalg.eigvalsh(Q), 3), round(np.linalg.norm(Th, 2), 3), [round(x, 5) for x in c])
print('least second-order coefficient of G - Tr(P-P^2)/4 near P = I:', round(worst, 6))
print('worst case (n, eig Q, ||Theta||, coefficients at eps = 4e-3, 2e-3, 1e-3):', wcase)
