# SPDX-License-Identifier: MIT
"""Numbers for RESULTS.md (tracker #21): the package's regions and flow against the #17, #19 and #20 packets.

The law of motion is a declared synthetic law under test (obelisk.flow.LAW_STATUS). The drawing
rule is not selected; the tent is the default selection for testing and every number is given
under tent, sector and sweep.

    python3 -u records/runs/20261023-flow-tent-default/report.py [section ...]

Sections A-K (default: all). About 15-25 minutes in all; J and K are the long ones.
"""
import math
import sys
import time

import _load  # noqa: F401

from obelisk import flow as F
from obelisk import regions as R
from obelisk.geometry import Place
from obelisk.worlds.flow_world import generate_flow_world, read_flow_world

D = R.DRAWINGS
O, P, P2, O2 = Place(3, 0, 0.9), Place(2, 0, 0.6), Place(2, 0, 0.3), Place(2.04, 0, 0.592)


def head(s):
    print("\n" + s, flush=True)


def a():
    head("A. One cell: exact sections vs closed forms (tent, sweep); error estimate")
    for r, h in [(0.8, 0.8), (2.0, 0.6), (3.0, 0.9), (1.6, 0.6), (3.0, 0.0), (0.25, 0.875)]:
        row = []
        for d in ("tent", "sweep"):
            g, e = R.section_gap_estimate([Place(r, 0, h)], d)
            row.append(f"{d} {g:.10f} (closed {R.gap_one_cell(r, h, d):.10f}, diff {g - R.gap_one_cell(r, h, d):+.1e})")
        print(f"  ({r}, {h}): " + ";  ".join(row))


def b():
    head("B. #17 examples (packet: sections 240-gon/800 slices; quadrature for the sector)")
    for name, cells in (("{o}", [O]), ("{o,p}", [O, P]), ("{o,p'}", [O, P2]), ("{o2}", [O2]), ("{o2,p'}", [O2, P2])):
        print(f"  {name:8s} " + "  ".join(f"{d} {R.drawing_rule(cells, d).gap:.5f} (+-{R.drawing_rule(cells, d).upper - R.drawing_rule(cells, d).volume:.1e})" for d in D))
    print("  packet: tent {o} 0.9481, {o,p} 0.9481, {o,p'} 0.9744, {o2} 0.4799, {o2,p'} 0.5253; sector 2.0958 x3, 0.7694 -> 0.7745; sweep unchanged")
    print(f"  tent rise {R.drawing_gap([O, P2]) - R.drawing_gap([O]):.5f} (packet sections 0.0263, targeted MC 0.0262 +- 0.0007)")
    print(f"  polygon check (64-gon, 40 slices): tent {{o,p'}} {R.polygon_section_gap([O, P2], 'tent', 64, 40):.5f}, sweep {R.polygon_section_gap([O, P2], 'sweep', 64, 40):.5f}")
    print("  doubling distance from A, (0.8,0,0.8) -> (1.6,0,0.6): " + "  ".join(
        f"{d} x{R.gap_one_cell(1.6, 0.6, d) / R.gap_one_cell(0.8, 0.8, d):.4f}" for d in D) + "   (packet 2.000, 7.153, 1.607)")


def c():
    head("C. Reach from A (#19 R1, R2): grid n x n over tilts 45-90 degrees")
    p = Place(0.8, 0, 0.8)
    for n in (90, 180):
        t = time.time()
        print(f"  n={n}: one cell (0.8,0,0.8) " + "  ".join(f"{d} {R.gap_by_reach([p], d, n, n):.5f}/{R.gap_one_cell(0.8, 0.8, d):.5f}" for d in D)
              + f"   ({time.time() - t:.0f} s)")
    print(f"  two cells {{o, p'}} n=90: tent {R.gap_by_reach([O, P2], 'tent', 90, 90):.5f} (sections {R.drawing_gap([O, P2], 'tent'):.5f});"
          f" sector {R.gap_by_reach([O, P2], 'sector', 90, 90):.5f} (quadrature {R.drawing_gap([O, P2], 'sector'):.5f})")
    a_, b_ = Place(0.25, 0, 0.875), Place(0.625, 0, 0.4375)
    for n in (90, 180):
        for d in D:
            w = R.window_split([a_], [b_], d, n, n)
            closed = R.gap_one_cell(0.625, 0.4375, d) - R.gap_one_cell(0.25, 0.875, d)
            print(f"  #10 move, n={n}, {d:6s}: gained {w.gained:+.5f}, lost {-w.lost:+.5f}, net {w.net:+.5f}   closed-form net {closed:+.5f}")
    print("  packet (90x90 whole hemisphere): tent gained 0, lost 0.02100; sector gained 0.00234, lost 0.00107, net +0.00127")


def d_():
    head("D. Two cells at (2, 0.6), by angle: union gap (rising = attraction)")
    print("  angle   " + "   ".join(f"{d:>8s}" for d in D))
    for deg in (10, 30, 60, 90, 120, 150, 157, 180):
        a = math.radians(deg)
        cells = [Place(2, 0, 0.6), Place(2 * math.cos(a), 2 * math.sin(a), 0.6)]
        print(f"  {deg:4d}    " + "   ".join(f"{R.drawing_gap(cells, d):.5f}" for d in D))
    print(f"  sum of the two alone: " + "   ".join(f"{2 * R.gap_one_cell(2, 0.6, d):.5f}" for d in D)
          + f";  wedges separate at 2 arccos(1/5) = {2 * math.degrees(math.acos(0.2)):.2f} deg")
    print("  packet (48-gon tent; quadrature sector): tent 0.5882 0.7448 0.8639 0.9149 0.9333 0.9368 0.9368; sector 0.9403 1.2110 1.4090 1.4777 1.4994 1.5033 1.5033")


def e():
    head("E. Lone cell: start direction, off 'toward the surface' / off 'toward the apex' (packet values in brackets)")
    packet = {"tent": [(5.4, 77.0), (8.7, 67.7), (9.4, 65.7), (2.2, 85.1), (9.9, 64.4)],
              "sector": [(14.6, 56.9), (15.4, 43.7), (14.1, 70.4), (7.1, 75.8), (27.2, 81.6)],
              "sweep": [(7.7, 79.3), (17.5, 76.6), (26.7, 83.0), (6.3, 89.1), (31.1, 85.6)]}
    starts = [(0.25, 0.875), (0.8, 0.8), (2.0, 0.6), (0.9, 0.3), (3.0, 0.5)]
    for d in D:
        row = []
        for (r, h), (ps, pa) in zip(starts, packet[d]):
            (vx, _, vh), = F.velocity([F.FlowCell("x", r, 0, h)], F.FlowSetting(drawing=d))
            ang = lambda u, w: math.degrees(math.acos((u[0] * w[0] + u[1] * w[1]) / math.hypot(*u) / math.hypot(*w)))  # noqa: E731
            row.append(f"({r},{h}) {ang((vx, vh), (-1, -1)):.1f}/{ang((vx, vh), (-r, 1 - h)):.1f} [{ps}/{pa}]")
        print(f"  {d:6s} " + "  ".join(row))
    bad = {d: 0 for d in D}
    total = 0
    for h in [0.02 + 0.06 * i for i in range(16)]:
        for r in [1 - h + x for x in (0.01, 0.05, 0.2, 0.5, 1.0, 2.0, 3.0)]:
            total += 1
            for d in D:
                (vx, _, vh), = F.velocity([F.FlowCell("x", r, 0, h)], F.FlowSetting(drawing=d))
                bad[d] += not (vx < 0 and vh < 0)
    print(f"  inward-and-down on a grid of {total} starts (h 0.02-0.92, departure 0.01-3): violations " + ", ".join(f"{d} {bad[d]}" for d in D))


def f():
    head("F. Landing map (height on the surface; rim = the floor's rim), max_step 0.005, RK2; packet Euler 0.02 in brackets")
    packet = {"tent": ["0.779 0.622 0.389 0.121 0 0", "- 0.537 0.321 0.041 0 0", "- 0.442 0.233 0 0 0", "- - 0.140 0 0 0", "- - 0.043 0 0 0"],
              "sector": ["0.811 0.696 0.549 0.351 0 0", "- 0.572 0.416 0.214 0 0", "- 0.447 0.290 0.051 0 0", "- - 0.160 0 0 0", "- - 0.045 0 0 0"],
              "sweep": ["0.776 0.606 0.343 0 0 0", "- 0.529 0.274 0 0 0", "- 0.441 0.214 0 0 0", "- - 0.132 0 0 0", "- - 0.042 0 0 0"]}
    hs, rs = [0.9, 0.7, 0.5, 0.3, 0.1], [0.3, 0.6, 1.0, 1.5, 2.0, 3.0]
    for d in D:
        t = time.time()
        m = F.landing_map(hs, rs, F.FlowSetting(drawing=d))
        print(f"  {d} (columns r = {rs}; {time.time() - t:.0f} s)")
        for h, row, pk in zip(hs, m, packet[d]):
            cells = []
            for c in row:
                if c is None:
                    cells.append("  in ")
                elif c["height"] < 1e-9:
                    cells.append(" rim ")
                else:
                    cells.append(f"{c['height']:.3f}")
            times = " ".join("  -  " if c is None else f"{c['time']:5.2f}" for c in row)
            print(f"    h={h}: {' '.join(cells)}   [{pk}]   landing times {times}")


def g():
    head("G. Finite time (#20 W2): pull size at departure d, h = 0.5; ratio per tenfold of d")
    for d in D:
        sizes = [(dep, F.pull_size(0.5 + dep, 0.5, d)) for dep in (1e-1, 1e-2, 1e-3, 1e-4, 1e-5)]
        print(f"  {d:6s} " + "  ".join(f"{s:.5f}" for _, s in sizes) + "   ratios " + ", ".join(f"{sizes[i][1] / sizes[i + 1][1]:.3f}" for i in range(4)))
    print(f"  tent asymptote (2/3) sqrt(d/t) at d=1e-3, 1e-5: {F.tent_pull_asymptote(1e-3, 0.5):.5f}, {F.tent_pull_asymptote(1e-5, 0.5):.6f}")
    print("  landing time from (0.8, 0.8) under gradient speed, by max_step:")
    for d in D:
        row = [F.one_cell_landing(0.8, 0.8, F.FlowSetting(drawing=d, max_step=ms))["time"] for ms in (0.02, 0.005, 0.001)]
        print(f"    {d:6s} " + "  ".join(f"{t_:.5f}" for t_ in row))
    out = F.run([F.FlowCell("x", 0.8, 0, 0.8)], F.FlowSetting(speed_law="gradient_x_departure"), max_time=400.0)
    deps = [(row[0], row[4]) for row in out.trajectory["x"]]
    pick = [next(dd for tt, dd in deps if tt >= T) for T in (1, 10, 100, 399)]
    print(f"  gradient x departure from (0.8, 0.8), tent: landed {out.landed['x']}; departure at t = 1, 10, 100, 399: "
          + ", ".join(f"{x:.2e}" for x in pick))


def h_():
    head("H. Tucked cell (#20 W4): o = (3,0,0.9) covers p = (2,0,0.6)")
    for d in D:
        go, gp = F.gradient([F.FlowCell("o", 3, 0, 0.9), F.FlowCell("p", 2, 0, 0.6)], F.FlowSetting(drawing=d))
        print(f"  {d:6s} gradient on o ({go[0]:.4f}, {go[1]:.4f}, {go[2]:.4f});  on p {gp}")
    print("  packet: tent o (0.3333, 0, 0.5222) at difference step 0.02, p (0,0,0); sector o (0.9357, 0, 2.554), p (0,0,0)")


def i_():
    head("I. Attraction around the axis: azimuthal velocity of cell 2 toward cell 1 (negative = toward)")
    for d in D:
        row = []
        for deg in (60, 120):
            a = math.radians(deg)
            v = F.velocity([F.FlowCell("a", 2, 0, 0.6), F.FlowCell("b", 2 * math.cos(a), 2 * math.sin(a), 0.6)], F.FlowSetting(drawing=d))[1]
            row.append(f"{deg} deg {-math.sin(a) * v[0] + math.cos(a) * v[1]:+.5f} (full {tuple(round(x, 4) for x in v)})")
        print(f"  {d:6s} " + ";  ".join(row))
    print("  packet: tent -0.0690, -0.0076; sector -0.1062, -0.0093")
    head("I2. Sign of the azimuthal pull on a grid: h in {0.3, 0.6, 0.85}, r in {1.2, 2, 3}, angle in {30, 60, 90, 120}")
    for d in D:
        pos = zero = neg = 0
        worst = 0.0
        for h in (0.3, 0.6, 0.85):
            for r in (1.2, 2.0, 3.0):
                if r <= 1 - h:
                    continue
                for deg in (30, 60, 90, 120):
                    a = math.radians(deg)
                    v = F.velocity([F.FlowCell("a", r, 0, h), F.FlowCell("b", r * math.cos(a), r * math.sin(a), h)], F.FlowSetting(drawing=d))[1]
                    az = -math.sin(a) * v[0] + math.cos(a) * v[1]
                    if az < -1e-9:
                        neg += 1
                    elif az > 1e-9:
                        pos += 1
                        worst = max(worst, az)
                    else:
                        zero += 1
        print(f"  {d:6s} toward {neg}, away {pos} (largest {worst:.2e}), none {zero} (wedges apart)")


def j():
    head("J. Two cells from (2,0,0.6) and 60 degrees round, until both land; max_step 0.01, RK2")
    a = math.radians(60)
    for d in D:
        t = time.time()
        out = F.run([F.FlowCell("a", 2, 0, 0.6), F.FlowCell("b", 2 * math.cos(a), 2 * math.sin(a), 0.6)], F.FlowSetting(drawing=d, max_step=0.01))
        pa, pb = out.trajectory["a"], out.trajectory["b"]
        seps = [math.degrees(math.atan2(rb[2], rb[1]) - math.atan2(ra[2], ra[1])) for ra, rb in zip(pa, pb)]
        every = max(1, len(seps) // 6)
        ends = "; ".join(f"{k}: r {math.hypot(e[1], e[2]):.4f}, h {e[3]:.4f}, landed at t {out.landed[k]:.3f}" for k, e in (("a", pa[-1]), ("b", pb[-1])))
        print(f"  {d:6s} status {out.status}, {out.steps} steps, {time.time() - t:.0f} s; separation " + ", ".join(f"{s:.1f}" for s in seps[::every]) + f", end {seps[-1]:.2f}")
        print(f"         {ends}")
    print("  packet: tent 60 -> 56.8 -> 54.5 -> 53.4 -> 53.4; sector 60 -> 58.1 -> 56.6 -> 55.3 -> 55.2; both on the floor's rim")


def k():
    head("K. A planted world driven by the flow (tent), three cells, read end to end under all three drawings")
    t = time.time()
    world = generate_flow_world(seed=3, n_cells=3, n_records=5, interval=0.2, setting=F.FlowSetting(max_step=0.01))
    print(f"  generated in {time.time() - t:.0f} s; law: {world.law_status}; scale {world.scale:.5f} (tent gap at the first record)")
    for m, conf in zip(world.moments, world.configurations):
        print(f"  t={m:.2f}: " + "; ".join(f"{lab} h {conf[lab].height:.3f} d {conf[lab].departure:.3f} az {math.degrees(conf[lab].azimuth):.1f}" for lab in conf.labels))
    print(f"  landed: {world.landed}")
    for w, out in enumerate(read_flow_world(world)):
        parts = []
        for d in D:
            res = out["rules"][d]["state_law"]["signed_unit_fraction"]
            parts.append(f"{d} gap {out['rules'][d]['start_gap']:.4f}->{out['rules'][d]['end_gap']:.4f} L3 {res['l3']:+.4f} V {res['v']:+.4f} [{res['status']}]")
        print(f"  window {w} (L2 {world.l2[w]:.3f}, planted sign tent {out['planted_sign']['tent']}): " + ";  ".join(parts))


SECTIONS = {"A": a, "B": b, "C": c, "D": d_, "E": e, "F": f, "G": g, "H": h_, "I": i_, "J": j, "K": k}

if __name__ == "__main__":
    print("law of motion: " + F.LAW_STATUS)
    print("drawings: " + ", ".join(D) + " (tent = default selection for testing; not a ruling)")
    for name in (sys.argv[1:] or list(SECTIONS)):
        t0 = time.time()
        SECTIONS[name]()
        print(f"  [section {name}: {time.time() - t0:.0f} s]", flush=True)
