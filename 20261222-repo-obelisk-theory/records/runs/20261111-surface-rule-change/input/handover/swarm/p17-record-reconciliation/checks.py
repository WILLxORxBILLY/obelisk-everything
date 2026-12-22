"""p17 record reconciliation: the small computations the mapping relies on.

Run:  cd <this folder>; PYTHONDONTWRITEBYTECODE=1 /Users/will/Developer/obelisk/package/.venv/bin/python checks.py
Every number quoted in RESULT.md under [COMPUTED] comes from the output of this script (checks_out.txt).
Coordinates: height h in [0,1], axis distance r >= 0; surface r = 1 - h; depth D = 1 - h.
"""
import numpy as np

rng = np.random.default_rng(17)
out = []
def say(*a):
    s = " ".join(str(x) for x in a)
    print(s); out.append(s)

# ---------------------------------------------------------------- S3 cast geometry
say("== S3: cast geometry under W1 (half-plane through the axis)")
bad = 0
N = 100000
r = rng.uniform(0, 1, N); h = rng.uniform(0, 1, N)
outside = r >= 1 - h
r, h = r[outside], h[outside]
down_land = 1 - r            # height where the vertical drop meets r = 1 - h
across_land_r = 1 - h        # axis distance where the horizontal arm meets the surface
d_down = h - down_land
d_across = r - across_land_r
say("max |down arm - across arm| over", len(r), "outside places with r<=1:", np.max(np.abs(d_down - d_across)))
say("max |arm - (r+h-1)|:", np.max(np.abs(d_down - (r + h - 1))))
say("min down-landing height (must be >= 0 when r <= 1):", down_land.min())
# cases where an arm lands on nothing (enumerated, not legislated)
for (rr, hh, tag) in [(1.3, 0.5, "r>1 (beyond base rim)"), (0.2, 0.3, "inside the cone"),
                      (0.0, 0.99, "on the axis below A"), (1.0, 0.0, "base rim"), (0.7, 0.999, "near A height")]:
    down_ok = (rr <= 1) and (1 - rr <= hh)
    across_ok = (rr >= 1 - hh) and (hh <= 1)
    say(f"  place r={rr}, h={hh} [{tag}]: down arm meets surface={down_ok}, across arm (inward) meets surface={across_ok}")

# mirror reflection at the 45-degree surface: tangent (1,-1)/sqrt2, normal (1,1)/sqrt2 in (r,h)
n = np.array([1.0, 1.0]) / np.sqrt(2)
def refl(v):
    v = np.array(v, float); return v - 2 * (v @ n) * n
say("reflect 'down' (0,-1) ->", refl([0, -1]), " reflect 'across inward' (-1,0) ->", refl([-1, 0]))

# a surface point at height hs is lit by places with 1-r <= hs <= h; with r <= 1 that is
# the rectangle r in [1-hs, 1], h in [hs, 1)
say("feeding region of a surface point at height hs (law region r<=1):")
for hs in [0.0, 0.1, 0.25, 0.5, 0.75, 0.9, 1.0]:
    area_halfplane = hs * (1 - hs)
    area_weighted = (1 - (1 - hs) ** 2) / 2 * (1 - hs)   # weight r dr (circumference) per unit angle
    say(f"  hs={hs:4.2f}  half-plane area={area_halfplane:.4f}  r-weighted area={area_weighted:.4f}")
hs = np.linspace(0, 1, 100001)
w = (1 - (1 - hs) ** 2) / 2 * (1 - hs)
say("  r-weighted feeding area is largest at hs =", round(hs[np.argmax(w)], 4), "(exact 1 - 1/sqrt3 =", round(1 - 1/np.sqrt(3), 4), ")")

# ---------------------------------------------------------------- S4 / S5: two Lorentzian readings
say("== S4 vs S5: which directions are light-like")
tangent = np.array([1.0, -1.0])   # along the surface in (r,h)
down = np.array([0.0, -1.0]); across = np.array([-1.0, 0.0])
gA = np.array([[0, 0.5], [0.5, 0]])      # S4: ds^2 = dr dh (null directions = the two arms)
gB = np.array([[1, 0], [0, -1]])         # S5/WedgeLorentz: ds^2 = dr^2 - dD^2 = dr^2 - dh^2
for name, g in [("S4 metric dr*dh", gA), ("S5 metric dr^2-dh^2", gB)]:
    say(f"  {name}: surface tangent {tangent@g@tangent:+.2f}, down arm {down@g@down:+.2f}, across arm {across@g@across:+.2f}")
# lattice identity of S4 for f(i)+g(j)
f = rng.normal(size=12); gg = rng.normal(size=12)
phi = f[:, None] + gg[None, :]
res = phi[1:, 1:] - phi[1:, :-1] - phi[:-1, 1:] + phi[:-1, :-1]
say("  S4 lattice identity residual max for phi=f(i)+g(j):", np.max(np.abs(res)))

# ---------------------------------------------------------------- S5 two contributions
say("== S5: two surface contributions from A as null vectors (v, D), |v| = D")
for D1, D2, ang in [(0.3, 0.4, np.pi), (0.3, 0.4, np.pi/2), (0.3, 0.4, 0.0), (0.6, 0.7, np.pi)]:
    v1 = D1 * np.array([1, 0]); v2 = D2 * np.array([np.cos(ang), np.sin(ang)])
    E = D1 + D2; p = v1 + v2
    m2 = E**2 - p @ p
    say(f"  D1={D1} D2={D2} angle={ang:.3f}: m^2={m2:.4f}, 2D1D2(1-cos)={2*D1*D2*(1-np.cos(ang)):.4f}, "
        f"sum point height 1-(D1+D2)={1-E:+.2f} ({'inside the unit cone' if E<=1 and m2>1e-12 else ('on the surface' if abs(m2)<1e-12 else 'below the base: outside the drawn cone')})")

# ---------------------------------------------------------------- R13
say("== R13: s^2 = r^2 - D^2 = d (d + 2D), d = r - D")
r = rng.uniform(0, 3, 1000); D = rng.uniform(0, 1, 1000)
d = r - D
say("  max |r^2-D^2 - d(d+2D)|:", np.max(np.abs(r**2 - D**2 - d * (d + 2 * D))))

# ---------------------------------------------------------------- R7
say("== R7: lateral surface per unit height / volume per unit height of a slice")
for hh in [0.0, 0.5, 0.9, 0.99]:
    lat = 2 * np.pi * (1 - hh) * np.sqrt(2); vol = np.pi * (1 - hh) ** 2
    say(f"  h={hh}: ratio={lat/vol:.4f}  2*sqrt2/(1-h)={2*np.sqrt(2)/(1-hh):.4f}")

# ---------------------------------------------------------------- S8 vs DriftDiffusion reading (a)
say("== S8: a static field gives an equilibrium that is not uniform; a source plus an absorbing surface gives a current")
K = 8
x = np.arange(K); Phi = -x / K   # any static field on a chain
beta = 2.0
def rate(i, j):
    return np.exp(beta * (Phi[j] - Phi[i]) / 2)
Q = np.zeros((K, K))
for i in range(K - 1):
    Q[i, i+1] = rate(i, i+1); Q[i+1, i] = rate(i+1, i)
np.fill_diagonal(Q, -Q.sum(1))
evals, evecs = np.linalg.eig(Q.T)
pi = np.real(evecs[:, np.argmin(np.abs(evals))]); pi = pi / pi.sum()
J = [pi[i]*Q[i, i+1] - pi[i+1]*Q[i+1, i] for i in range(K-1)]
say("  closed chain with field: stationary share min/max =", round(pi.min(), 4), round(pi.max(), 4),
    "; max |net current| =", f"{max(abs(np.array(J))):.2e}", "(detailed balance: equilibrium, not uniform)")
# open chain: place K-1 receives a steady supply s, place 0 is next to the surface and loses (absorbs) at rate a
s, a = 1.0, 0.5
A = Q.copy(); A[0, 0] -= a
b = np.zeros(K); b[K-1] = s
u = np.linalg.solve(A.T, -b)
Jo = [u[i]*Q[i, i+1] - u[i+1]*Q[i+1, i] for i in range(K-1)]
say("  open chain (supply at far end, absorption at the surface end): steady amounts", np.round(u, 3))
say("  net current on every link (toward the surface is negative):", np.round(Jo, 4), "; absorbed per step =", round(a*u[0], 4))

# ---------------------------------------------------------------- R1: the ceiling needs more than conservation
say("== R1: e = k*(rho*M e + b) on the half-plane slice grid; strips overlap matrix M")
Ng = 12
pts = [(i/Ng, j/Ng) for i in range(Ng+1) for j in range(Ng) if i + j >= Ng]   # outside, r <= 1, h < 1
def strip(p):
    return (1 - p[0], p[1])                # surface heights lit: [1-r, h]
M = np.zeros((len(pts), len(pts)))
for a_, p in enumerate(pts):
    lo1, hi1 = strip(p)
    for b_, q in enumerate(pts):
        lo2, hi2 = strip(q)
        M[a_, b_] = max(0.0, min(hi1, hi2) - max(lo1, lo2))
lam = max(np.real(np.linalg.eigvals(M)))
say("  places:", len(pts), " largest characteristic value of M:", round(lam, 4))
bb = np.ones(len(pts))
for k, rho in [(0.5/lam, 1.0), (2.0/lam, 1.0), (2.0/lam, 0.4)]:
    e = np.zeros(len(pts))
    for it in range(400):
        e = k * (rho * M @ e + bb)
    say(f"  k*rho*lam = {k*rho*lam:.2f}: emission after 400 steps max = {e.max():.3e}")

open("checks_out.txt", "w").write("\n".join(out) + "\n")

# ---------------------------------------------------------------- S3: what mirror reflection returns to a place
say("== S3: under mirror reflection, where does light reaching place (r,h) come from?")
def mirror_sources(r, h, n=2001):
    """Scan surface points (a, 1-a). Incoming 'down' light reflects to 'out' along height 1-a, r>=a;
    incoming 'across inward' light reflects to 'up' along axis distance a, height >= 1-a."""
    hits = []
    for a in np.linspace(0, 1, n):
        if abs((1 - a) - h) < 1e-9 and r >= a:   # reflected-out ray passes through the place
            hits.append(("down-light reflected out, surface height", round(1 - a, 4)))
        if abs(a - r) < 1e-9 and h >= 1 - a:     # reflected-up ray passes through the place
            hits.append(("across-light reflected up, surface height", round(1 - a, 4)))
    return hits
for (rr, hh) in [(0.75, 0.5), (0.9, 0.6), (0.5, 0.5)]:
    say(f"  place r={rr} h={hh}: strip lit = heights [{1-rr:.2f}, {hh:.2f}]; mirror returns from", mirror_sources(rr, hh))
open("checks_out.txt", "w").write("\n".join(out) + "\n")
