# Library for sharp_verify_min2.py. Its own evaluation (ratio_mp) builds P and D from a rotation that is orthogonal only to about 1e-16 and takes the target from the p-list, which produced spurious ratios below 1 at 1 - p ~ 1e-11; sharp_verify_min2.py redoes it with consistent 60-digit inputs.
import numpy as np, mpmath as mp
from scipy.optimize import minimize
mp.mp.dps = 50
rng = np.random.default_rng(5)
def msqrt(M):
    w, V = np.linalg.eigh((M + M.T) / 2); return (V * np.sqrt(np.clip(w, 0, None))) @ V.T
def G(P, W):
    I = np.eye(len(P)); U = W - P
    return -0.5 * (np.linalg.slogdet(I + U @ U.T)[1] - np.linalg.slogdet(I + W)[1] - np.linalg.slogdet(I - U)[1])
def params(x, n):
    k = n*(n+1)//2; L = np.zeros((n, n)); L[np.tril_indices(n)] = x[:k]
    O, _ = np.linalg.qr(L + 1e-9*np.eye(n)); p = 1/(1+np.exp(-np.clip(x[k:k+n], -60, 60)))
    T = np.zeros((n, n)); T[np.triu_indices(n, 1)] = x[k+n:]; T = T - T.T; s = np.linalg.norm(T, 2)
    Th = T * (np.tanh(s)/s if s > 0 else 1)
    return O, p, Th
def ratio(x, n):
    O, p, Th = params(x, n); P = O @ np.diag(p) @ O.T; D = O @ np.diag(np.sqrt(1 - p)) @ O.T; W = D @ Th @ D
    t = np.sum(p - p*p) / 4
    return G(P, W) / t if t > 1e-12 else 10.0
def ratio_mp(O, p, Th):
    n = len(p); O = mp.matrix(O.tolist()); Th = mp.matrix(Th.tolist())
    Pd = mp.diag([mp.mpf(v) for v in p]); Dd = mp.diag([mp.sqrt(1 - mp.mpf(v)) for v in p])
    P = O * Pd * O.T; D = O * Dd * O.T; W = D * Th * D; I = mp.eye(n); U = W - P
    g = -mp.mpf(1)/2 * (mp.log(mp.det(I + U * U.T)) - mp.log(mp.det(I + W)) - mp.log(mp.det(I - U)))
    t = sum(mp.mpf(v) - mp.mpf(v)**2 for v in p) / 4
    return g / t, t
for n in (2, 4):
    dim = n*(n+1)//2 + n + n*(n-1)//2; found = []
    for _ in range(40):
        r = minimize(ratio, rng.normal(size=dim) * rng.choice([0.5, 2, 5]), args=(n,), method='Nelder-Mead', options={'maxiter': 6000, 'xatol': 1e-10, 'fatol': 1e-12})
        found.append((r.fun, r.x))
    found.sort(key=lambda z: z[0])
    for f, x in found[:4]:
        O, p, Th = params(x, n); rm, t = ratio_mp(O, p, Th)
        print(f'n={n}: double {f:.6f}  50-digit {mp.nstr(rm, 8)}  target t={mp.nstr(t, 3)}  p={np.round(p, 6)}  ||Theta||={np.linalg.norm(Th, 2):.6f}')
