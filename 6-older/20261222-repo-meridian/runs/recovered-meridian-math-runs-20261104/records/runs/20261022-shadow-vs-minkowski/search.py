# SPDX-License-Identifier: MIT
"""Search for a two-cell configuration where lowering one cell straight down RAISES the shadow gap.

Under the Minkowski sweep this can never happen (the point below a cell lies in the cell's own
sweep, and the sweep is hereditary). Under the shadow it cannot happen for one cell (the
one-cell gap t*E(r/t)/3 has derivative -arccos(t/r) < 0 in depth t at fixed r). With two cells
the tents are not nested, so it may. This script looks for such a case by Monte Carlo with
common random numbers, then reports the best candidates for confirmation in verify.py.

    python3 records/runs/20261022-shadow-vs-minkowski/search.py [trials]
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
from obelisk.polar import in_cone, in_shadow_of  # noqa: E402

rng = random.Random(16)


def sample_box(n: int, rmax: float, seed: int) -> list[Place]:
    r = random.Random(seed)
    out = []
    while len(out) < n:
        q = Place(r.uniform(-rmax, rmax), r.uniform(-rmax, rmax), r.uniform(0.0, 1.0))
        if not in_cone(q):
            out.append(q)
    return out


def gap_count(cells: list[Place], pts: list[Place]) -> int:
    return sum(any(in_shadow_of(q, c) for c in cells) for q in pts)


def random_cell(rmax: float) -> Place:
    while True:
        h = rng.uniform(0.05, 0.95)
        r = rng.uniform(0.0, rmax)
        if r > 1.0 - h + 0.02:
            th = rng.uniform(0, 2 * math.pi)
            return Place(r * math.cos(th), r * math.sin(th), h)


def main(trials: int) -> None:
    rmax = 2.5
    pts = sample_box(6000, rmax, 1)
    box_vol = (2 * rmax) ** 2 * 1.0 - math.pi / 3  # box minus cone, the sampled region
    found = []
    for i in range(trials):
        o = random_cell(rmax)
        p = random_cell(rmax)
        # lower p straight down by a fraction of the room it has before meeting the surface
        room = p.height - max(0.0, 1.0 - p.axis_distance)  # keep r > 1 - h'  (outside K)
        if room <= 0.02:
            continue
        delta = rng.uniform(0.2, 0.9) * room
        p2 = Place(p.x, p.y, p.height - delta)
        g0 = gap_count([o, p], pts)
        g1 = gap_count([o, p2], pts)
        if g1 > g0:
            found.append((g1 - g0, o, p, p2, g0, g1))
    found.sort(key=lambda f: -f[0])
    print(f"{len(found)} rises in {trials} trials (common random numbers, 6000 points, box volume {box_vol:.3f})")
    for d, o, p, p2, g0, g1 in found[:8]:
        print(f"  rise {d:4d} pts ({d/len(pts)*box_vol:.4f} vol):  o=({o.x:.3f},{o.y:.3f},{o.height:.3f})"
              f"  p=({p.x:.3f},{p.y:.3f},{p.height:.3f}) -> p'=({p2.x:.3f},{p2.y:.3f},{p2.height:.3f})"
              f"  counts {g0}->{g1}")


if __name__ == "__main__":
    main(int(sys.argv[1]) if len(sys.argv) > 1 else 400)
