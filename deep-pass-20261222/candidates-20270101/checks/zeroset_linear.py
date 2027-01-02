# Quantitative form of Theorem H(a): GM2 >= ||P - P^2||_F / 4 on the stratum X = 0 (A maximally mixed).
# (1) W = 0 as well (paper 03's special case): GM2 = 1/2 sum ln((1+p)/(1+p^2)) >= sum p(1-p)/4 >= ||P - P^2||_F / 4,
#     by g(p) = ln(1+p) - ln(1+p^2) - p(1-p)/2 >= 0 on [0,1]; checked here on a grid, proved in CROSS-FAMILY.md.
# (2) general W: adversarial minimization of GM2 / ||P - P^2||_F. Values use paper 03's Theorem 1 (restated).
# (Importing ureduce runs its own check first; that line opens the log.)
import numpy as np
from scipy.linalg import sqrtm
from scipy.optimize import minimize
from ureduce import ratio_U
p = np.linspace(0, 1, 1000001)
g = np.log1p(p) - np.log1p(p * p) - p * (1 - p) / 2
gp = (p - 1) * (2 * p**3 + 3 * p**2 + 2 * p - 1) / (2 * (1 + p) * (1 + p * p))
num = np.gradient(g, p)
print('scalar inequality g(p) >= 0 on a grid of 10^6 points: min g = %.3e; derivative formula vs numerical derivative, max difference %.1e' % (g.min(), np.abs(gp - num)[1:-1].max()))
rng = np.random.default_rng(4242)
def unpack(q, mA, mB):
    a, b = 2 * mA, 2 * mB
    C = q[:a * b].reshape(a, b); C = C / (1 + np.linalg.norm(C, 2))
    iu = np.triu_indices(b, 1); Th = np.zeros((b, b)); Th[iu] = q[a * b:]; Th = Th - Th.T; Th = Th / (1 + np.linalg.norm(Th, 2))
    D = np.real(sqrtm(np.eye(b) - C.T @ C)); W = D @ Th @ D; W = (W - W.T) / 2
    return np.block([[np.zeros((a, a)), C], [-C.T, W]])
best = np.inf
for (mA, mB) in ((1, 1), (2, 1), (1, 2), (2, 2), (3, 2), (2, 3)):
    a, b = 2 * mA, 2 * mB; k = a * b + b * (b - 1) // 2
    for r in range(12):
        def f(q):
            G = unpack(q, mA, mB); Y = G[:a, a:]; P = Y.T @ Y; d = np.linalg.norm(P - P @ P)
            if d < 1e-9: return 10.0
            return -0.5 * np.log(ratio_U(G, mA, mB)[0]) / d
        res = minimize(f, rng.normal(scale=2, size=k), method='Nelder-Mead', options={'maxiter': 6000, 'xatol': 1e-10, 'fatol': 1e-12})
        best = min(best, res.fun)
    print('(%d,%d): running minimum of GM2 / ||P - P^2||_F on the stratum X = 0, 12 restarts per partition: %.4f' % (mA, mB, best))
