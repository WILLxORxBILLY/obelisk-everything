# SPDX-License-Identifier: MIT
"""Neighbour map (tracker #56): post-run descriptive tables from out/ (no new computation of the law).
Written after the run; not pre-registered. /usr/bin/python3 analyse.py > analyse_output.txt"""
import gzip, json, math, os
HERE = os.path.dirname(os.path.abspath(__file__))
L = lambda n: [json.loads(l) for l in gzip.open(os.path.join(HERE, "out", n), "rt") if l.strip()]
scr = [r for r in L("screen.jsonl.gz") if r["stage"] == "screen"]
full = [r for r in L("full.jsonl.gz") if r["stage"].startswith("S2") and r["quad"] == "low"]
D = ("tent", "sector", "sweep"); A = (15, 30, 45, 60, 75, 90, 120)
sm = {(r["key"], r["drawing"]): r for r in scr}
print("tracker #56 analyse.py: post-run descriptive tables (declared synthetic law only, W-030)\n")
print("1. Worst FULL run per drawing, conversion and angle (only among points run in FULL), with its point")
for c in (0.10, 0.25):
    for a in A:
        row = []
        for d in D:
            f = [r for r in full if r["drawing"] == d and r["pt"]["conv"] == c and r["pt"]["ang"] == a]
            if f:
                b = max(f, key=lambda r: r["full"])
                p = b["pt"]
                row.append("%s %.4f (A h%.1f l%g, B h%.1f l%g%s)" % (d, b["full"], p["hA"], p["lA"], p["hB"], p["lB"], ", A covered" if b["A_covered"] else ""))
        print("  conv %.2f %3d: %s" % (c, a, "; ".join(row)))
print("\n2. FULL/P0 by drawing and angle band (all FULL runs of grid points)")
for d in D:
    for lo, hi in ((15, 30), (45, 60), (75, 90), (120, 120)):
        rs = sorted(r["full"] / sm[(r["key"], d)]["p0"] for r in full if r["drawing"] == d and lo <= r["pt"]["ang"] <= hi and sm[(r["key"], d)]["p0"] > 0)
        if rs:
            print("  %-6s %3d-%3d deg: n %3d  min %.2f median %.2f max %.2f" % (d, lo, hi, len(rs), rs[0], rs[len(rs) // 2], rs[-1]))
print("\n3. Sweep at 120 deg: screened points by P0 band, and how many were run in FULL")
for c in (0.10, 0.25):
    rs = [r for r in scr if r["drawing"] == "sweep" and r["pt"]["conv"] == c and r["pt"]["ang"] == 120]
    for lo, hi in ((0.003, 0.0048), (0.0048, 0.01), (0.01, 1)):
        sel = [r for r in rs if lo <= r["p0"] < hi]
        ran = [r for r in sel if any(f["key"] == r["key"] and f["drawing"] == "sweep" for f in full)]
        print("  conv %.2f P0 in [%.4f, %.4f): %3d points, %d run in FULL" % (c, lo, hi, len(sel), len(ran)))
print("\n4. Rank agreement P0 vs FULL among points run under all three drawings (which drawing moves the cell most)")
keys = {r["key"] for r in full}
agree = tot = 0
for k in sorted(keys):
    fr = {r["drawing"]: r["full"] for r in full if r["key"] == k}
    if len(fr) == 3:
        p = {d: sm[(k, d)]["p0"] for d in D}
        tot += 1; agree += max(fr, key=fr.get) == max(p, key=p.get)
        print("  %-34s largest by FULL %-6s by P0 %-6s" % (k, max(fr, key=fr.get), max(p, key=p.get)))
print("  agree %d of %d" % (agree, tot))
print("\n5. Smallest angle from which the screen's P0 is below the threshold, by A's own height (both conversions; max over the rest)")
for d in D:
    for th in (0.01, 0.003):
        out = []
        for hA in [s / 10 for s in range(1, 10)]:
            mx = {}
            for r in scr:
                if r["drawing"] == d and r["pt"]["hA"] == hA:
                    mx[r["pt"]["ang"]] = max(mx.get(r["pt"]["ang"], 0), r["p0"])
            a_star = 180
            for a in sorted(A, reverse=True):
                if mx.get(a, 0) >= th:
                    break
                a_star = a
            out.append("%d" % a_star)
        print("  %-6s P0 < %.3f: by A's height 0.1..0.9: %s" % (d, th, " ".join(out)))
print("\n6. Lone travel of A in the window (FULL runs), for scale")
for d in D:
    lt = sorted(r["lone_travel"] for r in full if r["drawing"] == d)
    print("  %-6s min %.4f median %.4f max %.4f" % (d, lt[0], lt[len(lt) // 2], lt[-1]))
