"""Claim 6: try hard to find a genuine violation of G >= Tr(P - P^2)/4 (A maximally mixed).
WLOG P = diag(p) (G and the target are invariant under simultaneous orthogonal conjugation), W = E Theta E.
Stage A: batched random sampling, n = 2..10, many spectrum and Theta families (boundary, near-singular, mixed spectra,
         degenerate, non-orthogonal Theta, partial isometries, near-orthogonal Theta with block coupling).
Stage B: projected-gradient descent on the ratio from the best samples and from fresh starts, p in [1e-7, 1 - 1e-7].
Stage C: 50-digit recheck of the best points with consistent inputs (diagonal P, exactly antisymmetric Theta,
         renormalized to a contraction in high precision).
Usage: python3 t06_search.py SEED NSAMPLES_PER_N"""
import sys, time, numpy as np, mpmath as mp
from common import *
from opt import pgd_ratio, ratio_and_grads

seed = int(sys.argv[1]) if len(sys.argv) > 1 else 0
NS = int(sys.argv[2]) if len(sys.argv) > 2 else 200000
rng = np.random.default_rng(1900600 + seed)
J2 = np.array([[0., 1.], [-1., 0.]])

def batch_G(p, Th):
    B, n = p.shape; I = np.eye(n)[None]
    e = np.sqrt(np.clip(1 - p, 0, None))
    W = e[:, :, None] * Th * e[:, None, :]
    U = W.copy(); U[:, np.arange(n), np.arange(n)] -= p
    _, l1 = np.linalg.slogdet(I + U @ np.transpose(U, (0, 2, 1)))
    _, l2 = np.linalg.slogdet(I + W)
    _, l3 = np.linalg.slogdet(I - U)
    return -0.5 * (l1 - l2 - l3)

def batch_orth(B, n):
    A = rng.normal(size=(B, n, n)); Q, R = np.linalg.qr(A)
    return Q * np.sign(np.diagonal(R, axis1=1, axis2=2))[:, None, :]

def batch_spectra(B, n):
    kind = rng.integers(0, 6, B)
    p = rng.uniform(0, 1, (B, n))
    # 1: power law towards 0 or 1
    g = rng.choice([0.05, 0.2, 5, 20], (B, 1)); m = kind == 1
    p[m] = p[m] ** g[m]
    # 2: mixed: each entry near 0, near 1 or mid
    m = kind == 2
    sc = 10.0 ** (-rng.uniform(1, 7, (B, n)))
    which = rng.integers(0, 3, (B, n))
    near0 = sc * rng.uniform(0, 1, (B, n)); near1 = 1 - sc * rng.uniform(0, 1, (B, n))
    pm = np.where(which == 0, near0, np.where(which == 1, near1, rng.uniform(0, 1, (B, n))))
    p[m] = pm[m]
    # 3: clustered / degenerate
    m = kind == 3
    c = rng.uniform(0, 1, (B, 1)); pc = np.clip(c + rng.normal(0, 1, (B, n)) * 10.0 ** (-rng.uniform(1, 8, (B, 1))), 0, 1)
    if n >= 2:
        pc[:, 1::2] = pc[:, 0::2] if n % 2 == 0 else pc[:, 1::2]
    p[m] = pc[m]
    # 4: two-level spectrum near a projector with common small scale
    m = kind == 4
    eps = 10.0 ** (-rng.uniform(1, 7, (B, 1))); k = rng.integers(0, n + 1, (B, 1))
    idx = np.arange(n)[None, :]
    p4 = np.where(idx < k, 1 - eps * rng.uniform(0, 1, (B, n)), eps * rng.uniform(0, 1, (B, n)))
    p[m] = p4[m]
    # 5: exact zeros and ones mixed with interior values
    m = kind == 5
    p5 = rng.uniform(0, 1, (B, n)); z = rng.uniform(size=(B, n))
    p5[z < 0.3] = 0.0; p5[z > 0.7] = 1.0
    p[m] = p5[m]
    return p

def batch_theta(B, n):
    kind = rng.integers(0, 6, B)
    O = batch_orth(B, n)
    Jn = np.kron(np.eye(n // 2), J2)
    CS = O @ Jn[None] @ np.transpose(O, (0, 2, 1))                       # complex structures
    A = rng.normal(size=(B, n, n)); A = A - np.transpose(A, (0, 2, 1))
    A /= np.linalg.norm(A, 2, axis=(1, 2))[:, None, None]
    Th = np.empty((B, n, n))
    s = rng.uniform(0, 1, (B, 1, 1))
    near1 = 1 - 10.0 ** (-rng.uniform(1, 8, (B, 1, 1)))
    # 0 complex structure, 1 scaled complex structure, 2 random antisym of random norm, 3 near-orthogonal scaled,
    # 4 partial isometry, 5 paired in the coordinate basis with random thetas in {0, +-1, U}
    Th[kind == 0] = CS[kind == 0]
    Th[kind == 1] = (s * CS)[kind == 1]
    Th[kind == 2] = (s ** 0.3 * A)[kind == 2]
    Th[kind == 3] = (near1 * CS)[kind == 3]
    m = kind == 4
    if m.any():
        kk = rng.integers(1, n // 2 + 1, B)
        D = np.zeros((B, n, n))
        for b in np.where(m)[0]:
            D[b, :2 * kk[b], :2 * kk[b]] = np.kron(np.eye(kk[b]), J2)
        PI = O @ D @ np.transpose(O, (0, 2, 1))
        Th[m] = PI[m]
    m = kind == 5
    if m.any():
        for b in np.where(m)[0]:
            perm = rng.permutation(n); T = np.zeros((n, n))
            for i in range(0, n, 2):
                th = rng.choice([0.0, 1.0, -1.0, rng.uniform(-1, 1)])
                T[perm[i], perm[i + 1]] = th; T[perm[i + 1], perm[i]] = -th
            Th[b] = T
    return Th

t0 = time.time()
cands = []
report = []
for n in (2, 4, 6, 8, 10):
    best = np.inf; best6 = np.inf; tot = 0
    B = 20000 if n <= 6 else 10000
    for it in range(max(1, NS // B)):
        p = batch_spectra(B, n); Th = batch_theta(B, n)
        g = batch_G(p, Th); t = np.sum(p - p * p, axis=1) / 4
        ok = t > 1e-12
        r = np.where(ok, g / np.where(ok, t, 1), np.inf)
        tot += B
        best = min(best, r.min())
        r6 = np.where(t > 1e-6, r, np.inf); best6 = min(best6, r6.min())
        for b in np.argsort(r)[:3]:
            cands.append((r[b], n, p[b].copy(), Th[b].copy()))
    report.append(f'n={n}: {tot} samples, least ratio {best:.6f} (all t > 1e-12), {best6:.6f} (t > 1e-6)')
    print(report[-1], flush=True)
print(f'stage A done in {time.time() - t0:.0f}s', flush=True)

# Stage A': 50-digit recheck of every stage-A candidate with double ratio < 1
mp.mp.dps = 50
cands.sort(key=lambda z: z[0])
sub1 = [c for c in cands if c[0] < 1]
worst_mp = mp.inf
for (r, n, p, Th) in sub1[:40]:
    pm = [mp.mpf(float(x)) for x in p]; T = mp_antisym_contraction(Th)
    tm = mptarget_diag(pm)
    if tm == 0: continue
    worst_mp = min(worst_mp, mpGdiag(pm, T) / tm)
print(f"stage A': {len(sub1)} candidates with double ratio < 1; after 50-digit re-evaluation of the {min(40, len(sub1))} lowest, least ratio = {mp.nstr(worst_mp, 12)}", flush=True)

# Stage B: projected-gradient descents with several objectives
from opt import pgd
results = {}
def run(kind, lo, hi, nstarts_per_n, label):
    out = []
    pool = [c for c in cands[:40]]
    for n in (2, 4, 6, 8, 10):
        for k in range(nstarts_per_n):
            p = batch_spectra(1, n)[0]; Th = batch_theta(1, n)[0]
            pool.append((np.inf, n, p, Th))
    for (r0, n, p, Th) in pool:
        f, p2, Th2 = pgd(p, Th, kind=kind, lo=lo, hi=hi, iters=2500)
        out.append((f, n, p2, Th2))
    out.sort(key=lambda z: z[0])
    results[label] = out
    print(f'stage B [{label}]: {len(pool)} descents; best: ' + ', '.join(f'{o[0]:.6g}(n={o[1]})' for o in out[:6]), flush=True)
run('ratio', 1e-7, 1 - 1e-7, 8, 'ratio, p in [1e-7, 1-1e-7]')
for d in (1e-3, 1e-2, 0.05, 0.2):
    run('ratio', d, 1 - d, 6, f'ratio, p in [{d:g}, 1-{d:g}]')
run('gap2', 1e-4, 1 - 1e-4, 8, '(G-t)/t^2, p in [1e-4, 1-1e-4]')

# Stage C: 50-digit recheck of the best of each objective
for label, out in results.items():
    for (f, n, p, Th) in out[:3]:
        pm = [mp.mpf(float(x)) for x in p]; T = mp_antisym_contraction(Th)
        gm = mpGdiag(pm, T); tm = mptarget_diag(pm)
        print(f'  [{label}] n={n}: objective {f:.8g}; 50-digit ratio {mp.nstr(gm / tm, 12)}, (G-t)/t^2 = {mp.nstr((gm - tm) / tm**2, 8)}; '
              f'p = {np.array2string(p, precision=4, max_line_width=200)}; ||Theta|| = {np.linalg.norm(Th, 2):.6f}', flush=True)
print(f'total time {time.time() - t0:.0f}s')
