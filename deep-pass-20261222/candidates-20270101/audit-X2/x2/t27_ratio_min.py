import numpy as np
from scipy.linalg import expm
from scipy.optimize import minimize
from x2lib import *
rng = np.random.default_rng(77)
def gamma_of(p, N):
    iu = np.triu_indices(N, 1); H = np.zeros((N, N)); H[iu] = p; H = H - H.T
    O = expm(H); return O @ J0(N // 2) @ O.T
for m in [(1, 1, 1), (2, 2, 2)]:
    M = sum(m); N = 2 * M; nv = N * (N - 1) // 2; results = []
    for r in range(30 if M == 3 else 12):
        p0 = rng.normal(scale=rng.uniform(0.3, 2.0), size=nv)
        def objr(p):
            G = gamma_of(p, N); T = defect_T(G, m)
            return gm2_formula(G, m[0], m[1]) / (T**2 + 1e-14)
        res = minimize(objr, p0, method='L-BFGS-B', options={'maxiter': 800})
        G = gamma_of(res.x, N); results.append((res.fun, defect_T(G, m), gm2_formula(G, m[0], m[1])))
    results.sort()
    print(m, 'best 5 (GM2/T^2, T, GM2):', ['(%.5f, %.3g, %.3g)' % r for r in results[:5]])
    print('   1/48 = %.5f' % (1/48))
