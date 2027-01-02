# SPDX-License-Identifier: MIT
"""Verify the straight-down property that separates the Minkowski sweep from the shadow (tracker #16).

Property P1: "lowering a cell straight down (same x, y; smaller height; still outside the cone)
can never raise the gap", and its mirror "raising a cell straight up can never lower the gap".

  Minkowski sweep W_M(p) = ([A, p] + C) cut to the slab.  The point p' below p is p + (0, 0, delta)
  in depth coordinates, and (0, 0, delta) is in the vector cone C, so p' is in p + C, a subset of
  W_M(p).  W_M is hereditary (evidence 4.4), so W_M(p') is a subset of W_M(p) and the union gap
  cannot rise.  PROVED for any number of cells.  Mirror: p is in W_M(p'), so raising cannot lower.

  Shadow W_sh(p) = conv(K union {p}).  One cell: gap = t E(r/t)/3 with E(R) = sqrt(R^2-1) - arccos(1/R),
  so d/dt gap = (E(R) - R E'(R))/3 = -arccos(1/R)/3 < 0.  PROVED: one cell never rises.
  Two cells: the example below.  o = (3, 0, 0.9) is high and far; p = (2, 0, 0.6) lies inside o's
  tent, so it adds nothing; lowered straight down to p' = (2, 0, 0.3) it leaves o's tent and the
  gap RISES.  Read backwards, raising p' to p LOWERS the gap.

Every number by two methods: Monte Carlo on the repo's membership tests, and exact polygon
sections integrated over height (no import of the repo's volume code).

    python3 records/runs/20261022-shadow-vs-minkowski/verify.py [mc_samples]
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

from obelisk.geometry import Place  # noqa: E402
from obelisk.polar import (  # noqa: E402
    in_cone,
    sector_rule,
    in_sector_of,
    in_shadow_of,
    sector_gap_one_cell,
    shadow_gap_one_cell,
    tent_solid_angle,
)

O = Place(3.0, 0.0, 0.9)
P = Place(2.0, 0.0, 0.6)
P2 = Place(2.0, 0.0, 0.3)


# ----------------------------------------------------------------- Minkowski membership (new)
def in_minkowski_of(q: Place, p: Place, tol: float = 1e-10) -> bool:
    """q in ([A,p] + C) cut to the slab: exists mu in [0,1] with depth_q - mu t_p >= |q_xy - mu p_xy|."""
    if not 0.0 <= q.height <= 1.0:
        return False
    if in_cone(q, tol):
        return True
    tp, dq = 1.0 - p.height, 1.0 - q.height

    def g(mu: float) -> float:
        return dq - mu * tp - math.hypot(q.x - mu * p.x, q.y - mu * p.y)

    lo, hi = 0.0, 1.0
    ratio = (math.sqrt(5.0) - 1.0) / 2.0
    a, b = hi - ratio * (hi - lo), lo + ratio * (hi - lo)
    ga, gb = g(a), g(b)
    for _ in range(90):
        if ga < gb:
            lo, a, ga = a, b, gb
            b = lo + ratio * (hi - lo)
            gb = g(b)
        else:
            hi, b, gb = b, a, ga
            a = hi - ratio * (hi - lo)
            ga = g(a)
    return max(ga, gb, g(0.0), g(1.0)) >= -tol


MEMBER = {"shadow": in_shadow_of, "minkowski": in_minkowski_of, "sector": in_sector_of}


# ----------------------------------------------------------------- method 1: Monte Carlo
def mc_gap(cells: list[Place], rule: str, n: int, seed: int, rmax: float = 3.6) -> tuple[float, float]:
    r = random.Random(seed)
    member = MEMBER[rule]
    hits = 0
    for _ in range(n):
        q = Place(r.uniform(-rmax, rmax), r.uniform(-rmax, rmax), r.uniform(0.0, 1.0))
        if in_cone(q):
            continue
        hits += any(member(q, c) for c in cells)
    vol = (2 * rmax) ** 2
    p = hits / n
    return vol * p, vol * math.sqrt(p * (1 - p) / n)


# ----------------------------------------------------------------- method 2: polygon sections (shadow)
def hull(points: list[tuple[float, float]]) -> list[tuple[float, float]]:
    pts = sorted(set(points))
    if len(pts) <= 2:
        return pts

    def cross(o, a, b):
        return (a[0] - o[0]) * (b[1] - o[1]) - (a[1] - o[1]) * (b[0] - o[0])

    lower: list = []
    for pt in pts:
        while len(lower) >= 2 and cross(lower[-2], lower[-1], pt) <= 0:
            lower.pop()
        lower.append(pt)
    upper: list = []
    for pt in reversed(pts):
        while len(upper) >= 2 and cross(upper[-2], upper[-1], pt) <= 0:
            upper.pop()
        upper.append(pt)
    return lower[:-1] + upper[:-1]


def area(poly: list[tuple[float, float]]) -> float:
    return 0.5 * abs(sum(poly[i][0] * poly[(i + 1) % len(poly)][1] - poly[(i + 1) % len(poly)][0] * poly[i][1]
                         for i in range(len(poly)))) if len(poly) >= 3 else 0.0


def clip(subject: list, clipper: list) -> list:
    """Sutherland-Hodgman: intersection of two convex polygons (both counter-clockwise)."""
    out = subject
    n = len(clipper)
    for i in range(n):
        a, b = clipper[i], clipper[(i + 1) % n]
        inp, out = out, []
        if not inp:
            break

        def inside(pt):
            return (b[0] - a[0]) * (pt[1] - a[1]) - (b[1] - a[1]) * (pt[0] - a[0]) >= -1e-12

        def inter(p1, p2):
            d1 = (b[0] - a[0]) * (p1[1] - a[1]) - (b[1] - a[1]) * (p1[0] - a[0])
            d2 = (b[0] - a[0]) * (p2[1] - a[1]) - (b[1] - a[1]) * (p2[0] - a[0])
            t = d1 / (d1 - d2)
            return (p1[0] + t * (p2[0] - p1[0]), p1[1] + t * (p2[1] - p1[1]))

        s = inp[-1]
        for e in inp:
            if inside(e):
                if not inside(s):
                    out.append(inter(s, e))
                out.append(e)
            elif inside(s):
                out.append(inter(s, e))
            s = e
    return out


def disc(cx: float, cy: float, rad: float, n: int = 240) -> list[tuple[float, float]]:
    if rad <= 1e-12:
        return [(cx, cy)]
    return [(cx + rad * math.cos(2 * math.pi * k / n), cy + rad * math.sin(2 * math.pi * k / n)) for k in range(n)]


def shadow_section(c: Place, z: float) -> list[tuple[float, float]]:
    """Section of conv(K union {c}) at height z: hull of the cone's disc and the end disc at lambda_max."""
    lam = 1.0 if c.height == 0 else min(1.0, z / c.height)
    if c.height < 1.0:
        lam = min(lam, (1.0 - z) / (1.0 - c.height))
    rad = 1.0 - z - lam * (1.0 - c.height)
    return hull(disc(0.0, 0.0, 1.0 - z) + disc(lam * c.x, lam * c.y, rad))


def section_gap(cells: list[Place], slices: int = 800) -> float:
    """Volume outside the cone of the union of the cells' tents, by Simpson over height (1 or 2 cells)."""
    def excess(z: float) -> float:
        polys = [shadow_section(c, z) for c in cells]
        if len(polys) == 1:
            u = area(polys[0])
        else:
            u = area(polys[0]) + area(polys[1]) - area(clip(polys[0], polys[1]))
        return u - math.pi * (1.0 - z) ** 2

    h = 1.0 / slices
    total = excess(0.0) + excess(1.0)
    for i in range(1, slices):
        total += (4 if i % 2 else 2) * excess(i * h)
    return total * h / 3.0


# ----------------------------------------------------------------- the checks
def mc_counts(cells_by_name, rule: str, n: int, seed: int, rmax: float = 3.6) -> dict:
    """Common random numbers: one point stream, hit counts for every configuration."""
    r = random.Random(seed)
    member = MEMBER[rule]
    counts = {name: 0 for name in cells_by_name}
    for _ in range(n):
        q = Place(r.uniform(-rmax, rmax), r.uniform(-rmax, rmax), r.uniform(0.0, 1.0))
        if in_cone(q):
            continue
        for name, cells in cells_by_name.items():
            counts[name] += any(member(q, c) for c in cells)
    vol = (2 * rmax) ** 2
    return {name: (vol * k / n, vol * math.sqrt(k / n * (1 - k / n) / n), k) for name, k in counts.items()}


def mc_rise(n: int, seed: int) -> tuple[float, float]:
    """Targeted Monte Carlo of vol(T(p') minus T(o)) outside the cone, in the box that holds T(p')."""
    r = random.Random(seed)
    hits = 0
    box = (3.0, 2.0, 0.3)  # x in [-1, 2], y in [-1, 1], z in [0, 0.3]
    for _ in range(n):
        q = Place(r.uniform(-1.0, 2.0), r.uniform(-1.0, 1.0), r.uniform(0.0, 0.3))
        if in_cone(q):
            continue
        hits += in_shadow_of(q, P2) and not in_shadow_of(q, O)
    vol = box[0] * box[1] * box[2]
    p = hits / n
    return vol * p, vol * math.sqrt(p * (1 - p) / n)


def closed_forms(c: Place) -> dict:
    t = 1 - c.height
    big_r = c.axis_distance / t
    s = math.hypot(c.axis_distance, t)
    e_fun = math.sqrt(big_r**2 - 1) - math.acos(1 / big_r)
    return {"R": big_r, "t": t, "s": s,
            "shadow": t * e_fun / 3,
            "minkowski": t * e_fun * (3 - 3 * t + t * t) / 3,
            "sector": sector_rule([c]).gap}


def main(n: int) -> None:
    print("The example: o = (3, 0, 0.9) stays; p = (2, 0, 0.6) is lowered straight down to p' = (2, 0, 0.3)")
    print(f"  departures: o {O.axis_distance-(1-O.height):.2f}, p {P.axis_distance-(1-P.height):.2f}, p' {P2.axis_distance-(1-P2.height):.2f};"
          f" all outside the cone: {all(not in_cone(c) for c in (O, P, P2))}")
    print()
    print("1. Containment, by the repo's membership tests and by the section discs")
    print(f"   p  in o's shadow tent:   {in_shadow_of(P, O)}   (section at z=0.6: o's end disc centre {0.6/0.9*3:.3f}, radius {1-0.6/0.9:.3f}; p at radius 2.000)")
    print(f"   p' in o's shadow tent:   {in_shadow_of(P2, O)}   (section at z=0.3: o's end disc centre {0.3/0.9*3:.3f}, radius {1-0.3/0.9:.3f}; p' at radius 2.000)")
    print(f"   p' in p's shadow tent:   {in_shadow_of(P2, P)}   (a point straight below a cell is never in its tent)")
    print(f"   p' in p's Minkowski sweep: {in_minkowski_of(P2, P)}   (proof: p' = p + (0,0,0.3) in depth, and (0,0,0.3) is in C)")
    print(f"   p  in o's Minkowski sweep: {in_minkowski_of(P, O)};  p' in o's Minkowski sweep: {in_minkowski_of(P2, O)}")
    print(f"   p' in o's sector:          {in_sector_of(P2, O)};  p in o's sector: {in_sector_of(P, O)}")
    print()
    print("2. Gaps of {o}, {o, p}, {o, p'} under each rule (Monte Carlo with common random numbers per rule)")
    configs = {"{o}": [O], "{o,p}": [O, P], "{o,p'}": [O, P2]}
    cf_o = closed_forms(O)
    print("   rule        config    Monte Carlo (+- 1 sigma)   hits      second method")
    for rule in ("shadow", "minkowski", "sector"):
        res = mc_counts(configs, rule, n, seed=11)
        for name, cells in configs.items():
            g, e, k = res[name]
            if rule == "shadow":
                second = f"sections {section_gap(cells):.4f}" + (f"; closed form {cf_o['shadow']:.4f}" if name == "{o}" else "")
            elif rule == "minkowski":
                second = f"closed form {cf_o['minkowski']:.4f} (equal by proof)" if name == "{o}" else "equal to {o} by proof"
            else:
                second = f"quadrature {sector_rule(cells).gap:.4f}"
            print(f"   {rule:10s}  {name:7s}   {g:.4f} +- {e:.4f}        {k:6d}    {second}")
    rise_mc, rise_e = mc_rise(n, 12)
    rise_sec = section_gap([O, P2]) - section_gap([O])
    print(f"   the shadow rise vol(T(p') outside T(o) and K): targeted Monte Carlo {rise_mc:.4f} +- {rise_e:.4f};  sections {rise_sec:.4f}")
    print()
    print("3. One-cell check of the same move (p -> p')")
    for c in (P, P2):
        cf = closed_forms(c)
        print(f"   cell ({c.x}, 0, {c.height}): shadow {cf['shadow']:.4f}   minkowski {cf['minkowski']:.4f}"
              f"   sector {cf['sector']:.4f}   (R={cf['R']:.2f}, t={cf['t']:.2f}, s={cf['s']:.3f})")
    print("   shadow one-cell derivative in depth at fixed r: closed form -arccos(1/R)/3 vs finite difference")
    for c in (P, Place(1.5, 0.0, 0.5), Place(1.2, 0.0, 0.8)):
        t = 1 - c.height
        big_r = c.axis_distance / t
        h = 1e-4
        fd = (shadow_gap_one_cell(c.height - h, c.axis_distance / (t + h)) - shadow_gap_one_cell(c.height + h, c.axis_distance / (t - h))) / (2 * h)
        print(f"     r={c.axis_distance}, h={c.height}: closed {-math.acos(1/big_r)/3:+.5f}   finite difference {fd:+.5f}")
    print("   sector one-cell: sign of the change under a small straight-down move (0.01 in height), grid of (r, h)")
    rises = total = 0
    worst = (0.0, None)
    for r in [1.1 + 0.1 * i for i in range(30)]:
        for hh in [0.05 + 0.05 * j for j in range(19)]:
            if r <= 1 - (hh - 0.01):
                continue
            g0 = sector_rule([Place(r, 0.0, hh)]).gap
            g1 = sector_rule([Place(r, 0.0, hh - 0.01)]).gap
            total += 1
            if g1 > g0:
                rises += 1
                if g1 - g0 > worst[0]:
                    worst = (g1 - g0, (r, hh))
    print(f"     {rises} rises in {total} grid moves (polar.py quadrature); largest rise {worst[0]:.4f} at (r, h) = {worst[1]}")
    print()
    print("4. Property P2: double the distance from A along the line of sight, same direction")
    q1 = Place(0.8, 0.0, 0.8)
    q2 = Place(1.6, 0.0, 0.6)   # A + 2 (q1 - A)
    for c in (q1, q2):
        cf = closed_forms(c)
        res = {rule: mc_counts({"c": [c]}, rule, n, seed=13)["c"] for rule in ("shadow", "minkowski", "sector")}
        print(f"   cell ({c.x}, 0, {c.height}), s = {cf['s']:.3f}, R = {cf['R']:.1f}:")
        print(f"     shadow    closed {cf['shadow']:.4f}   MC {res['shadow'][0]:.4f} +- {res['shadow'][1]:.4f}   sections {section_gap([c]):.4f}")
        print(f"     minkowski closed {cf['minkowski']:.4f}   MC {res['minkowski'][0]:.4f} +- {res['minkowski'][1]:.4f}")
        print(f"     sector    closed {sector_gap_one_cell(cf['R'], cf['s']) if cf['s'] <= math.sqrt(2) else float('nan'):.4f}"
              f"   quadrature {cf['sector']:.4f}   MC {res['sector'][0]:.4f} +- {res['sector'][1]:.4f}   (Omega(R) = {tent_solid_angle(cf['R']):.4f})")
    c1, c2 = closed_forms(q1), closed_forms(q2)
    print(f"   ratios: shadow {c2['shadow']/c1['shadow']:.3f}   minkowski {c2['minkowski']/c1['minkowski']:.3f}   sector {c2['sector']/c1['sector']:.3f}"
          f"   (shadow is exactly 2 and sector exactly 8 for s <= sqrt2; both closed forms are linear resp. cubic in s at fixed R)")
    print("   minkowski ratio as a function of the start depth t (closed form 2(3-6t+4t^2)/(3-3t+t^2)):",
          "  ".join(f"t={t:.2f}: {2*(3-6*t+4*t*t)/(3-3*t+t*t):.3f}" for t in (0.05, 0.1, 0.2, 0.3, 0.4, 0.5)))


if __name__ == "__main__":
    main(int(sys.argv[1]) if len(sys.argv) > 1 else 100000)
