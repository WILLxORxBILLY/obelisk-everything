# SPDX-License-Identifier: MIT
"""Round 10 check.

Perplexity's worked value 0.19054 for p = (0.9, 0, 0.3) counts a below-floor piece (0.16057) that
the repo's slab excludes; its above-floor piece V_point = (r sin a - h a)/3 is the shadow one-cell
gap t E(R)/3. The structural claim worth checking: for theta <= beta(s) = 135° - arcsin(s/sqrt2)
the sector adds nothing above the floor beyond the tent, i.e. Sec(p) ⊆ conv(K ∪ {p}).

(1) V_point formula == shadow_gap_one_cell.  (2) typo in the displayed R formula vs the numbers.
(3) Sec(p) ⊆ T(p)? sampled over a grid of (s, tilt), compared with beta(s).
Run: python3 records/runs/20261022-pplx-triage/check_round_10.py
"""
import math
import os
import random
import sys
import types

HERE = os.path.dirname(os.path.abspath(__file__))
SRC = os.path.abspath(os.path.join(HERE, "..", "..", "..", "package", "src"))
pkg = types.ModuleType("obelisk")
pkg.__path__ = [os.path.join(SRC, "obelisk")]
sys.modules["obelisk"] = pkg
sys.path.insert(0, SRC)
from obelisk.geometry import Place  # noqa: E402
from obelisk.polar import _fan_tilt, _ray, in_shadow_of, in_cone, shadow_gap_one_cell  # noqa: E402

rng = random.Random(10)
SQRT2 = math.sqrt(2)

# (1)
r, h = 0.9, 0.7
a = math.acos(h / r)
v_point = (r * math.sin(a) - h * a) / 3
print(f"(1) V_point = {v_point:.13f}; shadow_gap_one_cell(0.3, 0.9/0.7) = {shadow_gap_one_cell(0.3, 0.9/0.7):.13f}")
print("    identical: (r sin a - h a)/3 with a = arccos(h/r) is t (sqrt(R^2-1) - arccos(1/R))/3, R = r/t")

# (2)
s2 = 1.3
R_disp = (1 - math.sqrt(1 - (s2 - 1) ** 2)) / 2
R_num = (s2 - math.sqrt(2 * s2 - s2 * s2)) / 2
print(f"(2) displayed R formula gives {R_disp:.6f}; the numbers quoted (R = 0.173030, T = 1.126970) solve R+T = s^2, R^2+T^2 = s^2,")
print(f"    i.e. R = (s^2 - s sqrt(2 - s^2))/2 = {R_num:.6f}: typo ('1' for 's^2') in the displayed formula; numbers consistent.")
frustum = math.pi / 3 * (1.12697 - 1) * (1 + 0.17303 + 0.17303 ** 2)
cap = math.pi / 3 * (math.sqrt(s2) - 1.12697) ** 2 * (2 * math.sqrt(s2) + 1.12697)
print(f"    below-floor piece recomputed: {frustum + cap:.6f} (paste: 0.160572). Irrelevant to the repo: it lies below the floor, inside the cone directions.")


# (3) Sec(p) ⊆ T(p)?
def beta(s):
    return 3 * math.pi / 4 - math.asin(s / SQRT2)


def frac_outside(p: Place, n=1500):
    ray = _ray(p)
    s = ray.s
    psi_p = math.atan2(p.y, p.x)
    out = tot = 0
    while tot < n:
        psi = psi_p + rng.uniform(-math.pi, math.pi)
        g = _fan_tilt(ray, psi)
        if g is None or g <= math.pi / 4:
            continue
        t = rng.uniform(math.pi / 4, g)
        rho = s * rng.random() ** (1 / 3)
        q = Place(rho * math.sin(t) * math.cos(psi), rho * math.sin(t) * math.sin(psi), 1 - rho * math.cos(t))
        if in_cone(q):
            continue
        tot += 1
        if not in_shadow_of(q, p):
            out += 1
    return out / tot


print("(3) fraction of sampled Sec(p) points (outside K) that lie outside the tent conv(K ∪ {p}):")
print(f"    {'s':>5s} {'tilt':>6s} {'beta(s)':>8s} {'regime':>8s} {'outside':>8s}")
for s in (0.5, 0.9, 1.14, 1.3, 1.4):
    b = math.degrees(beta(s))
    for tilt in (50, 60, 70, 80, 88):
        if s * math.cos(math.radians(tilt)) >= 1:
            continue
        p = Place(s * math.sin(math.radians(tilt)), 0.0, 1 - s * math.cos(math.radians(tilt)))
        if in_cone(p):
            continue
        f = frac_outside(p)
        print(f"    {s:5.2f} {tilt:6.0f} {b:8.1f} {'1' if tilt <= b else '2':>8s} {f:8.3f}")


# (3b) how far the sector pokes out of the tent where the fraction was nonzero
def tent_reach(p, d):
    lo, hi = 0.0, min(1.5, 1 / d[2] - 1e-9)
    for _ in range(40):
        m = (lo + hi) / 2
        if in_shadow_of(Place(m * d[0], m * d[1], 1 - m * d[2]), p):
            lo = m
        else:
            hi = m
    return lo


print("(3b) max over fan directions of (s - tent reach)/s, i.e. how far the sector pokes out of the tent:")
for s, tilt in [(0.9, 88), (1.14, 80), (1.14, 88), (1.3, 60), (1.3, 70), (1.4, 50)]:
    p = Place(s * math.sin(math.radians(tilt)), 0.0, 1 - s * math.cos(math.radians(tilt)))
    ray = _ray(p)
    worst, wdir = 0.0, None
    for _ in range(400):
        psi = rng.uniform(-math.pi, math.pi)
        g = _fan_tilt(ray, psi)
        if g is None or g <= math.pi / 4:
            continue
        t = rng.uniform(math.pi / 4, g)
        d = (math.sin(t) * math.cos(psi), math.sin(t) * math.sin(psi), math.cos(t))
        ex = (s - tent_reach(p, d)) / s
        if ex > worst:
            worst, wdir = ex, (math.degrees(t), math.degrees(psi))
    print(f"    s={s:.2f} tilt={tilt}: max relative excess {worst:.4f} at (tilt {wdir[0]:.1f}, az {wdir[1]:.1f})")
print("    so for the floor-clipped sector the 'sector inside the tent' region is smaller than theta <= beta(s);")
print("    the beta(s) boundary belongs to the unclipped hull with its below-floor cap.")
