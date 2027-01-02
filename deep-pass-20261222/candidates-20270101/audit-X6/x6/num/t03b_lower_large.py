"""T03b: adversarial search for the lower bound in larger partitions: minimize 16 GM2 / S with L-BFGS from random, near-product and
near-pairs starts; recheck each run's end point in mpmath at 60 digits with an exactly consistent input (polar part of G). Own code."""
import numpy as np, sys, time
sys.path.insert(0, '.')
from fg import *
from fgx import *
from pairs import pairs_base
from t11_helpers import recheck
from scipy.optimize import minimize
rng = np.random.default_rng(41)
def obj(v, N, nA, nB, base):
    G = cov_from_vec(v, N, base); S = S_of(G, nA, nB)
    return 10.0 if S < 1e-14 else 8*logratio(G, nA, nB)/S
t0 = time.time()
for p in [(3,3,3),(2,3,4),(4,4,2)]:
    nA, nB, nC = p; N = sum(p); n = 2*N; dim = n*(n-1)//2
    for r in range(6):
        kind = ['random', 'near-product', 'near-pairs'][r % 3]
        base = pairs_base(p, rng) if kind == 'near-pairs' else None
        v0 = rng.standard_normal(dim) * (1.0 if kind == 'random' else 10**rng.uniform(-3, -1))
        res = minimize(obj, v0, args=(N, nA, nB, base), method='L-BFGS-B', options=dict(maxiter=250))
        G = cov_from_vec(res.x, N, base)
        gm2, S, orth = recheck(G, nA, nB)
        print(p, kind, 'float 16GM2/S %.8f | mp60 polar input: %s at S = %s (|G^2+1| = %s)  [%.0f s]' % (res.fun, mp.nstr(16*gm2/S, 12), mp.nstr(S, 4), mp.nstr(orth, 2), time.time()-t0), flush=True)
