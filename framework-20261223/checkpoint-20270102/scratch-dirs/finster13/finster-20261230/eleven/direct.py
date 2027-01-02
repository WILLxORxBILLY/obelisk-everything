#!/usr/bin/env python3
"""usage: python3 direct.py seed   No kernel here. Finster's own formulas, trace 1, spin dimension 2: L = 1/8 sum_ij (|l_i|-|l_j|)^2, size |xy|^2 = (sum |l_i|)^2 (l = eigenvalues of xy).
Prints S and T of the ten words, then tries to go below 17/640 from random universes (free weights, average trace 1)."""
import sys, numpy as np
from scipy.optimize import minimize
r = np.random.default_rng(int(sys.argv[1]) if len(sys.argv) > 1 else 0)
def ST(X, c):   # X: (...,m,4,4), c: (...,m)
    m = X.shape[-3]; i, j = np.triu_indices(m); l = np.abs(np.linalg.eigvals(X[..., i, :, :]@X[..., j, :, :])); f = np.where(i == j, 1., 2.)*c[..., i]*c[..., j]; s = l.sum(-1); return (f*(((l[..., :, None]-l[..., None, :])**2).sum((-1, -2))/8)).sum(-1), (f*s*s).sum(-1)
I2 = np.eye(2); Xp = np.array([[0, 1], [1, 0]]); Y = np.array([[0, -1j], [1j, 0]]); Z = np.diag([1, -1]); G = [np.kron(Xp, I2), np.kron(Z, I2), np.kron(Y, Xp), np.kron(Y, Z), np.kron(Y, Y)]
W = np.array([(np.eye(4)+s*2**.5*g)/4 for g in G for s in (1, -1)]); S, T = ST(W, np.full(10, .1)); print('ten words: S = %.12f (1/80 = %.12f)  T = %.12f (9/80 = %.12f)  S + T/8 = %.12f (17/640 = %.12f)' % (S, 1/80, T, 9/80, S+T/8, 17/640))
m = 10; n = 8
def build(v):   # x = A A^* - B B^* with A, B 4x2 (at most two positive, at most two negative), then the average trace is scaled to 1
    q = v.reshape(v.shape[:-1]+(m, 33)); a = (q[..., 0:8]+1j*q[..., 8:16]).reshape(q.shape[:-1]+(4, 2)); b = (q[..., 16:24]+1j*q[..., 24:32]).reshape(q.shape[:-1]+(4, 2)); X = a@np.conj(np.swapaxes(a, -1, -2))-b@np.conj(np.swapaxes(b, -1, -2)); c = q[..., 32]**2; c = c/c.sum(-1, keepdims=True); t = (c*np.einsum('...ii->...', X).real).sum(-1); return X/t[..., None, None, None], c, t
def f(v): X, c, t = build(v); s, z = ST(X, c); return np.where(t > 1e-3, s+z/8, 9.)
def fg(v): h = 1e-6; E = np.eye(len(v))*h; a = f(np.concatenate([v+E, v-E])); return float(f(v)), (a[:len(v)]-a[len(v):])/2/h
for k in range(int(sys.argv[2]) if len(sys.argv) > 2 else 2):
    v = r.normal(size=(m, 33)); v[:, 16:32] *= .5; v[:, 32] = 1; o = minimize(fg, v.ravel(), jac=True, method='L-BFGS-B', options=dict(maxiter=120)); X, c, t = build(o.x); s, z = ST(X, c); print('start %d: S + T/8 = %.6f = %.4f x 17/640   (S %.5f, T %.5f)' % (k, o.fun, o.fun*640/17, s, z), flush=True)
