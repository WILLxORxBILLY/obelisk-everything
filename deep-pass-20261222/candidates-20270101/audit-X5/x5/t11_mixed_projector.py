"""Claim 6 (continued): near a projector of intermediate rank k (neither P -> I nor P -> 0), at second order.
p = (1 - eps*a (k entries), eps*b (n-k entries)), a, b in [0,1]; Theta free in the ball (coupling between the two blocks allowed).
Minimize the second-order-sensitive objective (G - t)/t^2 (negative iff a violation) by projected gradient descent, in double
precision at eps = 1e-2, 1e-3, 1e-4, then recheck the best points at 50 digits.  Also a 50-digit two-scale family:
Theta = R(phi) (A (+) s O) R(phi)^T with block-mixing rotation angle phi = c sqrt(eps), O a complex structure on the small block."""
import sys, numpy as np, mpmath as mp
from scipy.linalg import expm
from common import *
from opt import obj_and_grads

seed = int(sys.argv[1]) if len(sys.argv) > 1 else 0
rng = np.random.default_rng(1901100 + seed)

def pgd_box(p0, Th0, lo, hi, kind='gap2', iters=3000):
    p = np.clip(p0, lo, hi); Th = proj_ball_antisym(Th0)
    f, gp, gTh = obj_and_grads(p, Th, kind); step = 1e-6
    for it in range(iters):
        while True:
            pn = np.clip(p - step * gp, lo, hi); Tn = proj_ball_antisym(Th - step * gTh)
            fn, gpn, gThn = obj_and_grads(pn, Tn, kind)
            dec = np.sum(gp * (p - pn)) + np.sum(gTh * (Th - Tn))
            if fn <= f - 1e-4 * dec or step < 1e-20: break
            step *= 0.5
        done = f - fn < 1e-14 * max(1, abs(f))
        p, Th, f, gp, gTh = pn, Tn, fn, gpn, gThn
        if done: break
        step *= 2
    return f, p, Th

mp.mp.dps = 50
res = []
for n in (4, 6, 8):
    for k in range(1, n):
        for eps in (1e-2, 1e-3, 1e-4):
            lo = np.concatenate([np.full(k, 1 - eps), np.zeros(n - k)]); hi = np.concatenate([np.ones(k), np.full(n - k, eps)])
            lo = np.maximum(lo, 0); hi = np.minimum(hi, 1)
            lo[:k] = np.maximum(lo[:k], 1 - eps); hi[:k] = 1 - eps * 1e-3        # keep a > 0
            lo[k:] = eps * 1e-3                                                    # keep b > 0
            best = (np.inf, None, None)
            for s in range(6):
                p0 = lo + (hi - lo) * rng.uniform(0, 1, n)
                Th0 = rand_complex_structure(n, rng) if s % 2 == 0 else rand_antisym(n, rng, norm=rng.uniform(0.5, 1))
                f, p, Th = pgd_box(p0, Th0, lo, hi)
                if f < best[0]: best = (f, p, Th)
            f, p, Th = best
            pm = [mp.mpf(float(x)) for x in p]; T = mp_antisym_contraction(Th)
            gm = mpGdiag(pm, T); tm = mptarget_diag(pm)
            res.append((float((gm - tm) / tm**2), n, k, eps, float(gm / tm)))
            print(f'n={n} k={k} eps={eps:g}: min (G-t)/t^2 = {f:.6f} (50-digit {mp.nstr((gm - tm) / tm**2, 8)}), ratio {mp.nstr(gm / tm, 10)}', flush=True)
res.sort()
print('least (G-t)/t^2 over all mixed-projector runs (50-digit):', res[0])

# two-scale family in 50 digits
def mp_mat(A): return mp.matrix(A.tolist())
worst = mp.inf
for trial in range(300):
    n = [4, 6][trial % 2]; k = 2 if n == 4 else int(rng.choice([2, 4]))
    m = n - k
    a = rng.uniform(0.05, 1, k); b = rng.uniform(0.05, 1, m); c = rng.uniform(0, 3); s_def = rng.uniform(0, 3)
    A = rand_antisym(k, rng, norm=rng.uniform(0, 1))
    O = rand_complex_structure(m, rng)
    M = rng.normal(size=(k, m)); C = np.zeros((n, n)); C[:k, k:] = M; C[k:, :k] = -M.T
    for eps in (mp.mpf('1e-4'), mp.mpf('1e-6')):
        phi = c * float(mp.sqrt(eps)); s = 1 - s_def * float(eps)
        Th0 = np.zeros((n, n)); Th0[:k, :k] = A; Th0[k:, k:] = s * O
        R = expm(phi * C); Th = R @ Th0 @ R.T
        T = mp_antisym_contraction(Th)
        pm = [1 - eps * mp.mpf(float(x)) for x in a] + [eps * mp.mpf(float(x)) for x in b]
        gm = mpGdiag(pm, T); tm = mptarget_diag(pm)
        val = (gm - tm) / tm**2
        worst = min(worst, val)
print(f'two-scale family (300 draws, eps = 1e-4 and 1e-6, block mixing angle c*sqrt(eps), small-block defect s = 1 - O(eps)): least (G-t)/t^2 = {mp.nstr(worst, 8)}')
