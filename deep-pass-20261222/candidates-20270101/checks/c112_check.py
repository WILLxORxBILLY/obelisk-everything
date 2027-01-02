"""(1,1,2): GM2 >= 0 on every 4x4 antisymmetric contraction Gamma_AB (n_A = n_B = 1).
Random sampling plus Nelder-Mead descent on GM2 from the worst samples."""
import numpy as np
from scipy.optimize import minimize
rng = np.random.default_rng(112)
J = np.array([[0., 1.], [-1., 0.]])
def gm2_from(theta):
    # theta: 6 entries of a 4x4 antisymmetric matrix, squashed into the open unit ball
    A = np.zeros((4, 4)); iu = np.triu_indices(4, 1); A[iu] = theta; A = A - A.T
    s = np.linalg.norm(A, 2); G = A * (np.tanh(s) / s if s > 0 else 1.0)
    X, Y, W = G[:2, :2], G[:2, 2:], G[2:, 2:]
    U = W - Y.T @ np.linalg.solve(np.eye(2) - X, Y)
    r = np.linalg.det(np.eye(2) + U @ U.T) / (np.linalg.det(np.eye(2) + W) * np.linalg.det(np.eye(2) - U))
    return -0.5 * np.log(r)
vals = []; thetas = []
for _ in range(200000):
    th = rng.normal(size=6) * rng.choice([0.3, 1, 3, 10]); thetas.append(th); vals.append(gm2_from(th))
vals = np.array(vals); print(f'sampled 200000: min GM2 {vals.min():.3e}, max GM2 {vals.max():.6f} (paper 03 sharp max 0.5 ln(125/81) = {0.5*np.log(125/81):.6f})')
best = np.inf
for i in np.argsort(vals)[:200]:
    res = minimize(gm2_from, thetas[i], method='Nelder-Mead', options={'xatol': 1e-12, 'fatol': 1e-15, 'maxiter': 4000})
    best = min(best, res.fun)
res = [minimize(lambda t: -gm2_from(t), thetas[i], method='Nelder-Mead', options={'maxiter': 4000}).fun for i in np.argsort(vals)[-50:]]
print(f'descent from the 200 lowest samples: min GM2 {best:.3e}; ascent from the 50 highest: max GM2 {-min(res):.6f}')
