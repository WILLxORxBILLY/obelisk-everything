# Lemma F adversarial search (sizes 2 to 10) and the A<->B swap symmetry of the ratio.
# (Importing ureduce runs its own check first; that line opens the log.)
import numpy as np
from scipy.optimize import minimize
from ureduce import rand_contraction, ratio_U
from detform import ratio_det
rng = np.random.default_rng(31)
worst = 0
for mA, mB in ((1, 2), (2, 3), (3, 1)):
    for k in range(50):
        G = rand_contraction(2 * (mA + mB)); a = 2 * mA
        perm = list(range(a, 2 * (mA + mB))) + list(range(a))
        Gs = G[np.ix_(perm, perm)]
        worst = max(worst, abs(np.log(ratio_det(G, mA, mB)) - np.log(ratio_det(Gs, mB, mA))))
print('A<->B swap symmetry of the ratio: max |difference of logs| over 150 contractions = %.2e' % worst)
def logR(M):
    n = M.shape[0]; I = np.eye(n); A = (M - M.T) / 2
    return np.linalg.slogdet(I + M @ M.T)[1] - np.linalg.slogdet(I + A)[1] - np.linalg.slogdet(I + M)[1]
def build(p, n):
    k = n * (n - 1) // 2; iu = np.triu_indices(n, 1)
    A = np.zeros((n, n)); A[iu] = p[:k]; A = A - A.T
    Q, _ = np.linalg.qr(p[k:k + n * n].reshape(n, n)); s = 0.5 * (1 + np.tanh(p[k + n * n:k + n * n + n]))
    return Q @ np.diag(s) @ Q.T + A
for n in (2, 3, 4, 6, 8, 10):
    best = -np.inf
    for r in range(25 if n <= 6 else 12):
        k = n * (n - 1) // 2; p0 = rng.normal(scale=2, size=k + n * n + n)
        res = minimize(lambda p: -logR(build(p, n)), p0, method='L-BFGS-B', options={'maxiter': 2000})
        best = max(best, -res.fun)
    print('Lemma F, n=%2d: largest log[det(I+MM^T)/(det(I+A)|det(I+M)|)] found = %.3e (lemma holds iff <= 0)' % (n, best))
