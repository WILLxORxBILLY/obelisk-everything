"""Independent check (verifier), method differs from the package:
places enumerated directly in (r,h); M_xy computed as the integral of w over the intersection of the
two strips by Gauss-Legendre quadrature on that interval (no binning, no cumulative sums);
leading values by scipy.sparse.linalg.eigsh (Lanczos) instead of dense eigh.
Also: pattern descriptors computed on the place lattice directly."""
import numpy as np
from scipy.sparse.linalg import eigsh

xg, wg = np.polynomial.legendre.leggauss(8)   # exact for polynomials of degree <= 15

def wfun(kind, t):
    return (1 - t) if kind == 'area' else np.ones_like(t)

def cfun(kind, r, h, gamma=2.0):
    d = r + h - 1
    if kind == 'atten': return np.exp(-2 * gamma * d)
    if kind == 'footprint': return 1 / d ** 2
    if kind == 'ringplace': return r
    return np.ones_like(d)

def build(N, kind):
    r, h = [], []
    for i in range(1, N + 1):
        for j in range(1, N + 1):
            if i + j > N: r.append(i / N); h.append(j / N)
    r = np.array(r); h = np.array(h)
    a = 1 - r; b = h
    lo = np.maximum.outer(a, a); hi = np.minimum.outer(b, b)
    L = np.clip(hi - lo, 0, None)
    # integral of w over [lo,hi] by Gauss-Legendre
    mid = (lo + hi) / 2; half = L / 2
    I = np.zeros_like(L)
    for x, ww in zip(xg, wg):
        I += ww * half * wfun(kind, mid + half * x)
    c = cfun(kind, r, h)
    M = np.sqrt(np.outer(c, c)) * I
    return r, h, a, b, M

if __name__ == '__main__':
    print("N=23, independent quadrature build, Lanczos eigensolver")
    for kind in ['uniform', 'area', 'atten', 'footprint', 'ringplace']:
        r, h, a, b, M = build(23, kind)
        vals, vecs = eigsh(M, k=4, which='LA'); o = np.argsort(-vals); vals = vals[o]; vecs = vecs[:, o]
        v1 = vecs[:, 0] * np.sign(vecs[:, 0].sum())
        # surface pattern 1: phi(t) = sum_x sqrt(c_x) v_x 1[a_x<t<b_x], sampled at bin centres
        c = cfun(kind, r, h); t = (np.arange(23) + 0.5) / 23
        cover = (a[:, None] < t[None, :]) & (b[:, None] > t[None, :])
        phi = (np.sqrt(c) * v1) @ cover; phi2 = (np.sqrt(c) * vecs[:, 1]) @ cover
        wt = wfun(kind, t)
        centre = np.sum(t * phi * wt) / np.sum(phi * wt)
        sc = lambda p: int(np.sum(np.sign(p[1:]) != np.sign(p[:-1])))
        print(f"{kind:10s} places={len(r)} lam1={vals[0]:.4f} lam2/lam1={vals[1]/vals[0]:.6f} lam3/lam1={vals[2]/vals[0]:.6f} "
              f"min(v1)>0:{bool(v1.min()>0)} surface sign changes p1,p2={sc(phi)},{sc(phi2)} centre(p1,surface,w-weighted)={centre:.4f}")
