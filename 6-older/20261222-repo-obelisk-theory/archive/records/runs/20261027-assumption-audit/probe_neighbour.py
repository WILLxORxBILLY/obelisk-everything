# SPDX-License-Identifier: MIT
"""Assumption audit (tracker #52), probe C: how far apart must two cells be before the lone-cell
forward model of #29 (and the real-motion scope's "not lone" rule, about 30 degrees) describes one
of them?

Under the declared law (package flow.py, read-only), two cells interact when their wedges overlap
(regions.components: azimuth difference < arccos(1/R1) + arccos(1/R2), R = r / (1 - h)). This
probe runs cell A beside an equal neighbour B at azimuth difference D for 0.25 law time units (one
#29 window), under each drawing, and compares A's end place with A's end place when alone. It sets
that against the smallest distance between the three drawings' lone end places from A's start
(what the decision has to resolve) and against the blur bar 0.01. It also lists, for a farther-out
neighbour, whether A is covered (frozen) under each drawing.

max_step 0.01 for both the lone and the pair runs (the flow protocol's two-cell setting).
"""
import math
import os
import sys
from multiprocessing import Pool

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, "..", "..", ".."))
sys.path.insert(0, os.path.join(ROOT, "records", "runs", "20261023-flow-tent-default"))
import _load  # noqa: F401,E402
from obelisk.flow import FlowCell, FlowSetting, run  # noqa: E402
from obelisk.geometry import Place  # noqa: E402
from obelisk.regions import components, covered, wedge_half_width  # noqa: E402

DRAWINGS = ("tent", "sector", "sweep")
STARTS = [(0.6, 1.2), (0.5, 0.9), (0.75, 0.45), (0.45, 1.5)]   # (h, r) of cell A, azimuth 0
ANGLES = (45, 75, 105, 135)
T = 0.25


def end_of(cells, drawing, label="a"):
    fr = run(cells, FlowSetting(drawing=drawing, max_step=0.01), max_time=T)
    _, x, y, h, _ = fr.trajectory[label][-1]
    return (x, y, h)


def job(args):
    h, r, ang, drawing = args
    a = FlowCell("a", r, 0.0, h)
    if ang is None:
        return (h, r, None, drawing, end_of([a], drawing))
    th = math.radians(ang)
    b = FlowCell("b", r * math.cos(th), r * math.sin(th), h)
    return (h, r, ang, drawing, end_of([a, b], drawing))


def main():
    tasks = [(h, r, None, d) for h, r in STARTS for d in DRAWINGS]
    tasks += [(h, r, ang, d) for h, r in STARTS for ang in ANGLES for d in DRAWINGS]
    with Pool(4) as pool:
        res = pool.map(job, tasks, chunksize=1)
    lone = {(h, r, d): e for h, r, ang, d, e in res if ang is None}
    pair = {(h, r, ang, d): e for h, r, ang, d, e in res if ang is not None}
    print("probe C: one window (0.25 law time), cell A at azimuth 0 beside an equal neighbour at azimuth D")
    for h, r in STARTS:
        hw = math.degrees(wedge_half_width(Place(r, 0.0, h)))
        sep = min(math.dist(lone[(h, r, d1)], lone[(h, r, d2)])
                  for i, d1 in enumerate(DRAWINGS) for d2 in DRAWINGS[i + 1:])
        print("\nA: h %.2f r %.2f departure %.2f; wedge half-width %.1f deg (interacts with an equal cell"
              " within %.1f deg); smallest distance between the three drawings' lone ends %.4f"
              % (h, r, r - (1 - h), hw, 2 * hw, sep))
        for ang in ANGLES:
            same_group = len(components([Place(r, 0, h), Place(r * math.cos(math.radians(ang)), r * math.sin(math.radians(ang)), h)])) == 1
            shifts = []
            for d in DRAWINGS:
                s = math.dist(pair[(h, r, ang, d)], lone[(h, r, d)])
                shifts.append("%s %.4f (%.2f of sep)" % (d, s, s / sep))
            print("  D %3d deg  one wedge group: %-5s  A's end moved by the neighbour: %s" % (ang, same_group, "; ".join(shifts)))
    print("\nCoverage: A at each start; neighbour B farther out (departure 1.5) at A's height, azimuth D; is A covered (frozen)?")
    for h, r in STARTS:
        for ang in (0, 15, 30, 45):
            rb = 1.5 + (1 - h)
            th = math.radians(ang)
            pl = [Place(r, 0.0, h), Place(rb * math.cos(th), rb * math.sin(th), h)]
            flags = {d: covered(pl, d)[0] for d in DRAWINGS}
            print("  A h %.2f r %.2f, B r %.2f at D %2d: %s" % (h, r, rb, ang, flags))


if __name__ == "__main__":
    main()
