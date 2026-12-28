# SPDX-License-Identifier: MIT
"""Owner's check of the reviewer's two-cell A-frame counterexample (review.md finding 2).

Cell o stays put; cell p' moves to q with ADom(p', q) (no closer to A, old direction
inside the new fan). Common random numbers: each sample point is tested against both
configurations, and points gained and lost are counted separately, so the sign of the
change is resolved far below the standard error of either gap alone.

    python3 records/runs/20261022-drawing-rule-straight-line/verify_two_cell.py [samples]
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
from obelisk.polar import in_cone, in_sector_of, in_shadow_of, snap_to_surface  # noqa: E402

O = Place(2.985, 0.0, 0.5025)
P1 = Place(2.9652, 0.0, 0.4772)
Q = Place(3.0, 0.0, 0.5)


def dist_a(p: Place) -> float:
    return math.hypot(math.hypot(p.x, p.y), 1.0 - p.height)


def main() -> None:
    n = int(sys.argv[1]) if len(sys.argv) > 1 else 200_000
    before = [snap_to_surface(c) for c in (O, P1)]
    after = [snap_to_surface(c) for c in (O, Q)]
    print(f"s(p') = {dist_a(P1):.4f}  s(q) = {dist_a(Q):.4f}  s(o) = {dist_a(O):.4f}")
    print(f"tilt(p') = {math.degrees(math.atan2(P1.x, 1 - P1.height)):.2f} deg, tilt(q) = {math.degrees(math.atan2(Q.x, 1 - Q.height)):.2f} deg")
    reach = 3.0
    box = (2.0 * reach) ** 2
    rng = random.Random(7)
    counts = {"shadow": [0, 0], "sector": [0, 0]}  # gained, lost
    member = {"shadow": in_shadow_of, "sector": in_sector_of}
    for _ in range(n):
        s = Place(rng.uniform(-reach, reach), rng.uniform(-reach, reach), rng.uniform(0.0, 1.0))
        if in_cone(s, 0.0):
            continue
        for rule, fn in member.items():
            b = any(fn(s, c) for c in before)
            a = any(fn(s, c) for c in after)
            if a and not b:
                counts[rule][0] += 1
            elif b and not a:
                counts[rule][1] += 1
    for rule, (g, l) in counts.items():
        net = (g - l) / n * box
        print(f"{rule:7s} gained {g / n * box:+.5f}  lost {-l / n * box:+.5f}  net {net:+.5f}  ({'rises' if net > 0 else 'falls'})")


if __name__ == "__main__":
    main()
