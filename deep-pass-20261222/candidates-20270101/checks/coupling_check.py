# Does Conjecture E need the contraction link between W = Gamma_BB and (X, Y)? (Lemma F's case X = 0 does not.)
import numpy as np
from scipy.optimize import minimize
rng = np.random.default_rng(101)
def logR(X, Y, W):
    a, b = X.shape[0], W.shape[0]; Ib = np.eye(b)
    K = Y.T @ np.linalg.solve(np.eye(a) - X, Y); U = W - K
    return np.linalg.slogdet(Ib + U @ U.T)[1] - 0.5 * np.linalg.slogdet(Ib + W @ W.T)[1] - np.linalg.slogdet(Ib - U)[1]
def build(p, a, b, couple):
    i = 0
    def take(k):
        nonlocal i; v = p[i:i + k]; i += k; return v
    ia = np.triu_indices(a, 1); ib = np.triu_indices(b, 1)
    Xa = np.zeros((a, a)); Xa[ia] = take(len(ia[0])); Xa = Xa - Xa.T
    Wb = np.zeros((b, b)); Wb[ib] = take(len(ib[0])); Wb = Wb - Wb.T
    Yr = take(a * b).reshape(a, b)
    if couple:
        G = np.block([[Xa, Yr], [-Yr.T, Wb]]); nG = np.linalg.norm(G, 2); G = G / max(nG, 1e-12) * np.tanh(nG)
        return G[:a, :a], G[:a, a:], G[a:, a:]
    R = np.hstack([Xa, Yr]); nR = np.linalg.norm(R, 2); s = np.tanh(nR) / max(nR, 1e-12)
    return Xa * s, Yr * s, Wb * 3
best_case = None
for couple in (False, True):
    for a, b in ((2, 2), (2, 4), (4, 4), (4, 6)):
        best = -np.inf
        for r in range(15):
            n = a * (a - 1) // 2 + b * (b - 1) // 2 + a * b
            res = minimize(lambda p: -logR(*build(p, a, b, couple)), rng.normal(scale=1.5, size=n), method='L-BFGS-B', options={'maxiter': 1500})
            if -res.fun > best:
                best = -res.fun
                if not couple and (best_case is None or best > best_case[0]): best_case = (best, a, b, res.x)
        print('%-28s a=%d b=%d: largest log R found %.3e' % ('W decoupled from (X, Y)' if couple is False else 'true contraction Gamma', a, b, best))
v, a, b, p = best_case; X, Y, W = build(p, a, b, False)
print('decoupled witness (a=%d, b=%d): log R = %.6f > 0; ||[X Y]|| = %.4f <= 1; the full block matrix has norm %.3f > 1, so it is not a covariance' % (a, b, v, np.linalg.norm(np.hstack([X, Y]), 2), np.linalg.norm(np.block([[X, Y], [-Y.T, W]]), 2)))
