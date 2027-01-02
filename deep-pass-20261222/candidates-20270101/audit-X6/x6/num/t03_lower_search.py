"""T03: adversarial search for the lower bound: minimize 16 GM2 / S (own code). Recheck the best points in mpmath at 60 digits."""
import numpy as np, sys, time
sys.path.insert(0, '.')
from fg import *
from fgx import *
from scipy.optimize import minimize
rng = np.random.default_rng(11)
parts = [(1,1,1),(1,1,2),(1,2,2),(2,2,2),(1,2,3),(2,2,3),(1,1,4),(2,3,3),(3,3,3),(2,3,4)]
def obj(v, N, nA, nB, base):
    G = cov_from_vec(v, N, base)
    S = S_of(G, nA, nB)
    if S < 1e-14: return 10.0
    return 8 * logratio(G, nA, nB) / S       # 16 GM2 / S
def pairs_base(p, rng):
    """a random state built from pairs: random local rotations of a direct sum of blocks on two parties"""
    nA, nB, nC = p; N = sum(p); n = 2 * N
    # split each party's Majoranas between its two partners at random (odd splits allowed)
    idx = {0: list(range(0, 2*nA)), 1: list(range(2*nA, 2*nA+2*nB)), 2: list(range(2*(nA+nB), n))}
    G = np.zeros((n, n))
    while True:
        cuts = {X: rng.integers(0, len(idx[X]) + 1) for X in idx}
        share = {}
        for X in idx:
            Y1, Y2 = [Z for Z in idx if Z != X]
            share[(X, Y1)] = idx[X][:cuts[X]]; share[(X, Y2)] = idx[X][cuts[X]:]
        ok = all((len(share[(X, Y)]) + len(share[(Y, X)])) % 2 == 0 for X in idx for Y in idx if X < Y)
        if ok: break
    for X in idx:
        for Yp in idx:
            if X < Yp:
                m = share[(X, Yp)] + share[(Yp, X)]
                if m:
                    k = len(m) // 2; Q = haar_orth(len(m), rng)
                    G[np.ix_(m, m)] = Q @ vac(k) @ Q.T
    R = np.zeros((n, n))
    for X in idx:
        R[np.ix_(idx[X], idx[X])] = haar_orth(len(idx[X]), rng)
    return R @ G @ R.T
best_all = []
t0 = time.time()
for p in parts:
    nA, nB, nC = p; N = sum(p); n = 2 * N; dim = n * (n - 1) // 2
    best = (np.inf, None, None)
    runs = 24 if N <= 6 else 10
    for r in range(runs):
        kind = ['random', 'near-product', 'near-pairs'][r % 3]
        if kind == 'random':
            base = None; v0 = rng.standard_normal(dim)
        elif kind == 'near-product':
            base = None; v0 = rng.standard_normal(dim) * 10 ** rng.uniform(-3, -1)
        else:
            base = pairs_base(p, rng); v0 = rng.standard_normal(dim) * 10 ** rng.uniform(-3, -1)
        res = minimize(obj, v0, args=(N, nA, nB, base), method='L-BFGS-B', options=dict(maxiter=300))
        G = cov_from_vec(res.x, N, base)
        S = S_of(G, nA, nB); val = res.fun
        if val < best[0]: best = (val, res.x.copy(), base)
        print(p, kind, 'ratio %.6f  S %.2e  GM2 %.3e' % (val, S, logratio(G, nA, nB)/2), flush=True)
    # recheck the best in mpmath with a consistent input (Q = expm(A) computed at 60 digits)
    v, base = best[1], best[2]
    Gm = mp_cov(v, N, 60, base)
    gm2, S, orth = mp_gm2_S(Gm, nA, nB, 60)
    print('BEST', p, 'float ratio %.8f | mp60: 16GM2/S = %s  S = %s  GM2 = %s  |G^2+1| = %s' % (best[0], mp.nstr(16*gm2/S, 12), mp.nstr(S, 6), mp.nstr(gm2, 6), mp.nstr(orth, 3)), flush=True)
    best_all.append((p, best[0], float(16*gm2/S)))
print('summary (partition, float min, mp60 at that point):')
for b in best_all: print(b)
print('time %.0f s' % (time.time() - t0))
