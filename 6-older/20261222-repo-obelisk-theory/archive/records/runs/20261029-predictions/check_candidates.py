"""tracker #100 -- numeric spot-checks of candidates 3, 4 and 5 of PREDICTIONS.md (alpha-trion).

Not a test of the theory and not evidence about any real system: it checks, on the package's own
computation of the three built drawings (tent, sector, sweep), the signs that PREDICTIONS.md derives
from Lean-proved region facts. The motion is the steepest descent of the drawn gap (any non-negative
speed; the sign checks do not depend on the speed). Activation is not used.

K3: for every uncovered cell in random interacting configurations, the derivative of the gap along
    the outward ray from A, <grad_i g, (p_i - A)/|p_i - A|>, is >= 0 (so under steepest descent no
    cell gets farther from A).
K4: a cell strictly inside a farther cell's tent (the farther cell at least sqrt 2 from A) is covered
    under all three drawings, and so are its six neighbours at +-0.02 in x, y and height (a declared margin:
    q is at least 0.02 inside p's region along each coordinate direction, so q is not on or near the
    coverage boundary, where the package's convention, not the law, decides the motion; review #6). Two checks:
    (a) membership (regions.member) of q and the six neighbours in p's region; (b) independently of
    the package's coverage convention (regions.essential, which drawing_gap uses and which would make
    the check circular), along every direction u of a grid from A the reach of each neighbour's
    region is at most the larger of the cone's and p's reach (regions.cell_reach, exact membership),
    so the drawn region, and hence the gap, is the same with q at any of the seven places: the
    gap's gradient in q is zero. K4 checks the premise of candidate 4 (the gap is locally constant in q),
    not the motion: no flow is run.
K5: for two uncovered cells ALONE (no third cell), the azimuthal component of minus the gradient on
    each is toward the other or zero (a spot-check of Attraction.lean; #30 S3 did the same at 24 cases).
K6: three cells (review #2): p at 0 deg, q at a deg, s at b deg, all at height 0.6 and distance 2.0 from
    the axis. With s within reach of q, q's azimuthal velocity points away from p (toward the nearer s)
    under all three drawings, so "pairs only close" holds for a pair with no third cell within reach,
    not in configurations. With s beyond the reach of both p and q (wedges apart), q turns toward p.

Run: /usr/bin/python3 records/runs/20261029-predictions/check_candidates.py   (from the worktree root)
"""
import math
import os
import random
import sys
import types

HERE = os.path.dirname(os.path.abspath(__file__))
SRC = os.path.abspath(os.path.join(HERE, "..", "..", "..", "package", "src"))
pkg = types.ModuleType("obelisk")      # the package's import shim used by earlier run scripts (#30)
pkg.__path__ = [os.path.join(SRC, "obelisk")]
sys.modules["obelisk"] = pkg
sys.path.insert(0, SRC)
from obelisk.geometry import Place                      # noqa: E402
from obelisk.regions import drawing_gap, member, covered  # noqa: E402
from obelisk.flow import FlowCell, FlowSetting, gradient  # noqa: E402

DRAWINGS = ("tent", "sector", "sweep")
rng = random.Random(100)


def random_cell(label, az_centre):
    h = rng.uniform(0.05, 0.85)
    r = (1.0 - h) + rng.uniform(0.15, 1.6)
    az = az_centre + math.radians(rng.uniform(-35.0, 35.0))
    return FlowCell(label, r * math.cos(az), r * math.sin(az), h)


def k3(n_configs=12):
    worst = {d: math.inf for d in DRAWINGS}
    count = {d: 0 for d in DRAWINGS}
    for k in range(n_configs):
        cells = [random_cell(f"c{j}", 0.0) for j in range(rng.choice((2, 3)))]
        places = [c.place() for c in cells]
        for d in DRAWINGS:
            g = gradient(cells, FlowSetting(drawing=d))
            cov = covered(places, d)
            for c, gi, cv in zip(cells, g, cov):
                if cv:
                    continue
                s = math.sqrt(c.x ** 2 + c.y ** 2 + (c.height - 1.0) ** 2)
                u = (c.x / s, c.y / s, (c.height - 1.0) / s)
                rad = sum(a * b for a, b in zip(gi, u))
                worst[d] = min(worst[d], rad)
                count[d] += 1
    for d in DRAWINGS:
        print(f"K3 {d:6s}: {count[d]} uncovered cells; smallest outward-ray derivative {worst[d]:+.3e}")


def k4():
    from obelisk.regions import cell_reach, cone_reach, direction_grid
    cases = [((2.5, 0.0, 0.30), (1.6, 0.05, 0.25)), ((2.0, 0.0, 0.10), (1.4, -0.08, 0.12)),
             ((1.8, 0.3, 0.45), (1.05, 0.12, 0.30))]
    h = 0.02
    grid = [u for u, w in direction_grid(24, 72)]
    for (p, q) in cases:
        P = Place(*p)
        sP = math.sqrt(p[0] ** 2 + p[1] ** 2 + (1 - p[2]) ** 2)
        pts = [q]
        for k in range(3):
            for sgn in (1.0, -1.0):
                v = list(q)
                v[k] += sgn * h
                pts.append(tuple(v))
        row = []
        for d in DRAWINGS:
            inside = all(member(Place(*x), P, d) for x in pts)
            worst = -math.inf
            for u in grid:
                cap = max(cone_reach(u), cell_reach(P, u, d))
                for x in pts:
                    worst = max(worst, cell_reach(Place(*x), u, d) - cap)
            row.append(f"{d}: all 7 inside {inside}, largest reach excess {worst:+.1e}")
        print(f"K4 p={p} (|p-A|={sP:.2f}) q={q}: " + "; ".join(row))


def k5(n_pairs=8):
    worst = {d: math.inf for d in DRAWINGS}
    for k in range(n_pairs):
        a, b = random_cell("a", 0.0), random_cell("b", 0.0)
        places = [a.place(), b.place()]
        for d in DRAWINGS:
            if any(covered(places, d)):
                continue
            g = gradient([a, b], FlowSetting(drawing=d))
            for me, other, gi in ((a, b, g[0]), (b, a, g[1])):
                th_me, th_o = math.atan2(me.y, me.x), math.atan2(other.y, other.x)
                e_az = (-math.sin(th_me), math.cos(th_me))          # increasing azimuth
                v_az = -(gi[0] * e_az[0] + gi[1] * e_az[1])          # azimuthal velocity, unit speed
                toward = math.copysign(1.0, math.sin(th_o - th_me))  # +1 if the other is at larger azimuth
                worst[d] = min(worst[d], v_az * toward)
    for d in DRAWINGS:
        print(f"K5 {d:6s}: smallest (azimuthal velocity toward the other) {worst[d]:+.3e}")


def k6():
    def cell(label, deg, r=2.0, h=0.6):
        th = math.radians(deg)
        return FlowCell(label, r * math.cos(th), r * math.sin(th), h)
    for a, b in [(20, 26), (30, 34), (40, 44), (20, 170)]:
        cs = [cell("p", 0.0), cell("q", a), cell("s", b)]
        row = []
        for d in DRAWINGS:
            cov = covered([c.place() for c in cs], d)
            g = gradient(cs, FlowSetting(drawing=d))[1]
            th = math.radians(a)
            v_az = -(g[0] * (-math.sin(th)) + g[1] * math.cos(th))   # + means increasing azimuth: away from p
            row.append(f"{d}: covered {cov}, q azimuthal velocity {v_az:+.3f} ({'away from p' if v_az > 0 else 'toward p'})")
        print(f"K6 p 0 deg, q {a} deg, s {b} deg: " + "; ".join(row))


if __name__ == "__main__":
    k4()
    k5()
    k6()
    k3()
