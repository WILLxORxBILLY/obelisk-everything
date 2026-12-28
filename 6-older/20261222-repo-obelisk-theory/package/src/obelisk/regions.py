# SPDX-License-Identifier: MIT
"""ERA: history. Not the current model; kept runnable and tested as software. Rests on a picture a later ruling
ended: the tent, sector and sweep drawings, with the tent as the default for testing, which W-085 and W-086
archived, and the reach from A, a measure along lines from A (W-091). Rulings: W-085 (2026-11-10, "the tent is
dead"); W-086 (2026-11-10, "archive it. no longer part of the theory"); W-091 (2026-11-10, "the angle test
from A has no meaning"). Agent-written 2026-11-14 (tracker #231); it adopts and retires nothing. The current
model is stated in theory/CURRENT-POSITION.md (theory/current.md opens with it in plain words); this module's
group and evidence are in package/ERAS.json.

Three drawings of the region a configuration of cells carves around the cone:
tent, sector and sweep. Membership, deterministic N-cell volumes, and the
reach function from A with the direction-wise split of a window. Pure Python.

Nothing here selects a drawing rule (D6 and tracker #8 are open). The three
are computed side by side. ``DEFAULT_DRAWING = "tent"`` is the default
*selection for testing* only: Will, 2026-10-23, "Run the tests with tent as
default", with his stated preference for the tent recorded as a preference,
not a ruling (archive/records/runs/20261023-carry-forward-plan/PLAN.md). A caller can
always pass another drawing, and the reporting functions report all three.

The drawings (archive/records/runs/20261022-shadow-vs-minkowski/PACKET.md §2, the
envelope evidence §4 cited there). K is the reference cone, apex A = (0, 0, 1),
base radius 1 at height 0; C is the vector cone at A (directions within 45
degrees of straight down). A cell p is a place with departure >= 0.

- tent: W(p) = conv(K ∪ {p}). The package's older modules call this region
  the *shadow* (obelisk.polar ``in_shadow_of``, ``shadow_gap_one_cell``;
  obelisk.drawing ``shadow_rule``); it is the same region.
- sweep: W(p) = ([A, p] + C) cut to the slab 0 <= h <= 1 (the Minkowski
  sweep of #17). It contains the tent and hangs to the floor below the cell.
- sector: W(p) = directions in the fan of K ∪ {p} from A, out to p's own
  distance from A (FINDINGS 11.2; computed in obelisk.polar).

The drawn region of a configuration is K ∪ the union of the W(p); its gap is
its volume minus pi/3.

Sections (declared method; exact geometry, numerical quadrature). At height z
write a = 1 - z (the cone's section radius) and t = 1 - h_p. Both the tent and
the sweep section of one cell are unions over a parameter mu in [0, mu_max] of
the discs with centre mu * p_xy and radius a - mu t; centre and radius are
linear in mu, so the union is the convex hull of the end discs disc(0, a) and
disc(mu_max p_xy, a - mu_max t). The two drawings differ only in mu_max:

  tent:  mu_max = min(1, z / h_p, (1 - z) / t)   (z / h_p dropped when h_p = 0)
  sweep: mu_max = min(1, (1 - z) / t)

so they agree above the cell's height and the sweep keeps the full disc of
radius h_p - z straight below the cell. Every section contains disc(0, a) and
is convex, hence star-shaped about the axis, and the section of a union is
star-shaped with radial function the largest of the cells' radial functions.
The excess area at height z is therefore

  (1/2) integral over theta of (max_i rho_i(theta)^2 - a^2),

with rho_i the exact radial function of a hull of two discs (the larger arc,
the two tangent segments and the smaller arc; ``_Section.rho_branch``). The
theta integral is done in closed form piece by piece: between breakpoints
(each cell's window edges, where its section leaves the cone's disc, and the
ends of its small arc) the winning cell and branch is probed at ``PROBES``
points, a change is located by bisection and the piece split there (this is
where two cells' radial functions cross; a pair crossing twice between two
probes is missed, which at 8 probes cost up to 6e-5 in volume and 7-10% of a
flow gradient component, hence the default of 32), and on a piece with one winning
branch the integral is exact: (a^2 / 2)[tan(theta - phi_n) - theta] on a
tangent segment, (1/2)[b^2 psi + b (c_x sin psi - c_y cos psi)] - a^2 theta / 2
on a small arc, zero on the big arc. A crossing pair that crosses twice
between two probes would be missed; that is the one approximation in theta.
The z integral is composite Gauss-Legendre between 0, the cells'
heights and 1. The error estimate is the larger of the differences from the
same rule with half the z pieces and with half the probes; it is an
estimate, not a proved bound. The one-cell values
match the closed forms to about 1e-10 (tests/test_regions.py). This replaces
the 48-gon / 240-gon polygon sections of the #17 and #20 run scripts; the
polygon union is kept (``polygon_union_area``) as an independent check.

Covered cells. If a cell lies in another cell's region, its own region lies
inside that one (all three drawings are hereditary: the tent because a convex
hull containing p contains conv(K ∪ {p}); the sweep, #17 F1; the sector,
because p's fan lies in o's fan and s_p <= s_o). ``essential`` drops such
cells before integrating, so a covered cell contributes exactly nothing,
not a quadrature residue.

Wedge groups. ``drawing_rule`` and ``drawing_gap`` add the gaps of the wedge
groups (``components``), whose regions are disjoint outside K: a lone cell by
its closed form, a larger group by its own quadrature. That is the sum
obelisk.flow.drawn_gap descends, so a reading reports the flow's gap
(tracker #26). ``tent_rule``, ``sweep_rule`` and ``section_gap_estimate``
integrate all the cells at once.

Reach (archive/records/runs/20261023-measurement-from-a/PACKET.md T1, proved there).
Every drawn region is star-shaped about A, so it is described by its reach
rho(u) along each direction u from A, and gap = integral of
(rho(u)^3 - rho_K(u)^3) / 3 over directions. A window's raw change is the
integral of the change in rho^3 / 3, split here into the directions that
gained and those that lost. The reach of one cell's region is exact for the
sector (its own distance, or the floor, on its fan) and found for the tent and
the sweep by bisection on exact membership (star-shapedness makes the covered part of a
ray an interval from A); the direction integral is a product grid (tilt bands
by cos, azimuth uniform), which is coarse where the reach jumps.
"""
from __future__ import annotations

import math
from dataclasses import dataclass

from obelisk.geometry import Place, cone_volume
from obelisk.polar import (
    RuleVolume,
    _gauss_legendre,
    in_cone,
    in_fan_of,
    in_sector_of,
    in_shadow_of,
    sector_rule,
    shadow_gap_one_cell,
    tan_minus_angle,
    snap_to_surface,
    tent_solid_angle,
)

TAU = 2.0 * math.pi
SQRT2 = math.sqrt(2.0)
DRAWINGS = ("tent", "sector", "sweep")
DEFAULT_DRAWING = "tent"  # default selection for testing (Will, 2026-10-23); not a ruling
DRAWING_STATUS = {
    "tent": "candidate (the default selection for testing; D6 / #8 open)",
    "sector": "candidate (D6 / #8 open)",
    "sweep": "candidate (D6 / #8 open)",
}
# Section quadrature defaults (declared): z pieces per segment between heights and their
# Gauss-Legendre order; probes per theta piece for a change of the winning branch.
Z_SUB = 6
Z_ORDER = 8
PROBES = 32   # 8 missed crossings by up to 6e-5 in volume (review of #21, F3); 32 matched an independent code to 1e-6


def check_drawing(drawing: str) -> str:
    if drawing not in DRAWINGS:
        raise ValueError(f"drawing must be one of {DRAWINGS}, not {drawing!r}.")
    return drawing


# ---- membership -------------------------------------------------------------

def in_tent_of(q: Place, p: Place, tol: float = 1e-10) -> bool:
    """Whether q lies in conv(K ∪ {p}) (the package's ``in_shadow_of``)."""
    return in_shadow_of(q, p, tol)


def in_sweep_of(q: Place, p: Place, tol: float = 1e-10) -> bool:
    """Whether q lies in ([A, p] + C) cut to the slab.

    q is in it when some mu in [0, 1] has (1 - h_q) - mu (1 - h_p) >= |q_xy - mu p_xy|.
    That function of mu is concave, so its maximum is found by golden-section
    search (the #17 run's ``in_minkowski_of``).
    """
    if not 0.0 <= q.height <= 1.0:
        return False
    if in_cone(q, tol):
        return True
    tp, dq = 1.0 - p.height, 1.0 - q.height

    def g(mu: float) -> float:
        return dq - mu * tp - math.hypot(q.x - mu * p.x, q.y - mu * p.y)

    lo, hi = 0.0, 1.0
    ratio = (math.sqrt(5.0) - 1.0) / 2.0
    a, b = hi - ratio * (hi - lo), lo + ratio * (hi - lo)
    ga, gb = g(a), g(b)
    for _ in range(90):
        if ga < gb:
            lo, a, ga = a, b, gb
            b = lo + ratio * (hi - lo)
            gb = g(b)
        else:
            hi, b, gb = b, a, ga
            a = hi - ratio * (hi - lo)
            ga = g(a)
    return max(ga, gb, g(0.0), g(1.0)) >= -tol


MEMBER = {"tent": in_tent_of, "sector": in_sector_of, "sweep": in_sweep_of}


def member(q: Place, p: Place, drawing: str) -> bool:
    """Whether q lies in K ∪ W(p) under the drawing."""
    return MEMBER[check_drawing(drawing)](q, p)


def _covered_flags(places: list[Place], drawing: str) -> tuple[list[Place], list[bool]]:
    """The snapped places and, per place, whether it is dropped as covered (not counting places on
    the surface, whose region is K)."""
    check_drawing(drawing)
    cells = [snap_to_surface(p) for p in places]
    for p in cells:
        if p.height >= 1.0:
            raise ValueError("A place level with A has no tent, sector or sweep here (TC-020: not a cell position).")
    test = MEMBER[drawing]
    flags = []
    for i, p in enumerate(cells):
        covered = False
        if p.axis_distance > 1.0 - p.height:
            for j, o in enumerate(cells):
                if i == j or not test(p, o):
                    continue
                # Mutual coverage (identical cells, or cells within the membership tolerance of
                # each other): the regions agree to that tolerance, so keep exactly one, the first.
                if j > i and test(o, p):
                    continue
                covered = True
                break
        flags.append(covered)
    return cells, flags


def covered(places: list[Place], drawing: str) -> list[bool]:
    """Per place: does it lie in another cell's region (the cells ``essential`` drops as covered)?"""
    return _covered_flags(places, drawing)[1]


def essential(places: list[Place], drawing: str) -> list[Place]:
    """The cells not lying in another cell's region (see "Covered cells")."""
    cells, flags = _covered_flags(places, drawing)
    return [p for p, cov in zip(cells, flags) if not cov and p.axis_distance > 1.0 - p.height]


def wedge_half_width(p: Place) -> float:
    """arccos(1/R): every drawing's region outside K lies within this azimuth of the cell's.

    For the tent and the sweep, each section is the hull of disc(0, a) and a
    disc with centre mu p_xy and radius a - mu t, whose window half-width is
    arccos(mu t / (mu r)) = arccos(1/R) at every height; for the sector it is
    the fan's tangent-generator azimuth phi_t (obelisk.polar).
    """
    t = 1.0 - p.height
    r = p.axis_distance
    return 0.0 if r <= t else math.acos(t / r)


def components(places: list[Place], margin: float = 0.0) -> list[list[int]]:
    """Groups of cells whose wedges (``wedge_half_width``, widened by ``margin``) overlap,
    transitively. Regions of different groups are disjoint outside K, so the gap is
    the sum of the groups' gaps."""
    n = len(places)
    half = [wedge_half_width(p) + margin for p in places]
    az = [math.atan2(p.y, p.x) for p in places]
    parent = list(range(n))

    def find(i: int) -> int:
        while parent[i] != i:
            parent[i] = parent[parent[i]]
            i = parent[i]
        return i

    for i in range(n):
        for j in range(i + 1, n):
            d = abs((az[i] - az[j] + math.pi) % TAU - math.pi)
            if d < half[i] + half[j]:
                parent[find(i)] = find(j)
    groups: dict[int, list[int]] = {}
    for i in range(n):
        groups.setdefault(find(i), []).append(i)
    return list(groups.values())


# ---- one-cell closed forms ------------------------------------------------

def _e_fun(big_r: float) -> float:
    """sqrt(R^2 - 1) - arccos(1/R), cancellation-free near R = 1 (obelisk.polar.tan_minus_angle)."""
    return tan_minus_angle(big_r)


def tent_gap_one_cell(height: float, tan_tilt: float) -> float:
    """t E(R) / 3 (= ``polar.shadow_gap_one_cell``)."""
    return shadow_gap_one_cell(height, tan_tilt)


def sweep_gap_one_cell(height: float, tan_tilt: float) -> float:
    """t E(R) (3 - 3t + t^2) / 3 with t = 1 - h (#17 F5, the envelope evidence §4.4)."""
    big_r = float(tan_tilt)
    if not 0.0 <= height < 1.0 or big_r < 1.0:
        raise ValueError("Needs 0 <= h < 1 and R >= 1.")
    t = 1.0 - height
    return t * _e_fun(big_r) * (3.0 - 3.0 * t + t * t) / 3.0


def gap_one_cell(r: float, height: float, drawing: str) -> float:
    """One cell at axis distance r and height h: closed form where one exists.

    The sector closed form (s^3 / 3) Omega(R) holds for s <= sqrt(2); beyond,
    the sector quadrature of obelisk.polar is used.
    """
    check_drawing(drawing)
    if not 0.0 <= height < 1.0:
        raise ValueError("Needs 0 <= h < 1 (a place level with A is not a cell position, TC-020).")
    t = 1.0 - height
    if r <= t:
        return 0.0
    big_r = r / t
    if drawing == "tent":
        return t * _e_fun(big_r) / 3.0
    if drawing == "sweep":
        return t * _e_fun(big_r) * (3.0 - 3.0 * t + t * t) / 3.0
    s = math.hypot(r, t)
    if s <= SQRT2:
        return s ** 3 * tent_solid_angle(big_r) / 3.0
    return sector_rule([Place(r, 0.0, height)]).gap


# ---- sections -----------------------------------------------------------

def _mu_max(p: Place, z: float, drawing: str) -> float:
    t = 1.0 - p.height
    mu = min(1.0, (1.0 - z) / t)
    if drawing == "tent" and p.height > 0.0:
        mu = min(mu, z / p.height)
    return max(0.0, mu)


def sections_at(places: list[Place], z: float, drawing: str) -> list[_Section]:
    """The cells' sections at height z that reach outside the cone's disc."""
    a = 1.0 - z
    out = []
    for p in places:
        mu = _mu_max(p, z, drawing)
        if mu <= 0.0:
            continue
        cx, cy, b = mu * p.x, mu * p.y, a - mu * (1.0 - p.height)
        if math.hypot(cx, cy) + b <= a * (1.0 + 1e-15) or b < -1e-15:
            continue
        out.append(_Section(a, cx, cy, max(0.0, b)))
    return out


NEAR_POINT = 1e-7   # disc radius / centre distance below which the hit test uses c x u (_Section._arc_disc)


class _Section:
    """The hull of disc(0, a) and disc(c, b), b <= a, read radially from the axis.

    Its boundary seen from the axis is, in angle order, the big arc (radius a),
    a tangent segment on the line n_+ . x = a, the small arc of disc(c, b), and
    the other tangent segment on n_- . x = a, where n_+- are the unit normals at
    angle phi_c +- beta, cos(beta) = (a - b) / |c|.
    """

    __slots__ = ("a", "b", "cx", "cy", "d", "phi", "beta", "segs", "cuts", "lo")

    def __init__(self, a: float, cx: float, cy: float, b: float):
        self.a, self.b, self.cx, self.cy = a, b, cx, cy
        self.d = math.hypot(cx, cy)
        self.phi = math.atan2(cy, cx)
        self.beta = math.acos(max(-1.0, min(1.0, (a - b) / self.d)))
        self.segs = []
        self.cuts = [self.phi - self.beta, self.phi + self.beta]
        ux, uy = cx / self.d, cy / self.d
        for sgn in (1.0, -1.0):
            cb, sb = math.cos(self.beta), sgn * math.sin(self.beta)
            nx, ny = ux * cb - uy * sb, ux * sb + uy * cb
            p1 = (a * nx, a * ny)
            p2 = (cx + b * nx, cy + b * ny)
            self.segs.append((p1, (p2[0] - p1[0], p2[1] - p1[1]), math.atan2(ny, nx)))
            self.cuts.append(math.atan2(p2[1], p2[0]))
        self.lo = self.phi - self.beta

    def _arc_disc(self, ux: float, uy: float, cu: float) -> float:
        """b^2 - (distance from c to the ray's line)^2: >= 0 where the ray meets disc(c, b).

        d^2 - (c . u)^2 cancels to about 1e-16 d^2, which swamps b^2 when the disc is nearly a
        point (at heights z just above a cell's height, e.g. between the cuts of two cells whose
        heights differ by rounding); the hit test was then random and the theta splitter
        recursed to its depth limit (tracker #28). For such discs the perpendicular distance
        c x u is used directly; elsewhere the original expression is kept, bit for bit.
        """
        if self.b < NEAR_POINT * self.d:
            cross = self.cx * uy - self.cy * ux
            return self.b * self.b - cross * cross
        return self.b * self.b - (self.d * self.d - cu * cu)

    def in_window(self, theta: float) -> bool:
        return (theta - self.lo) % TAU < 2.0 * self.beta

    def rho_branch(self, ux: float, uy: float) -> tuple[float, int]:
        """(radial extent, branch): branch 0 big arc, 1 small arc, 2 and 3 the segments."""
        best, branch = self.a, 0
        cu = self.cx * ux + self.cy * uy
        disc = self._arc_disc(ux, uy, cu)
        if disc >= 0.0:
            far = cu + math.sqrt(disc)
            if far > best:
                best, branch = far, 1
        for k, ((p1x, p1y), (ex, ey), _) in enumerate(self.segs):
            cross_ue = ux * ey - uy * ex
            if cross_ue == 0.0:
                continue
            s = -(ux * p1y - uy * p1x) / cross_ue
            if -1e-12 <= s <= 1.0 + 1e-12:
                rho = (p1x + s * ex) * ux + (p1y + s * ey) * uy
                if rho > best:
                    best, branch = rho, 2 + k
        return best, branch

    def rho(self, ux: float, uy: float) -> float:
        return self.rho_branch(ux, uy)[0]

    def rho_on(self, branch: int, ux: float, uy: float) -> float:
        """Radial extent along one branch's own curve (the arc's circle, a segment's line), extended
        past the branch's ends; -inf where that curve does not meet the ray."""
        if branch == 0:
            return self.a
        if branch == 1:
            cu = self.cx * ux + self.cy * uy
            disc = self._arc_disc(ux, uy, cu)
            return cu + math.sqrt(disc) if disc >= 0.0 else -math.inf
        (p1x, p1y), (ex, ey), _ = self.segs[branch - 2]
        cross_ue = ux * ey - uy * ex
        if cross_ue == 0.0:
            return -math.inf
        s = -(ux * p1y - uy * p1x) / cross_ue
        return (p1x + s * ex) * ux + (p1y + s * ey) * uy

    def excess_integral(self, branch: int, lo: float, hi: float) -> float:
        """Exact (1/2) integral over [lo, hi] of (rho^2 - a^2) along one branch."""
        a = self.a
        if branch == 0:
            return 0.0
        if branch >= 2:   # the line n . x = a: rho = a / cos(theta - phi_n)
            phi_n = self.segs[branch - 2][2]
            return 0.5 * a * a * ((math.tan(hi - phi_n) - math.tan(lo - phi_n)) - (hi - lo))
        # small arc, parametrised by its own angle psi: (1/2)(x dy - y dx) = (1/2)(b^2 + b (c . e_psi)) dpsi
        def psi(theta: float) -> float:
            ux, uy = math.cos(theta), math.sin(theta)
            r = self.rho_branch(ux, uy)[0]
            return math.atan2(r * uy - self.cy, r * ux - self.cx)

        p0 = psi(lo)
        dp = (psi(hi) - p0 + math.pi) % TAU - math.pi
        p1 = p0 + dp
        b, cx, cy = self.b, self.cx, self.cy

        def prim(p: float) -> float:
            return 0.5 * (b * b * p + b * (cx * math.sin(p) - cy * math.cos(p)))

        return prim(p1) - prim(p0) - 0.5 * a * a * (hi - lo)


def _winner(secs: list[_Section], theta: float) -> tuple[int, int]:
    """(section index, branch) giving the union's radial extent at theta; (-1, 0) for the cone."""
    ux, uy = math.cos(theta), math.sin(theta)
    best, who = secs[0].a, (-1, 0)
    for k, s in enumerate(secs):
        if s.in_window(theta):
            r, br = s.rho_branch(ux, uy)
            if br and r > best:
                best, who = r, (k, br)
    return who


# Radii that agree to TIE_TOL (relative to the cone's section radius) are a rounding-level tie: where a
# nearly degenerate section (a cell close above the floor makes one at heights z << h) barely leaves
# the cone's disc, its branches and the disc agree to 1e-16 across whole pieces, the winning branch
# flips on rounding, and splitting it ran to the depth limit (about 1e6 pieces in one slice; tracker
# #26). If the radii agree to TIE_TOL * a across the piece (checked at the probes, under the same
# probe assumption as a uniform piece), integrating along the first winner's branch changes the
# area by at most about TIE_TOL * a^2 * (hi - lo).
TIE_TOL = 1e-14


def _tie(secs: list[_Section], ts: list[float], ws: list[tuple[int, int]], first: tuple[int, int]) -> bool:
    """Whether every probe's winning radius equals the first winner's branch radius to TIE_TOL."""
    a = secs[0].a
    k, br = first
    for t, w in zip(ts, ws):
        if w == first:
            continue
        ux, uy = math.cos(t), math.sin(t)
        r_win = a if w[0] < 0 else secs[w[0]].rho_branch(ux, uy)[0]
        r_first = a if k < 0 else secs[k].rho_on(br, ux, uy)
        if not abs(r_win - r_first) <= TIE_TOL * a:
            return False
    return True


def _piece(secs: list[_Section], lo: float, hi: float, probes: int, depth: int) -> float:
    """Exact integral over [lo, hi], splitting wherever the winning branch changes (not on rounding-level ties)."""
    ts = [lo + (hi - lo) * (j + 0.5) / probes for j in range(probes)]
    ws = [_winner(secs, t) for t in ts]
    first = ws[0]
    if all(w == first for w in ws) or depth <= 0 or hi - lo < 1e-13 or _tie(secs, ts, ws, first):
        k, br = first
        return 0.0 if k < 0 else secs[k].excess_integral(br, lo, hi)
    j = next(i for i, w in enumerate(ws) if w != first)
    a_t, b_t = ts[j - 1], ts[j]
    for _ in range(64):   # locate the switch between two probes
        mid = 0.5 * (a_t + b_t)
        if _winner(secs, mid) == first:
            a_t = mid
        else:
            b_t = mid
    cut = 0.5 * (a_t + b_t)
    return _piece(secs, lo, cut, probes, depth - 1) + _piece(secs, cut, hi, probes, depth - 1)


def slice_excess(secs: list[_Section], probes: int = PROBES) -> float:
    """Area of the union of the sections minus the cone's disc (see the module docstring)."""
    if not secs:
        return 0.0
    cuts = {0.0}
    for s in secs:
        for c in s.cuts:
            cuts.add(c % TAU)
    pts = sorted(cuts)
    pts.append(TAU)
    total = 0.0
    for lo, hi in zip(pts, pts[1:]):
        if hi - lo <= 1e-15:
            continue
        mid = 0.5 * (lo + hi)
        if not any(s.in_window(mid) for s in secs):
            continue
        total += _piece(secs, lo, hi, probes, 40)
    return total


_GL: dict[int, list[tuple[float, float]]] = {}


def _gauss_legendre_cached(n: int) -> list[tuple[float, float]]:
    if n not in _GL:
        _GL[n] = _gauss_legendre(n)
    return _GL[n]


def _z_integral(f, cuts: list[float], n_sub: int, order: int) -> float:
    nodes = _gauss_legendre_cached(order)
    total = 0.0
    for lo, hi in zip(cuts, cuts[1:]):
        if hi - lo <= 1e-15:
            continue
        h = (hi - lo) / n_sub
        for k in range(n_sub):
            m, half = lo + (k + 0.5) * h, 0.5 * h
            total += half * sum(w * f(m + half * x) for x, w in nodes)
    return total


def section_gap_estimate(places: list[Place], drawing: str, z_sub: int = Z_SUB, z_order: int = Z_ORDER,
                         probes: int = PROBES, with_error: bool = True) -> tuple[float, float]:
    """(gap, error estimate) for the tent or the sweep, any number of cells.

    ``with_error=False`` skips the half-pieces rerun and returns nan for the
    estimate (used by the flow, which needs only the value)."""
    if check_drawing(drawing) == "sector":
        raise ValueError("Sections are for the tent and the sweep; the sector is obelisk.polar.sector_rule.")
    cells = essential(places, drawing)
    if not cells:
        return 0.0, 0.0
    cuts = sorted({0.0, 1.0} | {p.height for p in cells if 0.0 < p.height < 1.0})

    def f(z: float) -> float:
        return slice_excess(sections_at(cells, z, drawing), probes)

    fine = _z_integral(f, cuts, z_sub, z_order)
    if not with_error:
        return fine, math.nan
    coarse = _z_integral(f, cuts, max(1, z_sub // 2), z_order)

    def f_half(z: float) -> float:
        return slice_excess(sections_at(cells, z, drawing), max(1, probes // 2))

    coarse_theta = _z_integral(f_half, cuts, z_sub, z_order)
    return fine, max(abs(fine - coarse), abs(fine - coarse_theta))


def _rule(name: str, gap: float, err: float) -> RuleVolume:
    volume = cone_volume() + gap
    return RuleVolume(name, volume, volume - err, volume + err, cone_volume())


def tent_rule(places: list[Place], **settings) -> RuleVolume:
    """Volume of K ∪ the cells' tents (deterministic sections; same interface as sector_rule)."""
    return _rule("tent", *section_gap_estimate(places, "tent", **settings))


def sweep_rule(places: list[Place], **settings) -> RuleVolume:
    """Volume of K ∪ the cells' sweeps (deterministic sections)."""
    return _rule("sweep", *section_gap_estimate(places, "sweep", **settings))


def _group_terms(places: list[Place], drawing: str, with_error: bool, **settings) -> list[tuple[float, float]]:
    """(gap, error estimate) of each wedge group of the essential cells, in ``components`` order.

    Groups' regions are disjoint outside K, so the gap is the sum of the terms. A group of one
    cell takes its closed form (error 0); a larger group its own quadrature (sections for the
    tent and the sweep, cut at that group's heights only; obelisk.polar.sector_rule for the
    sector). This is the decomposition obelisk.flow.drawn_gap uses, so the reported gap and the
    flow's gap are one computation (tracker #26: integrating all cells at once put every
    group's heights into every group's z cuts, which moved the tent's quadrature by ~5e-9).
    """
    cells = essential(places, drawing)
    out = []
    for group in components(cells):
        if len(group) == 1:
            c = cells[group[0]]
            out.append((gap_one_cell(c.axis_distance, c.height, drawing), 0.0))
            continue
        sub = [cells[k] for k in group]
        if drawing == "sector":
            rv = sector_rule(sub, **settings)
            out.append((rv.gap, 0.5 * (rv.upper - rv.lower)))
        else:
            gap, err = section_gap_estimate(sub, drawing, with_error=with_error, **settings)
            out.append((max(0.0, gap), err))
    return out


def drawing_rule(places: list[Place], drawing: str = DEFAULT_DRAWING, **settings) -> RuleVolume:
    """One drawing's RuleVolume: the wedge groups' gaps added (``_group_terms``), their error
    estimates added for the bracket. ``settings`` go to the section quadrature (tent, sweep) or,
    as ``n_sub``/``order``, to obelisk.polar.sector_rule, for groups of two or more cells; a lone
    cell always takes ``gap_one_cell`` at its defaults (the sector's quadrature beyond s = sqrt(2)
    included) with error 0, as obelisk.flow.drawn_gap does. ``tent_rule`` and ``sweep_rule`` stay
    the all-cells-at-once section rules."""
    check_drawing(drawing)
    total = err = 0.0
    for g, e in _group_terms(places, drawing, True, **settings):
        total += g
        err += e
    return _rule(drawing, total, err)


def drawing_gap(places: list[Place], drawing: str = DEFAULT_DRAWING, **settings) -> float:
    """One drawing's gap, without the error estimate's extra work (the same sum as ``drawing_rule``)."""
    check_drawing(drawing)
    total = 0.0
    for g, _ in _group_terms(places, drawing, False, **settings):
        total += g
    return total


def all_drawings(places: list[Place]) -> dict[str, RuleVolume]:
    """Tent, sector and sweep volumes for the same cells, tent first (the default selection)."""
    return {d: drawing_rule(places, d) for d in DRAWINGS}


# ---- polygon sections (independent check of the curved sections) --------

def _disc_polygon(cx: float, cy: float, rad: float, n: int) -> list[tuple[float, float]]:
    return [(cx + rad * math.cos(TAU * k / n), cy + rad * math.sin(TAU * k / n)) for k in range(n)]


def _convex_hull(points: list[tuple[float, float]]) -> list[tuple[float, float]]:
    pts = sorted(set(points))
    if len(pts) <= 2:
        return pts

    def cross(o, a, b):
        return (a[0] - o[0]) * (b[1] - o[1]) - (a[1] - o[1]) * (b[0] - o[0])

    lower: list = []
    for pt in pts:
        while len(lower) >= 2 and cross(lower[-2], lower[-1], pt) <= 0:
            lower.pop()
        lower.append(pt)
    upper: list = []
    for pt in reversed(pts):
        while len(upper) >= 2 and cross(upper[-2], upper[-1], pt) <= 0:
            upper.pop()
        upper.append(pt)
    return lower[:-1] + upper[:-1]


def _polygon_rho(poly: list[tuple[float, float]], ux: float, uy: float) -> float:
    """Radial extent from the origin of a convex polygon containing it (counter-clockwise)."""
    best = math.inf
    n = len(poly)
    for i in range(n):
        (x1, y1), (x2, y2) = poly[i], poly[(i + 1) % n]
        nx, ny = y2 - y1, x1 - x2           # outward normal of a counter-clockwise edge
        dist = nx * x1 + ny * y1
        dot = nx * ux + ny * uy
        if dot > 0.0:
            best = min(best, dist / dot)
    return best


def polygon_union_area(polys: list[list[tuple[float, float]]]) -> float:
    """Exact area of a union of convex polygons that all contain the origin.

    The union is star-shaped about the origin with radial function the largest
    polygon radial function; between consecutive breakpoints (all vertex
    angles and all angles where two edge lines cross) one edge of one polygon
    gives the maximum, and (1/2) integral of (d / cos(theta - phi))^2 is
    (d^2 / 2) [tan(theta - phi)] in closed form.
    """
    if not polys:
        return 0.0
    edges = []   # (polygon, d, phi): the line x cos phi + y sin phi = d
    cuts = {0.0}
    for which, poly in enumerate(polys):
        n = len(poly)
        for i in range(n):
            (x1, y1), (x2, y2) = poly[i], poly[(i + 1) % n]
            nx, ny = y2 - y1, x1 - x2
            norm = math.hypot(nx, ny)
            if norm == 0.0:
                continue
            edges.append((which, (nx * x1 + ny * y1) / norm, math.atan2(ny, nx)))
            cuts.add(math.atan2(y1, x1) % TAU)
    for i in range(len(edges)):
        k1, d1, f1 = edges[i]
        for j in range(i + 1, len(edges)):
            k2, d2, f2 = edges[j]
            if k1 == k2:   # edges of one polygon meet at its vertices, already cuts
                continue
            det = math.sin(f2 - f1)
            if abs(det) < 1e-14:
                continue
            x = (d1 * math.sin(f2) - d2 * math.sin(f1)) / det
            y = (d2 * math.cos(f1) - d1 * math.cos(f2)) / det
            cuts.add(math.atan2(y, x) % TAU)
    pts = sorted(cuts)
    pts.append(TAU)
    total = 0.0
    for lo, hi in zip(pts, pts[1:]):
        if hi - lo <= 1e-15:
            continue
        mid = 0.5 * (lo + hi)
        ux, uy = math.cos(mid), math.sin(mid)
        best_rho, best_edge = -1.0, None
        for poly in polys:
            r = _polygon_rho(poly, ux, uy)
            if r > best_rho:
                best_rho = r
                # the edge of this polygon hit at mid
                n = len(poly)
                for i in range(n):
                    (x1, y1), (x2, y2) = poly[i], poly[(i + 1) % n]
                    nx, ny = y2 - y1, x1 - x2
                    dot = nx * ux + ny * uy
                    if dot > 0.0 and abs((nx * x1 + ny * y1) / dot - r) <= 1e-12 * max(1.0, r):
                        norm = math.hypot(nx, ny)
                        best_edge = ((nx * x1 + ny * y1) / norm, math.atan2(ny, nx))
                        break
        d, phi = best_edge
        total += 0.5 * d * d * (math.tan(hi - phi) - math.tan(lo - phi))
    return total


def polygon_section_gap(places: list[Place], drawing: str, n_gon: int = 240, slices: int = 200) -> float:
    """The tent or sweep gap from n-gon sections (the #17 method), Simpson over height.

    The cone's disc is the same n-gon, so the excess is measured against the
    polygon it is inscribed with, not against pi a^2.
    """
    if check_drawing(drawing) == "sector":
        raise ValueError("polygon sections are for the tent and the sweep.")
    cells = essential(places, drawing)

    def excess(z: float) -> float:
        a = 1.0 - z
        if a <= 0.0:
            return 0.0
        disc0 = _disc_polygon(0.0, 0.0, a, n_gon)
        polys = []
        for p in cells:
            mu = _mu_max(p, z, drawing)
            b = a - mu * (1.0 - p.height)
            polys.append(_convex_hull(disc0 + (_disc_polygon(mu * p.x, mu * p.y, b, n_gon) if b > 1e-12 else [(mu * p.x, mu * p.y)])))
        if not polys:
            return 0.0
        return polygon_union_area(polys) - polygon_union_area([disc0])

    if slices % 2:
        slices += 1
    h = 1.0 / slices
    total = excess(0.0) + excess(1.0)
    for i in range(1, slices):
        total += (4 if i % 2 else 2) * excess(i * h)
    return total * h / 3.0


# ---- reach from A ---------------------------------------------------------

def cone_reach(u: tuple[float, float, float]) -> float:
    """Reach of K along the unit direction u from A (u_z the downward component)."""
    horizontal = math.hypot(u[0], u[1])
    return 1.0 / u[2] if u[2] > 0.0 and horizontal <= u[2] * (1.0 + 1e-12) else 0.0


def _point(u: tuple[float, float, float], rho: float) -> Place:
    return Place(rho * u[0], rho * u[1], min(1.0, max(0.0, 1.0 - rho * u[2])))


def cell_reach(p: Place, u: tuple[float, float, float], drawing: str, iterations: int = 48) -> float:
    """Reach of K ∪ W(p) along u.

    Sector: exact, min(s_p, floor) when u is in p's fan (obelisk.polar.in_fan_of), else
    the cone's. Tent and sweep: bisection on exact membership (an interval from A).
    """
    check_drawing(drawing)
    if u[2] <= 0.0:
        return 0.0
    floor = 1.0 / u[2]
    if drawing == "sector":
        p = snap_to_surface(p)
        s = math.hypot(p.axis_distance, 1.0 - p.height)
        return max(cone_reach(u), min(s, floor)) if in_fan_of(u, p) else cone_reach(u)
    test = MEMBER[drawing]
    if test(_point(u, floor), p):
        return floor
    lo, hi = 0.0, floor
    for _ in range(iterations):
        mid = 0.5 * (lo + hi)
        if test(_point(u, mid), p):
            lo = mid
        else:
            hi = mid
    return lo


def reach(places: list[Place], u: tuple[float, float, float], drawing: str = DEFAULT_DRAWING) -> float:
    """rho_sigma(u) = max(rho_K(u), max over cells of the cell's reach) (#19 T1, union rule)."""
    best = cone_reach(u)
    for p in essential(places, drawing):
        best = max(best, cell_reach(p, u, drawing))
    return best


def direction_grid(n_tilt: int, n_az: int) -> list[tuple[tuple[float, float, float], float]]:
    """Directions outside the cone (tilt 45 to 90 degrees) with solid-angle weights.

    Inside the cone's 45 degrees every drawing has the cone's own reach, so
    those directions contribute nothing to a gap or a change.
    """
    out = []
    a, b = math.pi / 4.0, math.pi / 2.0
    for i in range(n_tilt):
        t0, t1 = a + (b - a) * i / n_tilt, a + (b - a) * (i + 1) / n_tilt
        tilt = 0.5 * (t0 + t1)
        w = math.cos(t0) - math.cos(t1)
        for j in range(n_az):
            az = (j + 0.5) * TAU / n_az
            out.append(((math.sin(tilt) * math.cos(az), math.sin(tilt) * math.sin(az), math.cos(tilt)), w * TAU / n_az))
    return out


def gap_by_reach(places: list[Place], drawing: str = DEFAULT_DRAWING, n_tilt: int = 90, n_az: int = 90) -> float:
    """Gap as the integral over directions of (rho^3 - rho_K^3) / 3 (#19 T1)."""
    total = 0.0
    for u, w in direction_grid(n_tilt, n_az):
        r = reach(places, u, drawing)
        total += w * (r ** 3 - cone_reach(u) ** 3) / 3.0
    return total


@dataclass(frozen=True)
class WindowSplit:
    """A window's raw change of gap, split by direction from A (#19 corollary to T1)."""

    drawing: str
    gained: float      # sum over directions whose reach grew (the region grew there)
    lost: float        # sum over directions whose reach shrank, as a positive number
    profile: tuple     # ((u, weighted change of rho^3 / 3), ...) per grid direction

    @property
    def net(self) -> float:
        """end gap - start gap; the State Law's raw change is its negative."""
        return self.gained - self.lost


def window_split(before: list[Place], after: list[Place], drawing: str = DEFAULT_DRAWING,
                 n_tilt: int = 90, n_az: int = 90, keep_profile: bool = False) -> WindowSplit:
    """Direction-wise split of the change in gap from ``before`` to ``after``."""
    gained = lost = 0.0
    profile = []
    for u, w in direction_grid(n_tilt, n_az):
        d = w * (reach(after, u, drawing) ** 3 - reach(before, u, drawing) ** 3) / 3.0
        if d > 0.0:
            gained += d
        else:
            lost -= d
        if keep_profile:
            profile.append((u, d))
    return WindowSplit(drawing, gained, lost, tuple(profile))


__all__ = [
    "DEFAULT_DRAWING",
    "DRAWINGS",
    "DRAWING_STATUS",
    "WindowSplit",
    "all_drawings",
    "cell_reach",
    "check_drawing",
    "components",
    "cone_reach",
    "covered",
    "direction_grid",
    "drawing_gap",
    "drawing_rule",
    "essential",
    "gap_by_reach",
    "gap_one_cell",
    "in_sweep_of",
    "in_tent_of",
    "member",
    "polygon_section_gap",
    "polygon_union_area",
    "reach",
    "section_gap_estimate",
    "sections_at",
    "slice_excess",
    "sweep_gap_one_cell",
    "sweep_rule",
    "tent_gap_one_cell",
    "tent_rule",
    "wedge_half_width",
    "window_split",
]
