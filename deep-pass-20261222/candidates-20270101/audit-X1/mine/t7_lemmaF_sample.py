import numpy as np, time
from scipy.linalg import expm
from scipy.optimize import minimize
rng = np.random.default_rng(2024)
def f(P, A):
    n = P.shape[0]; M = P + A; I = np.eye(n)
    return np.linalg.slogdet(I + M@M.T)[1] - np.linalg.slogdet(I + A)[1] - np.linalg.slogdet(I + M)[1]
def randorth(n): q, r = np.linalg.qr(rng.normal(size=(n,n))); return q*np.sign(np.diag(r))
best = -np.inf; cnt = 0; t0 = time.time()
# (a) random sampling across structures and scales
for n in (2,3,4,5,6,8,10,12,16):
    for k in range(4000 if n <= 8 else 1500):
        Q = randorth(n)
        mode = k % 5
        if mode == 0: p = rng.uniform(0,1,n)
        elif mode == 1: p = rng.choice([0.,1.], n)                 # projector
        elif mode == 2: p = np.where(rng.uniform(size=n)<0.5, 0., rng.uniform(0.9,1,n))
        elif mode == 3: p = np.zeros(n); p[rng.integers(n)] = rng.uniform(0.5,1)   # rank one
        else: p = rng.beta(0.3,0.3,n)
        P = Q @ np.diag(p) @ Q.T
        B = rng.normal(size=(n,n)); B = B - B.T
        if rng.uniform() < 0.3:   # low-rank / single-block antisymmetric parts
            u, v = rng.normal(size=n), rng.normal(size=n); B = np.outer(u,v) - np.outer(v,u)
        scale = 10**rng.uniform(-2, 2.5)
        A = scale*B/np.linalg.norm(B,2)
        val = f(P, A); cnt += 1
        if val > best: best = val; arg = (n, mode, scale)
print('(a) %d random samples: max f = %.3e at (n, mode, ||A||) = %s  [%.0fs]' % (cnt, best, arg, time.time()-t0))
# (b) interior-constrained optimisation: P eigenvalues in [lo, hi], ||A|| in a band; maximise f
def build(n, v, lo, hi, amin, amax):
    iu = np.triu_indices(n,1); m = len(iu[0])
    Qg = np.zeros((n,n)); Qg[iu] = v[:m]; Qg -= Qg.T; Q = expm(Qg)
    p = lo + (hi-lo)/(1+np.exp(-np.clip(v[m:m+n],-40,40))); P = Q@np.diag(p)@Q.T
    Ag = np.zeros((n,n)); Ag[iu] = v[m+n:2*m+n]; Ag -= Ag.T
    s = amin + (amax-amin)/(1+np.exp(-np.clip(v[-1],-40,40))); A = s*Ag/(np.linalg.norm(Ag,2)+1e-12)
    return P, A
for (lo, hi, amin, amax) in [(0.2,0.8,0.3,3),(0.05,0.95,0.1,10),(0.5,1.0,0.5,5),(0.0,0.3,1,50),(0.7,1.0,0.05,1)]:
    bb = -np.inf
    for n in (3,4,6,8):
        iu = np.triu_indices(n,1); m = len(iu[0])
        for r in range(12):
            v0 = rng.normal(size=2*m+n+1)
            obj = lambda v: -f(*build(n, v, lo, hi, amin, amax))
            res = minimize(obj, v0, method='L-BFGS-B', options={'maxiter':600})
            bb = max(bb, -res.fun)
    print('(b) P eig in [%.2f,%.2f], ||A|| in [%.2f,%.2f]: max f = %.3e' % (lo,hi,amin,amax,bb), flush=True)
