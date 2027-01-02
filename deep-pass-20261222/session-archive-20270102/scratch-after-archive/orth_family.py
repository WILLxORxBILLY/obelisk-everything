"""For fixed diagonal P, how much does G(P, E Theta E) vary over orthogonal antisymmetric Theta (complex structures)?
And is the minimum over orthogonal Theta attained at a paired one (all pairings, signs)?"""
import numpy as np, itertools
from scipy.optimize import minimize
rng = np.random.default_rng(5)
def G(P, W):
    I = np.eye(len(P)); U = W - P
    return -0.5 * (np.linalg.slogdet(I + U @ U.T)[1] - np.linalg.slogdet(I + W)[1] - np.linalg.slogdet(I - U)[1])
def cs(x, n):  # complex structure O J0 O^T from a skew generator x
    A = np.zeros((n, n)); A[np.triu_indices(n, 1)] = x; A = A - A.T
    from scipy.linalg import expm
    O = expm(A); J0 = np.kron(np.eye(n // 2), np.array([[0, 1], [-1, 0]]))
    return O @ J0 @ O.T
def pairings(idx):
    if not idx: yield []; return
    a = idx[0]
    for j in range(1, len(idx)):
        for pr in pairings(idx[1:j] + idx[j+1:]): yield [(a, idx[j])] + pr
for n in (4, 6):
    for trial in range(4):
        p = np.sort(rng.uniform(0.05, 0.95, n))[::-1]; P = np.diag(p); E = np.diag(np.sqrt(1 - p)); t = np.sum(p - p * p) / 4
        vals = [G(P, E @ cs(rng.normal(size=n*(n-1)//2) * 3, n) @ E) for _ in range(3000)]
        f = lambda x: G(P, E @ cs(x, n) @ E)
        omin = min(minimize(f, rng.normal(size=n*(n-1)//2) * 3, method='BFGS').fun for _ in range(20))
        pmin = np.inf
        for pr in pairings(list(range(n))):
            for sg in itertools.product([1, -1], repeat=len(pr)):
                Th = np.zeros((n, n))
                for (a, b), s in zip(pr, sg): Th[a, b] = s; Th[b, a] = -s
                pmin = min(pmin, G(P, E @ Th @ E))
        print(f'n={n} p={np.round(p,3)}: over random complex structures G/t in [{min(vals)/t:.4f}, {max(vals)/t:.4f}]; min over complex structures {omin/t:.6f}; best paired complex structure {pmin/t:.6f}')
