# X3-t37 (auditor). Proposition H' of CROSS-FAMILY.md (6b658af3c/97ffaa1a7), now claimed unconditional.
#  (a) the scalar inequality g(p) = ln(1+p) - ln(1+p^2) - p(1-p)/2 >= 0 on [0,1] (grid + mpmath at the
#      interior critical point), the factorisation of g', and sharpness of 1/4 as p -> 1;
#  (b) GM2 >= ||P - P^2||_F / 4 with X = W = 0, from STATE VECTORS (purified AB covariance), not the formula;
#  (c) the "observed for general W" claim (A maximally mixed, W arbitrary): adversarial minimisation of
#      GM2 / ||P - P^2||_F with the (now proved) Schur formula.
import sys, numpy as np, mpmath as mp
sys.path.insert(0, '../x2')
from x2lib import purify, state_from_gamma, gm2_vec
from scipy.optimize import minimize
rng = np.random.default_rng(37)
g = lambda p: np.log1p(p) - np.log1p(p * p) - p * (1 - p) / 2
ps = np.linspace(0, 1, 2_000_001); gv = g(ps)
print('(a) min of g on a 2e6-point grid of [0,1]: %.3e (at p=%.6f); min over [0.001,0.999]: %.3e' % (gv.min(), ps[gv.argmin()], gv[(ps > 1e-3) & (ps < 1 - 1e-3)].min()))
mp.mp.dps = 40
cub = lambda p: 2 * p**3 + 3 * p**2 + 2 * p - 1
pstar = mp.findroot(cub, 0.3)
gm = lambda p: mp.log(1 + p) - mp.log(1 + p * p) - p * (1 - p) / 2
print('    cubic root p* = %s, g(p*) = %s (interior maximum, positive)' % (mp.nstr(pstar, 12), mp.nstr(gm(pstar), 12)))
# factorisation check
for p in [mp.mpf('0.1'), mp.mpf('0.5'), mp.mpf('0.9')]:
    lhs = mp.diff(gm, p); rhs = (p - 1) * cub(p) / (2 * (1 + p) * (1 + p * p))
    assert abs(lhs - rhs) < mp.mpf(10) ** -30
print('    derivative factorisation verified at 3 points to 1e-30')
for e in [1e-2, 1e-4, 1e-6]:
    p = 1 - e; gm2 = 0.5 * (np.log1p(p) - np.log1p(p * p)); print('    p = 1 - %.0e: GM2/||P-P^2|| = %.6f' % (e, gm2 / (p * (1 - p))))
# (b) state vectors, X = W = 0
worst = np.inf; n = 0
for (mA, mB) in [(1, 1), (2, 1), (1, 2), (2, 2)]:
    a, b = 2 * mA, 2 * mB
    for t in range(12):
        Y = rng.normal(size=(a, b)); Y *= rng.uniform(0.2, 0.999) / np.linalg.norm(Y, 2)
        if t % 3 == 0:   # push singular values toward 1 (near the zero set, where the bound is tight)
            U_, s, Vt = np.linalg.svd(Y, full_matrices=False); s = 1 - rng.uniform(1e-3, 5e-2, size=s.size) * (rng.uniform(size=s.size) < 0.7); Y = U_ @ np.diag(s) @ Vt
        G = np.block([[np.zeros((a, a)), Y], [-Y.T, np.zeros((b, b))]])
        Gp = purify(G); M = Gp.shape[0] // 2
        psi = state_from_gamma(Gp, M, rng)
        gm = gm2_vec(psi, (mA, mB, M - mA - mB))
        P = Y.T @ Y; d = np.linalg.norm(P - P @ P)
        if d > 1e-9: worst = min(worst, gm / d); n += 1
print('(b) X = W = 0, state vectors, %d states: min GM2/||P-P^2||_F = %.4f (claim: >= 1/4)' % (n, worst))
# (c) general W, A maximally mixed: minimise GM2/||P-P^2||_F
def gm2_of(Y, W):
    b = W.shape[0]; I = np.eye(b); U = W - Y.T @ Y
    r = np.linalg.det(I + U @ U.T) / (np.linalg.det(I + W) * np.linalg.det(I - U)); return -0.5 * np.log(r)
def unpack(x, a, b):
    Y = x[:a * b].reshape(a, b); w = x[a * b:]; W = np.zeros((b, b)); iu = np.triu_indices(b, 1); W[iu] = w; W = W - W.T
    G = np.block([[np.zeros((a, a)), Y], [-Y.T, W]]); s = np.linalg.norm(G, 2)
    if s > 0.9999: Y = Y * 0.9999 / s; W = W * 0.9999 / s
    return Y, W
best = {}
for (mA, mB) in [(1, 1), (2, 1), (1, 2), (2, 2), (3, 1), (3, 2)]:
    a, b = 2 * mA, 2 * mB; nb = b * (b - 1) // 2; bv = np.inf
    def obj(x):
        Y, W = unpack(x, a, b); P = Y.T @ Y; d = np.linalg.norm(P - P @ P)
        return gm2_of(Y, W) / d if d > 1e-7 else 10.0
    for r in range(40):
        x0 = rng.normal(size=a * b + nb) * rng.uniform(0.1, 1.5)
        res = minimize(obj, x0, method='Nelder-Mead', options={'maxiter': 6000, 'xatol': 1e-10, 'fatol': 1e-12})
        bv = min(bv, res.fun)
    best[(mA, mB)] = bv
print('(c) general W, A maximally mixed: min GM2/||P-P^2||_F found per partition (mA,mB): ' + ', '.join('%s: %.4f' % (k, v) for k, v in best.items()))
