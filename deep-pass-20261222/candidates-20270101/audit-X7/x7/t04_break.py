"""X7: try to break the local theorem near mixed projectors at tiny eps (50 digits).
P = diag(1 - eps a, eps b), max(a, b) = 1, W = E Theta E;  g = G - Tr(P - P^2)/4 = eps A' + eps^2 B' + O(eps^3).
(a) map of the second-order coefficient B' over random parameters (Richardson on (g - eps A')/eps^2 at eps ~ 1e-12):
    is B' ever negative off the zero set, and how small is A'/|B'| there (the eps at which g could turn negative)?
(b) zero-set points (general, exact structure) perturbed by eta in random directions, eps from 1e-4 down to 1e-12:
    least g/(eps^2 (|a|^2 + |b|^2)) and least G/t;
(c) minimization of psi = g/(eps^2 (|a|^2+|b|^2)) at eps = 1e-3 in double precision (L-BFGS-B, smooth parametrization
    a = sin^2, b = sin^2, Theta = K tanh(|K|)/|K|), best points re-evaluated at 50 digits for eps = 1e-3, 1e-6, 1e-9."""
import sys, numpy as np, mpmath as mp
from scipy.optimize import minimize
from common import *
import t02_zeroset as Z          # reuse the exact zero-set builder (runs its own checks on import)
mp.mp.dps = 50
rng = np.random.default_rng(22004)

def Aprime_np(a, b, Th):
    k = len(a); m = len(b)
    T = Th[k:, k:]; X = np.sqrt(a)[:, None] * Th[:k, k:]
    M = np.linalg.inv(np.eye(m) + T.T @ T)
    return np.trace(X @ M @ X.T) / 4 + np.sum((np.diag(M) - 0.5) * b) / 2

def g_mp(am, bm, T, eps):
    p = [1 - eps * x for x in am] + [eps * x for x in bm]
    return mpGdiag(p, T) - mptarget_diag(p)

def to_mp(Th):
    return mp_antisym_contraction(Th)

# (a) B' map
minB = np.inf; danger = np.inf; cnt_neg = 0; tot = 0
for trial in range(300):
    k = int(rng.integers(1, 4)); m = int(rng.integers(1, 4))
    if (k + m) % 2: m += 1
    n = k + m
    a = rng.uniform(0, 1, k) ** rng.choice([1, 3]); b = rng.uniform(0, 1, m) ** rng.choice([1, 3])
    mx = max(a.max(), b.max()); a /= mx; b /= mx
    kind = trial % 3
    Th = rand_complex_structure(n, rng) if kind == 0 else (rand_antisym(n, rng, norm=rng.uniform(0, 1)) if kind == 1 else rand_complex_structure(n, rng) * (1 - 10.0 ** -rng.uniform(1, 6)))
    T = to_mp(Th); Thc = np.array([[float(T[i, j]) for j in range(n)] for i in range(n)])
    am = [mp.mpf(float(x)) for x in a]; bm = [mp.mpf(float(x)) for x in b]
    Ap = mp.mpf(Aprime_np(a, b, Thc))
    # A' in high precision (formula in mp)
    Tb = mp.matrix(m, m); X = mp.matrix(k, m)
    for i in range(m):
        for j in range(m): Tb[i, j] = T[k + i, k + j]
    for i in range(k):
        for j in range(m): X[i, j] = mp.sqrt(am[i]) * T[i, k + j]
    Mi = (mp.eye(m) + Tb.T * Tb) ** -1; XMX = X * Mi * X.T
    Ap = sum(XMX[i, i] for i in range(k)) / 4 + sum((Mi[j, j] - mp.mpf(1) / 2) * bm[j] for j in range(m)) / 2
    e1 = mp.mpf('1e-12')
    h = lambda x: (g_mp(am, bm, T, x) - x * Ap) / x**2
    Bp = 2 * h(e1) - h(2 * e1)
    tot += 1; minB = min(minB, float(Bp))
    if Bp < 0:
        cnt_neg += 1; danger = min(danger, float(Ap / abs(Bp)))
print(f'(a) B\' over {tot} random parameter points: least B\' = {minB:.4f}; negative in {cnt_neg} cases; least A\'/|B\'| among them = {danger:.3g}')

# (b) perturbations of general zero-set points
least_psi = mp.inf; least_ratio = mp.inf; neg = 0; cnt = 0
for trial in range(40):
    k = int(rng.integers(1, 4)); m = int(rng.integers(2, 6))
    if (k + m) % 2: m += 1
    am, bm, Th0, BV, BVp, dV, dVp = Z.build(k, m)
    n = k + m
    Th0n = np.array([[float(Th0[i, j]) for j in range(n)] for i in range(n)])
    a0 = np.array([float(x) for x in am]); b0 = np.array([float(x) for x in bm])
    for eta in (1e-2, 1e-4, 1e-6, 1e-8):
        D = rand_antisym(n, rng, norm=1.0)
        Th = proj_ball_antisym(Th0n + eta * D)
        a = np.clip(a0 + eta * rng.normal(size=k), 0, 1); b = np.clip(b0 + eta * rng.normal(size=m), 0, 1)
        mx = max(a.max(), b.max()); a /= mx; b /= mx
        T = to_mp(Th); aa = [mp.mpf(float(x)) for x in a]; bb = [mp.mpf(float(x)) for x in b]
        for eps in (mp.mpf('1e-4'), mp.mpf('1e-8'), mp.mpf('1e-12')):
            p = [1 - eps * x for x in aa] + [eps * x for x in bb]
            Gv = mpGdiag(p, T); tv = mptarget_diag(p)
            gv = Gv - tv; cnt += 1
            if gv < 0: neg += 1
            least_psi = min(least_psi, gv / (eps**2 * (sum(x * x for x in aa) + sum(x * x for x in bb))))
            least_ratio = min(least_ratio, Gv / tv)
print(f'(b) {cnt} evaluations near general zero-set points (eta = 1e-2 .. 1e-8, eps = 1e-4, 1e-8, 1e-12): g < 0 in {neg}; '
      f'least g/(eps^2(|a|^2+|b|^2)) = {mp.nstr(least_psi, 8)} (theorem: -> B\'/(...) >= 3/16 on the zero set); least G/t = {mp.nstr(least_ratio, 12)}')

# (c) minimize psi at eps = 1e-3 in double precision, recheck at 50 digits
def unpack(x, k, m):
    n = k + m
    a = np.sin(x[:k]) ** 2; b = np.sin(x[k:k + m]) ** 2
    iu = np.triu_indices(n, 1); K = np.zeros((n, n)); K[iu] = x[k + m:]; K = K - K.T
    s = np.linalg.norm(K, 2); Th = K * (np.tanh(s) / s if s > 0 else 1)
    return a, b, Th
def psi(x, k, m, eps):
    a, b, Th = unpack(x, k, m)
    mx = max(a.max(), b.max())
    if mx < 1e-9: return 10.0
    a = a / mx; b = b / mx
    p = np.concatenate([1 - eps * a, eps * b])
    g = Gdiag(p, Th) - np.sum(p - p * p) / 4
    return g / (eps**2 * (np.sum(a**2) + np.sum(b**2)))
best_all = []
for (k, m) in ((1, 1), (1, 3), (2, 2), (3, 1), (2, 4), (3, 3), (1, 5), (4, 2)):
    n = k + m; dim = k + m + n * (n - 1) // 2
    best = (np.inf, None)
    for s in range(12):
        x0 = rng.normal(0, 1.5, dim)
        r = minimize(psi, x0, args=(k, m, 1e-3), method='L-BFGS-B', options={'maxiter': 3000})
        if r.fun < best[0]: best = (r.fun, r.x)
    a, b, Th = unpack(best[1], k, m); mx = max(a.max(), b.max()); a /= mx; b /= mx
    T = to_mp(Th); aa = [mp.mpf(float(x)) for x in a]; bb = [mp.mpf(float(x)) for x in b]
    vals = []
    for eps in (mp.mpf('1e-3'), mp.mpf('1e-6'), mp.mpf('1e-9')):
        vals.append(g_mp(aa, bb, T, eps) / (eps**2 * (sum(x * x for x in aa) + sum(x * x for x in bb))))
    best_all.append((best[0], k, m, vals, Aprime_np(a, b, Th)))
    print(f'(c) split k={k}, m={m}: least psi at eps=1e-3 (double) {best[0]:.6f}; 50-digit psi at eps = 1e-3, 1e-6, 1e-9: '
          + ', '.join(mp.nstr(v, 8) for v in vals) + f'; A\' there = {Aprime_np(a, b, Th):.2e}', flush=True)
print('(c) least psi over splits:', min(v[0] for v in best_all), '(3/16 = 0.1875 is the zero-set floor)')
