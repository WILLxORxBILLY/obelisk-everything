# SPDX-License-Identifier: MIT
"""Attraction map (tracker #30): do two cells ever push apart under the declared law?

Law: W-030, a declared synthetic law for test worlds only (obelisk.flow). Nothing adopted.

S1  same height and distance, separation 10..180 deg, over a grid of (r, h): the union gap under
    tent / sector / sweep as a function of the angle. Non-decreasing in the angle means coming
    together shrinks the region (attraction); any decrease is a push-apart.
S2  asymmetric pairs (different heights and distances), same test, 40 random pairs.
S3  second method: the azimuthal component of obelisk.flow's velocity of cell 2 at 60 and 120 deg
    for the S1 grid (negative = toward cell 1).
S4  (NOT RUN; superseded by s4.py) small multi-cell runs to landing (4 cells, same height and distance, random azimuths within
    150 deg) under tent and sector: smallest pairwise separation over time; do any two cells meet?

    python3 -u records/runs/20261026-attraction-map/scan.py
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

from obelisk.geometry import Place  # noqa: E402
from obelisk import flow, regions  # noqa: E402

DRAWINGS = ("tent", "sector", "sweep")
ANGLES = list(range(10, 181, 10))
rng = random.Random(30)


def pair(r1, h1, r2, h2, deg):
    a = math.radians(deg)
    return [Place(r1, 0.0, h1), Place(r2 * math.cos(a), r2 * math.sin(a), h2)]


def curve(r1, h1, r2, h2, drawing):
    return [regions.drawing_gap(pair(r1, h1, r2, h2, d), drawing) for d in ANGLES]


def violations(vals, tol=1e-7):
    """Number of angle steps where the union gap decreases (a push-apart), beyond tolerance."""
    return sum(1 for a, b in zip(vals, vals[1:]) if b < a - tol), max((a - b for a, b in zip(vals, vals[1:])), default=0.0)


def s1():
    print("S1  same height and distance; union gap vs separation; 'viol' = steps where the gap falls")
    print("    (r, h)      drawing   gap@10   gap@60   gap@120  gap@180  2*alone   viol  largest fall   first angle where = 2*alone")
    total_viol = 0
    for h in (0.1, 0.3, 0.5, 0.7, 0.9):
        for r in (0.4, 0.7, 1.0, 1.5, 2.0, 3.0):
            if r <= 1 - h + 0.02:
                continue
            for dr in DRAWINGS:
                vals = curve(r, h, r, h, dr)
                one = regions.gap_one_cell(r, h, dr)
                nv, fall = violations(vals)
                total_viol += nv
                sep = next((d for d, v in zip(ANGLES, vals) if abs(v - 2 * one) < 1e-6), None)
                print(f"    ({r:3.1f}, {h:3.1f})  {dr:6s}   {vals[0]:.4f}   {vals[5]:.4f}   {vals[11]:.4f}   {vals[17]:.4f}   {2*one:.4f}    {nv:2d}   {fall:.2e}      {sep}")
    print(f"    total push-apart steps: {total_viol}")


def s2():
    print("S2  asymmetric pairs (random heights and distances), same test, 40 pairs x 3 drawings")
    worst = []
    total = 0
    for k in range(40):
        h1, h2 = rng.uniform(0.05, 0.95), rng.uniform(0.05, 0.95)
        r1 = rng.uniform(1 - h1 + 0.05, 3.0)
        r2 = rng.uniform(1 - h2 + 0.05, 3.0)
        for dr in DRAWINGS:
            vals = curve(r1, h1, r2, h2, dr)
            nv, fall = violations(vals)
            total += nv
            if nv:
                worst.append((fall, dr, (r1, h1, r2, h2)))
    worst.sort(reverse=True)
    print(f"    push-apart steps found: {total} in {40*3*17} steps")
    for fall, dr, pr in worst[:8]:
        print(f"      {dr:6s} fall {fall:.2e} at pair r1={pr[0]:.3f} h1={pr[1]:.3f} r2={pr[2]:.3f} h2={pr[3]:.3f}")


def s3():
    print("S3  second method: azimuthal velocity of cell 2 (negative = toward cell 1), flow.velocity")
    print("    (r, h)      drawing   at 60 deg    at 120 deg   at 170 deg")
    for h in (0.1, 0.5, 0.9):
        for r in (0.7, 1.5, 3.0):
            if r <= 1 - h + 0.02:
                continue
            row = []
            for dr in DRAWINGS:
                vals = []
                for deg in (60, 120, 170):
                    a = math.radians(deg)
                    cells = [flow.FlowCell("a", r, 0.0, h), flow.FlowCell("b", r * math.cos(a), r * math.sin(a), h)]
                    v = flow.velocity(cells, flow.FlowSetting(drawing=dr))[1]
                    tangent = (-math.sin(a), math.cos(a))
                    vals.append(v[0] * tangent[0] + v[1] * tangent[1])
                row.append((dr, vals))
            for dr, vals in row:
                print(f"    ({r:3.1f}, {h:3.1f})  {dr:6s}   {vals[0]:+.5f}     {vals[1]:+.5f}     {vals[2]:+.5f}")


def s4():
    print("S4  four cells, height 0.6, distance 2.0, azimuths drawn within 150 deg; run to landing")
    for seed in (1, 2):
        rr = random.Random(seed)
        az = sorted(rr.uniform(0, 150) for _ in range(4))
        for dr in ("tent", "sector"):
            cells = [flow.FlowCell(f"c{i}", 2.0 * math.cos(math.radians(a)), 2.0 * math.sin(math.radians(a)), 0.6) for i, a in enumerate(az)]
            t0 = time.time()
            out = flow.run(cells, flow.FlowSetting(drawing=dr, max_step=0.02), max_steps=400)
            # smallest pairwise separation at start and end, and over time
            def seps(cfg):
                azs = [math.degrees(math.atan2(y, x)) for (_, x, y, h, d) in cfg]
                return min(abs(a - b) for i, a in enumerate(azs) for b in azs[i + 1:])
            n = min(len(p) for p in out.trajectory.values())
            series = [seps([out.trajectory[c.label][k] for c in cells]) for k in range(n)]
            ends = {c.label: out.trajectory[c.label][-1] for c in cells}
            print(f"    seed {seed} {dr:6s}: start azimuths {[round(a,1) for a in az]}; status {out.status}, steps {out.steps}, {time.time()-t0:.0f} s")
            print(f"      smallest separation: start {series[0]:.2f} deg, end {series[-1]:.2f} deg, minimum over time {min(series):.2f} deg")
            print("      end (r, h, az): " + "; ".join(f"({math.hypot(e[1],e[2]):.3f}, {e[3]:.3f}, {math.degrees(math.atan2(e[2],e[1])):.1f})" for e in ends.values()))


if __name__ == "__main__":
    for f in (s1, s2, s3, s4):
        t = time.time()
        f()
        print(f"    [{time.time()-t:.0f} s]\n")
