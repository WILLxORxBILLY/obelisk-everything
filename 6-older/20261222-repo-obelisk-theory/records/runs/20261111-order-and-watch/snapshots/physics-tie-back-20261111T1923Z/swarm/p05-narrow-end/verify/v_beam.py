"""Independent check of the spreading-beam numbers (beam.py), by SURFACE integration instead of
ray sampling: for each surface element s of the cone r = 1 - z (0 <= z <= 1) we add
  (1/2)/Omega * [angle(s - x, arm) <= beta] * [s visible from x] * cos(incidence) dA / |s - x|^2,
which is the energy a uniform-in-solid-angle pencil of half-angle beta deposits on dA.
Visibility: the solid cone is convex, so s is seen from x iff n(s).(x - s) > 0 (outward normal n).
No random numbers are used. The iso-return departure is found by root finding (brentq), not on a
grid, so the log-log slope is free of grid error.
Run: cd verify; PYTHONDONTWRITEBYTECODE=1 <venv python> v_beam.py
"""
import numpy as np
from scipy.optimize import brentq

S2 = np.sqrt(2.0)


def deposit(x, arm, beta, zlo, zhi, nz=2400, nphi=2400, phimax=np.pi):
    """Fraction of the WHOLE emission (both arms, this arm carrying 1/2) landing on the surface
    strip zlo <= z <= zhi, |phi| <= phimax, from arm 'arm' (unit vector)."""
    Om = 2 * np.pi * (1 - np.cos(beta))
    cb = np.cos(beta)
    zs = zlo + (np.arange(nz) + 0.5) * (zhi - zlo) / nz
    dz = (zhi - zlo) / nz
    ph = -phimax + (np.arange(nphi) + 0.5) * 2 * phimax / nphi
    dph = 2 * phimax / nphi
    tot = 0.0
    for i0 in range(0, nz, 200):
        Z = zs[i0:i0 + 200][:, None]
        rho = 1 - Z
        sx, sy, sz = rho * np.cos(ph), rho * np.sin(ph), Z + 0 * ph
        vx, vy, vz = sx - x[0], sy - x[1], sz - x[2]
        L = np.sqrt(vx**2 + vy**2 + vz**2)
        cosang = (vx * arm[0] + vy * arm[1] + vz * arm[2]) / L
        # outward unit normal of r + z = 1: (cos ph, sin ph, 1)/sqrt2
        nx, ny, nzz = np.cos(ph) / S2, np.sin(ph) / S2, 1 / S2 + 0 * Z
        cosinc = -(vx * nx + vy * ny + vz * nzz) / L          # n.(x - s)/|x - s|
        dA = S2 * rho * dz * dph
        val = np.where((cosang >= cb) & (cosinc > 0), cosinc * dA / L**2, 0.0)
        tot += 0.5 / Om * val.sum()
    return tot


def cap_fraction(r, h, beta, eps):
    x = np.array([r, 0.0, h])
    across = deposit(x, (-1, 0, 0), beta, 1 - eps, 1.0, phimax=np.pi / 2)
    down = deposit(x, (0, 0, -1), beta, 1 - eps, 1.0)
    return across + down


print("== A. cap (depth 0.1) fraction, place at h = 0.97, r = 0.03 + d; surface integration ==")
print("   (beam.py values in brackets)")
ref = {(0.05, 0.5): 0.44813, (0.05, 1.0): 0.27920, (0.05, 2.0): 0.15505, (0.05, 4.0): 0.04028,
       (0.1, 0.2): 0.48759, (0.1, 0.5): 0.27468, (0.1, 1.0): 0.15990, (0.1, 2.0): 0.04098,
       (0.1, 4.0): 0.01005, (0.2, 0.1): 0.45521, (0.2, 0.2): 0.30065, (0.2, 0.5): 0.16779,
       (0.2, 1.0): 0.04145, (0.2, 2.0): 0.01026, (0.2, 4.0): 0.00260}
for (beta, d), v in ref.items():
    f = cap_fraction(0.03 + d, 0.97, beta, 0.1)
    print(f"beta={beta:4.2f} d={d:4.1f}: {f:.5f}  [{v:.5f}]  rel diff {(f-v)/v:+.3%}")


def band_return(h, d, beta, Delta):
    x = np.array([1 - h + d, 0.0, h])
    lo, hi = max(0, h - Delta / 2), min(1, h + Delta / 2)
    return (deposit(x, (-1, 0, 0), beta, lo, hi, nz=400, nphi=4000, phimax=np.pi / 2)
            + deposit(x, (0, 0, -1), beta, lo, hi, nz=400, nphi=4000))


print("\n== B. iso-return: departure d* landing R = 0.01 on the band of thickness 0.02 at the "
      "place's height h, beta = 0.1; root-found ==")
beta, Delta, R = 0.1, 0.02, 0.01
Om = 2 * np.pi * (1 - np.cos(beta))
rows = []
for h in (0.5, 0.7, 0.8, 0.9, 0.95, 0.98):
    f = lambda d: band_return(h, d, beta, Delta) - R
    ds = np.geomspace(0.05, 20, 25)
    vals = [f(d) for d in ds]
    j = max(i for i in range(len(ds) - 1) if vals[i] > 0 and vals[i + 1] <= 0)
    dstar = brentq(f, ds[j], ds[j + 1], xtol=1e-4)
    lstar = dstar + 1 - h
    pred = np.sqrt((1 - h) * Delta / (Om * R))      # Omega form; beam.py used pi beta^2
    rows.append((1 - h, dstar, lstar))
    print(f"h={h:4.2f}: d*={dstar:.4f}  l*=d*+(1-h)={lstar:.4f}  overspill pred (Omega)={pred:.4f}"
          f"  ratio {lstar/pred:.3f}")
rows = np.array(rows)
sl_l = np.polyfit(np.log(rows[:, 0]), np.log(rows[:, 2]), 1)[0]
sl_d = np.polyfit(np.log(rows[:, 0]), np.log(rows[:, 1]), 1)[0]
print(f"log-log slope of l* against 1-h: {sl_l:.4f};  of d* against 1-h: {sl_d:.4f}")
sl2 = np.polyfit(np.log(rows[:4, 0]), np.log(rows[:4, 2]), 1)[0]
print(f"slope over the four lowest heights only (1-h = 0.5..0.1): {sl2:.4f}")

print("\n== C. peak arrival per unit TRUE area at the near point s0 = (1-h, 0, h), analytic ==")
for d in (1.0, 3.0):
    print(f"d={d}: (1/2) cos45 /(Omega d^2) = {0.5/np.sqrt(2)/(Om*d*d):.4f}")

print("\n== D. crossover: departure at which the ACROSS arm stops landing whole (hit fraction of "
      "that arm = 0.9), against 1 - h, for beta = 0.05 and 0.1 ==")
for beta in (0.05, 0.1):
    out = []
    for h in (0.8, 0.9, 0.95, 0.98):
        def hit(d):
            x = np.array([1 - h + d, 0.0, h])
            return 2 * deposit(x, (-1, 0, 0), beta, 0.0, 1.0, nz=3000, nphi=3000, phimax=np.pi / 2) - 0.9
        ds = np.geomspace(0.01, 50, 40)
        vals = [hit(d) for d in ds]
        j = min(i for i in range(len(ds) - 1) if vals[i] > 0 and vals[i + 1] <= 0)
        dc = brentq(hit, ds[j], ds[j + 1], xtol=1e-4)
        out.append((1 - h, dc))
        print(f"beta={beta}: 1-h={1-h:.2f}  d_cross={dc:.4f}  d_cross*beta/(1-h)={dc*beta/(1-h):.3f}")
    o = np.array(out)
    print(f"  log-log slope of d_cross against 1-h: {np.polyfit(np.log(o[:,0]), np.log(o[:,1]), 1)[0]:.3f}")
