import numpy as np, time
from scipy.linalg import expm
from scipy.optimize import minimize
rng = np.random.default_rng(555)
UB = 0.5*np.log(125/81)
def logR(G, mA, mB):
    a = 2*mA; Xm = G[:a,:a]; Ym = G[:a,a:]; Wm = G[a:,a:]; I = np.eye(2*mB)
    K = Ym.T @ np.linalg.solve(np.eye(a)-Xm, Ym); U = Wm - K
    return np.linalg.slogdet(I+U@U.T)[1] - 0.5*np.linalg.slogdet(I+Wm@Wm.T)[1] - np.linalg.slogdet(I-U)[1]
def gamma_general(v, N):
    iu = np.triu_indices(N,1); m = len(iu[0])
    Wg = np.zeros((N,N)); Wg[iu] = v[:m]; Wg -= Wg.T; O = expm(Wg); B = np.zeros((N,N))
    for k in range(N//2):
        nu = np.tanh(v[m+k]); B[2*k,2*k+1] = nu; B[2*k+1,2*k] = -nu
    return O@B@O.T
def gamma_rank2(v, mA, mB, r=2):
    # AB marginal with rank(Y) <= r: X, W antisymmetric, Y = L R^T (L: 2mA x r, R: 2mB x r), then scaled into the unit ball
    a, b = 2*mA, 2*mB; ia = np.triu_indices(a,1); ib = np.triu_indices(b,1); p = 0
    Xg = np.zeros((a,a)); Xg[ia] = v[p:p+len(ia[0])]; p += len(ia[0]); Xg -= Xg.T
    Wg = np.zeros((b,b)); Wg[ib] = v[p:p+len(ib[0])]; p += len(ib[0]); Wg -= Wg.T
    L = v[p:p+a*r].reshape(a,r); p += a*r; Rm = v[p:p+b*r].reshape(b,r); p += b*r
    G = np.block([[Xg, L@Rm.T],[-(L@Rm.T).T, Wg]])
    s = np.linalg.norm(G,2); t = 1/(1+np.exp(-v[p]))   # final norm in (0,1)
    return G/s*t if s > 0 else G
def search(builder, nv, mA, mB, sign, R=12):
    best = -np.inf
    for r in range(R):
        v0 = rng.normal(scale=rng.uniform(0.5,2.5), size=nv)
        def obj(v):
            try:
                val = sign*(-0.5*logR(builder(v), mA, mB))
                return -val if np.isfinite(val) else 1e3
            except Exception: return 1e3
        res = minimize(obj, v0, method='L-BFGS-B', options={'maxiter':500})
        best = max(best, -res.fun)
    return sign*best
t0 = time.time()
print('upper bound (1/2)log(125/81) = %.6f' % UB)
for (mA,mB) in [(1,1),(1,2),(1,3),(1,4),(2,1),(3,1)]:
    N = 2*(mA+mB); nv = N*(N-1)//2 + N//2
    mx = search(lambda v: gamma_general(v, N), nv, mA, mB, +1)
    print('min party = 1 (mA,mB)=(%d,%d), any mC: max GM2 found %.6f (exceeds bound: %s)  [%.0fs]' % (mA,mB,mx, mx > UB+1e-9, time.time()-t0), flush=True)
for (mA,mB) in [(2,2),(3,2),(3,3),(4,4)]:
    a, b = 2*mA, 2*mB; nv = a*(a-1)//2 + b*(b-1)//2 + 2*(a+b) + 1
    mx = search(lambda v: gamma_rank2(v, mA, mB), nv, mA, mB, +1)
    mn = search(lambda v: gamma_rank2(v, mA, mB), nv, mA, mB, -1)
    print('rank(Gamma_AB) <= 2, (mA,mB)=(%d,%d): GM2 range found [%.3e, %.6f] (above bound: %s)  [%.0fs]' % (mA,mB,mn,mx, mx > UB+1e-9, time.time()-t0), flush=True)
