import os, sys, json, time
import numpy as np
from scipy.optimize import minimize
from fastgauss import build, rotate, gm2
M = int(sys.argv[1]); part = tuple(int(x) for x in sys.argv[2].split(',')); restarts = int(sys.argv[3]); seed = int(sys.argv[4])
maj, pairs, pp, apply = build(M)
rng = np.random.default_rng(seed)
def vac(parity):
    v = np.zeros(2**M, complex); v[0 if parity == 0 else 2**(M - 1)] = 1; return v
out = {}
t0 = time.time()
for parity in (0, 1):
    v0 = vac(parity); vals = []; best = None
    for r in range(restarts):
        th0 = rng.uniform(-np.pi, np.pi, size=len(pairs))
        f = lambda th: gm2(rotate(v0, th, pp), part)
        res = minimize(f, th0, method='L-BFGS-B', options={'maxiter': 400})
        vals.append(res.fun)
        if best is None or res.fun < best[0]: best = (float(res.fun), res.x.tolist())
    out[parity] = {'min': float(min(vals)), 'median': float(np.median(vals)), 'vals': [float(x) for x in vals], 'best_theta': best[1]}
    print('M=%d part=%s parity=%d restarts=%d  min GM2 %.10f  median %.6f  (%.0fs)' % (M, part, parity, restarts, min(vals), np.median(vals), time.time() - t0), flush=True)
json.dump(out, open('adv2_%d_%s_%d.json' % (M, '-'.join(map(str, part)), seed), 'w'))
