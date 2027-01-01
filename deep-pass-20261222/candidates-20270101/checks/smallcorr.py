# The referee's small-correlation form (audit-X1, finding X1-11), checked independently:
# at fixed local covariances X, W, GM2 = 1/2 tr(Y^T (I-X)^-1 Y (I+W)^-1) + O(|Y|^4), and the quadratic form is positive.
# (Importing ureduce runs its own check first; that line opens the log.)
import numpy as np
from ureduce import ratio_U
rng = np.random.default_rng(8)
def antis(n, s): A = rng.normal(size=(n, n)) * s; return A - A.T
worst = 0; minq = np.inf; used = 0
for trial in range(300):
    a, b = 2 * rng.integers(1, 4), 2 * rng.integers(1, 4)
    X = antis(a, 1); X = X / np.linalg.norm(X, 2) * rng.uniform(0, 0.9)
    W = antis(b, 1); W = W / np.linalg.norm(W, 2) * rng.uniform(0, 0.9)
    Y0 = rng.normal(size=(a, b)); Y0 /= np.linalg.norm(Y0, 2)
    eps = 1e-3; Y = eps * Y0; G = np.block([[X, Y], [-Y.T, W]])
    if np.linalg.norm(G, 2) >= 1: continue
    used += 1
    gm = -0.5 * np.log(ratio_U(G, a // 2, b // 2)[0])
    q = 0.5 * np.trace(Y.T @ np.linalg.solve(np.eye(a) - X, Y) @ np.linalg.inv(np.eye(b) + W))
    worst = max(worst, abs(gm - q) / abs(q)); minq = min(minq, q / eps**2)
print('small-correlation form, %d cases at |Y| = 1e-3: max relative error %.2e; smallest quadratic form / |Y|^2 = %.3e (positive iff > 0)' % (used, worst, minq))
