import numpy as np, mpmath as mp
mp.mp.dps = 60
rng = np.random.default_rng(2024)
def f(P, A):
    n = P.shape[0]; M = P + A; I = np.eye(n)
    return np.linalg.slogdet(I + M@M.T)[1] - np.linalg.slogdet(I + A)[1] - np.linalg.slogdet(I + M)[1]
def fmp(P, A):
    n = P.shape[0]; Pm = mp.matrix(P.tolist()); Am = mp.matrix(A.tolist()); I = mp.eye(n); M = Pm + Am
    return mp.log(mp.det(I + M*M.T)) - mp.log(mp.det(I + Am)) - mp.log(abs(mp.det(I + M)))
def randorth(n): q, r = np.linalg.qr(rng.normal(size=(n,n))); return q*np.sign(np.diag(r))
tops = []
for n in (2,3,4,5,6,8,10,12,16):
    for k in range(4000 if n <= 8 else 1500):
        Q = randorth(n); mode = k % 5
        if mode == 0: p = rng.uniform(0,1,n)
        elif mode == 1: p = rng.choice([0.,1.], n)
        elif mode == 2: p = np.where(rng.uniform(size=n)<0.5, 0., rng.uniform(0.9,1,n))
        elif mode == 3: p = np.zeros(n); p[rng.integers(n)] = rng.uniform(0.5,1)
        else: p = rng.beta(0.3,0.3,n)
        P = Q @ np.diag(p) @ Q.T
        B = rng.normal(size=(n,n)); B = B - B.T
        if rng.uniform() < 0.3:
            u, v = rng.normal(size=n), rng.normal(size=n); B = np.outer(u,v) - np.outer(v,u)
        scale = 10**rng.uniform(-2, 2.5); A = scale*B/np.linalg.norm(B,2)
        val = f(P, A)
        if val > -1e-10: tops.append((val, P, A))
tops.sort(key=lambda t: -t[0])
print('float candidates with f > -1e-10:', len(tops))
for val, P, A in tops[:8]:
    # exact symmetric/antisymmetric rational-ish check in high precision (P made exactly symmetric, A exactly antisymmetric in mp)
    P = (P + P.T)/2; A = (A - A.T)/2
    print('float f = %.3e   mp f = %s   ||A|| = %.3g  n=%d' % (val, mp.nstr(fmp(P, A), 8), np.linalg.norm(A,2), P.shape[0]))
