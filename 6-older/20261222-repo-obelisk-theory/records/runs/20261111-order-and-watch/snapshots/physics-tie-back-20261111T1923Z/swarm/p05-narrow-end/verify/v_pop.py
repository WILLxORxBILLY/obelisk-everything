"""Independent check of the population numbers for S3 and S3 + removal (population.py).
Method: (a) closed-form integrals (no quadrature) for T(h'); (b) Monte Carlo of places with the
S3 cast applied directly and histogrammed. Also the per-place cap fraction by departure bin at R=2
(the table population.py printed but RESULT.md did not discuss), with the height mix of each bin.
Run: cd verify; PYTHONDONTWRITEBYTECODE=1 <venv python> v_pop.py
"""
import numpy as np

rng = np.random.default_rng(99)
NB = 20
EDGES = np.linspace(0, 1, NB + 1)
MID = 0.5 * (EDGES[:-1] + EDGES[1:])


def T_closed(D, R, g):
    """Per unit height arrival at depth D: across from places at that height (r in [D,R], departure
    r - D), plus down from places at r = D (h from h' to 1, departure s in [0, D])."""
    if g == 0:
        return np.pi * (R**2 - D**2) / 2 + np.pi * D**2
    L = R - D
    # int_D^R r e^{-g(r-D)} dr = int_0^L (D+u) e^{-gu} du
    I = D * (1 - np.exp(-g * L)) / g + (1 - np.exp(-g * L) * (1 + g * L)) / g**2
    across = np.pi * I
    down = np.pi * D * (1 - np.exp(-g * D)) / g
    return across + down


for R in (1.0, 2.0):
    print(f"R={R}")
    for g in (0.0, 2.0, 5.0):
        D = 1 - MID
        pa = T_closed(D, R, g) / (2 * np.pi * D)
        cap = sum(T_closed(1 - z, R, g) for z in MID[MID >= 0.9]) * 0.05
        print(f"  gamma={g}: top/mid {pa[-1]/pa[NB//2]:.3f}  second/mid {pa[-2]/pa[NB//2]:.3f}"
              f"  base/mid {pa[0]/pa[NB//2]:.3f}  cap total (midpoint rule) {cap:.4f}")

# Monte Carlo S3, R = 1
m = 4_000_000
R = 1.0
r = R * np.sqrt(rng.uniform(0, 1, 3 * m)); h = rng.uniform(0, 1, 3 * m)
k = r > 1 - h
r, h = r[k][:m], h[k][:m]
vol = np.pi * R**2 - np.pi / 3
w = vol / m
zacross = h
zdown = np.where(r <= 1, 1 - r, np.nan)
T = np.zeros(NB)
for z in (zacross, zdown):
    ok = ~np.isnan(z)
    T += 0.5 * w * np.histogram(z[ok], EDGES)[0] / 0.05
pa = T / (2 * np.pi * (1 - MID))
print(f"MC S3 R=1: top/mid {pa[-1]/pa[NB//2]:.3f} (bin average; closed form at midpoint 15.51)")
print("  exact bin-average of per-area for top bin [0.95,1]: total/area =",
      f"{(np.pi/2*(R**2*0.05 + 0.05**3/3))/(np.pi*0.05**2) / ((1+0.475**2)/(4*0.475)):.3f} relative to mid-bin midpoint")

# cap fraction by departure bin, R = 2, S3: show height mix
R = 2.0
r = R * np.sqrt(rng.uniform(0, 1, 3 * m)); h = rng.uniform(0, 1, 3 * m)
k = r > 1 - h
r, h = r[k][:m], h[k][:m]
d = r + h - 1
incap = 0.5 * (h >= 0.9) + 0.5 * (r <= 0.1)
print("\nS3, R=2: departure bin -> mean cap fraction, share of places with h >= 0.9")
for a, b in [(0, .1), (.1, .25), (.25, .5), (.5, 1.0), (1.0, 2.0)]:
    s = (d >= a) & (d < b)
    print(f"  [{a:.2f},{b:.2f}): {incap[s].mean():.5f}   share h>=0.9: {(h[s] >= 0.9).mean():.4f}")
print("same, only places with r <= 1 (no cut-off effect from the edge R):")
for a, b in [(0, .1), (.1, .25), (.25, .5), (.5, 1.0)]:
    s = (d >= a) & (d < b) & (r <= 1)
    print(f"  [{a:.2f},{b:.2f}): {incap[s].mean():.5f}   share h>=0.9: {(h[s] >= 0.9).mean():.4f}")
