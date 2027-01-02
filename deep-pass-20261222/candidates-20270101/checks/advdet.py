import numpy as np, sys, time, json
from scipy.linalg import expm
from scipy.optimize import minimize
from detform import ratio_det
mA, mB, restarts, seed = int(sys.argv[1]), int(sys.argv[2]), int(sys.argv[3]), int(sys.argv[4])
N = 2 * (mA + mB); rng = np.random.default_rng(seed)
iu = np.triu_indices(N, 1)
def gamma(p):
    w = p[:len(iu[0])]; u = p[len(iu[0]):]
    W = np.zeros((N, N)); W[iu] = w; W = W - W.T
    O = expm(W)
    Bm = np.zeros((N, N))
    for k in range(N // 2):
        nu = np.tanh(u[k]); Bm[2 * k, 2 * k + 1] = nu; Bm[2 * k + 1, 2 * k] = -nu
    return O @ Bm @ O.T
def f(p):
    r = ratio_det(gamma(p), mA, mB)
    return -0.5 * np.log(r)
vals = []; best = None; t0 = time.time()
for r in range(restarts):
    p0 = np.concatenate([rng.normal(scale=1.0, size=len(iu[0])), rng.normal(scale=1.5, size=N // 2)])
    res = minimize(f, p0, method='L-BFGS-B', options={'maxiter': 500})
    vals.append(res.fun)
    if best is None or res.fun < best[0]: best = (float(res.fun), res.x.tolist())
print('(mA,mB)=(%d,%d) any mC: restarts %d  min GM2 %.3e  median %.3e  max-of-mins %.3e  (%.0fs)' % (mA, mB, restarts, min(vals), np.median(vals), max(vals), time.time() - t0), flush=True)
json.dump({"min": best[0], "vals": [float(v) for v in vals], "p": best[1]}, open('advdet_%d_%d_%d.json' % (mA, mB, seed), 'w'))
