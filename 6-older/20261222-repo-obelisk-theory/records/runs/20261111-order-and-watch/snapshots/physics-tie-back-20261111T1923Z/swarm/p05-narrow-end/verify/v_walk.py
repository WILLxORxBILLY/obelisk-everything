"""Independent check of the smearing walk (S6(b)) numbers, by methods different from walk.py.

walk.py uses a dynamic programme over (down-steps, direction). Here:
 (1) closed form for the two end atoms and an exact count by a generating-function convolution
     over 'runs' (alternating run lengths) -- a different exact method;
 (2) Monte Carlo of individual walkers on the lattice (sampling) for the cap fractions;
 (3) continuum telegraph walk (exponential switching lengths, rate lam) for the population near A,
     to find the depth below A at which the unswitched atoms take over the per-surface arrival,
     for lam = 10, 20, 40 -- to test whether that depth scales as 1/lam or 1/lam^2.
Run: cd verify; PYTHONDONTWRITEBYTECODE=1 <venv python> v_walk.py
"""
import numpy as np

rng = np.random.default_rng(424242)


def exact_by_paths(n, a):
    """P(k down-steps) by brute enumeration over switch indicators for small n (2^(n-1) paths)."""
    from itertools import product
    p = np.zeros(n + 1)
    for start in (0, 1):  # 0 across, 1 down
        for sw in product((0, 1), repeat=n - 1):
            prob = 0.5
            dirn = start
            k = dirn
            for s in sw:
                prob *= a if s else (1 - a)
                if s:
                    dirn = 1 - dirn
                k += dirn
            p[k] += prob
    return p


def mc_lattice(n, a, m):
    """Sample m walkers: return k (number of down steps)."""
    dirn = rng.integers(0, 2, m)
    k = dirn.copy()
    for _ in range(n - 1):
        sw = rng.random(m) < a
        dirn = np.where(sw, 1 - dirn, dirn)
        k += dirn
    return k


print("== (1) brief S6(b) numbers, a = 0.1 ==")
for n in (4, 16):
    p = exact_by_paths(n, 0.1)
    k = np.arange(n + 1)
    print(f"n={n:3d} exact-enumeration: ends {p[0]+p[n]:.4f}  middle-half {p[(k>=n/4)&(k<=3*n/4)].sum():.4f}")
for n in (4, 16, 64):
    kk = mc_lattice(n, 0.1, 2_000_000)
    ends = np.mean((kk == 0) | (kk == n))
    mid = np.mean((kk >= n / 4) & (kk <= 3 * n / 4))
    print(f"n={n:3d} Monte Carlo 2e6: ends {ends:.4f}  middle-half {mid:.4f}  closed form ends (1-a)^(n-1)={0.9**(n-1):.4f}")

print("\n== (2) cap fraction, place at h, departure d, N=200, a=0.05, eps=0.1 (Monte Carlo 1e6) ==")
N, a, eps = 200, 0.05, 0.1
for h in (1.0, 0.95):
    row = []
    for d in (0.1, 0.2, 0.3, 0.5, 0.8, 1.0):
        n = int(round(d * N))
        kk = mc_lattice(n, a, 1_000_000)
        land = h - kk / N
        row.append(np.mean(land >= 1 - eps - 1e-12))
    print(f"h={h}: " + "  ".join(f"{x:.5f}" for x in row))
for e in (0.2, 0.05, 0.01, 0.005):
    kk = mc_lattice(100, a, 2_000_000)
    print(f"d=0.5 h=1 eps={e}: {np.mean(1 - kk/N >= 1 - e - 1e-12):.5f}")


def telegraph_down_length(d, lam, m):
    """Continuum walk: start dir 50/50; switch after Exp(lam) lengths; total length d.
    Returns total length spent going down (= drop in height)."""
    down = np.zeros(m)
    pos = np.zeros(m)
    dirn = rng.integers(0, 2, m)
    active = np.ones(m, bool)
    while active.any():
        idx = np.nonzero(active)[0]
        seg = rng.exponential(1 / lam, len(idx))
        seg = np.minimum(seg, d[idx] - pos[idx])
        down[idx] += seg * dirn[idx]
        pos[idx] += seg
        dirn[idx] = 1 - dirn[idx]
        active[idx] = pos[idx] < d[idx] - 1e-15
    return down


print("\n== (3) population near A, continuum telegraph walk, places uniform per volume, r <= R=1 ==")
print("per unit surface arrival (brief measure) at depth D below A; split atom (never switched) / smeared")
R = 1.0
for lam in (10.0, 20.0, 40.0):
    m = 4_000_000
    Hmax_depth = 0.12
    # sample places with h in [1-Hmax_depth, 1], r in (1-h, R], uniform per volume (2 pi r dr dh)
    h = rng.uniform(1 - Hmax_depth, 1, 3 * m)
    r = R * np.sqrt(rng.uniform(0, 1, 3 * m))
    keep = r > 1 - h
    h, r = h[keep][:m], r[keep][:m]
    vol_frac = keep.mean()
    vol = np.pi * R**2 * Hmax_depth * vol_frac       # volume of the sampled region (by acceptance)
    w = vol / len(h)
    d = r + h - 1
    # atom probability: starts across and never switches: 0.5*exp(-lam d); sample the rest
    down = telegraph_down_length(d, lam, len(h))
    z = h - down
    D = 1 - z
    # identify atoms: down == 0 exactly (started across, first segment longer than d)
    atom = down == 0
    edges = np.geomspace(1e-4, 0.1, 31)
    Dm = np.sqrt(edges[:-1] * edges[1:])
    area = np.pi * (edges[1:]**2 - edges[:-1]**2)     # brief measure: int 2 pi D dD
    Ta, _ = np.histogram(D[atom], edges)
    Ts, _ = np.histogram(D[~atom], edges)
    pa = Ta * w / area
    ps = Ts * w / area
    # crossover: first bin from the top (small D) where atom per-area falls below smeared per-area
    cross = None
    for i in range(len(Dm)):
        if pa[i] < ps[i]:
            cross = Dm[i]
            break
    print(f"lam={lam:5.1f}: smeared per-area at D~0.03: {ps[np.argmin(abs(Dm-0.03))]:.3f};"
          f" atom per-area x D (should be ~ 1/(2 lam^2)={1/(2*lam**2):.5f}): "
          f"{np.median(pa[Dm<0.003]*Dm[Dm<0.003]):.5f}; crossover depth ~ {cross:.4f};"
          f" 1/lam={1/lam:.4f}, 1/lam^2={1/lam**2:.5f}")
