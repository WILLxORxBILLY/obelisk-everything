"""X7: what the local theorem leaves open.  The theorem covers P with ALL eigenvalues within delta of {0, 1}; its
complement is R_delta = {P : SOME eigenvalue in (delta, 1 - delta)}, not the box {ALL eigenvalues in [delta, 1 - delta]}
that the bullet, the Status line, STATE.md and WRITE-UP v120 name.  Example: spectrum (0.999, 0.5).
Compare the least ratio G/t on R_delta (one eigenvalue constrained to [delta, 1 - delta], the others free in [0, 1]) with
the least ratio on the box, for delta = 0.05 and 0.01: (a) W = 0 (closed form per eigenvalue); (b) general Theta by
projected-gradient descent (double precision is adequate: t >= delta(1 - delta)/4 on R_delta)."""
import numpy as np
from scipy.optimize import minimize_scalar, minimize
from common import *
from opt import obj_and_grads
rng = np.random.default_rng(22005)

h = lambda p: 0.5 * np.log((1 + p) / (1 + p * p))
t = lambda p: p * (1 - p) / 4

def box_min_W0(d):
    return h(1 - d) / t(1 - d)            # all eigenvalues at 1 - d (per-eigenvalue ratio is least there on [d, 1-d])

def Rdelta_min_W0(d, n):
    # one eigenvalue at q in [d, 1-d], n-1 eigenvalues at a common r in (0, 1]  (common value is optimal for a weighted average)
    best = np.inf; arg = None
    for q in (1 - d, d):
        for r in np.concatenate([1 - np.logspace(-8, 0, 4000)[:-1], np.linspace(0.001, 0.999, 999)]):
            val = (h(q) + (n - 1) * h(r)) / (t(q) + (n - 1) * t(r))
            if val < best: best, arg = val, (q, r)
    return best, arg

for d in (0.05, 0.01):
    print(f'delta = {d}: box [delta, 1-delta]^n, W = 0: least ratio {box_min_W0(d):.5f} (P = (1 - delta) I)')
    for n in (2, 4, 6, 8, 10):
        v, (q, r) = Rdelta_min_W0(d, n)
        print(f'   R_delta, n = {n:2d}, W = 0: least ratio {v:.5f} at spectrum ({q:.3f}, {n - 1} x {r:.5f})')

# (b) general Theta on R_delta: projected gradient on the ratio with p_0 in [d, 1-d], others in [1e-9, 1 - 1e-9]
def pgd_region(p0, Th0, lo, hi, iters=3000):
    p = np.clip(p0, lo, hi); Th = proj_ball_antisym(Th0)
    f, gp, gTh = obj_and_grads(p, Th, 'ratio'); step = 1e-2
    for it in range(iters):
        while True:
            pn = np.clip(p - step * gp, lo, hi); Tn = proj_ball_antisym(Th - step * gTh)
            fn, gpn, gThn = obj_and_grads(pn, Tn, 'ratio')
            dec = np.sum(gp * (p - pn)) + np.sum(gTh * (Th - Tn))
            if fn <= f - 1e-4 * dec or step < 1e-16: break
            step *= 0.5
        done = f - fn < 1e-15
        p, Th, f, gp, gTh = pn, Tn, fn, gpn, gThn
        if done: break
        step = min(2 * step, 1e2)
    return f, p, Th
for d in (0.05, 0.01):
    for n in (2, 4, 6, 8):
        lo = np.full(n, 1e-9); hi = np.full(n, 1 - 1e-9); lo[0] = d; hi[0] = 1 - d
        best = (np.inf, None, None)
        for s in range(40):
            p0 = rng.uniform(0, 1, n); p0[0] = rng.uniform(d, 1 - d)
            if s % 3 == 0: p0[1:] = 1 - 10.0 ** -rng.uniform(1, 4, n - 1)
            Th0 = rand_complex_structure(n, rng) if s % 2 else rand_antisym(n, rng, norm=rng.uniform(0, 1))
            f, p, Th = pgd_region(p0, Th0, lo, hi)
            if f < best[0]: best = (f, p, Th)
        f, p, Th = best
        print(f'(b) delta = {d}, n = {n}: least ratio on R_delta (general Theta, 40 descents) = {f:.5f} at p = {np.array2string(np.sort(p)[::-1], precision=4)}, '
              f'||Theta|| = {np.linalg.norm(Th, 2):.3f}', flush=True)
print('box minima for comparison (X5-18, and above): 1.0383 at delta = 0.05, 1.0075 at delta = 0.01')
