"""Frank-Kamenetskii (Gelfand) problem in the cone itself:  Laplacian(theta) + delta e^theta = 0 inside r < 1 - z, 0 < z < 1,
theta = 0 on the slanted surface (energy reaching the surface leaves); base z = 0 either
  (A) theta = 0 (base also lossy) or (B) d theta/dz = 0 (base insulated).
Axisymmetric 5-point finite differences on a staircase grid. The branch is followed by fixing max(theta) = m
(Keller-type normalised iteration: theta <- delta * G[e^theta], delta chosen each step so max = m), which also
reaches the upper branch; delta_c = max over m of delta(m). Length unit: base radius 1 = height 1.
Run: PYTHONDONTWRITEBYTECODE=1 <venv python> s7_fk_cone.py
"""
import numpy as np
import scipy.sparse as sp
import scipy.sparse.linalg as spla

def build(n, base):
    h = 1.0/n
    # unknowns at r_i = (i+0.5)h (cell-centred in r avoids r=0), z_j = j h
    pts = {}
    idx = []
    for j in range(0, n):
        z = j*h
        if base == "A" and j == 0:
            continue
        for i in range(n):
            r = (i+0.5)*h
            if r < 1 - z - 1e-12:
                pts[(i, j)] = len(idx); idx.append((i, j))
    N = len(idx)
    A = sp.lil_matrix((N, N))
    for k, (i, j) in enumerate(idx):
        r = (i+0.5)*h
        diag = 0.0
        # r-direction: (1/r) d/dr (r dtheta/dr)
        for di, rf in [(1, r+h/2), (-1, r-h/2)]:
            c = rf/(r*h*h)
            nb = (i+di, j)
            if di == -1 and i == 0:
                continue  # rf = 0: symmetry, no flux
            diag -= c
            if nb in pts: A[k, pts[nb]] += c
            # else Dirichlet 0 at surface
        for dj in [1, -1]:
            c = 1/(h*h)
            nb = (i, j+dj)
            if dj == -1 and j == 0:  # base, case B: Neumann via mirror
                A[k, k] += c; diag -= c
                continue
            diag -= c
            if nb in pts: A[k, pts[nb]] += c
        A[k, k] += diag
    return A.tocsc(), idx, h

def branch(n, base, ms):
    A, idx, h = build(n, base)
    lu = spla.splu(-A)
    out = []
    th = np.zeros(A.shape[0])
    for m in ms:
        for it in range(3000):
            v = lu.solve(np.exp(th))
            d = m/v.max()
            new = d*v
            if np.abs(new-th).max() < 1e-11:
                th = new; break
            th = 0.5*th + 0.5*new
        k = th.argmax(); i, j = idx[k]
        out.append((m, d, (i+0.5)*h, j*h))
    return out

for base in ["A", "B"]:
    for n in [40, 80]:
        ms = np.linspace(0.6, 2.4, 37)
        res = branch(n, base, ms)
        best = max(res, key=lambda t: t[1])
        print(f"base {base} ({'lossy' if base=='A' else 'insulated'}), n={n}: delta_c ~ {best[1]:.3f} at theta_max ~ {best[0]:.2f}; hottest point at r={best[2]:.3f}, height z={best[3]:.3f}")
print("reference: infinite cylinder of radius 1 has delta_c = 2 (Chambre 1952); sphere of radius 1 has 3.32")
