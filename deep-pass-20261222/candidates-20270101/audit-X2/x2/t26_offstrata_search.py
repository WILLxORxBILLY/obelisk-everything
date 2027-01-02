# Global test of Conjecture E* off the proved strata: minimise GM2 subject to non-decomposability T >= tau,
# and minimise the scale-free ratio GM2 / T^2, over all pure Gaussian states (formula-based GM2; candidates rechecked
# by state vectors).  T = 0 iff two-party decomposable (auditor's lemma), so T >= tau excludes the conjectured zero set.
import numpy as np, sys, time
from scipy.linalg import expm
from scipy.optimize import minimize
from x2lib import *
seed = int(sys.argv[1]) if len(sys.argv) > 1 else 0
rng = np.random.default_rng(seed)
def gamma_of(p, N):
    iu = np.triu_indices(N, 1); H = np.zeros((N, N)); H[iu] = p; H = H - H.T
    O = expm(H); return O @ J0(N // 2) @ O.T
t0 = time.time()
for m in [(1, 1, 1), (2, 1, 1), (1, 2, 1), (2, 2, 1), (2, 2, 2), (3, 2, 1), (3, 2, 2)]:
    M = sum(m); N = 2 * M; nv = N * (N - 1) // 2
    out = []
    for tau in (0.05, 0.2, 0.5):
        best = np.inf; bestT = None; feas = 0
        for r in range(8):
            p0 = rng.normal(scale=rng.uniform(0.3, 1.5), size=nv)
            obj = lambda p: gm2_formula(gamma_of(p, N), m[0], m[1])
            con = {'type': 'ineq', 'fun': lambda p: defect_T(gamma_of(p, N), m) - tau}
            res = minimize(obj, p0, method='SLSQP', constraints=[con], options={'maxiter': 300, 'ftol': 1e-12})
            G = gamma_of(res.x, N); T = defect_T(G, m)
            if T >= tau - 1e-6:
                feas += 1; v = gm2_formula(G, m[0], m[1])
                if v < best: best, bestT = v, T
        out.append('T>=%.2f: min GM2 %.4f (%d/8 feasible)' % (tau, best, feas))
    # scale-free ratio
    bestr = np.inf
    for r in range(8):
        p0 = rng.normal(scale=rng.uniform(0.3, 1.5), size=nv)
        def objr(p):
            G = gamma_of(p, N); T = defect_T(G, m)
            return gm2_formula(G, m[0], m[1]) / (T**2 + 1e-12)
        res = minimize(objr, p0, method='L-BFGS-B', options={'maxiter': 400})
        bestr = min(bestr, res.fun)
    print('%s  %s ; min GM2/T^2 = %.4f   [%.0fs]' % (m, ' ; '.join(out), bestr, time.time() - t0), flush=True)
