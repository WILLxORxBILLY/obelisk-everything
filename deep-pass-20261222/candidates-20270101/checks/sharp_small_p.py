"""Regime 2: P = eps Q -> 0 with Theta orthogonal (W -> orthogonal, B nearly pure). Is the eps^2 term of G - Tr(P-P^2)/4 >= 0?"""
import numpy as np
rng = np.random.default_rng(4)
def msqrt(M):
    w, V = np.linalg.eigh((M + M.T) / 2); return (V * np.sqrt(np.clip(w, 0, None))) @ V.T
def G(P, W):
    I = np.eye(len(P)); U = W - P
    return -0.5 * (np.linalg.slogdet(I + U @ U.T)[1] - np.linalg.slogdet(I + W)[1] - np.linalg.slogdet(I - U)[1])
worst = np.inf; wc = None; firsts = []
for _ in range(4000):
    n = 2 * int(rng.integers(1, 4)); A = rng.normal(size=(n, n)); Q = A @ A.T / n
    O, _ = np.linalg.qr(rng.normal(size=(n, n))); J = np.kron(np.eye(n // 2), [[0, 1], [-1, 0]]); Th = O @ J @ O.T   # orthogonal antisymmetric
    s = rng.choice([1.0, 1 - 1e-3, 0.999999])
    c = []
    for eps in (4e-3, 2e-3, 1e-3):
        P = eps * Q; D = msqrt(np.eye(n) - P); W = D @ (s * Th) @ D
        g = G(P, W); t = np.trace(P - P @ P) / 4
        c.append((g - t) / eps**2); firsts.append(g / t)
    est = 2 * c[2] - c[1]
    nq = np.trace(Q @ Q)
    if est / nq < worst: worst, wc = est / nq, (n, s, [round(x, 6) for x in c])
print('least ratio G/target in regime 2:', round(min(firsts), 6))
print('least (eps^2 coefficient)/Tr(Q^2):', round(worst, 6), 'case', wc)
