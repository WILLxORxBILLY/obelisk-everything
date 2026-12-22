# SPDX-License-Identifier: MIT
"""S4 of PACKET.md, rerun as its own script (the in-scan version with four cells and 400 steps was too
slow): three cells at height 0.6, distance 2.0, azimuths drawn within 150 degrees, run to landing under
the tent and the sector with max_step 0.04; the smallest pairwise separation at the start, at the end
and over time. Prints to stdout (the committed run was appended to scan-output.txt by the shell).

    python3 -u records/runs/20261026-attraction-map/s4.py
"""
from __future__ import annotations

import math
import os
import random
import sys
import time
import types

HERE = os.path.dirname(os.path.abspath(__file__))
SRC = os.path.abspath(os.path.join(HERE, "..", "..", "..", "package", "src"))
pkg = types.ModuleType("obelisk")
pkg.__path__ = [os.path.join(SRC, "obelisk")]
sys.modules["obelisk"] = pkg
sys.path.insert(0, SRC)

from obelisk import flow  # noqa: E402

t_all = time.time()
print("S4  three cells, height 0.6, distance 2.0, azimuths drawn within 150 deg; run to landing (max_step 0.04, up to 150 steps)")
for seed in (1, 2):
    rr = random.Random(seed)
    az = sorted(rr.uniform(0, 150) for _ in range(3))
    for dr in ("sector", "tent"):
        cells = [flow.FlowCell(f"c{i}", 2.0 * math.cos(math.radians(a)), 2.0 * math.sin(math.radians(a)), 0.6) for i, a in enumerate(az)]
        t0 = time.time()
        out = flow.run(cells, flow.FlowSetting(drawing=dr, max_step=0.04), max_steps=150)
        def seps(rows):
            azs = [math.degrees(math.atan2(y, x)) for (_, x, y, h, d) in rows]
            return min(abs(a - b) for i, a in enumerate(azs) for b in azs[i + 1:])
        n = min(len(p) for p in out.trajectory.values())
        series = [seps([out.trajectory[c.label][min(k, len(out.trajectory[c.label]) - 1)] for c in cells]) for k in range(n)]
        ends = [out.trajectory[c.label][-1] for c in cells]
        print(f"    seed {seed} {dr:6s}: start azimuths {[round(a, 1) for a in az]}; status {out.status}, steps {out.steps}, {time.time() - t0:.0f} s")
        print(f"      smallest separation: start {series[0]:.2f} deg, end {series[-1]:.2f} deg, minimum over time {min(series):.2f} deg; non-increasing over time: {all(b <= a + 1e-9 for a, b in zip(series, series[1:]))}")
        print("      end (r, h, az, departure): " + "; ".join(f"({math.hypot(e[1], e[2]):.3f}, {e[3]:.3f}, {math.degrees(math.atan2(e[2], e[1])):.1f}, {e[4]:.3f})" for e in ends))
print(f"    [{time.time() - t_all:.0f} s]")
