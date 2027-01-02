"""T11: lower bound away from the zero set: minimize 16 GM2 / S subject to S >= s0 (SLSQP), and recheck every minimizer in mpmath with an exactly
consistent input: the float covariance G is replaced by its polar part G (G^T G)^(-1/2) at 60 digits (antisymmetric and orthogonal). Own code."""
import numpy as np, sys, mpmath as mp
sys.path.insert(0, '.')
from fg import *
from fgx import *
from scipy.optimize import minimize
rng = np.random.default_rng(31)
def mp_polar(Gf, dps=60):
    with mp.workdps(dps):
        G = mp.matrix(Gf.tolist()); G = (G - G.T) / 2
        M = G.T * G
        E, Q = mp.eigsy(M)
        Minvh = Q * mp.diag([1/mp.sqrt(e) for e in E]) * Q.T
        return G * Minvh
def recheck(Gf, nA, nB, dps=60):
    Gm = mp_polar(Gf, dps)
    gm2, S, orth = mp_gm2_S(Gm, nA, nB, dps)
    return gm2, S, orth
parts = [(1,1,1),(1,1,2),(1,2,2),(2,2,2),(1,2,3),(2,2,3),(3,3,3)]
for p in parts:
    nA, nB, nC = p; N = sum(p); n = 2*N; dim = n*(n-1)//2
    for s0 in [1e-3, 1e-2, 1e-1]:
        best = (np.inf, None)
        runs = 8 if N <= 6 else 4
        for r in range(runs):
            v0 = rng.standard_normal(dim) * rng.uniform(0.2, 1.5)
            f = lambda v: 8*logratio(cov_from_vec(v, N), nA, nB) / max(S_of(cov_from_vec(v, N), nA, nB), 1e-300)
            cons = [dict(type='ineq', fun=lambda v: S_of(cov_from_vec(v, N), nA, nB) - s0)]
            try:
                res = minimize(f, v0, method='SLSQP', constraints=cons, options=dict(maxiter=300))
            except Exception as ex:
                continue
            G = cov_from_vec(res.x, N)
            if S_of(G, nA, nB) >= s0*(1-1e-6) and res.fun < best[0]: best = (res.fun, G)
        if best[1] is None:
            print(p, 's0', s0, 'no feasible run'); continue
        gm2, S, orth = recheck(best[1], nA, nB)
        print(p, 'S >= %.0e: float min 16GM2/S = %.8f | mp60 (polar input, |G^2+1| = %s): 16GM2/S = %s at S = %s' % (s0, best[0], mp.nstr(orth, 2), mp.nstr(16*gm2/S, 12), mp.nstr(S, 6)), flush=True)
