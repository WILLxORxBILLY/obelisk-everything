#!/usr/bin/env python3
"""usage: python3 allfloat.py kernel_all.json [seed]   Separate test on real 4x4 matrices of every type: K <= L for random pairs, K - V positive, K = L at the ten words."""
import sys, json, numpy as np
from q2 import *
C = json.load(open(sys.argv[1])); KA = float(F(C['kappa'])); r = np.random.default_rng(int(sys.argv[2]) if len(sys.argv) > 2 else 1); FS = {n: C['K'][n][0] for n in C['K']}; K = {}
for n in FS:
    m = np.zeros((len(FS[n]),)*2)
    for p, q, a, b in C['K'][n][1]: m[p, q] = m[q, p] = float(Q2(F(a), F(b)))
    K[n] = m
hr = lambda n: np.linalg.qr(r.normal(size=(n, 4, 4))+1j*r.normal(size=(n, 4, 4)))[0]
def eig(n):    # eigenvalues a1 >= a2 >= 0 >= -b2 >= -b1 with sum 4, many near the words and on the edges
    e = r.choice([.02, .2, 1, 6], n); a, b = np.sort(np.abs(r.normal(size=(n, 2)))*e[:, None], 1)[:, ::-1], np.sort(np.abs(r.normal(size=(n, 2)))*e[:, None], 1)[:, ::-1]; u = r.random(n); a[u < .1, 1] = 0; b[(u > .1) & (u < .25), 1] = 0; near = u > .6
    a[near] = 1+2**.5+.3*a[near]; b[near] = np.maximum(0, 2**.5-1+.3*b[near]); a = np.sort(a, 1)[:, ::-1]; b = np.sort(b, 1)[:, ::-1]; d = 4+b.sum(1)-a.sum(1); neg = d < 0; a = a+np.where(neg, 0, d/2)[:, None]; b = b+np.where(neg, -d/2, 0)[:, None]; return np.c_[a, -b]
def prep(x): X = x-1; N = np.sqrt((X*X).sum(1)); Y = X/N[:, None]; w = 2/N; m1, m2 = -x[:, 0]*x[:, 2]/N**2, -x[:, 1]*x[:, 3]/N**2; dl = ((x[:, 0]-x[:, 1])-(x[:, 3]-x[:, 2]))/2/N; xi = (m1-m2)+w*dl; return Y, w, 2*xi, dl
feat = lambda w, h, d, fs: np.stack([h**a*d**b*w**i for a, b, i in fs], 1); dg = lambda V, d: np.einsum('nia,na,nja->nij', V, d.astype(complex), V.conj())
def KL(p, q, U, W):
    X, w, h, d = p; Y, v, k, e = q; P = dg(U, X+w[:, None]/2)@dg(W, Y+v[:, None]/2); P2 = P@P; tr = lambda Z: np.einsum('nii->n', Z).real; t, p2, p3 = tr(P), tr(P2), tr(P2@P); EE = np.einsum('nij,nji->n', dg(U, X*X-.25), dg(W, Y*Y-.25)).real
    h2, e2, h3, e3 = (t*t+p2)/2, (t*t-p2)/2, (t**3+3*t*p2+2*p3)/6, (t**3-3*t*p2+2*p3)/6; inv = dict(A=h3, B=t*h2-h3, C=e3, D=h2, E=e2, F=t-w*v, G=1., R=EE); l = np.abs(np.linalg.eigvals(P)); return sum(np.einsum('pa,ab,pb->p', feat(w, h, d, FS[n]), K[n], feat(v, k, e, FS[n]))*inv[n] for n in inv), (l**2).sum(1)-(.25-KA)*l.sum(1)**2
n = 20000; worst = 9; I2 = np.eye(2); Xp = np.array([[0, 1], [1, 0]]); Hd = np.array([[1, 1], [1, -1]])/2**.5; cand = np.array([np.kron(a, b) for a in (I2, Xp, Hd) for b in (I2, Xp, Hd)]+list(np.eye(4)[[[0, 2, 1, 3], [3, 2, 1, 0], [2, 3, 0, 1], [1, 0, 3, 2]]]))
for _ in range(10):
    p, q = prep(eig(n)), prep(eig(n)); same = r.random(n) < .3; q = tuple(np.where(same.reshape((-1,)+(1,)*(a.ndim-1)), a, b) for a, b in zip(p, q)); U = hr(n); near = r.random(n) < .75; g = (r.normal(size=(n, 4, 4))+1j*r.normal(size=(n, 4, 4)))*r.choice([.003, .03, .2, .6], size=n)[:, None, None]; g = (g-g.conj().transpose(0, 2, 1))/2; W = np.where(near[:, None, None], U@cand[r.integers(0, len(cand), n)]@np.linalg.solve(np.eye(4)-g/2, np.eye(4)+g/2), hr(n)); k, L = KL(p, q, U, W); worst = min(worst, (L-k).min())
print('200,000 random pairs of every type: least L - K = %.2e (must be >= 0)' % worst)
P = prep(eig(320)); U = hr(320); i, j = [x.ravel() for x in np.meshgrid(np.arange(320), np.arange(320), indexing='ij')]; k, _ = KL(tuple(a[i] for a in P), tuple(a[j] for a in P), U[i], U[j]); G = k.reshape(320, 320)-(3.2+28.8*KA)*np.outer(P[1], P[1])**2/16; e = np.linalg.eigvalsh((G+G.T)/2); print('Gram matrix of K - V at 320 random points: least eigenvalue %.1e, largest %.1f' % (e[0], e[-1]))
Y_ = np.array([[0, -1j], [1j, 0]]); Z_ = np.diag([1, -1]); Us = np.array([np.linalg.eigh(-s*g)[1] for g in (np.kron(Xp, I2), np.kron(Z_, I2), np.kron(Y_, Xp), np.kron(Y_, Z_), np.kron(Y_, Y_)) for s in (1, -1)]); a = 2**.5; p = prep(np.tile([1+a, 1+a, 1-a, 1-a], (100, 1))); i, j = [x.ravel() for x in np.meshgrid(np.arange(10), np.arange(10), indexing='ij')]; k, L = KL(p, p, Us[i], Us[j]); print('ten words: largest |K - L| = %.1e, action = %.6f' % (np.abs(k-L).max(), 64*L.mean()))
