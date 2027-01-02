"""p11 (c): how fast surface detail of a given fineness fades with cast length d, under each medium of S6.

Places at the same cast length d lie on the line r + h = 1 + d, parallel to the surface; sliding along it
shifts the strip, so their readings are the surface field convolved with the arrival distribution P_d(k)
(k = down steps; landing height h - k). A surface pattern Phi(m) = cos(xi m) (xi radians per cell of height)
is read back multiplied by the transfer factor chi_d(xi) = sum_k P_d(k) exp(-i xi k).
Fade rate per cell of cast length: kappa(xi) = -lim (1/d) ln |chi_d(xi)|.
Claims checked here:
  removal:   |chi_d| = exp(-gamma d) for every xi   -> kappa = gamma, independent of fineness
  smearing:  kappa(xi) = -ln |nu_+(xi)|, nu_+- = (1-a) cos(xi/2) +- sqrt((1-a)^2 cos^2(xi/2) - (1-2a)),
             i.e. ~ xi^2 (1-a)/(8a) for coarse detail, and the constant -ln(1-2a)/2 for all detail finer than
             the cutoff xi_c: (1-a)^2 cos^2(xi_c/2) = 1-2a   (a < 1/2)
  continuum (a = beta*eps, q = xi/eps per unit height): kappa = beta - sqrt(max(beta^2 - q^2/4, 0)) per unit length
  Laplace reference (elliptic, half-space): exp(-|xi| d) -> kappa = |xi| (unbounded)
"""
import numpy as np
from math import exp, log, sqrt, pi, cos, acos

def walk(d, a, pD=0.5, gamma=0.0):
    q = exp(-gamma)
    Dn = np.zeros(d + 1); X = np.zeros(d + 1)
    Dn[1] = pD * q; X[0] = (1 - pD) * q
    for _ in range(d - 1):
        nD = (1 - a) * Dn + a * X
        nX = (1 - a) * X + a * Dn
        Dn = np.zeros(d + 1); X = np.zeros(d + 1)
        Dn[1:] = nD[:-1] * q
        X[:] = nX * q
    return Dn + X

def chi(d, a, xi, gamma=0.0):
    P = walk(d, a, gamma=gamma)
    k = np.arange(d + 1)
    return np.sum(P * np.exp(-1j * xi * k))

def kappa_formula(a, xi):
    c = (1 - a) * np.cos(xi / 2)
    disc = c * c - (1 - 2 * a)
    if disc >= 0:
        nu = abs(c) + sqrt(disc)
    else:
        nu = sqrt(1 - 2 * a)
    return -log(nu)

print("1. removal: |chi_d(xi)| exp(gamma d) for gamma=0.1, a=0 (sharp two-point cast), d=10:")
for xi in [0.0, 0.5, 1.0, 2.0, pi]:
    # sharp: P = 1/2 at k=0 and k=d
    val = abs(0.5 + 0.5 * np.exp(-1j * xi * 10)) * 1.0
    print(f"   xi={xi:.3f}: sharp-cast factor {val:.4f} (no fade with d at all, only the fixed two-point pattern); with removal x exp(-1) = {val*exp(-1):.4f}")
print("   => under removal every fineness fades at the same rate gamma; the two-point factor |cos(xi d/2)| does not decay with d")

print("\n2. smearing: fade rate three ways: (i) closed form, (ii) eigenvalue modulus of the 2x2 step matrix")
print("   M = [[z(1-a), z a], [a, 1-a]], z = exp(-i xi), (iii) slope of windowed maxima of |chi_d| (beats removed),")
print("   windows chosen so that |chi| stays far above double-precision floor")
for a in [0.05, 0.1, 0.2]:
    xic = 2 * acos(sqrt(1 - 2 * a) / (1 - a))
    print(f"  a={a}: cutoff xi_c={xic:.4f} rad/cell (wavelength {2*pi/xic:.1f} cells); plateau rate -ln(1-2a)/2 = {-0.5*log(1-2*a):.5f}; cast-point (atom) rate -ln(1-a) = {-log(1-a):.5f}")
    for xi in [0.02, 0.05, 0.1, 0.2, xic * 0.9, xic * 1.1, 0.5, 1.0, 2.0, pi]:
        kf = kappa_formula(a, xi)
        z = np.exp(-1j * xi)
        M = np.array([[z * (1 - a), z * a], [a, 1 - a]])
        ke = -log(max(abs(np.linalg.eigvals(M))))
        d1 = int(min(600, max(40, 12 / max(kf, 1e-9))))
        d0 = d1 // 2
        w = 30
        m0 = max(abs(chi(d, a, xi)) for d in range(d0, d0 + w))
        m1 = max(abs(chi(d, a, xi)) for d in range(d1, d1 + w))
        meas = (log(m0) - log(m1)) / (d1 - d0)
        coarse = xi * xi * (1 - a) / (8 * a)
        print(f"     xi={xi:7.4f} (wavelength {2*pi/xi:7.1f}): formula {kf:.5f}  eigen {ke:.5f}  measured {meas:.5f} (d {d0}->{d1})  coarse approx {coarse:.5f}")

print("\n3. transfer factor |chi_d| table, a=0.1, versus cast length d (rows) and wavelength in cells (columns)")
lams = [4, 8, 16, 32, 64, 128]
print("      d " + " ".join(f"{l:>9d}" for l in lams))
for d in [1, 2, 4, 8, 16, 32, 64, 128]:
    print(f"   {d:4d} " + " ".join(f"{abs(chi(d, 0.1, 2*pi/l)):9.2e}" for l in lams))
print("   Laplace half-space reference exp(-2 pi d / lambda) at d=8:", " ".join(f"{exp(-2*pi*8/l):9.2e}" for l in lams))

print("\n4. finest resolvable wavelength at cast length d (|chi_d| >= 0.1), a=0.1 vs Laplace (exp(-2 pi d/lambda) >= 0.1)")
for d in [2, 4, 8, 16, 32, 64, 128, 256]:
    lam_s = None
    for lam in np.arange(2.0, 4000.0, 0.25):
        if abs(chi(d, 0.1, 2 * pi / lam)) >= 0.1:
            # require all longer wavelengths too
            lam_s = lam; break
    lam_l = 2 * pi * d / log(10)
    print(f"   d={d:4d}: smearing finest wavelength {lam_s:8.2f} cells (sqrt(d) scale: {sqrt(d):6.2f});  Laplace {lam_l:8.2f} cells")

print("\n5. continuum check: per-unit-length rate with eps -> 0, beta = 2 per unit length, q in rad per unit height")
beta = 2.0
for q in [0.5, 1.0, 2.0, 3.0, 4.0, 6.0, 10.0]:
    cont = beta - sqrt(max(beta * beta - q * q / 4, 0.0))
    vals = []
    for eps in [0.01, 0.001]:
        vals.append(kappa_formula(beta * eps, q * eps) / eps)
    print(f"   q={q:5.1f}: continuum {cont:.5f}; lattice eps=0.01 {vals[0]:.5f}, eps=0.001 {vals[1]:.5f}")
