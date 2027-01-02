"""For fixed diagonal P (n = 4, 6), minimize G(P, E Theta E) over antisymmetric contractions Theta.
Is the minimizer 'paired' in P's eigenbasis (each row of Theta has one dominant entry)?"""
import numpy as np
from scipy.optimize import minimize
rng = np.random.default_rng(6)
def G(P, W):
    I = np.eye(len(P)); U = W - P
    return -0.5 * (np.linalg.slogdet(I + U @ U.T)[1] - np.linalg.slogdet(I + W)[1] - np.linalg.slogdet(I - U)[1])
def theta(x, n):
    T = np.zeros((n, n)); T[np.triu_indices(n, 1)] = x; T = T - T.T; s = np.linalg.norm(T, 2)
    return T * (np.tanh(s) / s if s > 0 else 1)
for n in (4, 6):
    for trial in range(6):
        p = np.sort(rng.uniform(0.05, 0.95, n))[::-1]; P = np.diag(p); E = np.diag(np.sqrt(1 - p))
        f = lambda x: G(P, E @ theta(x, n) @ E)
        best = min((minimize(f, rng.normal(size=n*(n-1)//2) * 3, method='Nelder-Mead', options={'maxiter': 20000, 'xatol': 1e-10, 'fatol': 1e-13}) for _ in range(12)), key=lambda r: r.fun)
        Th = theta(best.x, n); A = np.abs(Th)
        share = np.mean([np.sort(A[i])[-1]**2 / max(1e-15, np.sum(A[i]**2)) for i in range(n)])   # 1.0 = perfectly paired
        t = np.sum(p - p*p) / 4
        print(f'n={n} p={np.round(p, 3)}  min G/target={best.fun / t:.5f}  ||Theta||={np.linalg.norm(Th, 2):.4f}  pairing share={share:.4f}')
