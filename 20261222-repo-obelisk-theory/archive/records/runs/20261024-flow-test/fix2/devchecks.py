import sys, os, types, math, time
SRC = sys.argv[1]
pkg = types.ModuleType("obelisk"); pkg.__path__ = [os.path.join(SRC, "obelisk")]; sys.modules["obelisk"] = pkg; sys.path.insert(0, SRC)
import obelisk.flow as F, obelisk.regions as R, obelisk.polar as PO
from obelisk.geometry import Place
# (a) landed sector cell
h = 0.358536; t = 1 - h; r = t * (1 + 4.4e-16)
pl = [Place(r, 0.0, h)]
print("(a) sector gap at R=1+4.4e-16: rule", R.drawing_rule(pl, "sector").gap, "drawn", F.drawn_gap(pl, F.FlowSetting(drawing="sector")))
for e in (1e-14, 1e-10, 1e-8):
    pl = [Place(t * (1 + e), 0.0, h)]
    print("    R-1=%g sector gap %.6e" % (e, F.drawn_gap(pl, F.FlowSetting(drawing="sector"))))
# (b) dev tucked pair: o far and high, p inside its region near the floor side
for d in R.DRAWINGS:
    s = F.FlowSetting(drawing=d, max_step=0.01)
    o = F.FlowCell("o", 2.6, 0.0, 0.85); p = F.FlowCell("p", 1.8, 0.0, 0.55)
    print("(b)", d, "p covered at start", R.member(p.place(), o.place(), d))
    t0 = time.time(); out = F.run([o, p], s, max_time=0.8); el = time.time() - t0
    P = out.trajectory["p"]; Ot = out.trajectory["o"]
    first_move = next((i for i, (a, b) in enumerate(zip(P, P[1:])) if a[1:4] != b[1:4]), None)
    unc = None
    for i, (a, ob) in enumerate(zip(P, Ot)):
        if not R.member(Place(*a[1:4]), Place(*ob[1:4]), d): unc = i; break
    maxratio = 0
    for rows in out.trajectory.values():
        for a, b in zip(rows, rows[1:]):
            dist = math.dist(a[1:4], b[1:4])
            if dist: maxratio = max(maxratio, dist / min(0.01, max(0.1 * a[4], 1e-9)))
    print("    steps", out.steps, "first move step", first_move, "first uncovered row", unc, "max move/reach %.4f" % maxratio, "%.1f s" % el)
# (c) near-equal heights pair at low height
a = math.radians(35.4); h = 0.0751139037705
pl = [Place(1.1684414663, 0, h), Place(1.1684414658 * math.cos(a), 1.1684414658 * math.sin(a), h + 7.8e-11)]
n = [0]; o_ = R._piece
def c(*x): n[0] += 1; return o_(*x)
R._piece = c; t0 = time.time(); g = R.section_gap_estimate(pl, "tent", with_error=False)[0]; el = time.time() - t0; R._piece = o_
pl2 = [pl[0], Place(pl[1].x, pl[1].y, h)]
g2 = R.section_gap_estimate(pl2, "tent", with_error=False)[0]
print("(c) near-equal heights: pieces", n[0], "%.2f s" % el, "gap %.15g" % g, "equal-height gap %.15g" % g2, "diff %.2e" % (g - g2))
