"""Adversary: T5d in the continuum, all modes at once. The squared singular values of q0 -> f are the
eigenvalues of T T*, the integral operator on L2(0, inf) with Hankel kernel K(t + s), K(x) = 2 sum_{k>=1}
exp(-pi^2 k^2 x) (Neumann column of unit length, unit vertical diffusivity, end-coupled). Graded Gauss
quadrature down to t = 1e-30, so no mode truncation."""
import numpy as np


def Kfun(x):
    x = np.asarray(x, float)
    out = np.empty_like(x)
    small = x < 1.0
    xs = x[small]
    n = np.arange(1, 8)
    out[small] = (1 + 2 * np.exp(-np.outer(1 / xs, n ** 2)).sum(1)) / np.sqrt(np.pi * xs) - 1
    xl = x[~small]
    k = np.arange(1, 8)
    out[~small] = 2 * np.exp(-np.outer(xl, np.pi ** 2 * k ** 2)).sum(1)
    return out


for npts in (16, 24):
    g, wg = np.polynomial.legendre.leggauss(npts)
    edges = np.r_[0.0, 10.0 ** np.arange(-30, 2)]          # [0,1e-30], then one panel per decade up to 10
    edges = np.r_[edges, 20.0, 40.0]
    ts, ws = [], []
    for a, b in zip(edges[:-1], edges[1:]):
        ts.append((b - a) / 2 * g + (a + b) / 2); ws.append((b - a) / 2 * wg)
    t, w = np.concatenate(ts), np.concatenate(ws)
    Kmat = Kfun(t[:, None] + t[None, :])
    S = np.sqrt(w)[:, None] * Kmat * np.sqrt(w)[None, :]
    ev = np.clip(np.linalg.eigvalsh(S)[::-1], 0, None)
    sv = np.sqrt(ev / ev[0])
    print(f"{npts} Gauss points per decade: counts at eps 1e-2, 1e-4, 1e-6 -> "
          f"{[int((sv > e).sum()) for e in (1e-2, 1e-4, 1e-6)]}; relative sv 9..13: "
          + " ".join(f"{v:.3e}" for v in sv[8:13]))
