"""Adversarial test of the pairing conjecture: maximize  gap(p) = paired_min(p) - min_Theta G(diag p, E Theta E)  over spectra p.
Bilevel ascent: inner projected-gradient minimization over Theta (several starts incl. non-paired complex structures);
outer step on p using the envelope theorem (d/dp min_Theta G = dG/dp at the inner minimizer) and finite differences for
paired_min.  Starts include near-tie spectra (two matchings with equal paired value), where a non-paired interpolation
would be most likely to win.  Also scans G along great circles of complex structures joining two tied paired minimizers (n = 4).
Usage: python3 t10_pairing_adversarial.py N NSTARTS SEED"""
import sys, time, numpy as np
from scipy.optimize import brentq
from common import *
from opt import paired_min, pgd_theta, G_and_grads, g2_min

n = int(sys.argv[1]); NST = int(sys.argv[2]); seed = int(sys.argv[3])
rng = np.random.default_rng(1901000 + 100 * n + seed)

def inner(p, starts):
    best = np.inf; bT = None
    for T0 in starts:
        g, T = pgd_theta(p, T0, iters=1500)
        if g < best: best, bT = g, T
    return best, bT

def make_starts(p, prevT=None, k=8):
    _, _, Thp = paired_min(p)
    st = [Thp + 0.05 * rand_antisym(n, rng, norm=1.0), Thp + 0.3 * rand_antisym(n, rng, norm=1.0)]
    st += [rand_complex_structure(n, rng) for _ in range(k)]
    st += [rand_antisym(n, rng, norm=rng.uniform(0.3, 1)) for _ in range(2)]
    if prevT is not None: st.append(prevT)
    return st

def near_tie_spectrum():
    """Random spectrum, then adjust one entry so that the two best matchings tie."""
    for attempt in range(50):
        p = rng.uniform(0.02, 0.98, n)
        from opt import perfect_matchings
        ms = list(perfect_matchings(list(range(n))))
        def vals(pp):
            tab = {}
            for i in range(n):
                for j in range(i + 1, n): tab[(i, j)] = g2_min(pp[i], pp[j])[0]
            return sorted((sum(tab[e] for e in m), k) for k, m in enumerate(ms))
        v = vals(p); k1, k2 = v[0][1], v[1][1]
        i = int(rng.integers(0, n))
        def diff(x):
            pp = p.copy(); pp[i] = x
            tab = {}
            for a in range(n):
                for b in range(a + 1, n): tab[(a, b)] = g2_min(pp[a], pp[b])[0]
            return sum(tab[e] for e in ms[k1]) - sum(tab[e] for e in ms[k2])
        lo, hi = 0.01, 0.99
        xs = np.linspace(lo, hi, 60); ds = [diff(x) for x in xs]
        for a in range(59):
            if ds[a] * ds[a + 1] < 0:
                x = brentq(diff, xs[a], xs[a + 1]); pp = p.copy(); pp[i] = x
                return pp
    return rng.uniform(0.02, 0.98, n)

t0 = time.time()
overall = -np.inf; best_case = None
for s in range(NST):
    p = near_tie_spectrum() if s % 2 == 0 else rng.uniform(0.01, 0.99, n)
    T = None; lr = 0.02
    hist = []
    for outer in range(25):
        gmin, T = inner(p, make_starts(p, T))
        pv, _, _ = paired_min(p)
        gap = pv - gmin
        hist.append(gap)
        # envelope gradient of min_Theta G, finite-difference gradient of paired_min
        _, gp, _ = G_and_grads(p, T)
        h = 1e-6; dpv = np.zeros(n)
        for i in range(n):
            e = np.zeros(n); e[i] = h
            dpv[i] = (paired_min(np.clip(p + e, 1e-6, 1 - 1e-6))[0] - paired_min(np.clip(p - e, 1e-6, 1 - 1e-6))[0]) / (2 * h)
        grad = dpv - gp                      # ascent direction for the gap
        nrm = np.linalg.norm(grad)
        if nrm < 1e-12: break
        p = np.clip(p + lr * grad / nrm, 1e-3, 1 - 1e-3)
    if max(hist) > overall:
        overall = max(hist); best_case = (p.copy(), T.copy())
    print(f'n={n} start {s}: largest (paired - general) along the ascent = {max(hist):+.2e}; final p = {np.array2string(p, precision=4, max_line_width=200)}', flush=True)
print(f'n={n}: {NST} adversarial ascents, largest (paired - general) = {overall:+.3e}, time {time.time() - t0:.0f}s', flush=True)

if n == 4:
    # great circles between tied paired minimizers on the self-dual / anti-self-dual spheres
    worst = -np.inf
    for s in range(200):
        p = near_tie_spectrum()
        e = [(0, 1, 2, 3), (0, 2, 3, 1), (0, 3, 1, 2)]
        for orient in (1, -1):
            Js = []
            for (a, b, c, d) in e:
                J = np.zeros((4, 4)); J[a, b] = 1; J[b, a] = -1; J[c, d] = orient; J[d, c] = -orient; Js.append(J)
            pv, _, _ = paired_min(p)
            for (i, j) in ((0, 1), (0, 2), (1, 2)):
                for phi in np.linspace(0, np.pi / 2, 91):
                    Th = np.cos(phi) * Js[i] + np.sin(phi) * Js[j]          # a complex structure (unit quaternion combination)
                    if abs(np.linalg.norm(Th, 2) - 1) > 1e-9:
                        continue
                    worst = max(worst, pv - Gdiag(p, Th))
    print(f'n=4 great-circle scan between matchings on 200 near-tie spectra: largest (paired - G on circle) = {worst:+.3e}')
