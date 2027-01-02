"""Exhaustive global check of the pairing conjecture in dimension 4.
Every real antisymmetric 4 x 4 matrix is Theta = a.J+ + b.J- (self-dual and anti-self-dual parts, a, b in R^3), with
singular values |a| + |b| and ||a| - |b||; so the contraction ball is exactly {|a| + |b| <= 1}.  Grid over
a = r1 u, b = r2 v (u, v on Fibonacci spheres, r1 + r2 <= 1), batched evaluation, then projected-gradient refinement of the
best grid points; compare with the exact paired minimum.  Spectra: random, near-tie (two matchings tied), degenerate.
Usage: python3 t12_n4_exhaustive.py NSPEC NSPHERE NRAD SEED"""
import sys, time, numpy as np
from common import *
from opt import paired_min, pgd_theta, g2_min, perfect_matchings
from scipy.optimize import brentq

NSPEC, NS, NR, seed = (int(x) for x in sys.argv[1:5])
rng = np.random.default_rng(1901200 + seed)

def e(i, j):
    M = np.zeros((4, 4)); M[i, j] = 1; M[j, i] = -1; return M
Jp = [e(0, 1) + e(2, 3), e(0, 2) - e(1, 3), e(0, 3) + e(1, 2)]
Jm = [e(0, 1) - e(2, 3), e(0, 2) + e(1, 3), e(0, 3) - e(1, 2)]
# sanity: singular values |a| + |b|, ||a| - |b||
for _ in range(100):
    a = rng.normal(size=3); b = rng.normal(size=3)
    Th = sum(a[i] * Jp[i] for i in range(3)) + sum(b[i] * Jm[i] for i in range(3))
    s = np.linalg.svd(Th, compute_uv=False)
    assert abs(s[0] - (np.linalg.norm(a) + np.linalg.norm(b))) < 1e-12 and abs(s[-1] - abs(np.linalg.norm(a) - np.linalg.norm(b))) < 1e-12

def fib(N):
    k = np.arange(N) + 0.5; phi = np.arccos(1 - 2 * k / N); th = np.pi * (1 + 5 ** 0.5) * k
    return np.stack([np.cos(th) * np.sin(phi), np.sin(th) * np.sin(phi), np.cos(phi)], 1)

U = fib(NS)
radii = [(r1, r2) for r1 in np.linspace(0, 1, NR) for r2 in np.linspace(0, 1, NR) if r1 + r2 <= 1 + 1e-12]
Jp_arr = np.array(Jp); Jm_arr = np.array(Jm)
Sp = np.einsum('ki,ijl->kjl', U, Jp_arr)   # (NS, 4, 4): u.J+
Sm = np.einsum('ki,ijl->kjl', U, Jm_arr)

def batch_G(p, Th):
    B = Th.shape[0]; I = np.eye(4)[None]
    ev = np.sqrt(1 - p)
    W = ev[None, :, None] * Th * ev[None, None, :]
    Uu = W.copy(); Uu[:, np.arange(4), np.arange(4)] -= p
    _, l1 = np.linalg.slogdet(I + Uu @ np.transpose(Uu, (0, 2, 1)))
    _, l2 = np.linalg.slogdet(I + W); _, l3 = np.linalg.slogdet(I - Uu)
    return -0.5 * (l1 - l2 - l3)

def near_tie():
    ms = list(perfect_matchings([0, 1, 2, 3]))
    for attempt in range(100):
        p = rng.uniform(0.02, 0.98, 4); i = int(rng.integers(0, 4))
        def val(pp, m): return sum(g2_min(pp[a], pp[b])[0] for (a, b) in m)
        def d(x, m1, m2):
            pp = p.copy(); pp[i] = x; return val(pp, m1) - val(pp, m2)
        m1, m2 = [ms[k] for k in rng.choice(3, 2, replace=False)]
        xs = np.linspace(0.01, 0.99, 50); ds = [d(x, m1, m2) for x in xs]
        for k in range(49):
            if ds[k] * ds[k + 1] < 0:
                x = brentq(d, xs[k], xs[k + 1], args=(m1, m2)); pp = p.copy(); pp[i] = x
                vals = sorted(val(pp, m) for m in ms)
                if vals[1] - vals[0] < 1e-9:          # the two best tie
                    return pp
    return None

t0 = time.time(); worst = -np.inf
for sidx in range(NSPEC):
    kind = sidx % 3
    if kind == 0: p = rng.uniform(0, 1, 4)
    elif kind == 1:
        p = near_tie()
        if p is None: p = rng.uniform(0, 1, 4)
    else: p = np.repeat(rng.uniform(0, 1, 2), 2) if rng.uniform() < 0.5 else np.array([rng.uniform()] * 3 + [rng.uniform()])
    pv, pm, Thp = paired_min(p)
    best_grid = np.inf; best_T = []
    for (r1, r2) in radii:
        # all pairs (u, v): Theta = r1 u.J+ + r2 v.J-
        for chunk in range(0, NS, 200):
            A = r1 * Sp[:, None] + r2 * Sm[None, chunk:chunk + 200]          # (NS, c, 4, 4)
            A = A.reshape(-1, 4, 4)
            g = batch_G(p, A)
            k = np.argsort(g)[:2]
            for kk in k:
                best_T.append((g[kk], A[kk].copy()))
            best_grid = min(best_grid, g.min())
    best_T.sort(key=lambda z: z[0])
    refined = min(pgd_theta(p, T, iters=2000)[0] for (_, T) in best_T[:10])
    gap = pv - min(refined, best_grid)
    worst = max(worst, gap)
    print(f'n=4 spectrum {sidx} ({["random", "near-tie", "degenerate"][kind]}) p = {np.array2string(p, precision=5)}: paired {pv:.12f}, '
          f'grid {best_grid:.12f}, refined {refined:.12f}, paired - best = {gap:+.2e}', flush=True)
print(f'n=4 exhaustive: {NSPEC} spectra, grid {NS}x{NS} sphere points x {len(radii)} radius pairs, largest (paired - general) = {worst:+.3e}, '
      f'time {time.time() - t0:.0f}s')
