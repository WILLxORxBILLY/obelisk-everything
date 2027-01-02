import numpy as np, sys, time
from scipy.linalg import expm
from scipy.optimize import minimize
seed = int(sys.argv[1]) if len(sys.argv) > 1 else 0
rng = np.random.default_rng(seed)
def build(n, v):
    iu = np.triu_indices(n, 1); m = len(iu[0])
    q = v[:m]; p = v[m:m+n]; a = v[m+n:2*m+n]; ls = v[-1]
    Qg = np.zeros((n,n)); Qg[iu] = q; Qg = Qg - Qg.T; Q = expm(Qg)
    pe = 1/(1+np.exp(-np.clip(p,-40,40))); P = Q @ np.diag(pe) @ Q.T
    Ag = np.zeros((n,n)); Ag[iu] = a; Ag = Ag - Ag.T; nrm = np.sqrt(np.sum(Ag**2)) + 1e-12; A = np.exp(np.clip(ls,-6,7)) * Ag / nrm
    return P, A
def f(P, A):
    n = P.shape[0]; M = P + A; I = np.eye(n)
    s1, l1 = np.linalg.slogdet(I + M@M.T); s2, l2 = np.linalg.slogdet(I + A); s3, l3 = np.linalg.slogdet(I + M)
    return l1 - l2 - l3   # Lemma F holds iff <= 0
best_all = -np.inf; t0 = time.time()
for n in (2,3,4,5,6,7,8,10,12):
    iu = np.triu_indices(n,1); m = len(iu[0]); best = -np.inf; bestv = None
    R = 40 if n <= 6 else 20
    for r in range(R):
        v0 = np.concatenate([rng.normal(size=m), rng.normal(scale=3,size=n), rng.normal(size=m), [rng.uniform(-3, 5)]])
        def obj(v):
            try:
                val = f(*build(n, np.clip(v, -50, 50)))
                return -val if np.isfinite(val) else 1e3
            except Exception:
                return 1e3
        res = minimize(obj, v0, method='L-BFGS-B', options={'maxiter': 800})
        val = -res.fun
        if val > best: best, bestv = val, res.x
    P, A = build(n, bestv)
    ev = np.linalg.eigvalsh(P)
    print('n=%2d  max f found %.3e  (P eig range [%.3f, %.3f], ||A|| = %.3g, commutator norm %.2e)  %.0fs' % (n, best, ev.min(), ev.max(), np.linalg.norm(A,2), np.linalg.norm(P@A-A@P), time.time()-t0), flush=True)
    best_all = max(best_all, best)
print('overall max f = %.3e (Lemma F violated iff > 0)' % best_all)
