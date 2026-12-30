#!/usr/bin/env python3
"""usage: python3 cellfloat.py kernel_87.json [seed]   Separate numerical test on real 4x4 matrices: K(x,y) <= L(x,y), K - V positive, for random points of all kinds."""
import json, sys, numpy as np
C = json.load(open(sys.argv[1])); den = C['den']; r = np.random.default_rng(int(sys.argv[2]) if len(sys.argv) > 2 else 1); K = {n: (f, np.array([[v/den for v in q] for q in M])) for n, (f, M) in C['K'].items()}; num, dn = C['V'].split('/'); V = int(num)/int(dn)
def pts(n):
    s0 = 1+r.exponential(1, n)*r.choice([.02, .2, 1, 5], size=n); s = (s0+1)*r.random(n)**r.choice([.4, 1, 3], size=n); q = (s0-1)*r.random(n)**r.choice([.4, 1, 3], size=n); u = r.random(n); s = np.where(u < .45, q, s); q = np.where(u < .2, s0-1, q); s = np.where(u < .2, s0-1, s); s = np.where((u > .45) & (u < .55), 0, s); q = np.where((u > .45) & (u < .55), 0, q)
    return np.stack([s0+s, s0-s, -s0-q, -s0+q], 1)
def data(X, U):
    N = np.linalg.norm(X, axis=1); w = 2/N; P = (N*N-4)/2; x = 1+X; m1, m2 = -x[:, 0]*x[:, 2], -x[:, 1]*x[:, 3]; Pp = np.maximum(P, 1e-300); H = (m1-m2)/Pp; O = 1-H-2*m2/Pp; d = X/N[:, None]; dg = lambda v: np.einsum('nia,na,nja->nij', U, v.astype(complex), U.conj()); return dict(N=N, w=w, H=H, O=O, x=dg(x), X=dg(d), E=dg(d*d-.25))
fv = lambda D, f: np.stack([D['H']**a*D['O']**b*D['w']**i for a, b, i in f], 1); form = lambda n, A, B, pair: np.einsum('pa,ab,pb->p' if pair else 'pa,ab,qb->pq', fv(A, K[n][0]), K[n][1], fv(B, K[n][0]), optimize=True)
hr = lambda n: np.linalg.qr(r.normal(size=(n, 4, 4))+1j*r.normal(size=(n, 4, 4)))[0]
def kern(A, B, pair):
    if pair: M = A['x']@B['x']; nn = A['N']*B['N']; tr = lambda Z: np.einsum('nii->n', Z).real; ip = lambda Y, Z: np.einsum('nij,nji->n', Y, Z).real; ww = A['w']*B['w']
    else: M = np.einsum('nij,mjk->nmik', A['x'], B['x']); nn = np.outer(A['N'], B['N']); tr = lambda Z: np.einsum('nmii->nm', Z).real; ip = lambda Y, Z: np.einsum('nij,mji->nm', Y, Z).real; ww = np.outer(A['w'], B['w'])
    M2 = M@M; t, p2, p3 = tr(M)/nn, tr(M2)/nn**2, tr(M2@M)/nn**3; h2, e2, h3, e3 = (t*t+p2)/2, (t*t-p2)/2, (t**3+3*t*p2+2*p3)/6, (t**3-3*t*p2+2*p3)/6; s21 = t*h2-h3; g = lambda n: form(n, A, B, pair); a, b = g('A'), g('B')
    k = a*h3+b*s21+(b-a)*e3+g('D')*h2+g('E')*e2+g('F')*ip(A['X'], B['X'])+g('G')+g('R')*ip(A['E'], B['E']); return k, M/nn[..., None, None] if pair else ww
worst = 9; n = 20000
for _ in range(8):
    X, Y = pts(n), pts(n); U = hr(n); W = hr(n); near = r.random(n) < .5; h = (r.normal(size=(n, 4, 4))+1j*r.normal(size=(n, 4, 4)))*r.choice([.03, .2, .6], size=n)[:, None, None]; h = (h-h.conj().transpose(0, 2, 1))/2; c = np.linalg.solve(np.eye(4)-h/2, np.eye(4)+h/2); pm = np.eye(4)[np.array([r.permutation(4) for _ in range(n)])]; W = np.where(near[:, None, None], U@c@pm, W)
    A, B = data(X, U), data(Y, W); k, M = kern(A, B, True); e = np.abs(np.linalg.eigvals(M)); L = (e**2).sum(1)-e.sum(1)**2/8; worst = min(worst, (L-k).min())
print('160,000 random pairs: least L - K = %.2e (must be >= 0)' % worst)
P = data(pts(900), hr(900)); k, ww = kern(P, P, False); G = k-V*ww**2/16; e = np.linalg.eigvalsh((G+G.T)/2); print('Gram matrix of K - V at 900 random points: least eigenvalue %.1e, largest %.1f' % (e[0], e[-1]))
U = [np.zeros((4, 4), complex) for _ in range(5)]; sx = np.array([[0, 1], [1, 0]], complex); sy = np.array([[0, -1j], [1j, 0]]); sz = np.diag([1, -1]).astype(complex); G5 = [np.kron(sx, np.eye(2)), np.kron(sy, sx), np.kron(sy, sy), np.kron(sy, sz), np.kron(sz, np.eye(2))]; xs = [np.eye(4)+s*2**.5*g for g in G5 for s in (1, -1)]; L = lambda x, y: (lambda e: (e**2).sum()-e.sum()**2/8)(np.abs(np.linalg.eigvals(x@y))); act = np.mean([[L(x, y) for y in xs] for x in xs]); print('action of the ten words %.6f ; floor %.4f ; share %.2f%%' % (act, V, 100*V/act))
