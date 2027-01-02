import numpy as np, mpmath as mp
from scipy.optimize import minimize
mp.mp.dps = 60
exec(open(__import__('os').path.join(__import__('os').path.dirname(__file__), 'sharp_verify_min.py')).read().split('def ratio_mp')[0].split('for n in')[0])   # reuse G, params, ratio, rng
def orth_mp(O):
    Q, R = mp.qr(mp.matrix(O.tolist()))
    for j in range(Q.cols):
        if R[j, j] < 0:
            for i in range(Q.rows): Q[i, j] = -Q[i, j]
    return Q
def ratio_mp2(O, p, Th):
    n = len(p); Om = orth_mp(O); Tm = mp.matrix(Th.tolist())
    for i in range(n):
        for j in range(n): Tm[i, j] = (Tm[i, j] - Tm[j, i]) / 2 if i != j else mp.mpf(0)
    s = max(abs(v) for v in mp.svd_r(Tm, compute_uv=False)); 
    if s > 1: Tm = Tm / s
    P = Om * mp.diag([mp.mpf(v) for v in p]) * Om.T; D = Om * mp.diag([mp.sqrt(1 - mp.mpf(v)) for v in p]) * Om.T
    W = D * Tm * D; I = mp.eye(n); U = W - P
    g = -mp.mpf(1)/2 * (mp.log(mp.det(I + U * U.T)) - mp.log(mp.det(I + W)) - mp.log(mp.det(I - U)))
    t = sum((P - P * P)[i, i] for i in range(n)) / 4
    return g / t, t
for n in (2, 4):
    dim = n*(n+1)//2 + n + n*(n-1)//2; found = []
    for _ in range(40):
        r = minimize(ratio, rng.normal(size=dim) * rng.choice([0.5, 2, 5]), args=(n,), method='Nelder-Mead', options={'maxiter': 6000, 'xatol': 1e-10, 'fatol': 1e-12})
        found.append((r.fun, r.x))
    found.sort(key=lambda z: z[0])
    for f, x in found[:4]:
        O, p, Th = params(x, n); rm, t = ratio_mp2(O, p, Th)
        print(f'n={n}: double {f:.6f}  consistent 60-digit {mp.nstr(rm, 12)}  t={mp.nstr(t, 3)}  1-p={np.round(1 - p, 14)}')
