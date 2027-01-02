"""X = 0 (A maximally mixed). Admissible set: P in [0, I], W = D Theta D, D = (I - P)^(1/2), Theta antisymmetric, ||Theta|| <= 1.
G(P, W) = GM2 = -1/2 log[ det(I + U U^T) / (det(I + W) det(I - U)) ], U = W - P.
Test (a): G(P, W) >= G(P, 0)?   Test (b): G(P, W) >= Tr(P - P^2)/4 (the sharp target)."""
import numpy as np
rng = np.random.default_rng(1)
def msqrt(M):
    w, V = np.linalg.eigh((M + M.T) / 2); return (V * np.sqrt(np.clip(w, 0, None))) @ V.T
def G(P, W):
    I = np.eye(len(P)); U = W - P
    return -0.5 * (np.linalg.slogdet(I + U @ U.T)[1] - np.linalg.slogdet(I + W)[1] - np.linalg.slogdet(I - U)[1])
def rand_P(n):
    O, _ = np.linalg.qr(rng.normal(size=(n, n)))
    p = rng.uniform(0, 1, n) ** rng.choice([1, 0.2, 5])
    return O @ np.diag(p) @ O.T
def rand_Theta(n, s):
    A = rng.normal(size=(n, n)); A = A - A.T
    return A * (s / np.linalg.norm(A, 2))
worst_a = np.inf; worst_b = np.inf; ex = None
for _ in range(40000):
    n = 2 * int(rng.integers(1, 4))
    P = rand_P(n); D = msqrt(np.eye(n) - P); W = D @ rand_Theta(n, rng.uniform(0, 1)) @ D
    g, g0 = G(P, W), G(P, np.zeros((n, n))); t = np.trace(P - P @ P) / 4
    if g - g0 < worst_a: worst_a, ex = g - g0, (n,)
    if t > 1e-9: worst_b = min(worst_b, g / t)
print(f'(a) min G(P,W) - G(P,0): {worst_a:.3e}')
print(f'(b) min G / [Tr(P-P^2)/4]: {worst_b:.6f}   (>= 1 means the sharp bound holds in the sample)')
