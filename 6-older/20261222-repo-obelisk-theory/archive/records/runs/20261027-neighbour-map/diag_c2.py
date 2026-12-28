# SPDX-License-Identifier: MIT
"""Neighbour map (tracker #56): why control C2 (a landed neighbour) moves the cell's end by ~1e-4.
Diagnostic after the run; reads the package only. Compares the first step sizes of the lone and the pair run."""
import math, os, sys
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "20261023-flow-tent-default"))
import _load  # noqa
from obelisk.flow import FlowCell, FlowSetting, run, gradient
from obelisk.regions import covered
for d in ("tent", "sector", "sweep"):
    s = FlowSetting(drawing=d, max_step=0.01, section_settings={"z_sub": 2, "z_order": 6, "probes": 12} if d != "sector" else {})
    a = FlowCell("a", 0.5 + 0.5, 0.0, 0.5)
    th = math.radians(15)
    b = FlowCell("b", 0.5 * math.cos(th), 0.5 * math.sin(th), 0.5)
    print(d, "B departure %.3g" % b.departure, "covered flags", covered([a.place(), b.place()], d),
          "B gradient at start", ["%.3g" % g for g in gradient([a, b], s)[1]])
    lone, pair = run([a], s, max_time=0.25), run([a, b], s, max_time=0.25)
    tl = [round(r[0], 6) for r in lone.trajectory["a"][:4]]
    tp = [r[0] for r in pair.trajectory["a"][:4]]
    print("   lone steps %d first times %s" % (lone.steps, tl))
    print("   pair steps %d first times %s; B landed at %s" % (pair.steps, ["%.3g" % t for t in tp], pair.landed["b"]))
    print("   end difference %.3g" % math.dist(lone.trajectory["a"][-1][1:4], pair.trajectory["a"][-1][1:4]))

print("\nSecond check: the cell's gradient with and without the landed neighbour, along the pair run's path (sector)")
from obelisk.flow import _group_of  # noqa: E402
from obelisk.regions import essential  # noqa: E402
s = FlowSetting(drawing="sector", max_step=0.01)
a = FlowCell("a", 1.0, 0.0, 0.5)
th = math.radians(15)
b = FlowCell("b", 0.5 * math.cos(th), 0.5 * math.sin(th), 0.5)
pair = run([a, b], s, max_time=0.25)
for row in pair.trajectory["a"][:6]:
    at = FlowCell("a", row[1], row[2], row[3])
    gp, gl = gradient([at, b], s, [0])[0], gradient([at], s, [0])[0]
    print("  t %.4f  |g_pair - g_lone| %.3g  group %s  essential %d" % (row[0], math.dist(gp, gl), _group_of([at.place(), b.place()], 0), len(essential([at.place(), b.place()], "sector"))))
bl = pair.trajectory["b"]
print("  B's recorded rows:", [(round(r[0], 4), round(r[4], 12)) for r in bl])

print("\nThird check: where the two runs part (package flow.run: 'if any(m.departure <= 0.0 and not c.landed ...): v1 = v0',")
print("so while the not-yet-flagged neighbour sits on the surface the whole step, the cell's included, is an Euler step)")
for d in ("tent", "sector", "sweep"):
    s = FlowSetting(drawing=d, max_step=0.01, section_settings={"z_sub": 2, "z_order": 6, "probes": 12} if d != "sector" else {})
    a = FlowCell("a", 1.0, 0.0, 0.5)
    b = FlowCell("b", 0.5 * math.cos(th), 0.5 * math.sin(th), 0.5)
    lone, pair = run([a], s, max_time=0.25), run([a, b], s, max_time=0.25)
    diffs = [math.dist(l[1:4], p[1:4]) for l, p in zip(lone.trajectory["a"], pair.trajectory["a"])]
    print("  %-6s A's place difference after steps 0..4: %s; at the end %.3g" % (d, " ".join("%.2g" % x for x in diffs[:5]), diffs[-1]))
