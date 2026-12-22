# SPDX-License-Identifier: MIT
"""Activation as a common speed factor (tracker #32): the time-rescaling identity, checked.

Under W-030 (declared synthetic law) with activation="speed_factor", an assumption NOT accepted by
Will: velocity_i = -x_i * grad_i gap. If every x_i equals one x, the path is the unit-activation path
traversed x times faster: positions(t; x) = positions(x t; 1), hence gap(t; x) = gap(x t; 1).

A1  lone cell: positions and gaps at t under x = 0.5, 0.25 against unit activation at x t.
A2  pair of cells (overlapping regions) with a common x: same identity.
A3  unequal activations (x = 1 and 0.5 in one pair): the paths differ from any common-x path.
A4  consequence for the product: raw change over a window of length T at activation x equals the
    unit-activation change over x T; for short windows it is x times; so V = L2 * n(change) with
    L2 = x counts x twice (exactly quadratic at first order, monotone always).

    python3 -u records/runs/20261026-activation-speed/check.py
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
from obelisk import flow, regions  # noqa: E402


def at(run: flow.FlowRun, label: str, t: float):
    """Linear interpolation of a trajectory at time t."""
    path = run.trajectory[label]
    for a, b in zip(path, path[1:]):
        if a[0] <= t <= b[0]:
            f = 0.0 if b[0] == a[0] else (t - a[0]) / (b[0] - a[0])
            return tuple(a[k] + f * (b[k] - a[k]) for k in (1, 2, 3))
    return path[-1][1:4]


def gap_of(run, labels, t, drawing):
    return regions.drawing_gap([Place(*at(run, l, t)) for l in labels], drawing)


def a1():
    print("A1  lone cell from (2, 0, 0.6), tent: positions and gap at time t under activation x, against unit activation at x t")
    base = flow.run([flow.FlowCell("c", 2.0, 0.0, 0.6, 1.0)], flow.FlowSetting(drawing="tent", activation="speed_factor", max_step=0.002))
    for x in (0.5, 0.25):
        scaled = flow.run([flow.FlowCell("c", 2.0, 0.0, 0.6, x)], flow.FlowSetting(drawing="tent", activation="speed_factor", max_step=0.002))
        worst = 0.0
        for t in (0.2, 0.5, 1.0, 1.5, 2.0):
            p_s, p_b = at(scaled, "c", t), at(base, "c", x * t)
            worst = max(worst, math.dist(p_s, p_b))
        g_s, g_b = gap_of(scaled, ["c"], 1.0, "tent"), gap_of(base, ["c"], x * 1.0, "tent")
        print(f"    x = {x}: largest position difference over five times {worst:.2e}; gap at t=1 under x {g_s:.5f} vs unit at t={x}: {g_b:.5f};"
              f" landing time {scaled.landed['c']:.4f} vs {base.landed['c']:.4f}/x = {base.landed['c']/x:.4f}")


def a2():
    print("A2  two cells (2,0,0.6) and 60 deg round, common activation x, tent")
    a = math.radians(60)
    def cells(x):
        return [flow.FlowCell("a", 2.0, 0.0, 0.6, x), flow.FlowCell("b", 2.0 * math.cos(a), 2.0 * math.sin(a), 0.6, x)]
    st = flow.FlowSetting(drawing="tent", activation="speed_factor", max_step=0.01)
    base = flow.run(cells(1.0), st, max_steps=400)
    scaled = flow.run(cells(0.5), st, max_steps=400)
    for t in (0.4, 0.8):
        d = max(math.dist(at(scaled, l, t), at(base, l, 0.5 * t)) for l in ("a", "b"))
        print(f"    t = {t}: largest position difference vs unit activation at {0.5*t}: {d:.2e};"
              f" gaps {gap_of(scaled, ['a','b'], t, 'tent'):.5f} vs {gap_of(base, ['a','b'], 0.5*t, 'tent'):.5f}")


def a3():
    print("A3  unequal activations: a at 1.0, b at 0.5 (same pair); compare b's path with b's path under common 0.5 and common 1.0")
    a = math.radians(60)
    def cells(xa, xb):
        return [flow.FlowCell("a", 2.0, 0.0, 0.6, xa), flow.FlowCell("b", 2.0 * math.cos(a), 2.0 * math.sin(a), 0.6, xb)]
    st = flow.FlowSetting(drawing="tent", activation="speed_factor", max_step=0.01)
    mixed = flow.run(cells(1.0, 0.5), st, max_steps=400)
    half = flow.run(cells(0.5, 0.5), st, max_steps=400)
    full = flow.run(cells(1.0, 1.0), st, max_steps=400)
    for t in (0.4, 0.8):
        pb = at(mixed, "b", t)
        print(f"    t = {t}: b under mixed vs common-0.5 at t: {math.dist(pb, at(half, 'b', t)):.2e}; vs common-1.0 at t/2: {math.dist(pb, at(full, 'b', 0.5*t)):.2e}"
              f" (path differs from both: the neighbour's speed changes b's route)")


def a4():
    print("A4  the product: raw change over a window of length T at common activation x, tent, lone cell from (2,0,0.6)")
    base = flow.run([flow.FlowCell("c", 2.0, 0.0, 0.6, 1.0)], flow.FlowSetting(drawing="tent", max_step=0.002))
    g0 = gap_of(base, ["c"], 0.0, "tent")
    print("    T      x=1.0      x=0.5      x=0.25     ratio(0.5)/1  ratio(0.25)/1   (ratios -> x for short windows)")
    for T in (0.05, 0.2, 0.5, 1.0):
        ch = [g0 - gap_of(base, ["c"], x * T, "tent") for x in (1.0, 0.5, 0.25)]
        print(f"    {T:4.2f}   {ch[0]:.5f}    {ch[1]:.5f}    {ch[2]:.5f}    {ch[1]/ch[0]:.3f}         {ch[2]/ch[0]:.3f}")
    print("    with L2 = x and any normalization n rising in the raw change, V = x * n(change(xT)) rises with x faster than x itself: x enters twice")


if __name__ == "__main__":
    for f in (a1, a2, a3, a4):
        f()
        print()
