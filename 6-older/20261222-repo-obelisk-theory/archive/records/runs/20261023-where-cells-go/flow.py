# SPDX-License-Identifier: MIT
"""Where the cells go under steepest shrinking of the drawn region (tracker #20).

Law under test (a proposal, not adopted): each cell moves in the direction that reduces the drawn
region's volume fastest, at unit speed per unit of gradient. Cells stay outside the cone and in
the slab. Three drawings: tent (shadow), sector, sweep (Minkowski; one cell only here).

Part A  one cell: velocity direction at the start against "toward the nearest surface point" and
        "toward the apex"; landing point; gradients by two methods (closed form vs deterministic
        sections / quadrature).
Part B  two cells at the same height and distance, separated in azimuth: the union volume as a
        function of the separation angle (monotone = attraction) and the azimuthal velocity sign.
Part C  a cell tucked under another's region: its gradient (frozen or not).
Part D  two-cell trajectories under tent and sector from the same start: do they meet, and where.

    python3 records/runs/20261023-where-cells-go/flow.py
"""
from __future__ import annotations

import math
import os
import sys
import types

HERE = os.path.dirname(os.path.abspath(__file__))
SRC = os.path.abspath(os.path.join(HERE, "..", "..", "..", "package", "src"))
pkg = types.ModuleType("obelisk")
pkg.__path__ = [os.path.join(SRC, "obelisk")]
sys.modules["obelisk"] = pkg
sys.path.insert(0, SRC)
sys.path.insert(0, os.path.join(HERE, "..", "20261022-shadow-vs-minkowski"))

from obelisk.geometry import Place  # noqa: E402
from obelisk.polar import sector_rule, tent_solid_angle  # noqa: E402
import verify as v17  # noqa: E402  (section_gap, hull, clip, disc)

_disc_full = v17.disc
v17.disc = lambda cx, cy, rad, n=48: _disc_full(cx, cy, rad, n)   # coarser polygons: speed over the last digit

SQRT2 = math.sqrt(2.0)


def e_fun(big_r: float) -> float:
    return math.sqrt(big_r * big_r - 1.0) - math.acos(1.0 / big_r)


# ---------------------------------------------------------------- one-cell gaps (closed forms)
def gap_tent_1(r: float, h: float) -> float:
    t = 1.0 - h
    if r <= t:
        return 0.0
    return t * e_fun(r / t) / 3.0


def gap_sweep_1(r: float, h: float) -> float:
    t = 1.0 - h
    if r <= t:
        return 0.0
    return t * e_fun(r / t) * (3.0 - 3.0 * t + t * t) / 3.0


def gap_sector_1(r: float, h: float) -> float:
    t = 1.0 - h
    if r <= t:
        return 0.0
    s = math.hypot(r, t)
    if s <= SQRT2:
        return (s ** 3) * tent_solid_angle(r / t) / 3.0   # exact closed form (FINDINGS 11.2, errata 12.1)
    return sector_rule([Place(r, 0.0, h)]).gap           # quadrature beyond sqrt2


# ---------------------------------------------------------------- multi-cell gaps (deterministic)
def gap_tent(cells: list[Place]) -> float:
    return v17.section_gap(cells, slices=80)


def gap_sector(cells: list[Place]) -> float:
    return sector_rule(cells).gap


def grad(gap_fn, cells: list[Place], step: float = 0.01) -> list[tuple[float, float, float]]:
    """Central-difference gradient of the gap in each cell's (x, y, h)."""
    out = []
    for i, c in enumerate(cells):
        g = []
        for k in range(3):
            def shifted(sign: float) -> list[Place]:
                xs = [c.x, c.y, c.height]
                xs[k] += sign * step
                xs[2] = min(0.999, max(0.0, xs[2]))
                rr = math.hypot(xs[0], xs[1])
                if rr < 1.0 - xs[2]:   # a shifted point inside the cone: snap to the surface (zero contribution)
                    f = (1.0 - xs[2] + 1e-9) / max(rr, 1e-12)
                    xs[0], xs[1] = xs[0] * f, xs[1] * f
                return [Place(xs[0], xs[1], xs[2]) if j == i else cc for j, cc in enumerate(cells)]
            g.append((gap_fn(shifted(+1)) - gap_fn(shifted(-1))) / (2 * step))
        out.append(tuple(g))
    return out


def unit(vec):
    n = math.sqrt(sum(a * a for a in vec))
    return tuple(a / n for a in vec) if n > 0 else (0.0, 0.0, 0.0)


def angle_deg(a, b) -> float:
    ua, ub = unit(a), unit(b)
    return math.degrees(math.acos(max(-1.0, min(1.0, sum(x * y for x, y in zip(ua, ub))))))


# ---------------------------------------------------------------- Part A
def one_cell_flow(gap1, r0: float, h0: float, dt: float = 0.02, max_steps: int = 4000):
    """Euler flow of (r, h) down the one-cell gap; stops at the surface (departure 0) or at A."""
    r, h, time = r0, h0, 0.0
    path = [(r, h)]
    for _ in range(max_steps):
        t = 1.0 - h
        if r - t <= 1e-3:
            return "surface", (r, h), time, path
        if math.hypot(r, t) <= 1e-2:
            return "apex", (r, h), time, path
        eps = 1e-5
        gr = (gap1(r + eps, h) - gap1(r - eps, h)) / (2 * eps)
        gh = (gap1(r, min(0.999, h + eps)) - gap1(r, max(0.0, h - eps))) / (2 * eps)
        n = math.hypot(gr, gh)
        if n < 1e-12:
            return "stuck", (r, h), time, path
        # step of fixed length in position so that landing is well resolved
        r -= dt * gr / n
        h -= dt * gh / n
        h = min(0.999, max(0.0, h))
        time += dt
        path.append((r, h))
    return "timeout", (r, h), time, path


def part_a() -> None:
    print("A. One cell: which way it starts moving, and where it lands (fixed azimuth; one cell has no turn)")
    starts = [(0.25, 0.875), (0.8, 0.8), (2.0, 0.6), (0.9, 0.3), (3.0, 0.5)]
    for name, gap1 in (("tent", gap_tent_1), ("sector", gap_sector_1), ("sweep", gap_sweep_1)):
        print(f"  {name}:")
        for r0, h0 in starts:
            eps = 1e-5
            gr = (gap1(r0 + eps, h0) - gap1(r0 - eps, h0)) / (2 * eps)
            gh = (gap1(r0, h0 + eps) - gap1(r0, h0 - eps)) / (2 * eps)
            vel = (-gr, -gh)
            to_surface = (-1.0, -1.0)            # inward and down, at right angles to the 45-degree surface
            to_apex = (-r0, 1.0 - h0)            # toward A = (0, 1)
            end, (r1, h1), time, path = one_cell_flow(gap1, r0, h0)
            print(f"    start ({r0:4.2f}, h={h0:5.3f}), s={math.hypot(r0, 1-h0):.2f}: velocity {angle_deg(vel, to_surface):5.1f} deg off 'toward surface',"
                  f" {angle_deg(vel, to_apex):5.1f} deg off 'toward apex';  lands: {end} at (r={r1:.3f}, h={h1:.3f}) after path length {time:.2f}")


def part_a_check() -> None:
    print("  gradient check, closed form vs deterministic sections (tent) / quadrature at the same points")
    for r0, h0 in ((0.8, 0.8), (2.0, 0.6)):
        eps = 1e-5
        gr = (gap_tent_1(r0 + eps, h0) - gap_tent_1(r0 - eps, h0)) / (2 * eps)
        gh = (gap_tent_1(r0, h0 + eps) - gap_tent_1(r0, h0 - eps)) / (2 * eps)
        (gx, gy, gh2), = grad(gap_tent, [Place(r0, 0.0, h0)], step=0.02)
        print(f"    tent at ({r0}, {h0}): closed-form grad (r, h) = ({gr:+.4f}, {gh:+.4f});  sections grad = ({gx:+.4f}, {gh2:+.4f})")
        if math.hypot(r0, 1 - h0) <= SQRT2:
            t = 1 - h0
            big_r = r0 / t
            s = math.hypot(r0, t)
            # closed form s^3 Omega(R) / 3 differentiated by finite differences in (r, h)
            def gs(r, h):
                tt = 1 - h
                return (math.hypot(r, tt) ** 3) * tent_solid_angle(r / tt) / 3
            gr_s = (gs(r0 + eps, h0) - gs(r0 - eps, h0)) / (2 * eps)
            gh_s = (gs(r0, h0 + eps) - gs(r0, h0 - eps)) / (2 * eps)
            (qx, qy, qh), = grad(gap_sector, [Place(r0, 0.0, h0)], step=0.005)
            print(f"    sector at ({r0}, {h0}): closed-form grad (r, h) = ({gr_s:+.4f}, {gh_s:+.4f});  quadrature grad = ({qx:+.4f}, {qh:+.4f})")


# ---------------------------------------------------------------- Part B
def part_b() -> None:
    print("B. Two cells, same height 0.6 and distance out 2.0, separated by an angle: union volume vs angle")
    print("   (rising with angle = the two cells attract: coming together shrinks the region)")
    print("   angle   tent union    sector union    | sum of the two alone: tent, sector")
    one_t = gap_tent([Place(2.0, 0.0, 0.6)])
    one_s = gap_sector([Place(2.0, 0.0, 0.6)])
    for deg in (10, 30, 60, 90, 120, 150, 180):
        a = math.radians(deg)
        cells = [Place(2.0, 0.0, 0.6), Place(2.0 * math.cos(a), 2.0 * math.sin(a), 0.6)]
        print(f"   {deg:4d}    {gap_tent(cells):.4f}        {gap_sector(cells):.4f}        | {2*one_t:.4f}, {2*one_s:.4f}")
    print("   azimuthal velocity of cell 2 (positive = away from cell 1) at 60 and 120 degrees:")
    for deg in (60, 120):
        a = math.radians(deg)
        cells = [Place(2.0, 0.0, 0.6), Place(2.0 * math.cos(a), 2.0 * math.sin(a), 0.6)]
        tangent = (-math.sin(a), math.cos(a), 0.0)   # direction of increasing angle at cell 2
        for name, fn, st in (("tent", gap_tent, 0.02), ("sector", gap_sector, 0.005)):
            g = grad(fn, cells, step=st)[1]
            vel = tuple(-x for x in g)
            az = sum(x * y for x, y in zip(vel, tangent))
            print(f"     {deg:3d} deg, {name:6s}: azimuthal velocity {az:+.4f}   (full velocity {tuple(round(x, 4) for x in vel)})")


# ---------------------------------------------------------------- Part C
def part_c() -> None:
    print("C. A cell tucked under another's region (#17 Example 1): o = (3,0,0.9), p = (2,0,0.6) inside o's tent")
    cells = [Place(3.0, 0.0, 0.9), Place(2.0, 0.0, 0.6)]
    for name, fn, st in (("tent", gap_tent, 0.02), ("sector", gap_sector, 0.005)):
        g = grad(fn, cells, step=st)
        print(f"   {name:6s}: gradient on o {tuple(round(x, 4) for x in g[0])};  gradient on p {tuple(round(x, 4) for x in g[1])}")


# ---------------------------------------------------------------- Part D
def two_cell_flow(fn, cells: list[Place], step_len: float, n_steps: int, st: float):
    path = [tuple((c.x, c.y, c.height) for c in cells)]
    for _ in range(n_steps):
        g = grad(fn, cells, step=st)
        new = []
        for c, gi in zip(cells, g):
            n = math.sqrt(sum(a * a for a in gi))
            if n < 1e-9 or c.axis_distance - (1 - c.height) <= 2e-3:
                new.append(c)      # frozen, or landed on the surface
                continue
            x, y, h = c.x - step_len * gi[0] / n, c.y - step_len * gi[1] / n, c.height - step_len * gi[2] / n
            h = min(0.999, max(0.0, h))
            # do not enter the cone: project back to the surface along the radius if needed
            r = math.hypot(x, y)
            if r < 1 - h:
                x, y = x * (1 - h) / r, y * (1 - h) / r
            new.append(Place(x, y, h))
        cells = new
        path.append(tuple((c.x, c.y, c.height) for c in cells))
    return cells, path


def part_d() -> None:
    print("D. Two cells started at (2,0,0.6) and 60 degrees round at the same height and distance; 120 steps of 0.01")
    a = math.radians(60)
    start = [Place(2.0, 0.0, 0.6), Place(2.0 * math.cos(a), 2.0 * math.sin(a), 0.6)]
    for name, fn, st in (("tent", gap_tent, 0.02), ("sector", gap_sector, 0.005)):
        cells, path = two_cell_flow(fn, start, 0.01, 120, st)
        def az(c):
            return math.degrees(math.atan2(c.y, c.x))
        sep0 = az(start[1]) - az(start[0])
        sep1 = az(cells[1]) - az(cells[0])
        print(f"   {name:6s}: end positions (r, h, azimuth): "
              + "; ".join(f"({c.axis_distance:.3f}, {c.height:.3f}, {az(c):.1f} deg)" for c in cells)
              + f";  separation {sep0:.1f} -> {sep1:.1f} deg;  departures {', '.join(f'{c.axis_distance-(1-c.height):.3f}' for c in cells)}")


if __name__ == "__main__":
    part_a()
    part_a_check()
    print()
    part_b()
    print()
    part_c()
    print()
    part_d()
