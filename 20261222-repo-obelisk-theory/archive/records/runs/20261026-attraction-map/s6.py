# SPDX-License-Identifier: MIT
"""S6: the starting angle below which two cells merge before landing. Pairs at height 0.6, distance 2.0,
various starting separations, run to landing (or 150 steps of max_step 0.04); report the separation when
the first cell lands (or at the end), the smallest separation reached before any landing, and the time.
    python3 -u records/runs/20261026-attraction-map/s6.py
"""
from __future__ import annotations

import math
import os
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


def pair(deg, r=2.0, h=0.6):
    a = math.radians(deg)
    return [flow.FlowCell("b", r, 0.0, h), flow.FlowCell("c", r * math.cos(a), r * math.sin(a), h)]


def sep_series(out):
    b, c = out.trajectory["b"], out.trajectory["c"]
    n = min(len(b), len(c))
    return [(b[k][0], abs(math.degrees(math.atan2(b[k][2], b[k][1])) - math.degrees(math.atan2(c[k][2], c[k][1]))), max(b[k][4], c[k][4])) for k in range(n)]


print("S6  two cells at (2.0, h 0.6): separation at the end of the run against the starting separation")
print("    drawing  start   end sep   min sep before any landing   steps  status   time   seconds")
for drawing, angles in (("sector", (3, 5, 10, 15, 20, 25, 30, 40, 60, 90)), ("tent", (5, 15, 25, 40)), ("sweep", (5, 15, 25, 40))):
    for deg in angles:
        t0 = time.time()
        out = flow.run(pair(deg), flow.FlowSetting(drawing=drawing, max_step=0.04), max_steps=150)
        series = sep_series(out)
        before = [s for (t, s, d) in series if d > 1e-6]
        print(f"    {drawing:7s}  {deg:5.1f}   {series[-1][1]:7.3f}   {min(before) if before else float('nan'):10.3f}               {out.steps:4d}   {out.status:6s}  {out.time:6.2f}   {time.time()-t0:4.0f}")
