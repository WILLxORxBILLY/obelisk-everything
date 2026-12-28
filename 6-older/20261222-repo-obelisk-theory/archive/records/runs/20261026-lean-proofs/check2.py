# SPDX-License-Identifier: MIT
"""T4 of PACKET.md: under the slowing speed law (speed = departure), a lone cell never lands and its
departure falls like 1/t^2 at late times (tent; the same for sector and sweep since every pull is
proportional to sqrt(departure) near the surface, #20 W2).

Near the surface, with d the departure and t_h = 1 - h the depth: |grad gap| ~ (2/3) sqrt(d / t_h)
(tent, #20 W2). Under speed = d the normal component obeys d' = -d |grad| ~ -c d^(3/2), c = (2/3)/sqrt(t_h),
whose solution is d(t) = 4 / (c (t - t0))^2 for large t: a power law, not exponential, and never zero.

    python3 -u records/runs/20261026-lean-proofs/check2.py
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

from obelisk import flow  # noqa: E402

for drawing in ("tent", "sector", "sweep"):
    st = flow.FlowSetting(drawing=drawing, speed_law="gradient_x_departure", max_step=0.01)
    out = flow.run([flow.FlowCell("c", 1.5, 0.0, 0.5)], st, max_time=400.0, max_steps=200000)
    path = out.trajectory["c"]
    print(f"{drawing}: status {out.status}, steps {out.steps}, final time {out.time:.1f}, final departure {path[-1][4]:.3e}, landed: {out.landed['c']}")
    # d(t) * t^2 at late times should approach 4 / c^2 with c = (2/3)/sqrt(t_h) at the landing height's depth (tent)
    rows = [row for row in path if row[0] >= 20]
    for row in rows[:: max(1, len(rows) // 6)]:
        t, x, y, h, d = row
        print(f"    t = {t:7.1f}  departure {d:.3e}  d * t^2 = {d * t * t:.4f}  height {h:.4f}")
    h_end = path[-1][3]
    if h_end <= 1e-9:
        # on the floor the cell slides inward only: d' = -d * dgap/dr with R = 1 + d, so d' ~ -(sqrt2/3) d^(3/2)
        # for the tent and the sweep (same closed form at t = 1), hence d t^2 -> 4 / (sqrt2/3)^2 = 18
        print(f"    on the floor: predicted late constant 4/(sqrt2/3)^2 = 18 for tent and sweep; observed {path[-1][4] * path[-1][0] ** 2:.2f} at t = {path[-1][0]:.0f}, still rising toward it")
    else:
        print(f"    off the floor (height {h_end:.4f}): the constant is the sector's own; observed {path[-1][4] * path[-1][0] ** 2:.2f} at t = {path[-1][0]:.0f}")
