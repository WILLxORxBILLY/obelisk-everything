"""Claim 7, second half: the pairing conjecture.  For fixed P = diag(p), is min over antisymmetric contractions Theta of
G(P, E Theta E) attained at a paired Theta (direct sum of theta_k J on pairs of eigenvectors)?
Paired minimum: exact (all perfect matchings, closed-form 1-D minimum per pair; each 2 x 2 minimum sits at theta = 0 or |theta| = 1).
General minimum: projected gradient descent with the exact projection onto the ball (antisymmetrize, clip singular values at 1),
from (i) perturbations of the best paired Theta, (ii) random complex structures, (iii) random interior points, (iv) Theta = 0.
Usage: python3 t08_pairing.py FAMILY N NSPEC SEED"""
import sys, time, numpy as np, mpmath as mp
from common import *
from opt import paired_min, pgd_theta, G_and_grads

fam = sys.argv[1]; n = int(sys.argv[2]); NSPEC = int(sys.argv[3]); seed = int(sys.argv[4])
rng = np.random.default_rng(1900800 + 1000 * n + seed + hash(fam) % 997)

def spectrum():
    if fam == 'uniform': p = rng.uniform(0, 1, n)
    elif fam == 'interior': p = rng.uniform(0.05, 0.95, n)
    elif fam == 'mixed':
        w = rng.integers(0, 3, n); sc = 10.0 ** (-rng.uniform(1, 4, n))
        p = np.where(w == 0, sc * rng.uniform(0, 1, n), np.where(w == 1, 1 - sc * rng.uniform(0, 1, n), rng.uniform(0, 1, n)))
    elif fam == 'degenerate':
        vals = rng.uniform(0, 1, max(1, n // 2 - int(rng.integers(0, 2)))); p = rng.choice(vals, n)
    elif fam == 'pairs':                     # exactly doubly degenerate
        p = np.repeat(rng.uniform(0, 1, n // 2), 2)
    elif fam == 'clustered':
        c = rng.uniform(0.1, 0.9); p = np.clip(c + rng.normal(0, 0.03, n), 0, 1)
    elif fam == 'spaced':
        p = np.linspace(rng.uniform(0, 0.2), rng.uniform(0.8, 1), n)
    elif fam == 'zeros_ones':
        p = rng.uniform(0, 1, n); z = rng.uniform(size=n); p[z < 0.25] = 0.0; p[z > 0.75] = 1.0
    elif fam == 'odd_mid':                   # a few interior values among a projector
        p = rng.choice([0.0, 1.0], n); k = rng.integers(1, 4); p[rng.choice(n, k, replace=False)] = rng.uniform(0.1, 0.9, k)
    else: raise ValueError(fam)
    return np.sort(p)[::-1]

t0 = time.time()
worst_gap = -np.inf; lines = []
for sp_i in range(NSPEC):
    p = spectrum()
    pv, pm, Thp = paired_min(p)
    t = np.sum(p - p * p) / 4
    best = np.inf; bestTh = None; src = None
    starts = []
    for sz in (1e-3, 1e-2, 1e-1, 0.3, 1.0):
        for k in range(4):
            starts.append(('perturbed paired', Thp + sz * rand_antisym(n, rng, norm=1.0)))
    for k in range(30): starts.append(('complex structure', rand_complex_structure(n, rng)))
    for k in range(10): starts.append(('interior', rand_antisym(n, rng, norm=rng.uniform(0, 1))))
    starts.append(('zero', np.zeros((n, n))))
    for (lab, T0) in starts:
        g, Th = pgd_theta(p, T0, iters=1500)
        if g < best: best, bestTh, src = g, Th, lab
    gap = pv - best                          # > 0 means a Theta beats every paired Theta
    worst_gap = max(worst_gap, gap)
    lines.append((gap, p, pv, best, bestTh, src, pm))
    print(f'{fam} n={n} #{sp_i}: paired {pv:.12f}  general {best:.12f}  paired-general {gap:+.2e}  (best from {src}); '
          f'paired/target {pv / t:.6f}', flush=True)
print(f'{fam} n={n}: {NSPEC} spectra, largest (paired - general) = {worst_gap:+.3e}, time {time.time() - t0:.0f}s', flush=True)
# 50-digit recheck of the largest positive gap
lines.sort(key=lambda z: -z[0])
gap, p, pv, best, Th, src, pm = lines[0]
if gap > 1e-10:
    mp.mp.dps = 50
    pmv = [mp.mpf(float(x)) for x in p]; T = mp_antisym_contraction(Th)
    gm = mpGdiag(pmv, T)
    # exact paired value in 50 digits
    Tp = mp.matrix(n, n)
    _, _, Thp = paired_min(p)
    for i in range(n):
        for j in range(n): Tp[i, j] = mp.mpf(float(Thp[i, j]))
    gpm = mpGdiag(pmv, Tp)
    print(f'  50-digit recheck of the largest gap: general {mp.nstr(gm, 16)}, paired {mp.nstr(gpm, 16)}, paired - general = {mp.nstr(gpm - gm, 6)}; '
          f'||Theta|| = {mp.nstr(mp_opnorm(T), 12)}; p = {np.array2string(p, precision=6, max_line_width=250)}')
    np.save(f'pairing_cex_{fam}_n{n}_s{seed}.npy', {'p': p, 'Th': Th, 'gap': gap}, allow_pickle=True)
