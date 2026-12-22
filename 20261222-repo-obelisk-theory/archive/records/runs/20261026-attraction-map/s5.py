# SPDX-License-Identifier: MIT
"""S5: what happened to the close pair in S4. Seed 1's cells at 114.6 and 127.1 degrees (12.55 apart), with
and without the third cell at 20.2, under the sector (fast) and the tent: separation, departures and
coverage step by step.  python3 -u records/runs/20261026-attraction-map/s5.py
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

from obelisk.geometry import Place  # noqa: E402
from obelisk import flow, regions  # noqa: E402


def cell(label, az_deg, r=2.0, h=0.6):
    return flow.FlowCell(label, r * math.cos(math.radians(az_deg)), r * math.sin(math.radians(az_deg)), h)


def report(cells, drawing, max_step=0.04, steps=150):
    t0 = time.time()
    out = flow.run(cells, flow.FlowSetting(drawing=drawing, max_step=max_step), max_steps=steps)
    a, b = out.trajectory["b"], out.trajectory["c"]
    n = min(len(a), len(b))
    print(f"  {drawing}, {len(cells)} cells, status {out.status}, steps {out.steps}, {time.time()-t0:.0f} s")
    print("    step   time    sep(b,c) deg   dep(b)   dep(c)   h(b)   covered? b c")
    for k in list(range(0, n, max(1, n // 12))) + [n - 1]:
        tb, xb, yb, hb, db = a[k]
        tc, xc, yc, hc, dc = b[k]
        sep = abs(math.degrees(math.atan2(yb, xb)) - math.degrees(math.atan2(yc, xc)))
        places = [Place(xb, yb, hb), Place(xc, yc, hc)]
        cov = regions.covered(places, drawing)
        print(f"    {k:4d}  {tb:6.3f}   {sep:9.3f}      {db:.4f}   {dc:.4f}   {hb:.3f}   {cov[0]} {cov[1]}")


print("S5  the close pair of S4 seed 1 (114.6 and 127.1 deg), with the third cell (20.2 deg) and alone")
report([cell("a", 20.2), cell("b", 114.6), cell("c", 127.1)], "sector")
report([cell("b", 114.6), cell("c", 127.1)], "sector")
report([cell("b", 114.6), cell("c", 127.1)], "tent", steps=120)
