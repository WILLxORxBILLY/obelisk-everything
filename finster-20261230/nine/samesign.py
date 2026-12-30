#!/usr/bin/env python3
"""usage: python3 samesign.py [seed]   Test of the same-sign pair lemma: xy has two positive and two negative eigenvalues => both same-sign products lie in [bot, top].
Random pairs, then climbing: the unitary is moved to push the product up as far as it goes."""
import sys, numpy as np
r = np.random.default_rng(int(sys.argv[1]) if len(sys.argv) > 1 else 1); n = 20000
hr = lambda n: np.linalg.qr(r.normal(size=(n, 4, 4))+1j*r.normal(size=(n, 4, 4)))[0]
b = r.random((n, 2, 4))+.02
def pts(b): return np.stack([b[:, :2].max(1), b[:, :2].min(1), -b[:, 2:].max(1), -b[:, 2:].min(1)], 1)
X, Y = pts(b[:, 0]), pts(b[:, 1]); top = X[:, 0]*X[:, 2]*Y[:, 0]*Y[:, 2]; bot = X[:, 1]*X[:, 3]*Y[:, 1]*Y[:, 3]
def f(U):
    l = np.linalg.eigvals(X[:, :, None]*np.einsum('nia,na,nja->nij', U, Y.astype(complex), U.conj())); s = np.sort(l.real, 1); ok = (np.abs(l.imag).max(1) < 1e-9) & (s[:, 1] < 0) & (s[:, 2] > 0); return np.where(ok, np.maximum(s[:, 0]*s[:, 1], s[:, 2]*s[:, 3])/top, -1), np.where(ok, np.minimum(s[:, 0]*s[:, 1], s[:, 2]*s[:, 3])/bot, 9), ok
U = hr(n); v, lo, ok = f(U); print('random: spectra with two positive, two negative:', ok.sum(), ' largest product/top %.6f  least product/bot %.6f' % (v.max(), lo.min()))
st = np.full(n, .5)
for it in range(400):
    h = (r.normal(size=(n, 4, 4))+1j*r.normal(size=(n, 4, 4)))*st[:, None, None]; h = (h-h.conj().transpose(0, 2, 1))/2; W = U@np.linalg.solve(np.eye(4)-h/2, np.eye(4)+h/2); w, l2, o2 = f(W); g = w > v; U = np.where(g[:, None, None], W, U); v = np.where(g, w, v); lo = np.minimum(lo, l2); ok |= o2; st = np.clip(np.where(g, st*1.3, st*.95), 1e-4, 1)
k = v > 0; print('climbing: %d starts, largest product/top %.9f, least product/bot %.9f, share that reached 0.999 of top: %.2f' % (k.sum(), v.max(), lo.min(), (v[k] > .999).mean()))
