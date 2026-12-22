"""j3-tensions: arrival per unit true surface area near A, for a uniform population of places.

Reconciles p05 N6(iii) ('all places together concentrate toward A like (R^2 + D^2)/(4D)' under the
sharp two-arm cast) with p17 R3 ('the region feeding a surface point shrinks to nothing at A') and
section 3's 'a small area concentrates energy' (T5).

Population: places uniform per unit volume (ring weight r), heights 0 <= h < 1, outside the cone
1 - h < r <= R, each emitting one unit, no medium loss. Surface area per unit height: 2 pi sqrt2 (1-t).
Readings of where a place's unit lands (all enumerated, none adopted):
  TWO-ARM : half at height h (across arm, always on the cone for h < 1), half at height 1 - r
            (down arm; lands only if r <= 1; for r > 1 it is not counted: landing-on-nothing case
            enumerated, not legislated).
  STRIP-a : spread uniformly (per unit height) over the strip [1 - r, h]; part below height 0
            not counted (case a of p04 E5).
  STRIP-b : spread uniformly over the part of the strip on the cone, [max(0, 1-r), h]
            (renormalised; another enumerated case).
Density at height t = (amount landing per unit height at t) / (2 pi sqrt2 (1 - t)).
Also: p17's feeding count = number (ring-weighted) of places whose strip covers t with both arms
landing (r <= 1), per unit area.

Run: cd <this folder>; PYTHONDONTWRITEBYTECODE=1 /Users/will/Developer/obelisk/package/.venv/bin/python j3_narrow_end.py
"""
import numpy as np
from scipy import integrate

SQ2 = np.sqrt(2.0)


def area_per_height(t):
    return 2 * np.pi * SQ2 * (1 - t)


def two_arm(t, R):
    D = 1 - t
    across = 2 * np.pi * 0.5 * (R ** 2 - D ** 2) / 2      # places at height t, r in (D, R], ring 2 pi r
    down = 2 * np.pi * 0.5 * D * (1 - t)                    # places at r = D (<= 1), h in [t, 1)
    return (across + down) / area_per_height(t)


def strip(t, R, mode):
    # integrate over places (r, h) whose strip covers height t: h >= t and 1 - r <= t
    def f(r, h):
        d = r + h - 1
        if mode == "a":
            L = d
        else:
            L = h - max(0.0, 1 - r)
        return 2 * np.pi * r / L
    val, err = integrate.dblquad(lambda r, h: f(r, h), t, 1.0, lambda h: max(1 - t, 1 - h + 1e-12), lambda h: R,
                                 epsabs=1e-10, epsrel=1e-8)
    return val / area_per_height(t)


def feeding(t):
    # ring-weighted area of places with 1 - t <= r <= 1, t <= h < 1  (p17 R3 rectangle), per unit area
    val = 2 * np.pi * (1 - (1 - t) ** 2) / 2 * (1 - t)
    return val / area_per_height(t)


ts = [0.1, 0.3, 0.5, 0.7, 0.9, 0.97, 0.99, 0.999]
for R in (1.0, 2.0):
    print(f"R = {R}")
    print("   t      two-arm    strip-a    strip-b    feeding(p17, per area)")
    for t in ts:
        print(f"  {t:5.3f}  {two_arm(t, R):9.4f}  {strip(t, R, 'a'):9.4f}  {strip(t, R, 'b'):9.4f}  {feeding(t):9.4f}")
    # limits at A
    print("  limit t->1: two-arm diverges like R^2/(4 sqrt2 (1-t)) ->", "%.4f x 1/(1-t)" % (R ** 2 / (4 * SQ2)))
# analytic limit of strip-a at A for R: density -> (1/(2 pi sqrt2)) * 2 pi * int_{r>0}^{R} r/r dr * (1-t)/(1-t)
for R in (1.0, 2.0):
    print(f"strip-a analytic limit at A for R = {R}: R/sqrt2 = {R / SQ2:.4f}")
