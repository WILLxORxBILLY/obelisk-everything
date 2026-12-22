# SPDX-License-Identifier: MIT
"""Fact 1 of PACKET.md T1, checked numerically: at every height, a cell's slice of its region has a radial
function from the axis that is symmetric about the cell's azimuth and non-increasing in the angular
distance from it (tent, sector, sweep). Radial function by bisection on the package membership tests.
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

from obelisk.geometry import Place  # noqa: E402
from obelisk import regions  # noqa: E402


def radial(p: Place, z: float, theta: float, drawing: str) -> float:
    lo, hi = 0.0, 6.0
    for _ in range(50):
        mid = 0.5 * (lo + hi)
        q = Place(mid * math.cos(theta), mid * math.sin(theta), z)
        if regions.in_cone(q) or regions.member(q, p, drawing):
            lo = mid
        else:
            hi = mid
    return lo


bad = total = 0
worst = 0.0
for drawing in ("tent", "sector", "sweep"):
    for (r, h) in ((0.4, 0.9), (1.0, 0.7), (2.0, 0.6), (3.0, 0.1), (0.7, 0.3)):
        p = Place(r, 0.0, h)
        for z in (0.0, 0.2, 0.4, 0.6, 0.8, 0.95):
            if z >= 1.0:
                continue
            thetas = [k * math.pi / 60 for k in range(61)]           # 0 .. pi, the cell at theta = 0
            rho = [radial(p, z, th, drawing) for th in thetas]
            sym = max(abs(radial(p, z, th, drawing) - radial(p, z, -th, drawing)) for th in thetas[1:60:10])
            for a, b in zip(rho, rho[1:]):
                total += 1
                if b > a + 1e-9:
                    bad += 1
                    worst = max(worst, b - a)
            worst = max(worst, sym)
print(f"non-increasing checks: {total}, violations beyond 1e-9: {bad}; largest violation or asymmetry: {worst:.2e}")
