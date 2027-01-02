# SPDX-License-Identifier: MIT
"""Numbers for PACKET.md (measurement from A). Two methods for every number.

  R1  every candidate region is star-shaped about A, so the gap is the integral over directions of
      (reach^3 - cone reach^3)/3: ray-bisection integration vs closed forms / quadrature, for one
      cell and for two cells, under tent, sweep and sector.
  R2  a window's raw change decomposed by direction: for the #10 move p -> q, the directions that
      gained and those that lost, under tent and sector; totals vs closed forms.
  R3  the cone as 2x2 real symmetric matrices: det >= 0 and trace >= 0 iff inside the cone (random
      points vs the angle test).
  R4  two pairings on the same self-dual cone: the Euclidean pairing (adopted) carves the far side,
      the Lorentzian pairing (the 3d spacetime of the superpoint tower) carves the near side; carved
      shares by Monte Carlo and by a section integral, and the departure-zero check.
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
    in_cone, in_sector_of, in_shadow_of, interior_share_one_cell, sector_rule,
    sector_gap_one_cell, shadow_gap_one_cell,
)
from verify import in_minkowski_of, section_gap  # noqa: E402

rng = random.Random(19)
MEMBER = {"tent": in_shadow_of, "sweep": in_minkowski_of, "sector": in_sector_of}


def e_fun(big_r: float) -> float:
    return math.sqrt(big_r * big_r - 1.0) - math.acos(1.0 / big_r)


def point_at(u, rho: float) -> Place:
    """A + rho * u, with u = (ux, uy, uz) a unit direction, uz the downward component."""
    return Place(rho * u[0], rho * u[1], 1.0 - rho * u[2])


def reach(cells, member, u, rho_max: float = 6.0) -> float:
    """Farthest rho with A + rho u inside K or some W(p), by bisection on a monotone membership
    (star-shapedness makes the covered set along the ray an interval from A)."""
    def covered(rho: float) -> bool:
        if 1.0 - rho * u[2] < 0.0:
            return False
        q = point_at(u, rho)
        return in_cone(q) or any(member(q, c) for c in cells)
    lo, hi = 0.0, min(rho_max, 1.0 / u[2])
    if covered(hi):
        return hi
    for _ in range(40):
        mid = 0.5 * (lo + hi)
        if covered(mid):
            lo = mid
        else:
            hi = mid
    return lo


def cone_reach(u) -> float:
    """Reach of K alone along direction u: tilt <= 45 deg reaches the floor at 1/uz, else 0."""
    tilt = math.atan2(math.hypot(u[0], u[1]), u[2])
    return 1.0 / u[2] if tilt <= math.pi / 4 + 1e-12 else 0.0


def directions(n_tilt: int, n_az: int):
    """Product grid over the lower hemisphere with the solid-angle weight."""
    out = []
    for i in range(n_tilt):
        a0, a1 = i * (math.pi / 2) / n_tilt, (i + 1) * (math.pi / 2) / n_tilt
        tilt = 0.5 * (a0 + a1)
        w_t = math.cos(a0) - math.cos(a1)   # integral of sin over the band
        for j in range(n_az):
            az = (j + 0.5) * 2 * math.pi / n_az
            u = (math.sin(tilt) * math.cos(az), math.sin(tilt) * math.sin(az), math.cos(tilt))
            out.append((u, w_t * 2 * math.pi / n_az))
    return out


def gap_by_reach(cells, member, grid) -> float:
    total = 0.0
    for u, w in grid:
        r = reach(cells, member, u)
        total += w * (r ** 3 - cone_reach(u) ** 3) / 3.0
    return total


def r1() -> None:
    print("R1  gap as the integral over directions from A of reach^3/3 (minus the cone's), vs closed forms")
    grid = directions(90, 90)
    p = Place(0.8, 0.0, 0.8)
    t, big_r, s = 0.2, 4.0, math.hypot(0.8, 0.2)
    closed = {"tent": shadow_gap_one_cell(p.height, big_r),
              "sweep": t * e_fun(big_r) * (3 - 3 * t + t * t) / 3,
              "sector": sector_gap_one_cell(big_r, s)}
    for rule, member in MEMBER.items():
        print(f"    one cell (0.8,0,0.8), {rule:6s}: by reach {gap_by_reach([p], member, grid):.4f}   closed form {closed[rule]:.4f}")
    two = [Place(3.0, 0.0, 0.9), Place(2.0, 0.0, 0.3)]   # Example 1 of #17
    print(f"    two cells {{(3,0,0.9), (2,0,0.3)}}, tent: by reach {gap_by_reach(two, in_shadow_of, grid):.4f}   sections {section_gap(two):.4f}")
    print(f"    two cells, sector: by reach {gap_by_reach(two, in_sector_of, grid):.4f}   quadrature {sector_rule(two).gap:.4f}")


def r2() -> None:
    print("R2  a window's raw change split by direction: the #10 move p = (0.25,0,0.875) -> q = (0.625,0,0.4375)")
    grid = directions(90, 90)
    p, q = Place(0.25, 0.0, 0.875), Place(0.625, 0.0, 0.4375)
    for rule, member in (("tent", in_shadow_of), ("sector", in_sector_of)):
        gained = lost = 0.0
        for u, w in grid:
            d = w * (reach([q], member, u) ** 3 - reach([p], member, u) ** 3) / 3.0
            if d > 0:
                gained += d
            else:
                lost -= d
        if rule == "tent":
            closed = shadow_gap_one_cell(q.height, 0.625 / 0.5625) - shadow_gap_one_cell(p.height, 2.0)
        else:
            closed = sector_gap_one_cell(0.625 / 0.5625, math.hypot(0.625, 0.5625)) - sector_gap_one_cell(2.0, math.hypot(0.25, 0.125))
        print(f"    {rule:6s}: gained {gained:+.5f} in some directions, lost {-lost:+.5f} in others, net {gained - lost:+.5f};   closed-form net {closed:+.5f}")


def r3() -> None:
    print("R3  the cone as 2x2 real symmetric matrices [[t+x, y],[y, t-x]] with t the depth below A")
    agree = total = 0
    for _ in range(20000):
        x, y, h = rng.uniform(-1.5, 1.5), rng.uniform(-1.5, 1.5), rng.uniform(0, 1)
        t = 1 - h
        det, tr = t * t - x * x - y * y, 2 * t
        by_matrix = det >= 0 and tr >= 0
        by_angle = in_cone(Place(x, y, h))
        agree += by_matrix == by_angle
        total += 1
    print(f"    {agree}/{total} random points agree (positive semidefinite iff inside the cone); A is the zero matrix")


def lorentz(c: Place, p: Place) -> float:
    return (1 - c.height) * (1 - p.height) - (c.x * p.x + c.y * p.y)


def r4() -> None:
    print("R4  two pairings on the same cone: Euclidean (adopted) vs Lorentzian (the superpoint tower's 3d spacetime)")
    for p in (Place(2.0, 0.0, 0.0), Place(0.9, 0.0, 0.7), Place(1.0, 0.0, 0.0)):
        n = 200000
        eu = lo = eu_near = lo_near = 0
        for _ in range(n):
            c = Place(rng.uniform(-1, 1), rng.uniform(-1, 1), rng.uniform(0, 1))
            if not in_cone(c):
                continue
            same_side = c.x * p.x + c.y * p.y > 0
            if pairing_b(c, p) < 0:
                eu += 1
                eu_near += same_side
            if lorentz(c, p) < 0:
                lo += 1
                lo_near += same_side
        box = 4.0
        cone = math.pi / 3
        big_r = p.axis_distance / (1 - p.height)
        # Lorentz-carved share, section integral: at depth tau the carved part of the disc of radius tau is
        # {c : tau*t_p - r_c cos(phi) r_p < 0}, i.e. r_c cos(phi) > tau t_p / r_p = tau / R: a circular segment
        # of the disc beyond the chord at distance tau/R, scaled: area tau^2 * seg(1/R), seg(a) = acos(a) - a sqrt(1-a^2)
        a = 1 / big_r
        seg = math.acos(a) - a * math.sqrt(1 - a * a)
        lorentz_closed = seg / math.pi   # same angular share at every depth, so the share of the cone is seg/pi
        print(f"    cell ({p.x},0,{p.height}), R = {big_r:.2f}, departure {p.axis_distance - (1 - p.height):.2f}:")
        print(f"      Euclidean carved share: MC {eu * box / n / cone:.4f} (closed form {interior_share_one_cell(big_r) if big_r > 1 else 0.0:.4f});"
              f" of the carved points {eu_near}/{max(eu,1)} lie on the cell's own side")
        print(f"      Lorentzian carved share: MC {lo * box / n / cone:.4f} (section integral {lorentz_closed if big_r > 1 else 0.0:.4f});"
              f" of the carved points {lo_near}/{max(lo,1)} lie on the cell's own side")


if __name__ == "__main__":
    for f in (r1, r2, r3, r4):
        f()
        print()
