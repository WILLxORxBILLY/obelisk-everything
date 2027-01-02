import numpy as np, sys, time
from scipy.linalg import expm
from scipy.optimize import minimize
seed = int(sys.argv[1]); rng = np.random.default_rng(seed)
def logR(G, mA, mB):
    a = 2*mA; Xm = G[:a,:a]; Ym = G[:a,a:]; Wm = G[a:,a:]; I = np.eye(2*mB)
    K = Ym.T @ np.linalg.solve(np.eye(a)-Xm, Ym); U = Wm - K
    return np.linalg.slogdet(I+U@U.T)[1] - 0.5*np.linalg.slogdet(I+Wm@Wm.T)[1] - np.linalg.slogdet(I-U)[1]
def contraction_from(v, N, kind):
    # kind 'polar': G = A (I + A^T A)^{-1/2} style map sends any antisymmetric A to a strict contraction
    iu = np.triu_indices(N,1)
    Ag = np.zeros((N,N)); Ag[iu] = v; Ag = Ag - Ag.T
    if kind == 'polar':
        w, V = np.linalg.eigh(Ag.T@Ag)         # A^T A = V diag(w) V^T
        return Ag @ V @ np.diag(1/np.sqrt(1+w)) @ V.T
    else:   # 'cayley-like': G = tanh of antisymmetric generator via eigen-decomposition
        ev, Vc = np.linalg.eig(Ag)             # eigenvalues i*lambda
        T = Vc @ np.diag(1j*np.tanh(np.imag(ev))) @ np.linalg.inv(Vc)
        return np.real(T)
results = []
t0 = time.time()
for (mA, mB) in [(1,2),(2,2),(2,3),(3,3),(1,4),(4,2),(3,4),(4,4),(5,3),(6,6)]:
    N = 2*(mA+mB); iu = np.triu_indices(N,1); nv = len(iu[0])
    for kind in ('polar','cayley'):
        best = np.inf
        R = 10 if N <= 12 else 5
        for r in range(R):
            v0 = rng.normal(scale=rng.uniform(0.3, 3), size=nv)
            def obj(v):
                try:
                    G = contraction_from(v, N, kind); Ym = G[:2*mA,2*mA:]; y2 = np.sum(Ym**2)
                    if y2 < 1e-10: return 10.0
                    val = -0.5*logR(G, mA, mB)/y2      # GM2 / ||Gamma_AB||_F^2, scale-free
                    return val if np.isfinite(val) else 10.0
                except Exception:
                    return 10.0
            res = minimize(obj, v0, method='L-BFGS-B', options={'maxiter': 400})
            best = min(best, res.fun)
        results.append(((mA,mB), kind, best))
        print('(mA,mB)=(%d,%d) %-6s min GM2/||Y||_F^2 = %.3e   [%.0fs]' % (mA, mB, kind, best, time.time()-t0), flush=True)
print('overall min GM2/||Y||_F^2 = %.3e' % min(r[2] for r in results))
