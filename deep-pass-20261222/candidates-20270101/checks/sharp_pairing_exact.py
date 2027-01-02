"""Fixed diagonal P (n = 4, 6). Compare: (i) min over ALL antisymmetric contractions Theta (L-BFGS-B, many starts)
with (ii) min over PAIRED Theta: direct sums of 2x2 blocks theta_k J on pairs of P's eigenvectors, |theta_k| <= 1,
all pairings enumerated. If (i) = (ii) always, the sharp bound reduces to the proved 2x2 case."""
import numpy as np, itertools
from scipy.optimize import minimize
rng = np.random.default_rng(9)
def G(P, W):
    I = np.eye(len(P)); U = W - P
    return -0.5 * (np.linalg.slogdet(I + U @ U.T)[1] - np.linalg.slogdet(I + W)[1] - np.linalg.slogdet(I - U)[1])
def theta(x, n):
    T = np.zeros((n, n)); T[np.triu_indices(n, 1)] = x; T = T - T.T; s = np.linalg.norm(T, 2)
    return T * (np.tanh(s) / s if s > 0 else 1)
def pairings(idx):
    if not idx: yield []; return
    a = idx[0]
    for j in range(1, len(idx)):
        rest = idx[1:j] + idx[j+1:]
        for pr in pairings(rest): yield [(a, idx[j])] + pr
def min_paired(P, E, n):
    best = np.inf
    for pr in pairings(list(range(n))):
        def f(y):
            Th = np.zeros((n, n))
            for (a, b), v in zip(pr, np.tanh(y)): Th[a, b] = v; Th[b, a] = -v
            return G(P, E @ Th @ E)
        for _ in range(4):
            r = minimize(f, rng.normal(size=len(pr)) * 2, method='L-BFGS-B'); best = min(best, r.fun)
        # also the corners theta = +-1
        for sg in itertools.product([1, -1], repeat=len(pr)):
            Th = np.zeros((n, n))
            for (a, b), v in zip(pr, sg): Th[a, b] = v; Th[b, a] = -v
            best = min(best, G(P, E @ Th @ E))
    return best
out = []
for n in (4, 6):
    for trial in range(8 if n == 4 else 5):
        p = np.sort(rng.uniform(0.02, 0.98, n))[::-1]; P = np.diag(p); E = np.diag(np.sqrt(1 - p))
        f = lambda x: G(P, E @ theta(x, n) @ E)
        allmin = min(minimize(f, rng.normal(size=n*(n-1)//2) * rng.choice([1, 3, 6]), method='L-BFGS-B').fun for _ in range(60))
        pmin = min_paired(P, E, n); t = np.sum(p - p*p) / 4
        out.append(allmin - pmin)
        print(f'n={n} p={np.round(p, 3)}  min_all/target={allmin/t:.6f}  min_paired/target={pmin/t:.6f}  all - paired = {allmin - pmin:.2e}')
print('largest (paired - all) gap:', max(-x for x in out))
