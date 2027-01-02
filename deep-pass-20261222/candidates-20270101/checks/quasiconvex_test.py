import numpy as np
rng = np.random.default_rng(5)
def rand_contraction(nA, nB, scale):
    n = 2*(nA+nB); A = rng.normal(size=(n, n)); A = A - A.T
    return A * (scale / np.linalg.norm(A, 2))
def ratio(G, nA):
    a = 2*nA; X, Y, W = G[:a, :a], G[:a, a:], G[a:, a:]
    U = W - Y.T @ np.linalg.solve(np.eye(a) - X, Y); I = np.eye(W.shape[0])
    return np.linalg.det(I + U @ U.T) / (np.linalg.det(I + W) * np.linalg.det(I - U))
viol = 0; worst = 0
for _ in range(20000):
    nA, nB = rng.integers(1, 3), rng.integers(1, 3)
    G1 = rand_contraction(nA, nB, rng.uniform(0.1, 1)); G2 = rand_contraction(nA, nB, rng.uniform(0.1, 1))
    r1, r2 = ratio(G1, nA), ratio(G2, nA)
    for t in np.linspace(0.05, 0.95, 19):
        r = ratio(t*G1 + (1-t)*G2, nA)
        if r > max(r1, r2) + 1e-12:
            viol += 1; worst = max(worst, r - max(r1, r2)); break
print('segments with ratio above both endpoints:', viol, 'of 20000; largest excess', worst)
