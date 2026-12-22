"""Fourier-duality and telegraph checks (agent-written, package p03).

Emission picture: meridian plane (r, h), casts null for eta = 2 dr dh, wave law phi_rh = 0.
(tau, xi) = (r + h - 1, h - r): tau is the cast length d, xi runs along the surface.

Run:  cd <this folder>; PYTHONDONTWRITEBYTECODE=1 <venv python> fourier_telegraph.py
"""
import numpy as np

rng = np.random.default_rng(7)
out = []


def say(*a):
    s = " ".join(str(x) for x in a)
    print(s)
    out.append(s)


# 1. spectral support of F(r)+G(h) on a periodic grid: only on the axes k_r = 0 or k_h = 0
n = 128
F = rng.normal(size=n)
Gv = rng.normal(size=n)
phi = F[:, None] + Gv[None, :]
P = np.abs(np.fft.fft2(phi)) ** 2
axes = np.zeros_like(P, bool)
axes[0, :] = True
axes[:, 0] = True
say("1. F(r)+G(h): spectral power off the axes {k_r=0 or k_h=0} / total =", f"{P[~axes].sum() / P.sum():.2e}")

# 2. massive plane-wave family: k_r k_h = m^2/4  <=>  E^2 - p^2 = m^2 with E = k_r+k_h, p = k_r-k_h
m = 1.3
kr = rng.uniform(0.1, 5, 1000)
kh = m * m / 4 / kr
E, p = kr + kh, kr - kh
say("2. on k_r k_h = m^2/4: max |E^2 - p^2 - m^2| =", f"{np.abs(E**2 - p**2 - m*m).max():.1e}",
    "; all E > |p| (inside the frequency cone):", bool(np.all(E > np.abs(p))))

# 3. telegraph equation T(u_tt - u_xx) + u_t = 0 (speed 1).  Causal Green function transform
# Gt(w,k) = 1 / (T (k^2 - w^2) - i w).  Spectral weight inside |w|>|k| vs outside |w|<|k|,
# in the box |w|,|k| <= K, excluding a disc of radius 0.05 around the origin.
K = 20.0
g = np.linspace(-K, K, 2001)
W, Kk = np.meshgrid(g, g, indexing="ij")
for cut in (0.05, 0.5):
    mask = (W ** 2 + Kk ** 2) > cut ** 2
    for T in (0.5, 2.0, 8.0, 32.0):
        dens = np.zeros_like(W)
        dens[mask] = 1.0 / ((T * (Kk[mask] ** 2 - W[mask] ** 2)) ** 2 + W[mask] ** 2)
        inside = dens[mask & (np.abs(W) > np.abs(Kk))].sum()
        outside = dens[mask & (np.abs(W) < np.abs(Kk))].sum()
        ondiag = dens[mask & (np.abs(W) == np.abs(Kk))].sum()
        near = dens[mask & (np.abs(np.abs(W) - np.abs(Kk)) < 0.2)].sum()
        tot = dens[mask].sum()
        say(f"3. telegraph T={T:5.1f}, origin cut {cut}: weight strictly inside {inside/tot:.3f},"
            f" strictly outside {outside/tot:.3f}, on grid diagonal {ondiag/tot:.3f},"
            f" within 0.2 of the cone {near/tot:.3f}; min density in box {dens[mask].min():.2e} (> 0)")

# 4. discrete two-cast persistent walk: per step move +-1 along the surface, switch with chance a.
# Fourier matrix M(k) = diag(e^{-ik}, e^{ik}) [[1-a, a], [a, 1-a]].
ks = np.linspace(-np.pi, np.pi, 4001)
for a in (0.0, 0.05, 0.2):
    lam_mod_max, k0_ok, spacelike_ok, n_real = 0.0, True, True, 0
    for k in ks:
        Mk = np.diag([np.exp(-1j * k), np.exp(1j * k)]) @ np.array([[1 - a, a], [a, 1 - a]])
        lam = np.linalg.eigvals(Mk)
        if abs(k) > 1e-9:
            lam_mod_max = max(lam_mod_max, np.abs(lam).max())
        if a > 0:
            # remove the common decay envelope sqrt(det) = sqrt(1-2a); cos Omega = (1-a) cos k / sqrt(1-2a)
            c = (1 - a) * np.cos(k) / np.sqrt(1 - 2 * a)
            if abs(c) <= 1:
                n_real += 1
                Om = np.arccos(c)
                kk = min(abs(k), np.pi - abs(k))   # distance to the nearest on-cone frequency
                Om_ = min(Om, np.pi - Om)
                spacelike_ok &= Om_ <= kk + 1e-12
    say(f"4. walk a={a}: max |eigenvalue| for k != 0 = {lam_mod_max:.6f};"
        + (f" envelope-removed real frequencies satisfy |Omega| <= |k| (space-like): {spacelike_ok}"
           f" on {n_real} of {len(ks)} k-values (rest overdamped)" if a > 0 else " (a=0: |eigenvalue|=1, on the cone)"))
    if a > 0:
        Tcont = 1 / (2 * a)
        k = 1.0
        c = (1 - a) * np.cos(k) / np.sqrt(1 - 2 * a)
        Om = np.arccos(c)
        say(f"   a={a}: at k=1, Omega^2 = {Om**2:.5f}; continuum k^2 - 1/(4T^2) with T=1/(2a) = {k*k - 1/(4*Tcont**2):.5f}")

# 5. position space: walk landing distribution is zero outside |x| <= tau (the lit strip)
a = 0.1
tau = 30
size = 2 * tau + 3
R = np.zeros(size)
Lf = np.zeros(size)
c0 = tau + 1
R[c0] = 0.5
Lf[c0] = 0.5
for _ in range(tau):
    R2 = np.zeros(size)
    L2 = np.zeros(size)
    R2[1:] = ((1 - a) * R + a * Lf)[:-1]
    L2[:-1] = ((1 - a) * Lf + a * R)[1:]
    R, Lf = R2, L2
tot = R + Lf
x = np.arange(size) - c0
say(f"5. walk a={a}, tau={tau}: mass outside |x|<=tau = {tot[np.abs(x) > tau].sum():.1e};"
    f" total = {tot.sum():.12f}; mass on the two ends = {tot[np.abs(x) == tau].sum():.4f}"
    f" (= (1-a)^(tau-1) = {(1-a)**(tau-1):.4f}, start split half/half)")

with open("fourier_telegraph.out", "w") as fh:
    fh.write("\n".join(out) + "\n")
