"""Degrees s of homogeneous harmonic functions rho^s Theta(phi) e^{i m theta} with zero flux
through a cone wall (Neumann), on three regions about the apex A:
  interior      : 0 <= phi <= a          (regular on the axis)
  exterior/N    : a <= phi <= 90 deg     (sealed top plane)
  exterior/D    : a <= phi <= 90 deg     (absorbing top plane)
Angular problem: -(1/sin) d/dphi (sin dTheta/dphi) + m^2/sin^2 Theta = mu Theta, mu = s(s+1).
P2 finite elements in phi; reports s and cos(pi*(s+1/2)) (zero <=> no late echo from A in that channel).
"""
import sys
import numpy as np
from scipy.linalg import eigh

def modes(lo, hi, m, bc_lo, bc_hi, n=600, k=4):
    # quadratic elements on [lo, hi]; bc: 'N' natural, 'D' Dirichlet, 'A' axis (regular)
    nodes = np.linspace(lo, hi, 2 * n + 1)
    N = len(nodes)
    K = np.zeros((N, N)); M = np.zeros((N, N))
    gx, gw = np.polynomial.legendre.leggauss(6)
    for e in range(n):
        i0 = 2 * e
        a, b = nodes[i0], nodes[i0 + 2]
        h = b - a
        for x, w in zip(gx, gw):
            t = (x + 1) / 2
            phi = a + t * h
            # quadratic shape functions on [0,1]
            Nf = np.array([2 * (t - 0.5) * (t - 1), 4 * t * (1 - t), 2 * t * (t - 0.5)])
            dN = np.array([4 * t - 3, 4 - 8 * t, 4 * t - 1]) / h
            s = np.sin(phi)
            wt = w * h / 2
            idx = [i0, i0 + 1, i0 + 2]
            K[np.ix_(idx, idx)] += wt * (s * np.outer(dN, dN) + (m * m / s) * np.outer(Nf, Nf))
            M[np.ix_(idx, idx)] += wt * s * np.outer(Nf, Nf)
    keep = np.ones(N, bool)
    if bc_lo == 'D' or (bc_lo == 'A' and m > 0):
        keep[0] = False
    if bc_hi == 'D':
        keep[-1] = False
    w = eigh(K[np.ix_(keep, keep)], M[np.ix_(keep, keep)], eigvals_only=True, subset_by_index=[0, k - 1])
    w = np.maximum(w, 0.0)
    return -0.5 + np.sqrt(w + 0.25)

def row(label, s):
    out = []
    for v in s:
        c = np.cos(np.pi * (v + 0.5))
        out.append(f"{v:9.5f} ({c:+.3f})")
    print(f"  {label:<14}" + "  ".join(out))

for deg in [float(a) for a in sys.argv[1:]] or [45.0]:
    a = np.radians(deg)
    print(f"\ncone half-angle {deg:g} deg   [degree s, and in brackets cos(pi(s+1/2)): 0 means no late echo]")
    for m in range(0, 4):
        print(f" winds round the axis m = {m}")
        row("interior", modes(1e-9 if m == 0 else 0.0, a, m, 'A', 'N'))
        row("exterior/N-top", modes(a, np.pi / 2, m, 'N', 'N'))
        row("exterior/D-top", modes(a, np.pi / 2, m, 'N', 'D'))
