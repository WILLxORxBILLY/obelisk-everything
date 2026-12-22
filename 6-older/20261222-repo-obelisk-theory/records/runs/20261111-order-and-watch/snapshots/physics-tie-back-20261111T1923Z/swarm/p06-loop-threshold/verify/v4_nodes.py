"""Verifier: nodal counts under non-uniform rho (zeros allowed), by a different route:
the surface operator built from place enumeration (v1 build style), eigenvectors by
scipy.linalg.eig on the NON-symmetrised product G Q (right eigenvectors = surface patterns),
sign changes counted with a robust tolerance (1e-6 of max) on lit bins only.
Also: tests the Jacobi (tridiagonal) structure of the inverse for product forms, and the
'centre at 1/2 only when symmetric' wording."""
import numpy as np, scipy.linalg as sl
from v1_lattice import cfun
rng = np.random.default_rng(99)

def Gsurf(n, kind):
    r, h = [], []
    for i in range(1, n + 1):
        for j in range(1, n + 1):
            if i + j > n: r.append(i / n); h.append(j / n)
    r = np.array(r); h = np.array(h); a = 1 - r; b = h
    e = np.linspace(0, 1, n + 1)
    cov = ((a[:, None] <= e[None, :-1] + 1e-12) & (b[:, None] >= e[None, 1:] - 1e-12)).astype(float)
    c = cfun(kind, r, h)
    return (cov * c[:, None]).T @ cov
def wb(n, kind):
    tm = (np.arange(n) + 0.5) / n
    return (1 - tm) / n if kind == 'area' else np.ones(n) / n
def signch(p, tol=1e-6):
    p = p[np.abs(p) > tol * np.abs(p).max()]; return int(np.sum(np.sign(p[1:]) != np.sign(p[:-1])))

n = 40
for kind in ['uniform', 'area', 'atten', 'ringplace', 'footprint']:
    G = Gsurf(n, kind); w = wb(n, kind); bad = 0; ex = None; tested = 0
    # Jacobi check of inv(G) for full surface (product forms should be tridiagonal with negative off-diagonals)
    Gi = np.linalg.inv(G); off = Gi - np.triu(np.tril(Gi, 1), -1)
    tri = np.abs(off).max() / np.abs(Gi).max(); sub = np.diag(Gi, 1).max()
    for trial in range(1500):
        k = rng.integers(1, 7); cuts = np.sort(rng.choice(np.arange(1, n), k, replace=False))
        vals = rng.uniform(0, 1, k + 1); vals[rng.uniform(size=k + 1) < 0.3] = 0
        rho = np.repeat(vals, np.diff(np.r_[0, cuts, n]))
        Z = rho > 0
        if Z.sum() < 4: continue
        tested += 1
        A = G[np.ix_(Z, Z)] * (w * rho)[Z][None, :]          # G Q on the lit set
        ev, V = sl.eig(A); o = np.argsort(-ev.real); V = V[:, o].real
        nc = tuple(signch(V[:, m]) for m in range(3))
        if nc != (0, 1, 2):
            bad += 1
            if ex is None: ex = (nc, np.round(ev.real[o][:3] / ev.real[o][0], 3), np.round(rho[::4], 2))
    print(f"{kind:10s}: inv(G) off-tridiagonal size {tri:.1e}, max super-diagonal {sub:+.2e}; "
          f"random rho profiles tested {tested}, nodal-count (0,1,2) violations {bad}" + (f"; first: nodes={ex[0]} ratios={ex[1]} rho(every 4th bin)={ex[2]}" if ex else ""))

# centre 'only when symmetric': area weighting (w=1-t, not symmetric) with rho=t gives effective
# weight t(1-t), symmetric, so the centre is 1/2 although the surface weighting is not symmetric.
n = 200; G = Gsurf(n, 'uniform'); tm = (np.arange(n) + 0.5) / n; q = (1 - tm) / n * tm
S = np.sqrt(q)[:, None] * G * np.sqrt(q)[None, :]; ev, V = sl.eigh(S); phi = V[:, -1] / np.sqrt(q); phi *= np.sign(phi.sum())
print(f"area weighting with rho=t: first-pattern centre = {np.sum(tm*phi*q)/np.sum(phi*q):.4f}")
