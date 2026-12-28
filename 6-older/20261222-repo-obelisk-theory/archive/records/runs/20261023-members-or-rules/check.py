# SPDX-License-Identifier: MIT
"""Numbers for PACKET.md (members or rules). Two methods for every number.

  N1  the reach test: how far from A does one cell's region extend, per rule, against the
      cell's own distance s; shadow and Minkowski exceed s for cells nearer than sqrt2,
      sector never does.
  N2  the floor patch: area on the floor (height 0) outside the cone that one cell's region
      covers; shadow 0 (cell above the floor), Minkowski t*E*(2-t) closed form vs 2D Monte
      Carlo, sector 0 below sqrt2 and a clipped-polygon area above it vs 2D Monte Carlo.
  N3  the near-apex cell of tracker #10: shadow and sector gaps, closed form vs Monte Carlo,
      and their ratio.
  N4  the compatibility of outside with inside: random covered points never carve more of the
      interior than their coverer, for each rule (membership tests vs the pairing).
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
sys.path.insert(0, os.path.join(HERE, "..", "20261022-shadow-vs-minkowski"))

from obelisk.geometry import Place, pairing_b  # noqa: E402
from obelisk.polar import (  # noqa: E402
    in_cone, in_fan_of, in_sector_of, in_shadow_of, monte_carlo_gap,
    sector_gap_one_cell, shadow_gap_one_cell,
)
from verify import in_minkowski_of, hull, area, clip, disc  # noqa: E402

rng = random.Random(23)
SQRT2 = math.sqrt(2.0)


def s_of(c: Place) -> float:
    return math.hypot(c.axis_distance, 1.0 - c.height)


def e_fun(big_r: float) -> float:
    return math.sqrt(big_r * big_r - 1.0) - math.acos(1.0 / big_r)


def reach(member, p: Place, n: int = 40000) -> float:
    """Largest distance from A of a sampled point in W(p) outside the cone."""
    best = 0.0
    for _ in range(n):
        q = Place(rng.uniform(-4, 4), rng.uniform(-4, 4), rng.uniform(0, 1))
        if in_cone(q):
            continue
        if member(q, p):
            best = max(best, s_of(q))
    return best


def n1() -> None:
    print("N1  reach from A of one cell's region (sampled maximum), against the cell's own distance s")
    print("    cell                 s      shadow   minkowski   sector    rim of the cone is at sqrt2 = 1.414")
    for c in (Place(0.25, 0, 0.875), Place(0.8, 0, 0.8), Place(1.5, 0, 0.5), Place(3.0, 0, 0.5)):
        s = s_of(c)
        rs = reach(in_shadow_of, c)
        rm = reach(in_minkowski_of, c)
        rc = reach(in_sector_of, c)
        exact_sh = max(s, SQRT2)  # the tent reaches the rim; beyond sqrt2 the cell itself is farthest
        exact_mk = math.sqrt(c.axis_distance ** 2 + 1.0)  # straight below the cell on the floor, at least
        print(f"    ({c.x:4.2f},0,{c.height:5.3f})   {s:.3f}   {rs:.3f}    {rm:.3f}       {rc:.3f}"
              f"     exact: shadow {exact_sh:.3f}, minkowski >= {exact_mk:.3f} (point straight below on the floor), sector {s:.3f}")


def floor_patch_mc(member, p: Place, n: int, extent: float) -> tuple[float, float]:
    hits = 0
    for _ in range(n):
        q = Place(rng.uniform(-extent, extent), rng.uniform(-extent, extent), 0.0)
        if q.axis_distance <= 1.0:
            continue
        hits += member(q, p)
    a = (2 * extent) ** 2
    f = hits / n
    return a * f, a * math.sqrt(f * (1 - f) / n)


def n2() -> None:
    print("N2  floor patch: area on the floor outside the cone covered by one cell's region")
    for c in (Place(0.25, 0, 0.875), Place(3.0, 0, 0.5)):
        t = 1 - c.height
        big_r = c.axis_distance / t
        s = s_of(c)
        mk_closed = t * e_fun(big_r) * (2 - t)
        mk_mc, mk_e = floor_patch_mc(in_minkowski_of, c, 60000, 7.0)
        sh_mc, sh_e = floor_patch_mc(in_shadow_of, c, 60000, 7.0)
        if s > SQRT2:
            # sector floor trace: hull(unit disc, base projection of the cell) cut by the disc of radius sqrt(s^2-1)
            qstar = (big_r * c.x / c.axis_distance, big_r * c.y / c.axis_distance)
            fan_poly = hull(disc(0, 0, 1.0) + [qstar])
            ball_poly = disc(0, 0, math.sqrt(s * s - 1.0), 720)
            se_poly = area(clip(fan_poly, ball_poly)) - math.pi
        else:
            se_poly = 0.0
        se_mc, se_e = floor_patch_mc(in_sector_of, c, 60000, 7.0)
        print(f"    cell ({c.x},0,{c.height}), s = {s:.3f}: shadow MC {sh_mc:.4f} +- {sh_e:.4f} (exact 0 for a cell above the floor);"
              f" minkowski closed {mk_closed:.4f}, MC {mk_mc:.4f} +- {mk_e:.4f};"
              f" sector polygon {se_poly:.4f}, MC {se_mc:.4f} +- {se_e:.4f}")


def n3() -> None:
    print("N3  the near-apex cell p = (0.25, 0, 0.875) of tracker #10, s = 0.280, tilt R = 2")
    c = Place(0.25, 0, 0.875)
    t = 1 - c.height
    big_r = c.axis_distance / t
    s = s_of(c)
    sh, se = shadow_gap_one_cell(c.height, big_r), sector_gap_one_cell(big_r, s)
    mk = t * e_fun(big_r) * (3 - 3 * t + t * t) / 3
    sh_mc = monte_carlo_gap([c], "shadow", 200000, 5)
    se_mc = monte_carlo_gap([c], "sector", 200000, 6)
    print(f"    shadow {sh:.5f} (MC {sh_mc[0]:.4f} +- {sh_mc[1]:.4f})   sector {se:.5f} (MC {se_mc[0]:.5f} +- {se_mc[1]:.5f})   minkowski {mk:.5f}")
    print(f"    shadow / sector = {sh/se:.1f};  closed-form ratio t*E / (s^3 Omega) with s = t*sqrt(1+R^2): grows like 1/t^2 as the cell nears the apex's level")
    for tt in (0.2, 0.1, 0.05, 0.02):
        ss = tt * math.sqrt(1 + big_r ** 2)
        print(f"      t = {tt:.2f}: shadow {tt*e_fun(big_r)/3:.5f}  sector {sector_gap_one_cell(big_r, ss):.6f}  ratio {(tt*e_fun(big_r)/3)/sector_gap_one_cell(big_r, ss):.0f}")


def n4() -> None:
    print("N4  outside agrees with inside: a covered point never carves more of the interior than its coverer")
    gens = [(math.cos(2 * math.pi * k / 360), math.sin(2 * math.pi * k / 360), 1.0) for k in range(360)]
    for name, member in (("shadow", in_shadow_of), ("minkowski", in_minkowski_of), ("sector", in_sector_of)):
        ok = covered = 0
        for _ in range(400):
            p = Place(rng.uniform(-3, 3), rng.uniform(-3, 3), rng.uniform(0.05, 0.95))
            if in_cone(p):
                continue
            for _ in range(60):
                q = Place(rng.uniform(-3, 3), rng.uniform(-3, 3), rng.uniform(0, 1))
                if in_cone(q) or not member(q, p):
                    continue
                covered += 1
                # method 1: direction of q lies in p's fan (polar.in_fan_of)
                m1 = in_fan_of((q.x, q.y, 1 - q.height), p)
                # method 2: every interior point opposed by q is opposed by p, on a sample of cone points
                m2 = True
                for _ in range(40):
                    x = Place(rng.uniform(-1, 1), rng.uniform(-1, 1), rng.uniform(0, 1))
                    if not in_cone(x):
                        continue
                    if pairing_b(x, q) < 0 and pairing_b(x, p) >= 0:
                        m2 = False
                        break
                ok += (m1 and m2)
        print(f"    {name:10s}: {ok}/{covered} covered points pass both tests")


if __name__ == "__main__":
    for f in (n1, n2, n3, n4):
        f()
        print()
