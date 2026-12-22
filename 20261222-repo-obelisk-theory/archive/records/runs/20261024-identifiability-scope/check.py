# SPDX-License-Identifier: MIT
"""Seconds-long checks for SCOPE.md §2: how far apart the three drawings' lone-cell motions are.

Lone cells only (closed forms, so seconds). Uses the package's flow module uninstalled.
Run: python3 -u records/runs/20261024-identifiability-scope/check.py
"""
import itertools
import math
import os
import sys
import time

sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "20261023-flow-tent-default"))
import _load  # noqa: F401,E402
from obelisk.flow import FlowCell, FlowSetting, run, pull_size  # noqa: E402
from obelisk.regions import DRAWINGS, gap_one_cell  # noqa: E402

T0 = time.time()
EPS = 1e-6


def grad(r, h, d):
    gr = (gap_one_cell(r + EPS, h, d) - gap_one_cell(r - EPS, h, d)) / (2 * EPS)
    gh = (gap_one_cell(r, h + EPS, d) - gap_one_cell(r, h - EPS, d)) / (2 * EPS)
    return gr, gh


def ang(v):
    return math.degrees(math.atan2(v[1], v[0]))


def after(r, h, d, dt):
    out = run([FlowCell("x", r, 0.0, h)], FlowSetting(drawing=d), max_time=dt)
    _, x, y, hh, dep = out.trajectory["x"][-1]
    return math.hypot(x, y), hh


starts = []
for h in (0.1, 0.3, 0.5, 0.7, 0.9):
    for dep in (0.05, 0.2, 0.5, 1.0, 2.0):
        starts.append((1 - h + dep, h))

print("A. lone cell at the start: direction of motion in the (r, h) plane (deg below 'straight inward'), pull size")
print("   start (r,h)     tent dir/pull     sector dir/pull    sweep dir/pull")
worst_dir = {p: 1e9 for p in itertools.combinations(DRAWINGS, 2)}
worst_speed = {p: 1e9 for p in itertools.combinations(DRAWINGS, 2)}
rows = []
for r, h in starts:
    g = {d: grad(r, h, d) for d in DRAWINGS}
    dirs = {d: ang((g[d][0], g[d][1])) - 0.0 for d in DRAWINGS}   # atan2(gh, gr): 0 = purely inward, 90 = purely down
    sp = {d: math.hypot(*g[d]) for d in DRAWINGS}
    rows.append((r, h, dirs, sp))
    print(f"   ({r:4.2f},{h:4.2f})  " + "  ".join(f"{dirs[d]:6.2f}/{sp[d]:6.4f}" for d in DRAWINGS))
    for a, b in worst_dir:
        worst_dir[(a, b)] = min(worst_dir[(a, b)], abs(dirs[a] - dirs[b]))
        worst_speed[(a, b)] = min(worst_speed[(a, b)], abs(math.log(sp[a] / sp[b])))
print("   smallest pairwise direction gap over the 25 starts (deg):", {f"{a}-{b}": round(v, 2) for (a, b), v in worst_dir.items()})
print("   smallest pairwise |log speed ratio| over the 25 starts:", {f"{a}-{b}": round(v, 3) for (a, b), v in worst_speed.items()})

print("\nB. lone cell observed at two moments 0.25 apart (the flow world's default interval):")
print("   predicted end (r,h) under each drawing; smallest pairwise end-point distance; same with the time scale free")
worst_end = {p: (1e9, None) for p in itertools.combinations(DRAWINGS, 2)}
worst_free = {p: (1e9, None) for p in itertools.combinations(DRAWINGS, 2)}
for r, h in starts:
    ends = {d: after(r, h, d, 0.25) for d in DRAWINGS}
    for a, b in worst_end:
        dist = math.dist(ends[a], ends[b])
        if dist < worst_end[(a, b)][0]:
            worst_end[(a, b)] = (dist, (r, h))
        # time scale free: compare only the direction of the observed displacement
        va = (ends[a][0] - r, ends[a][1] - h)
        vb = (ends[b][0] - r, ends[b][1] - h)
        dd = abs(ang(va) - ang(vb))
        if dd < worst_free[(a, b)][0]:
            worst_free[(a, b)] = (dd, (r, h))
    print(f"   ({r:4.2f},{h:4.2f})  " + "  ".join(f"{d} ({ends[d][0]:.4f},{ends[d][1]:.4f})" for d in DRAWINGS))
print("   smallest end-point distance:", {f"{a}-{b}": (round(v, 5), s) for (a, b), (v, s) in worst_end.items()})
print("   smallest displacement-direction gap (deg), time scale free:", {f"{a}-{b}": (round(v, 2), s) for (a, b), (v, s) in worst_free.items()})
print(f"\n[{time.time() - T0:.1f} s]")


print("\nC. the same 25 starts, informative windows only (no drawing lands or reaches the floor within 0.25):")
dt = 0.25
sep, sep_free = {p: [] for p in itertools.combinations(DRAWINGS, 2)}, {p: [] for p in itertools.combinations(DRAWINGS, 2)}
n_inf = 0
for r, h in starts:
    outs = {d: run([FlowCell("x", r, 0.0, h)], FlowSetting(drawing=d), max_time=dt) for d in DRAWINGS}
    if any(o.landed["x"] is not None or o.trajectory["x"][-1][3] <= 1e-9 for o in outs.values()):
        continue
    n_inf += 1
    ends = {d: (math.hypot(*outs[d].trajectory["x"][-1][1:3]), outs[d].trajectory["x"][-1][3]) for d in DRAWINGS}
    for a, b in sep:
        sep[(a, b)].append(math.dist(ends[a], ends[b]))
        va, vb = (ends[a][0] - r, ends[a][1] - h), (ends[b][0] - r, ends[b][1] - h)
        sep_free[(a, b)].append(abs(ang(va) - ang(vb)))
print(f"   informative starts: {n_inf} of {len(starts)}")
for a, b in sep:
    s, f = sorted(sep[(a, b)]), sorted(sep_free[(a, b)])
    print(f"   {a}-{b}: end-point distance min {s[0]:.4f} median {s[len(s)//2]:.4f} max {s[-1]:.4f};"
          f" direction gap, time free: min {f[0]:.2f} median {f[len(f)//2]:.2f} max {f[-1]:.2f} deg;"
          f" noise at which one window errs 5% (two-way, end point only, sigma = d/3.29): min-case {s[0]/3.29:.4f}, median-case {s[len(s)//2]/3.29:.4f}")

print("\nD. do the three gaps of a lone cell fix its place? smallest singular value of d(gaps)/d(r, h) at the 25 starts")
svs = []
for r, h in starts:
    J = [grad(r, h, d) for d in DRAWINGS]          # 3 x 2
    a = sum(j[0] * j[0] for j in J); b = sum(j[0] * j[1] for j in J); c = sum(j[1] * j[1] for j in J)
    lam_min = 0.5 * (a + c) - math.sqrt(0.25 * (a - c) ** 2 + b * b)
    svs.append((math.sqrt(max(lam_min, 0.0)), (r, h)))
svs.sort()
print(f"   smallest {svs[0][0]:.4f} at {svs[0][1]}, median {svs[len(svs)//2][0]:.4f}, largest {svs[-1][0]:.4f}")
print(f"\n[{time.time() - T0:.1f} s total]")
