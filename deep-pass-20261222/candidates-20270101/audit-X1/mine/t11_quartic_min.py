import numpy as np
from scipy.linalg import expm
from scipy.optimize import minimize
from fermi import ratio_thmA
rng = np.random.default_rng(77)
def J0(M):
    G = np.zeros((2*M,2*M))
    for k in range(M): G[2*k,2*k+1] = 1; G[2*k+1,2*k] = -1
    return G
def gm2(G, mA, mB):
    N = 2*(mA+mB); return -0.5*np.log(ratio_thmA(G[:N,:N], mA, mB))
for (mA,mB,mC) in [(1,1,1),(2,1,1),(2,2,1),(2,2,2),(3,3,2)]:
    M = mA+mB+mC; G0 = J0(M); iu = np.triu_indices(2*M,1); best = np.inf
    for th in (0.05, 0.2, 0.6):
        for r in range(8):
            h0 = rng.normal(size=len(iu[0]))
            def obj(h):
                H = np.zeros((2*M,2*M)); H[iu] = h; H = H - H.T; nrm = np.linalg.norm(H)
                if nrm < 1e-9: return 1.0
                O = expm(th*H/nrm); return gm2(O@G0@O.T, mA, mB)/th**4
            res = minimize(obj, h0, method='L-BFGS-B', options={'maxiter': 300})
            best = min(best, res.fun)
        print('(%d,%d,%d) theta=%.2f: min GM2/theta^4 over directions = %.3e' % (mA,mB,mC,th,best), flush=True)
