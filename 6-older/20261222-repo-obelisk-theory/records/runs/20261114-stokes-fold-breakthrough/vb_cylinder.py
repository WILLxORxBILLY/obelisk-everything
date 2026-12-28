"""Checks for the cylinder question: can Archimedes' map of the outside (cylinder minus cone)
onto a half ball and the fold of the inside (the cone's columns) be parts of one construction?

tracker #225 (second continuation). Agent-written, 2026-11-14. Checked numbers show the
arithmetic is right; they do not show that any model here is the theory. Your ruling W-092 ("No
cylinder. No need for it") is unchanged; the cylinder here is the enclosing region the pasted
mission asked about, and nothing is adopted.

Units: cylinder of radius 1 and height 1; the cone has its top point at the centre of the
cylinder's top face and its base on the cylinder's bottom face. A place is (r, theta, D): r the
distance from the centre line, D the depth below the top face. Inside (the cone): r <= D.
Outside: D < r <= 1. The shared interface (the cone's slanted side): r = D.

Three volume-keeping maps of the outside onto a half ball of radius 1 are compared:
  A    keeps depth:  rho^2 = r^2 - D^2   (Archimedes; the half ball hangs from the top face)
  A'   keeps depth:  rho^2 = 1 - r^2     (each level turned inside out)
  A''  column to spoke: the outside's vertical column over radius r goes to the horizontal
       spoke at height z(r) of the half ball standing on the base, 3z - z^3 = 2(1 - r^3),
       with rho^2 = (1 - z^2) D / r.
"""
from __future__ import annotations

import math
import random
from fractions import Fraction as Fr

import numpy as np
from scipy.integrate import quad
from scipy.optimize import brentq

from vb_common import rank_exact
from vb_stage1 import pauli_J
from vb_stage4 import nullspace_exact

SUPPORTS_ONLY = True
SQ2 = math.sqrt(2)


# --------------------------------------------------------------------------------------------
# independent ground truth
# --------------------------------------------------------------------------------------------
def jac_abs(to_image, r, th, D, h=1e-6):
    """|det| of the map in space, by central differences. `to_image(r, D)` returns (rho, v):
    the distance from the centre line and the vertical coordinate of the image."""
    def G(p):
        x, y, d = p
        rr = math.hypot(x, y)
        rho, v = to_image(rr, d)
        return np.array([x * rho / rr, y * rho / rr, v])
    p0 = np.array([r * math.cos(th), r * math.sin(th), D])
    J = np.stack([(G(p0 + h * e) - G(p0 - h * e)) / (2 * h) for e in np.eye(3)], axis=1)
    return abs(float(np.linalg.det(J)))


def polygon_weight(verts):
    """Integral of r dr dD over a polygon in the (r, D) half plane (its volume of revolution
    over 2 pi), by the first-moment formula."""
    tot = 0.0
    n = len(verts)
    for i in range(n):
        (x0, y0), (x1, y1) = verts[i], verts[(i + 1) % n]
        tot += (x0 + x1) * (x0 * y1 - x1 * y0)
    return abs(tot) / 6.0


def cap_weight(z):
    """Volume over 2 pi of the part of the half ball above height z."""
    return quad(lambda h: 0.5 * (1 - h * h), z, 1)[0]


def cut_weight(u, s):
    """Volume over 2 pi of the part of the outside cut off toward the top point by the straight
    line from the interface point (s, s) to the point at arclength u along the top face and then
    down the wall (u <= 1: on the top face at radius u; u > 1: on the wall at depth u - 1)."""
    start = [(u, 0.0)] if u <= 1 else [(1.0, 0.0), (1.0, u - 1.0)]
    return polygon_weight([(0.0, 0.0)] + start + [(s, s)])


def classify(rho, v, tol=1e-4):
    """Which part of the half ball's closed cross-section a point is on (v: depth or height
    measured from the flat face)."""
    if rho < tol:
        return "centre line"
    if abs(rho * rho + v * v - 1) < tol:
        return "dome"
    if v < tol:
        return "flat face"
    return "inside"


def surface_ratio(image_xyz, q, th, h=1e-6):
    """(area element of the image of the interface) / (area element of the interface), at the
    interface point of radius q, by central differences."""
    def src(a, b):
        return np.array([a * math.cos(b), a * math.sin(b), a])
    sq = (src(q + h, th) - src(q - h, th)) / (2 * h)
    st = (src(q, th + h) - src(q, th - h)) / (2 * h)
    iq = (image_xyz(q + h, th) - image_xyz(q - h, th)) / (2 * h)
    it = (image_xyz(q, th + h) - image_xyz(q, th - h)) / (2 * h)
    return float(np.linalg.norm(np.cross(iq, it)) / np.linalg.norm(np.cross(sq, st)))


LAYINGS = {
    "even": lambda s: math.cos(math.pi * s / 2),               # the mission's: distance goes evenly to angle
    "level": lambda s: (1 - s) ** 2 * (1 + 2 * s),             # level cone to level hemisphere (RESULTS C2)
}


# --------------------------------------------------------------------------------------------
# the claimed formulas
# --------------------------------------------------------------------------------------------
def install(F):
    F.cy_A = lambda r, D: (math.sqrt(max(r * r - D * D, 0.0)), D)
    F.cy_Ap = lambda r, D: (math.sqrt(max(1 - r * r, 0.0)), D)
    F.spoke_height = lambda r: brentq(lambda z: 3 * z - z ** 3 - 2 * (1 - r ** 3), 0.0, 1.0)
    F.cy_App = lambda r, D: (math.sqrt(max((1 - F.spoke_height(r) ** 2) * D / r, 0.0)), F.spoke_height(r))
    F.cy_volumes = lambda: {"inside": math.pi / 3, "outside": 2 * math.pi / 3, "half ball": 2 * math.pi / 3}
    F.cy_unified_A_from_table = lambda total, det: (total, 2 * math.sqrt(max(-det, 0.0)))   # level-keeping map on the whole cylinder
    F.cy_faces = lambda: {"A": {"interface": "centre line", "wall": "dome", "top face": "flat face"},
                          "A'": {"interface": "dome", "wall": "centre line", "top face": "flat face"},
                          "A''": {"interface": "dome", "wall": "flat face", "top face": "centre line"}}
    F.cy_torn_at_top = lambda: {"A": False, "A'": True, "A''": False}
    F.cy_interface_area = lambda: {"A'": lambda q: 1 / (SQ2 * q),
                                   "A''": lambda q: SQ2 * q / (1 - F.spoke_height(q) ** 2)}
    F.cy_twist_keeps_mirror = lambda: False
    # what a column fold that agrees with the outside's map on the interface must do
    F.cy_forced = lambda: {"A": lambda q, th: ("centre line", q),               # all angles to one point
                           "A'": lambda q, th: ("dome depth", q),               # inside out: centre line to rim
                           "A''": lambda q, th: ("dome height", F.spoke_height(q))}
    F.cy_level_dome_density = lambda: {"A'": lambda q: q * (1 - q),
                                       "A''": lambda q: (1 - q) * (1 - F.spoke_height(q) ** 2) / (2 * q)}
    F.cy_glues = lambda: {"A with the stage 3 fold": False, "A with the fold onto the centre line": True,
                          "A' with its forced laying": True, "A'' with its forced laying": True}
    F.cy_laying_at_half = lambda: (45.94, 45.0, 60.0)                           # A'' forced, even, level; degrees from the pole
    F.cy_start_top = lambda s, zeta: (-s * s + math.sqrt(s ** 4 + 4 * s * (2 - 3 * zeta + zeta ** 3))) / (2 * s)
    F.cy_needs_wall = lambda: {"even": False, "level": True}
    F.cy_joint_closes = lambda k_top, k_bottom: k_top == k_bottom               # return flow the same from every depth


# --------------------------------------------------------------------------------------------
# checks
# --------------------------------------------------------------------------------------------
def cy01(F, rec):
    """The three maps of the outside keep volume, land in the half ball, and A'' has the height
    its definition asks for (outside within radius r = cap above z(r)). Volumes 1 : 2 : 2."""
    rng = np.random.default_rng(201)
    worst, inside = 0.0, True
    for _ in range(60):
        D = rng.uniform(0.05, 0.8)
        r = rng.uniform(D + 0.05, 0.95)
        th = rng.uniform(0, 2 * math.pi)
        for f in (F.cy_A, F.cy_Ap, F.cy_App):
            worst = max(worst, abs(jac_abs(f, r, th, D) - 1))
            rho, v = f(r, D)
            inside = inside and rho * rho + v * v <= 1 + 1e-12 and v >= -1e-12
        det = np.linalg.det(pauli_J(np.array([D, r * math.cos(th), 0.0, r * math.sin(th)]))).real
        worst = max(worst, abs(F.cy_unified_A_from_table(D, det)[1] - F.cy_A(r, D)[0]))
    for r in (0.2, 0.5, 0.8, 1.0):
        within = quad(lambda s: s * s, 0, r)[0]                 # outside column over radius s has length s
        worst = max(worst, abs(within - cap_weight(F.spoke_height(r))))
    vol = F.cy_volumes()
    cone = 2 * math.pi * quad(lambda D: 0.5 * D * D, 0, 1)[0]
    outside = 2 * math.pi * quad(lambda D: 0.5 * (1 - D * D), 0, 1)[0]
    ball = 2 * math.pi * cap_weight(0.0)
    worst = max(worst, abs(cone - vol["inside"]), abs(outside - vol["outside"]), abs(ball - vol["half ball"]))
    valid_to_line = F.cy_unified_A_from_table(0.6, 0.02)[1] == 0.0      # a valid table (det >= 0) goes to the centre line
    rec.check("CY-01", worst < 2e-6 and inside and valid_to_line,
              f"A, A', A'' keep volume and land in the half ball; inside : outside : half ball = 1 : 2 : 2; max|diff|={worst:.1e}")


def cy02(F, rec):
    """What becomes of the outside's three faces under each map, where each map is torn, and the
    area factor on the interface."""
    maps = {"A": F.cy_A, "A'": F.cy_Ap, "A''": F.cy_App}
    faces = F.cy_faces()
    ok = True
    eps = 1e-10
    for name, f in maps.items():
        got = {"interface": {classify(*f(D + eps, D)) for D in (0.3, 0.6)},
               "wall": {classify(*f(1 - eps, D)) for D in (0.3, 0.6)},
               "top face": {classify(*f(r, eps)) for r in (0.4, 0.7)}}
        ok = ok and all(got[k] == {faces[name][k]} for k in got)
        spread = []
        for th in np.linspace(0, 2 * math.pi, 9)[:-1]:
            for a in (0.2, 0.5, 0.7):                           # points of the outside within 1e-3 of the top point
                r, D = 1e-3 * math.cos(a), 1e-3 * math.sin(a)
                rho, v = f(r, D)
                spread.append([rho * math.cos(th), rho * math.sin(th), v])
        spread = np.array(spread)
        diam = float(np.max(np.linalg.norm(spread[:, None, :] - spread[None, :, :], axis=2)))
        ok = ok and (F.cy_torn_at_top()[name] == (diam > 0.5))
    worst = 0.0
    for q in (0.3, 0.6, 0.85):
        img_p = lambda a, b: np.array([F.cy_Ap(a, a)[0] * math.cos(b), F.cy_Ap(a, a)[0] * math.sin(b), a])
        img_pp = lambda a, b: np.array([F.cy_App(a, a)[0] * math.cos(b), F.cy_App(a, a)[0] * math.sin(b), F.spoke_height(a)])
        worst = max(worst, abs(surface_ratio(img_p, q, 0.7) - F.cy_interface_area()["A'"](q)),
                    abs(surface_ratio(img_pp, q, 0.7) - F.cy_interface_area()["A''"](q)))
    wall_keeps_area = abs(surface_ratio(lambda a, b: np.array([F.cy_A(1.0, a)[0] * math.cos(b), F.cy_A(1.0, a)[0] * math.sin(b), a]),
                                        0.5, 0.3) * SQ2 * 0.5 - 1) < 1e-6   # wall element d(theta) dD against sqrt2 q dq d(theta) at q = 0.5
    rec.check("CY-02", ok and worst < 1e-5 and wall_keeps_area,
              f"A crushes the interface to the centre line, A' the wall (and is torn at the top point), A'' the top face; area factors on the interface; max|diff|={worst:.1e}")


def cy03(F, rec):
    """With turns only, a level-keeping map may also twist each level; the twisted map still
    keeps volume and commutes with turns, but not with mirrors."""
    twist = lambda r: 1.7 * r

    def twisted(p):
        x, y, d = p
        r, th = math.hypot(x, y), math.atan2(y, x)
        rho = math.sqrt(r * r - d * d)
        return np.array([rho * math.cos(th + twist(r)), rho * math.sin(th + twist(r)), d])
    rng = np.random.default_rng(203)
    worst, mirror_gap = 0.0, 0.0
    for _ in range(30):
        D = rng.uniform(0.05, 0.7)
        r = rng.uniform(D + 0.05, 0.95)
        th = rng.uniform(0, 2 * math.pi)
        p0 = np.array([r * math.cos(th), r * math.sin(th), D])
        h = 1e-6
        J = np.stack([(twisted(p0 + h * e) - twisted(p0 - h * e)) / (2 * h) for e in np.eye(3)], axis=1)
        worst = max(worst, abs(abs(np.linalg.det(J)) - 1))
        c, s_ = math.cos(0.9), math.sin(0.9)
        R = np.array([[c, -s_, 0], [s_, c, 0], [0, 0, 1]])
        worst = max(worst, float(np.max(np.abs(twisted(R @ p0) - R @ twisted(p0)))))
        M = np.diag([1.0, -1.0, 1.0])
        mirror_gap = max(mirror_gap, float(np.max(np.abs(twisted(M @ p0) - M @ twisted(p0)))))
    rec.check("CY-03", worst < 2e-6 and (F.cy_twist_keeps_mirror() == (mirror_gap < 1e-6)),
              f"a twisted level-keeping map keeps volume and commutes with turns; it misses the mirror by {mirror_gap:.2f}")


def _stage3_point(q, th, zeta):
    """Where the stage 3 fold lays the column over (q, theta): on the hemisphere standing on the
    base, at height zeta(q) above the base; returned as (x, y, depth below the top face)."""
    z = zeta(q)
    s = math.sqrt(max(1 - z * z, 0.0))
    return np.array([s * math.cos(th), s * math.sin(th), 1 - z])


def cy04(F, rec):
    """Gluing on the interface. With A the interface has one image for the outside (a point of
    the centre line, the same for every angle) and another for the stage 3 fold (a point of the
    hemisphere, different for every angle): no gluing. The three constructions that do glue."""
    d = 1e-9
    ok = True
    # A against the stage 3 fold: same outside image for two angles, different fold images
    a1, a2 = F.cy_A(0.5 + d, 0.5), F.cy_A(0.5 + d, 0.5)
    out1 = np.array([a1[0] * math.cos(0.3), a1[0] * math.sin(0.3), a1[1]])
    out2 = np.array([a2[0] * math.cos(2.1), a2[0] * math.sin(2.1), a2[1]])
    in1, in2 = _stage3_point(0.5, 0.3, LAYINGS["even"]), _stage3_point(0.5, 2.1, LAYINGS["even"])
    same_outside = np.linalg.norm(out1 - out2) < 1e-3
    different_inside = np.linalg.norm(in1 - in2) > 0.5
    ok = ok and (F.cy_glues()["A with the stage 3 fold"] == (not (same_outside and different_inside)))
    # the three that glue: images of places just outside and just inside the interface agree
    forced = F.cy_forced()
    gaps = {}
    for q in (0.3, 0.6, 0.9):
        for th in (0.4, 2.9):
            rho, v = F.cy_A(q + d, q)
            kind, val = forced["A"](q - d, th)
            gaps.setdefault("A with the fold onto the centre line", []).append(math.hypot(rho, v - val))
            rho, v = F.cy_Ap(q + d, q)
            kind, val = forced["A'"](q - d, th)
            gaps.setdefault("A' with its forced laying", []).append(math.hypot(rho - math.sqrt(1 - val * val), v - val))
            rho, v = F.cy_App(q + d, q)
            kind, val = forced["A''"](q - d, th)
            gaps.setdefault("A'' with its forced laying", []).append(math.hypot(rho - math.sqrt(1 - val * val), v - val))
    for name, g in gaps.items():
        ok = ok and (F.cy_glues()[name] == (max(g) < 1e-3))
    # the laying A'' forces, against the two layings of stage 3, at half the radius
    got = (math.degrees(math.acos(F.spoke_height(0.5))), math.degrees(math.acos(LAYINGS["even"](0.5))),
           math.degrees(math.acos(LAYINGS["level"](0.5))))
    # a level cone laid on the dome: amount per unit dome area, from the column's amount and the dome's area
    worst = 0.0
    h = 1e-5
    for q in (0.2, 0.5, 0.8):
        column = q * (1 - q)                                    # amount per dq d(theta) for cone density 1
        worst = max(worst, abs(column / 1.0 - F.cy_level_dome_density()["A'"](q)))            # dome area per dq d(theta) is 1 (depth = q)
        dz = abs(F.spoke_height(q + h) - F.spoke_height(q - h)) / (2 * h)                       # dome area per dq d(theta) is |dz/dq|
        worst = max(worst, abs(column / dz - F.cy_level_dome_density()["A''"](q)))
    rec.check("CY-04", ok and np.allclose(got, F.cy_laying_at_half(), atol=5e-3) and worst < 1e-6,
              f"A cannot be glued to the stage 3 fold; three constructions glue; A'' lays half the radius at {got[0]:.2f} degrees from the pole (stage 3: {got[1]:.0f} and {got[2]:.0f}); max|diff|={worst:.1e}")


def cy05(F, rec):
    """Other layings. Cutting the outside by straight lines from the interface to the top face
    (and, if needed, the wall) gives a volume-keeping map of the outside for the even laying and
    for the level laying as well: the lines exist, are ordered, and do not cross."""
    ok, worst = True, 0.0
    grid = [0.02 * k for k in range(1, 50)]
    needs = {}
    for name, zeta in LAYINGS.items():
        us = []
        for s in grid:
            target = cap_weight(zeta(s))
            u = brentq(lambda x: cut_weight(x, s) - target, 1e-12, 2 - 1e-12)
            us.append(u)
            if u <= 1:
                worst = max(worst, abs(u - F.cy_start_top(s, zeta(s))))
        ok = ok and all(b > a for a, b in zip(us, us[1:]))       # ordered: the lines do not cross
        needs[name] = max(us) > 1
    own = [brentq(lambda x: cut_weight(x, s) - cap_weight(F.spoke_height(s)), 1e-12, 2 - 1e-12) for s in grid]
    worst = max(worst, max(abs(u - s) for u, s in zip(own, grid)))          # A'' itself: the vertical columns
    rec.check("CY-05", ok and worst < 1e-8 and needs == F.cy_needs_wall(),
              f"ordered cutting lines exist for the even and the level laying (the level one needs the wall: {needs['level']}); A'' is the case of vertical lines; max|diff|={worst:.1e}")


def cy06(F, rec):
    """The joint reduced state (every outside cell, and the total of every inside column) under
    an exchange across the interface. It has a law of its own exactly when the return flow from
    the inside is the same from every depth; absorption alone always closes."""
    rng = random.Random(206)
    ok, seen = True, set()
    cases = [(Fr(0), Fr(0)), (Fr(1), Fr(1)), (Fr(1), Fr(0)), (Fr(2), Fr(1, 2)), (Fr(0), Fr(3, 2)), (Fr(5, 3), Fr(5, 3)), (Fr(1), Fr(101, 100)), (Fr(1, 100), Fr(0))]
    for k_top, k_bottom in cases:
        for _ in range(6):
            # cells: 0,1 outside; 2,3 top of columns 1,2; 4,5 bottom of columns 1,2
            L = [[Fr(0)] * 6 for _ in range(6)]

            def move(src, dst, rate):
                L[dst][src] += rate
                L[src][src] -= rate
            k_in = Fr(rng.randint(1, 4), 2)
            for c in (0, 1):
                move(c, 2 + c, k_in)                             # absorbed: outside cell to the top of its column
                move(2 + c, c, k_top)                            # returned from the top
                move(4 + c, c, k_bottom)                         # returned from the bottom
                move(2 + c, 4 + c, Fr(rng.randint(0, 3), 2))     # exchange within the column
                move(4 + c, 2 + c, Fr(rng.randint(0, 3), 2))
            g, hh = Fr(rng.randint(0, 3), 2), Fr(rng.randint(0, 3), 2)
            move(0, 1, g); move(1, 0, g)                         # carrying along the outside
            for lay in (2, 4):
                move(lay, lay + 1, hh); move(lay + 1, lay, hh)   # carrying along the inside, the same at both depths
            conserved = all(sum(L[i][j] for i in range(6)) == 0 for j in range(6))
            view = [[Fr(int(j == 0)) for j in range(6)], [Fr(int(j == 1)) for j in range(6)],
                    [Fr(int(j in (2, 4))) for j in range(6)], [Fr(int(j in (3, 5))) for j in range(6)]]
            closes = True
            for k in nullspace_exact(view):
                Lk = [sum((L[i][j] * k[j] for j in range(6)), Fr(0)) for i in range(6)]
                if any(sum((row[j] * Lk[j] for j in range(6)), Fr(0)) != 0 for row in view):
                    closes = False
            ok = ok and conserved and (F.cy_joint_closes(k_top, k_bottom) == closes)
            seen.add(closes)
    rec.check("CY-06", ok and seen == {True, False} and rank_exact([[Fr(1), Fr(0)], [Fr(0), Fr(1)]]) == 2,
              "joint reduced state closes exactly when the return flow is the same from every depth (exact, 48 laws; the total is conserved in all)")


def cy07(F, rec):
    """Pins: the numbers quoted in CYLINDER-AND-FOLD.md, recomputed from the entries above."""
    qs = (0.1, 0.25, 0.5, 0.75, 0.9)
    forced = [math.degrees(math.acos(F.spoke_height(q))) for q in qs]
    even = [math.degrees(math.acos(LAYINGS["even"](q))) for q in qs]
    level = [math.degrees(math.acos(LAYINGS["level"](q))) for q in qs]
    dens_pp = [F.cy_level_dome_density()["A''"](q) for q in qs]
    dens_p = [F.cy_level_dome_density()["A'"](q) for q in qs]
    ok = np.allclose(forced, [13.08, 26.35, 45.94, 65.92, 79.47], atol=6e-3)
    ok = ok and np.allclose(even, [9.0, 22.5, 45.0, 67.5, 81.0], atol=1e-9)
    ok = ok and np.allclose(level, [13.59, 32.46, 60.0, 81.01, 88.40], atol=6e-3)
    ok = ok and np.allclose(dens_pp, [0.230, 0.295, 0.258, 0.139, 0.054], atol=6e-4)
    ok = ok and np.allclose(dens_p, [0.09, 0.1875, 0.25, 0.1875, 0.09], atol=1e-12)
    ok = ok and abs(F.cy_interface_area()["A'"](0.5) - 1.4142) < 1e-4 and abs(F.cy_interface_area()["A''"](0.5) - 1.3695) < 1e-4 and abs(F.spoke_height(0.5) - 0.6955) < 1e-4
    rec.check("CY-07", ok, "quoted numbers: the laying A'' forces at five radii, the two stage 3 layings, a level cone's density on the dome under A' and A''")


CHECKS = [("CY-07", cy07), ("CY-01", cy01), ("CY-02", cy02), ("CY-03", cy03), ("CY-04", cy04), ("CY-05", cy05), ("CY-06", cy06)]


def run(F, rec, only=None):
    for cid, fn in CHECKS:
        if only is None or cid in only:
            fn(F, rec)
    return rec


# --------------------------------------------------------------------------------------------
# planted errors
# --------------------------------------------------------------------------------------------
def _set(name, value):
    def mutate(G):
        setattr(G, name, value)
    return mutate


def _m_faces(G):
    t = G.cy_faces()
    t["A"] = {"interface": "dome", "wall": "centre line", "top face": "flat face"}
    G.cy_faces = lambda: t


def _m_torn(G):
    G.cy_torn_at_top = lambda: {"A": False, "A'": False, "A''": False}


def _m_area(G):
    old = G.cy_interface_area()
    G.cy_interface_area = lambda: {"A'": lambda q: 1 / q, "A''": old["A''"]}


def _m_forced(G):
    old = G.cy_forced()
    G.cy_forced = lambda: {"A": old["A"], "A'": lambda q, th: ("dome depth", math.cos(math.pi * q / 2)), "A''": old["A''"]}


def _m_density(G):
    old = G.cy_level_dome_density()
    G.cy_level_dome_density = lambda: {"A'": old["A'"], "A''": lambda q: (1 - q) * (1 - G.spoke_height(q) ** 2) / q}


def _m_glue(G):
    t = G.cy_glues()
    t["A with the stage 3 fold"] = True
    G.cy_glues = lambda: t


MUTANTS = [
    ("MC-p", "A'' with rho^2 = (1 - z^2) D, the division by r dropped", _set("cy_App", lambda r, D: (math.sqrt(max((1 - brentq(lambda z: 3 * z - z ** 3 - 2 * (1 - r ** 3), 0.0, 1.0) ** 2) * D, 0.0)), brentq(lambda z: 3 * z - z ** 3 - 2 * (1 - r ** 3), 0.0, 1.0))), {"CY-01"}),
    ("MC-a", "A'' with the height from 3z - z^3 = 2(1 - r^2)", _set("spoke_height", lambda r: brentq(lambda z: 3 * z - z ** 3 - 2 * (1 - r ** 2), 0.0, 1.0)), {"CY-01"}),
    ("MC-b", "A' taken as rho = 1 - r", _set("cy_Ap", lambda r, D: (1 - r, D)), {"CY-01"}),
    ("MC-c", "inside : outside taken as 1 : 1", _set("cy_volumes", lambda: {"inside": math.pi / 3, "outside": math.pi / 3, "half ball": 2 * math.pi / 3}), {"CY-01"}),
    ("MC-d", "Archimedes' map claimed to lay the interface on the dome", _m_faces, {"CY-02"}),
    ("MC-e", "A' claimed continuous at the top point", _m_torn, {"CY-02"}),
    ("MC-f", "area factor on the interface under A' without the root of two", _m_area, {"CY-02"}),
    ("MC-g", "a twisted map claimed to commute with mirrors", _set("cy_twist_keeps_mirror", lambda: True), {"CY-03"}),
    ("MC-h", "A' claimed compatible with the even laying of stage 3", _m_forced, {"CY-04"}),
    ("MC-i", "level cone's density on the dome under A'' without the factor one half", _m_density, {"CY-04"}),
    ("MC-j", "Archimedes' map claimed to glue to the stage 3 fold", _m_glue, {"CY-04"}),
    ("MC-k", "A'' claimed to lay half the radius at 45 degrees exactly", _set("cy_laying_at_half", lambda: (45.0, 45.0, 60.0)), {"CY-04"}),
    ("MC-l", "start of the cutting line with 2 s in place of 4 s under the root", _set("cy_start_top", lambda s, zeta: (-s * s + math.sqrt(s ** 4 + 2 * s * (2 - 3 * zeta + zeta ** 3))) / (2 * s)), {"CY-05"}),
    ("MC-m", "the level laying claimed to need only the top face", _set("cy_needs_wall", lambda: {"even": False, "level": False}), {"CY-05"}),
    ("MC-n", "joint state claimed to close whenever nothing returns from the top", _set("cy_joint_closes", lambda k_top, k_bottom: k_top == 0), {"CY-06"}),
    ("MC-o", "joint state claimed always closed", _set("cy_joint_closes", lambda k_top, k_bottom: True), {"CY-06"}),
]
