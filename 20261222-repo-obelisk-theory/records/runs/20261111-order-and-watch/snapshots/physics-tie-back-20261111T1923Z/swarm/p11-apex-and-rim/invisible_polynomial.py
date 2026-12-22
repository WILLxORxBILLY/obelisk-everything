"""p11: an explicit invisible interior difference for the cone, and what it does at the apex and rim.

Elliptic carry-over (static Laplace law, the k = 0 case of the papers' Helmholtz setting):
interior source f inside the solid cone K = {r < 1 - h, 0 < h < 1}; field u solves Lap u = f in all space,
u -> 0 at infinity. A difference f = Lap v with v vanishing together with its normal derivative on the
whole boundary of K (lateral surface and base) produces exactly zero field outside K.
We build such v as exact polynomials (Fraction arithmetic), compute f = Lap v exactly, and evaluate f
at the apex, the rim, mid-lateral-surface, mid-base. Then we check numerically (ring quadrature) that
the outside field of f is zero while a comparable ordinary source is not.
"""
from fractions import Fraction as Fr
import numpy as np
from scipy.special import ellipk

# ---- tiny exact polynomial algebra in two variables (s, h): dict {(a, b): coeff} for s^a h^b
def pmul(p, q):
    out = {}
    for (a1, b1), c1 in p.items():
        for (a2, b2), c2 in q.items():
            k = (a1 + a2, b1 + b2); out[k] = out.get(k, 0) + c1 * c2
    return {k: c for k, c in out.items() if c != 0}
def padd(p, q, sq=1):
    out = dict(p)
    for k, c in q.items(): out[k] = out.get(k, 0) + sq * c
    return {k: c for k, c in out.items() if c != 0}
def pd(p, var):
    out = {}
    for (a, b), c in p.items():
        if var == 0 and a > 0: out[(a - 1, b)] = out.get((a - 1, b), 0) + a * c
        if var == 1 and b > 0: out[(a, b - 1)] = out.get((a, b - 1), 0) + b * c
    return out
def pdiv_s(p):  # divide by s; requires no s^0 terms
    assert all(a > 0 for (a, b) in p), "not divisible by s"
    return {(a - 1, b): c for (a, b), c in p.items()}
def pev(p, s, h):
    return sum(c * Fr(s) ** a * Fr(h) ** b for (a, b), c in p.items())
def pev_f(p, s, h):
    return sum(float(c) * s ** a * h ** b for (a, b), c in p.items())

ONE = {(0, 0): Fr(1)}
S = {(1, 0): Fr(1)}; H = {(0, 1): Fr(1)}
D = padd(ONE, H, -1)                          # 1 - h (depth below apex)
lat = padd(pmul(D, D), pmul(S, S), -1)        # (1-h)^2 - s^2 : zero on lateral surface s = 1-h

def lap3_axi(v):   # d_rr + (1/r) d_r + d_hh, variable s = r
    return padd(padd(pd(pd(v, 0), 0), pdiv_s(pd(v, 0))), pd(pd(v, 1), 1))
def lap2(v):       # d_xx + d_hh, variable s = x (meridian section, 2D wedge analogue)
    return padd(pd(pd(v, 0), 0), pd(pd(v, 1), 1))

cases = {
    "3D cone, base open (window = lateral + base): v = ((1-h)^2-r^2)^2 h^2": (pmul(pmul(lat, lat), pmul(H, H)), lap3_axi),
    "2D meridian triangle: v = ((1-h)^2-x^2)^2 h^2": (pmul(pmul(lat, lat), pmul(H, H)), lap2),
    "3D cone, window = lateral surface only (base not a window): v = ((1-h)^2-r^2)^2": (pmul(lat, lat), lap3_axi),
}
pts = {"apex (r=0,h=1)": (0, 1), "rim (r=1,h=0)": (1, 0), "mid-lateral (r=1/2,h=1/2)": (Fr(1, 2), Fr(1, 2)),
       "mid-base (r=1/2,h=0)": (Fr(1, 2), 0), "centre (r=0,h=1/2)": (0, Fr(1, 2)),
       "near apex on surface (r=1/10,h=9/10)": (Fr(1, 10), Fr(9, 10)),
       "near rim on surface (r=9/10,h=1/10)": (Fr(9, 10), Fr(1, 10)),
       "near rim on base (r=9/10,h=0)": (Fr(9, 10), 0)}
store = {}
for name, (v, lap) in cases.items():
    f = lap(v); store[name] = (v, f)
    print("==", name)
    # boundary checks: v and its gradient vanish on lateral surface (and base if h^2 factor)
    vs, vh = pd(v, 0), pd(v, 1)
    worst = max(abs(pev(q, Fr(1) - Fr(t, 20), Fr(t, 20))) for q in (v, vs, vh) for t in range(0, 21))
    print("  max |v|,|dv| on lateral surface (21 exact points):", worst)
    if (0, 0) not in v and all(b >= 2 for (a, b) in v):
        print("  v has factor h^2: v and dv/dh vanish on the base identically")
    for pn, (s, h) in pts.items():
        print(f"  f at {pn:40s} = {pev(f, s, h)}  (= {float(pev(f, s, h)):+.6f})")
    # how fast f -> 0 approaching the apex and the rim along the surface
    for t in [Fr(1, 10), Fr(1, 100), Fr(1, 1000)]:
        print(f"  along surface, distance t={float(t):g}: f near apex = {float(pev(f, t, 1 - t)):+.3e}, f near rim = {float(pev(f, 1 - t, t)):+.3e}")

# ---- numeric check that the 3D base-open example is invisible outside: Newtonian potential by ring quadrature
def potential(fpoly, R, Z, n=500):
    # u(x) = -(1/4pi) int f(y)/|x-y| dy ; ring of radius rho at height z, total weight f*2pi*rho drho dz
    hs = (np.arange(n) + 0.5) / n
    tot = 0.0
    for z in hs:
        rmax = 1 - z
        rho = (np.arange(n) + 0.5) / n * rmax
        dr = rmax / n
        fv = pev_f(fpoly, rho, z)
        den = (R + rho) ** 2 + (Z - z) ** 2
        m = 4 * R * rho / den
        ring = (2 / np.pi) * ellipk(m) / np.sqrt(den)   # = average of 1/|x-y| over the ring
        tot += np.sum(fv * 2 * np.pi * rho * ring) * dr / n
    return -tot / (4 * np.pi)

v3, f3 = store["3D cone, base open (window = lateral + base): v = ((1-h)^2-r^2)^2 h^2"]
absf = None
print("== outside field check (3D, base open)")
for (R, Z) in [(1.5, 0.5), (0.0, 1.6), (0.4, 1.2), (0.5, -0.6), (2.0, 2.0)]:
    u = potential(f3, R, Z)
    # comparison: same-size ordinary source = |f| (not invisible), computed with the same quadrature
    hs = None
    print(f"  point (r={R}, h={Z}): field of invisible f = {u:+.3e}", end="")
    uabs = potential({(0, 0): Fr(1)}, R, Z)
    print(f";  field of the uniform source f=1 = {uabs:+.3e}")
# normalisation for comparison: max |f| on the cone
grid = [(i / 50 * (1 - j / 50), j / 50) for i in range(51) for j in range(51)]
print("  max |f| over the cone (grid):", max(abs(pev_f(f3, s, h)) for s, h in grid))
