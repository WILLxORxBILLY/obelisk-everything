# SPDX-License-Identifier: MIT
"""Second part of the where-cells-go run: the landing map, the finite-time landing, and a longer
two-cell run.  python3 -u records/runs/20261023-where-cells-go/flow2.py
"""
from __future__ import annotations

import math
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from flow import (  # noqa: E402
    Place, gap_tent_1, gap_sector_1, gap_sweep_1, gap_tent, gap_sector, one_cell_flow, two_cell_flow,
)


def landing_map() -> None:
    print("E. Landing map: where a lone cell lands (height on the surface; 0.000 = the floor's rim), by start (r, h)")
    hs = [0.9, 0.7, 0.5, 0.3, 0.1]
    rs = [0.3, 0.6, 1.0, 1.5, 2.0, 3.0]
    for name, gap1 in (("tent", gap_tent_1), ("sector", gap_sector_1), ("sweep", gap_sweep_1)):
        print(f"  {name}: rows = start height, columns = start distance out r = {rs}")
        for h in hs:
            row = []
            for r in rs:
                if r <= 1 - h + 0.02:
                    row.append("  in  ")
                    continue
                end, (r1, h1), time, path = one_cell_flow(gap1, r, h)
                row.append(f"{h1:5.3f} " if end == "surface" else f" {end[:4]} ")
            print(f"    h={h:.1f}: " + " ".join(row))


def finite_time() -> None:
    print("F. Speed of approach: the gradient's size at departure d, at fixed height 0.5 (closed forms)")
    print("   a size proportional to sqrt(d) means the surface is reached in finite time under gradient speed")
    for name, gap1 in (("tent", gap_tent_1), ("sector", gap_sector_1), ("sweep", gap_sweep_1)):
        row = []
        for d in (0.1, 0.01, 0.001, 0.0001):
            r, h = 0.5 + d, 0.5
            eps = 1e-6
            gr = (gap1(r + eps, h) - gap1(r - eps, h)) / (2 * eps)
            gh = (gap1(r, h + eps) - gap1(r, h - eps)) / (2 * eps)
            row.append((d, math.hypot(gr, gh)))
        ratios = [row[i][1] / row[i + 1][1] for i in range(len(row) - 1)]
        print(f"  {name:6s}: " + "  ".join(f"d={d:.4f}: |grad|={g:.4f}" for d, g in row) + f"   ratios per tenfold of d: {', '.join(f'{x:.2f}' for x in ratios)} (sqrt10 = 3.16)")
    # tent asymptotics: |grad| ~ (2/3) sqrt(d/t)
    d, t = 0.001, 0.5
    print(f"  tent closed-form asymptote (2/3) sqrt(d/t) at d=0.001, t=0.5: {2/3*math.sqrt(d/t):.4f}")


def long_two_cell() -> None:
    print("G. Two cells from (2,0,0.6) and 60 degrees round, until both land (steps of 0.02)")
    a = math.radians(60)
    start = [Place(2.0, 0.0, 0.6), Place(2.0 * math.cos(a), 2.0 * math.sin(a), 0.6)]
    for name, fn, st, n in (("tent", gap_tent, 0.02, 110), ("sector", gap_sector, 0.005, 110)):
        cells, path = two_cell_flow(fn, start, 0.02, n, st)
        az = lambda c: math.degrees(math.atan2(c.y, c.x))  # noqa: E731
        print(f"   {name:6s}: end (r, h, az): " + "; ".join(f"({c.axis_distance:.3f}, {c.height:.3f}, {az(c):.1f})" for c in cells)
              + f";  separation {az(cells[1]) - az(cells[0]):.1f} deg;  departures {', '.join(f'{c.axis_distance - (1 - c.height):.3f}' for c in cells)}")
        # separation along the way
        seps = [math.degrees(math.atan2(p[1][1], p[1][0]) - math.atan2(p[0][1], p[0][0])) for p in path[::20]]
        print(f"           separation every 20 steps: {', '.join(f'{s_:.1f}' for s_ in seps)}")


if __name__ == "__main__":
    landing_map()
    print()
    finite_time()
    print()
    long_two_cell()
