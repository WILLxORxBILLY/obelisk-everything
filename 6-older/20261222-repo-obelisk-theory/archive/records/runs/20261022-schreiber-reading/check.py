# SPDX-License-Identifier: MIT
"""Numeric checks for PACKET.md (tracker #15). Two independent methods for every number.

Run from the repo root with Python 3.9+; no third-party packages:

    python3 records/runs/20261022-schreiber-reading/check.py

Checks:
  C1  the 45-degree cone is self-dual: angle test vs sampled dual-cone test
  C2  the interior I(sigma) by the pairing formula equals the dual cone of the
      fan Cdir(sigma) cut to the cone: pairing formula vs generator test
  C3  the interior and the fan are blind to motion along a ray from A, the
      shadow and sector gaps are not: closed forms vs Monte Carlo
  C4  a bounded, strictly increasing normalization cannot be additive over
      consecutive windows: numeric witness for n(x) = x/(1+|x|)
  C5  "pieces": two cells on opposite sides of the cone have disjoint tents
      under shadow and under sector (two pieces), one tent inside the other
      at the same azimuth (one piece): section argument vs Monte Carlo
"""
from __future__ import annotations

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

from obelisk.geometry import Place, pairing_b  # noqa: E402
from obelisk.polar import (  # noqa: E402
    in_cone,
    in_sector_of,
    in_shadow_of,
    interior_share,
    monte_carlo_gap,
    sector_gap_one_cell,
    shadow_gap_one_cell,
)

rng = random.Random(20261022)
A = (0.0, 0.0, 1.0)


def from_a(p: Place) -> tuple[float, float, float]:
    """Vector from A to p, with the third coordinate the depth below A."""
    return (p.x, p.y, 1.0 - p.height)


def dot(u, v) -> float:
    return u[0] * v[0] + u[1] * v[1] + u[2] * v[2]


def cone_generators(n: int = 720) -> list[tuple[float, float, float]]:
    """Directions on the 45-degree cone's surface, which generate C as a convex cone."""
    return [(math.cos(2 * math.pi * k / n), math.sin(2 * math.pi * k / n), 1.0) for k in range(n)]


def random_place(rmax: float = 3.0) -> Place:
    while True:
        h = rng.uniform(0.0, 0.98)
        r = rng.uniform(0.0, rmax)
        if r > 1.0 - h:  # outside the cone (a cell)
            t = rng.uniform(0.0, 2 * math.pi)
            return Place(r * math.cos(t), r * math.sin(t), h)


def random_cone_point() -> Place:
    while True:
        h = rng.uniform(0.0, 1.0)
        x, y = rng.uniform(-1, 1), rng.uniform(-1, 1)
        q = Place(x, y, h)
        if in_cone(q):
            return q


# ---------------------------------------------------------------- C1
def c1() -> None:
    print("C1  self-duality of the 45-degree cone: direction u is in C* iff u is in C")
    gens = cone_generators()
    agree = 0
    total = 3000
    for _ in range(total):
        # random direction from A with downward component
        x, y, z = rng.gauss(0, 1), rng.gauss(0, 1), abs(rng.gauss(0, 1))
        tilt = math.atan2(math.hypot(x, y), z)
        in_c_by_angle = tilt <= math.pi / 4 + 1e-12            # method 1: the angle
        in_dual_by_gens = all(dot((x, y, z), g) >= -1e-12 for g in gens)  # method 2: the dual cone
        agree += in_c_by_angle == in_dual_by_gens
    print(f"    {agree}/{total} random directions agree between the two methods")
    # analytic: min over the surface ring of <u, g> is |u|*sqrt2*cos(tilt+45deg), zero exactly at tilt 45deg
    u = (math.sin(math.pi / 4), 0.0, math.cos(math.pi / 4))
    m = min(dot(u, g) for g in gens)
    print(f"    at tilt 45deg the minimum pairing with the ring is {m:.2e} (zero up to the ring's resolution)")


# ---------------------------------------------------------------- C2
def c2() -> None:
    print("C2  interior by the pairing formula == dual cone of the fan, cut to the cone")
    gens = cone_generators()
    agree = total = 0
    inside = 0
    for _ in range(300):
        cells = [random_place() for _ in range(rng.randint(1, 4))]
        cell_dirs = [from_a(p) for p in cells]
        for _ in range(40):
            q = random_cone_point()
            by_pairing = all(pairing_b(q, p) >= 0.0 for p in cells)                 # method 1
            v = from_a(q)
            by_dual = all(dot(v, g) >= -1e-12 for g in gens) and all(dot(v, d) >= 0.0 for d in cell_dirs)  # method 2
            agree += by_pairing == by_dual
            inside += by_pairing
            total += 1
    print(f"    {agree}/{total} (cone point, configuration) pairs agree; {inside} of them lie in I(sigma)")


# ---------------------------------------------------------------- C3
def c3() -> None:
    print("C3  a cell slides out along its ray from A: interior and fan unchanged, shadow and sector gaps change")
    p = Place(0.5, 0.0, 0.9)           # FINDINGS section 10.5 P'
    lam = 1.9                          # P'' = A + lam (P' - A)
    q = Place(lam * p.x, lam * p.y, 1.0 - lam * (1.0 - p.height))
    big_r = p.axis_distance / (1.0 - p.height)
    print(f"    P' = ({p.x}, 0, {p.height}),  P'' = ({q.x:.3f}, 0, {q.height:.3f}),  R = tan tilt = {big_r:.1f} for both")
    # interior share: closed form (polar.interior_share) and the pairing-based sampler
    i1, i2 = interior_share([p]), interior_share([q])
    gens = cone_generators(360)
    hits1 = hits2 = n = 0
    for _ in range(40000):
        c = random_cone_point()
        n += 1
        hits1 += pairing_b(c, p) < 0.0
        hits2 += pairing_b(c, q) < 0.0
    print(f"    interior share, closed form:   P' {i1:.4f}   P'' {i2:.4f}")
    print(f"    interior share, Monte Carlo:   P' {hits1/n:.4f}   P'' {hits2/n:.4f}   (carved fraction of the cone)")
    # shadow and sector: closed forms and Monte Carlo
    sh1, sh2 = shadow_gap_one_cell(p.height, big_r), shadow_gap_one_cell(q.height, big_r)
    s_p, s_q = math.hypot(p.axis_distance, 1 - p.height), math.hypot(q.axis_distance, 1 - q.height)
    se1, se2 = sector_gap_one_cell(big_r, s_p), sector_gap_one_cell(big_r, s_q)
    msh1, msh2 = monte_carlo_gap([p], "shadow", 60000, 1)[0], monte_carlo_gap([q], "shadow", 60000, 2)[0]
    mse1, mse2 = monte_carlo_gap([p], "sector", 60000, 3)[0], monte_carlo_gap([q], "sector", 60000, 4)[0]
    print(f"    shadow gap, closed form:       P' {sh1:.4f}   P'' {sh2:.4f}   ratio {sh2/sh1:.2f}")
    print(f"    shadow gap, Monte Carlo:       P' {msh1:.4f}   P'' {msh2:.4f}")
    print(f"    sector gap, closed form:       P' {se1:.4f}   P'' {se2:.4f}   ratio {se2/se1:.2f}  (lam^3 = {lam**3:.2f})")
    print(f"    sector gap, Monte Carlo:       P' {mse1:.4f}   P'' {mse2:.4f}")


# ---------------------------------------------------------------- C4
def c4() -> None:
    print("C4  bounded strictly increasing normalization is not additive over consecutive windows")
    n = lambda x: x / (1.0 + abs(x))  # noqa: E731  one admissible candidate, not a selection
    for a, b in [(0.1, 0.1), (0.5, 0.5), (1.0, -0.4), (2.0, 2.0)]:
        print(f"    raw changes {a:+.1f} then {b:+.1f}: n(a)+n(b) = {n(a)+n(b):+.4f},  n(a+b) = {n(a+b):+.4f}")
    print("    raw gap change telescopes exactly: (g1-g0)+(g2-g1) = g2-g0 for any g0,g1,g2 (identity)")


# ---------------------------------------------------------------- C5
def c5() -> None:
    print("C5  pieces: do two cells' tents overlap outside the cone?")
    q1 = Place(0.9, 0.0, 0.7)          # FINDINGS section 11.6 Q'
    cases = {
        "opposite azimuths (0 and 180 deg)": Place(-0.9, 0.0, 0.7),
        "60 deg apart": Place(0.9 * math.cos(math.pi / 3), 0.9 * math.sin(math.pi / 3), 0.7),
        "same azimuth, further out (0.95, 0, 0.81)": Place(0.95, 0.0, 0.81),
    }
    # method 1 (section argument, shadow): at every height the excess of conv(disk, point) over the disk
    # lies inside the wedge of azimuths within arccos(radius/distance) of the point's azimuth; two wedges
    # are disjoint iff the azimuth gap exceeds the sum of the two half-widths.
    for name, q2 in cases.items():
        overlap_sh = overlap_se = tot = 0
        for _ in range(60000):
            x = Place(rng.uniform(-2.0, 2.0), rng.uniform(-2.0, 2.0), rng.uniform(0.0, 1.0))
            if in_cone(x):
                continue
            tot += 1
            overlap_sh += in_shadow_of(x, q1) and in_shadow_of(x, q2)
            overlap_se += in_sector_of(x, q1) and in_sector_of(x, q2)
        # shadow section half-width at the cells' own height (the widest section of the excess)
        hw = math.degrees(math.acos((1.0 - q1.height) / q1.axis_distance))
        gap = math.degrees(abs(math.atan2(q2.y, q2.x) - math.atan2(q1.y, q1.x)))
        verdict = "disjoint wedges" if gap > 2 * hw else "wedges meet"
        print(f"    {name}: azimuth gap {gap:.0f} deg, shadow wedge half-width {hw:.1f} deg -> {verdict};"
              f" Monte Carlo overlap outside the cone: shadow {overlap_sh}/{tot}, sector {overlap_se}/{tot}")


if __name__ == "__main__":
    for f in (c1, c2, c3, c4, c5):
        f()
        print()
