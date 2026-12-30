#!/usr/bin/env python3
"""usage: python3 sidefloat.py kernel_side.json [seed]   Separate test on real 4x4 matrices: K <= L for random side-by-side pairs, K - V positive, K = L at the ten words; and a direct search for a set below 6.8."""
import sys, json, time, numpy as np
from q2 import *
from scipy.optimize import minimize
C = json.load(open(sys.argv[1])); r = np.random.default_rng(int(sys.argv[2]) if len(sys.argv) > 2 else 1); FS = {n: C['K'][n][0] for n in C['K']}; K = {}
for n in FS:
    m = np.zeros((len(FS[n]),)*2)
    for p, q, a, b in C['K'][n][1]: m[p, q] = m[q, p] = float(Q2(F(a), F(b)))
    K[n] = m
hr = lambda n: np.linalg.qr(r.normal(size=(n, 4, 4))+1j*r.normal(size=(n, 4, 4)))[0]
def pts(n):
    e = r.choice([.02, .2, 1, 5], size=n); a, b = 1+np.abs(r.normal(size=(2, n)))*e; u = r.random(n); a = np.where(u < .4, np.maximum(1, 2**.5+.3*e*r.normal(size=n)), a); b = np.where(u < .4, np.maximum(1, 2**.5+.3*e*r.normal(size=n)), b); b = np.where(u > .85, 1, b); return prep(np.maximum(a, b), np.minimum(a, b))
def prep(a, b): X = np.stack([a, b, -b, -a], 1); N = np.sqrt(2*(a*a+b*b)); return X, N, 2/N, 2*(a*a-b*b)/N**2
feat = lambda w, h, fs: np.stack([h**a*w**i for a, i in fs], 1); dg = lambda V, d: np.einsum('nia,na,nja->nij', V, d.astype(complex), V.conj())
def KL(p, q, U, W):
    X, N, w, h = p; Y, M, v, k = q; nn = N*M; P = dg(U, 1+X)@dg(W, 1+Y); P2 = P@P; tr = lambda Z: np.einsum('nii->n', Z).real; t, p2, p3 = tr(P)/nn, tr(P2)/nn**2, tr(P2@P)/nn**3; EE = np.einsum('nij,nji->n', dg(U, X*X/N[:, None]**2-.25), dg(W, Y*Y/M[:, None]**2-.25)).real
    h2, e2, h3, e3 = (t*t+p2)/2, (t*t-p2)/2, (t**3+3*t*p2+2*p3)/6, (t**3-3*t*p2+2*p3)/6; inv = dict(A=h3, B=t*h2-h3, C=e3, D=h2, E=e2, F=t-w*v, G=1., R=EE); l = np.abs(np.linalg.eigvals(P/nn[:, None, None])); return sum(np.einsum('pa,ab,pb->p', feat(w, h, FS[n]), K[n], feat(v, k, FS[n]))*inv[n] for n in inv), (l**2).sum(1)-l.sum(1)**2/8
n = 20000; worst = 9; I2 = np.eye(2); Xp = np.array([[0, 1], [1, 0]]); Hd = np.array([[1, 1], [1, -1]])/2**.5; cand = np.array([np.kron(a, b) for a in (I2, Xp, Hd) for b in (I2, Xp, Hd)]+list(np.eye(4)[[[0, 2, 1, 3], [3, 2, 1, 0], [2, 3, 0, 1], [1, 0, 3, 2]]]))
for _ in range(8):
    p, q = pts(n), pts(n); U = hr(n); near = r.random(n) < .7; g = (r.normal(size=(n, 4, 4))+1j*r.normal(size=(n, 4, 4)))*r.choice([.003, .03, .2, .6], size=n)[:, None, None]; g = (g-g.conj().transpose(0, 2, 1))/2; W = np.where(near[:, None, None], U@cand[r.integers(0, len(cand), n)]@np.linalg.solve(np.eye(4)-g/2, np.eye(4)+g/2), hr(n)); k, L = KL(p, q, U, W); worst = min(worst, (L-k).min())
print('160,000 random pairs: least L - K = %.2e (must be >= 0)' % worst)
P = pts(300); U = hr(300); i, j = [x.ravel() for x in np.meshgrid(np.arange(300), np.arange(300), indexing='ij')]; k, _ = KL(tuple(a[i] for a in P), tuple(a[j] for a in P), U[i], U[j]); G = k.reshape(300, 300)-6.8*np.outer(P[2], P[2])**2/16; e = np.linalg.eigvalsh((G+G.T)/2); print('Gram matrix of K - V at 300 random points: least eigenvalue %.1e, largest %.1f' % (e[0], e[-1]))
Y_ = np.array([[0, -1j], [1j, 0]]); Z_ = np.diag([1, -1]); Us = np.array([np.linalg.eigh(-s*g)[1] for g in (np.kron(Xp, I2), np.kron(Z_, I2), np.kron(Y_, Xp), np.kron(Y_, Z_), np.kron(Y_, Y_)) for s in (1, -1)]); p = prep(np.full(100, 2**.5), np.full(100, 2**.5)); i, j = [x.ravel() for x in np.meshgrid(np.arange(10), np.arange(10), indexing='ij')]; k, L = KL(p, p, Us[i], Us[j]); print('ten words: largest |K - L| = %.1e, action = %.6f' % (np.abs(k-L).max(), 64*L.mean()))
m = 10; iu = np.triu_indices(4, 1)
def act(z):
    q = z[:m]**2; q = q/q.sum(); X = []
    for a in range(m):
        c = z[m+18*a:m+18*(a+1)]; H = np.zeros((4, 4), complex); H[iu] = c[2:8]+1j*c[8:14]; H = H+H.conj().T; H[np.diag_indices(4)] = c[14:]; V = np.linalg.eigh(H)[1]; r1, r2 = 1+c[0]**2, 1+c[1]**2; X.append((V*np.array([1+r1, 1+r2, 1-r2, 1-r1]))@V.conj().T)
    X = np.array(X); l = np.abs(np.linalg.eigvals(np.einsum('aij,bjk->abik', X, X))); return q@((l**2).sum(-1)-l.sum(-1)**2/8)@q
best = 9e9; t = time.time(); runs = 0
while time.time()-t < float(sys.argv[3]) if len(sys.argv) > 3 else time.time()-t < 30:
    z = np.r_[np.ones(m), r.normal(size=18*m)]
    if runs % 2: z[m::18] = .64+.05*r.normal(size=m); z[m+1::18] = .64+.05*r.normal(size=m)      # radii near sqrt 2
    o = minimize(act, z, method='L-BFGS-B', options=dict(maxiter=300, maxfun=300*(19*m+1))); runs += 1
    if o.fun < best: best = o.fun; bz = o.x
R = np.array([(1+bz[m+18*a]**2, 1+bz[m+18*a+1]**2) for a in range(m)]); print('direct search, 10 points, %d starts: least action %.6f (theorem: >= 6.8), radii of the best set %.3f to %.3f' % (runs, best, R.min(), R.max()))
