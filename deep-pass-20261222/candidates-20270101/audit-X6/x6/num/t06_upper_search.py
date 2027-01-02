"""T06: adversarial search for the upper bound: maximize GM2 / (k/2 log 125/81), k = smallest party (own code). Recheck the best in mpmath."""
import numpy as np, sys, time
sys.path.insert(0, '.')
from fg import *
from fgx import *
from scipy.optimize import minimize
rng = np.random.default_rng(13)
parts = [(1,1,1),(1,1,2),(1,2,2),(1,3,4),(2,2,2),(2,2,3),(2,3,3),(2,2,5),(3,3,3),(3,3,4),(2,4,5),(4,4,4)]
c = 0.5*np.log(125/81)
def obj(v, N, nA, nB):
    G = cov_from_vec(v, N)
    return -0.5*logratio(G, nA, nB)
t0 = time.time(); summary = []
for p in parts:
    nA, nB, nC = p; N = sum(p); n = 2*N; dim = n*(n-1)//2; k = min(p)
    best = (-np.inf, None)
    runs = 12 if N <= 7 else (6 if N <= 10 else 3)
    for r in range(runs):
        v0 = rng.standard_normal(dim) * (1.0 if r % 2 == 0 else 0.3)
        res = minimize(obj, v0, args=(N, nA, nB), method='L-BFGS-B', options=dict(maxiter=400))
        val = -res.fun
        if val > best[0]: best = (val, res.x.copy())
        print(p, 'run', r, 'GM2 %.8f  GM2/(k c) %.8f' % (val, val/(k*c)), flush=True)
    Gm = mp_cov(best[1], N, 50)
    gm2, S, orth = mp_gm2_S(Gm, nA, nB, 50)
    print('BEST', p, 'k', k, 'float GM2/(k c) %.10f | mp50 GM2/(k c) = %s' % (best[0]/(k*c), mp.nstr(gm2/(k*c), 14)), flush=True)
    summary.append((p, k, best[0]/(k*c), float(gm2/(k*c))))
print('summary (partition, k, float max ratio, mp50):')
for s_ in summary: print(s_)
print('time %.0f s' % (time.time() - t0))
