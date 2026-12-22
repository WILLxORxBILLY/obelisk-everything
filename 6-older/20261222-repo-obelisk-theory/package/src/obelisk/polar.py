# SPDX-License-Identifier: MIT
"""ERA: history. Not the current model; kept runnable and tested as software. Rests on a picture a later ruling
ended: the sector and tent drawings of the region around the cone (W-085, W-086), the fan from A and the
interior share, which are the angle test (W-091), and the hull as an L3 candidate (W-028); RuleVolume carries
the shadow, sector and hull rule names and takes its gap from the rule's own empty volume, not from pi/3.
Rulings: W-091 (2026-11-10, "the angle test from A has no meaning"); W-085 (2026-11-10, "the tent is dead");
W-086 (2026-11-10, "archive it. no longer part of the theory"); W-028 (2026-10-22, the hull's bridge is not
gap). Agent-written 2026-11-14 (tracker #231); it adopts and retires nothing. The current model is stated in
theory/CURRENT-POSITION.md (theory/current.md opens with it in plain words); this module's group and evidence
are in package/ERAS.json. Parts in another group: in_cone (current). Every other public name here is history.

Readings in polar coordinates at A: the sector rule, the interior share,
the one-cell closed forms and exact point-membership tests. Pure Python.

Sources: archive/records/runs/20261022-what-occupies/FINDINGS.md sections 2, 4, 5
and 11 (a proposal; nothing here selects a drawing rule). theory/THEORY.md
section 8 for the pairing B and opposition.

Coordinates. For a place p write fromA p = (x, y, 1 - h). A direction from A
has tilt gamma from the axis (the reference cone is gamma <= 45 degrees) and
azimuth psi. A cell has tilt alpha >= 45 degrees, R = tan(alpha), azimuth
theta and distance s = |fromA p|.

The fan of a cell, Cdir({p}), is the cone of directions spanned by the
reference cone and p's direction. Seen at azimuth psi, it reaches the tilt
g(psi) with tan g = sec(phi_t - |psi - theta|) for |psi - theta| <= phi_t,
where phi_t = arccos(1/R) is the azimuth of the tangent generators, and only
the cone's 45 degrees elsewhere. (The face of Cdir between the cell's
direction and a tangent generator lies in the cone's tangent plane along that
generator, whose normal is (cos phi_t, sin phi_t, -1); this gives the formula.)

Sector rule (FINDINGS 11.2, a third candidate beside hull and shadow, not a
selection). Sec(p) = {q : 0 <= h_q <= 1, fromA q in Cdir({p}), |fromA q| <= s}
and S_sec = C union the sectors. Every sector, and the cone, is a union of
segments from A, so the state space is star-shaped about A with radial
extent rho(w) = max(cone extent, max over cells whose fan contains w of
min(s_i, 1/cos gamma)) in direction w (1/cos gamma is the distance from A to
the base plane). Hence

    gap_sec = integral over directions outside the cone of rho(w)^3 / 3 dOmega.

Estimator (declared, not from the theory). For each azimuth psi the tilt
integral is done exactly: along psi the set of tilts reached by cell i is
[0, g_i(psi)], so the extent is min(S(gamma), sec gamma) with S(gamma) the
largest s_i among cells with g_i(psi) >= gamma, a step function, and
integral min(s, sec g)^3 sin g dg / 3 has the antiderivative 1/(6 cos^2 g)
below arccos(1/s) and -s^3 cos(g)/3 above it. The azimuth integral is
composite Gauss-Legendre on the arcs between the breakpoints theta_i and
theta_i +- phi_i, and, for a cell with s > sqrt(2), the azimuths where its
fan tilt crosses arccos(1/s) (there the extent switches from the base plane
to the ball, a jump in the curvature of the azimuth density); each arc is split into
``n_sub`` pieces of ``order`` nodes. Where fans of different cells cross,
the density has further kinks that are not breakpoints (and a lower-tilt
cell with larger s crossing another cell's arccos(1/s) gives a further
curvature jump); there the error at the defaults ranges from about 1e-9 to
a few 1e-6 in the configurations tested, growing with s, and the half-pieces
estimate can miss it. The error estimate is the difference from
the same rule with half the pieces; it is an estimate, not a proved bound.
For one cell with s <= sqrt(2) the density is smooth on each arc and the
estimator matches the closed form to rounding (see ``self_check``).

Interior share (theory/THEORY.md section 8; RULES T18-T21). A cone direction
v is opposed by cell i when B(v, p_i) < 0, i.e. tan(gamma) > T_i(psi) =
1 / (R_i * (-cos(psi - theta_i))) where cos(psi - theta_i) < 0. Opposition
depends only on the direction, and the cone's extent along v is 1/cos gamma,
so the residual volume is integral (1 - T(psi)^2)_+ / 6 dpsi with T the
smallest T_i, and the share iota = IRV / (pi/3) = (1/2pi) integral
(1 - T^2)_+ dpsi. Same quadrature as the sector rule, breakpoints at
theta_i + pi and theta_i + pi +- phi_i. The share is a companion quantity,
not a reading and not L2.

Closed forms (references for the self-check):

- one-cell shadow gap, equal to the one-cell hull gap:
  (1 - h) * (sqrt(R^2 - 1) - arccos(1/R)) / 3 (FINDINGS section 11 brief;
  the tent over the base-plane kite sqrt(R^2 - 1) - arccos(1/R), scaled by
  the depth 1 - h);
- one-cell sector gap: (s^3/3) * Omega(R), Omega(R) =
  sqrt(2) arccos(1/R) + 2 arcsin(sqrt(1 + R^2) / (sqrt(2) R)) - pi
  (FINDINGS 11.2). FINDINGS states it for s <= 1. The condition it needs is
  s <= sqrt(2): the fan's directions outside the cone have tilt above 45
  degrees, where the base plane is farther than sqrt(2) from A, so the ball
  of radius s cuts only the cone's own directions. The numeric rule agrees
  with the closed form to rounding on 1 < s <= sqrt(2) and departs from it
  beyond (tests/test_polar.py). Confirmed independently (FINDINGS section 12
  item 1; archive/records/runs/20261022-worlds-viewer-cells/REVIEW.md);
- one-cell interior share: (arccos a - a sqrt(1 - a^2)) / pi, a = 1/R
  (FINDINGS section 5, the proved circle-segment formula).
"""
from __future__ import annotations

import math
import random
from dataclasses import dataclass
from typing import Iterable

from obelisk.geometry import Place, cone_volume, departure, is_expression_position

TAU = 2.0 * math.pi
SQRT2 = math.sqrt(2.0)
# Places rebuilt from polar coordinates can land about 1e-16 inside the cone.
# Such a place is snapped onto the surface (the same instrument floor as
# obelisk.drawing; the theory's d >= 0 is exact arithmetic).
SURFACE_TOLERANCE = 1e-12
SECTOR_CLOSED_FORM_MAX = SQRT2  # largest s for which the one-cell sector closed form holds
SECTOR_SUB = 24
SECTOR_ORDER = 8


# Status of each rule of obelisk.drawing, shown wherever a rule's number is shown. The three
# drawings of obelisk.regions (tent = shadow, sector, sweep) carry regions.DRAWING_STATUS.
RULE_STATUS = {
    "shadow": "L3 candidate (D6 open)",
    "sector": "L3 candidate (D6 open)",
    "hull": "reference only: not an L3 candidate (D16)",
}


@dataclass(frozen=True)
class RuleVolume:
    """One drawing rule's state-space volume with its numerical bracket."""

    rule: str
    volume: float
    lower: float
    upper: float
    empty_volume: float

    @property
    def gap(self) -> float:
        """Exterior gap: the rule's volume minus the same rule's volume with no
        expressions. Subtracting the rule's own empty volume, not pi/3, makes a
        state with zero departures give gap 0 exactly (RULES T29) instead of
        the polygon or grid discretisation error."""
        return max(0.0, self.volume - self.empty_volume)

    @property
    def discretisation_error(self) -> float:
        return abs(self.empty_volume - cone_volume())


def snap_to_surface(place: Place) -> Place:
    """Return the place, or its projection onto the cone surface if it is within
    SURFACE_TOLERANCE inside the cone (a rounding artefact of a surface place)."""
    if is_expression_position(place):
        return place
    d = departure(place)
    if -SURFACE_TOLERANCE <= d < 0.0 and place.axis_distance > 0.0:
        factor = (1.0 - place.height) / place.axis_distance
        return Place(place.x * factor, place.y * factor, place.height)
    raise ValueError("Every place must be an expression position (departure >= 0, not the apex).")


@dataclass(frozen=True)
class _Ray:
    """A place read from A: R = tan(alpha) (inf at height 1), azimuth, distance s, phi_t."""

    big_r: float
    theta: float
    s: float
    phi_t: float


def _ray(place: Place) -> _Ray:
    p = snap_to_surface(place)
    depth = 1.0 - p.height
    r = p.axis_distance
    big_r = math.inf if depth == 0.0 else max(1.0, r / depth)
    phi_t = math.pi / 2.0 if math.isinf(big_r) else math.acos(min(1.0, 1.0 / big_r))
    return _Ray(big_r, math.atan2(p.y, p.x), math.hypot(r, depth), phi_t)


# ---- quadrature ----------------------------------------------------------

def _gauss_legendre(n: int) -> list[tuple[float, float]]:
    """Nodes and weights on [-1, 1] by Newton iteration on P_n."""
    out = []
    for i in range(1, n + 1):
        x = math.cos(math.pi * (i - 0.25) / (n + 0.5))
        for _ in range(100):
            p0, p1 = 1.0, x
            for k in range(2, n + 1):
                p0, p1 = p1, ((2 * k - 1) * x * p1 - (k - 1) * p0) / k
            dp = n * (x * p1 - p0) / (x * x - 1.0)
            step = p1 / dp
            x -= step
            if abs(step) < 1e-16:
                break
        out.append((x, 2.0 / ((1.0 - x * x) * dp * dp)))
    return out


_GL_CACHE: dict[int, list[tuple[float, float]]] = {}


def _azimuth_integral(f, breakpoints: Iterable[float], n_sub: int, order: int) -> float:
    """Integral of f over [0, 2 pi) by composite Gauss-Legendre between breakpoints."""
    nodes = _GL_CACHE.setdefault(order, _gauss_legendre(order))
    cuts = sorted({b % TAU for b in breakpoints} | {0.0})
    cuts.append(TAU)
    total = 0.0
    for a, b in zip(cuts, cuts[1:]):
        if b - a <= 0.0:
            continue
        h = (b - a) / n_sub
        for k in range(n_sub):
            lo = a + k * h
            mid, half = lo + 0.5 * h, 0.5 * h
            total += half * sum(w * f(mid + half * x) for x, w in nodes)
    return total


def _wrapped_abs(delta: float) -> float:
    value = math.fmod(abs(delta), TAU)
    return TAU - value if value > math.pi else value


# ---- sector rule ---------------------------------------------------------

def _fan_tilt(ray: _Ray, psi: float) -> float | None:
    """Largest tilt reached by the cell's fan at azimuth psi, or None if only the cone's."""
    if ray.big_r <= 1.0:
        return None
    delta = _wrapped_abs(psi - ray.theta)
    if delta >= ray.phi_t:
        return None
    return math.atan(1.0 / math.cos(ray.phi_t - delta))


def _tilt_antiderivative(s: float, g: float) -> float:
    """F with F' = min(s, sec g)^3 sin g / 3 on [pi/4, pi/2]; continuous at arccos(1/s)."""
    if s <= 1.0:  # sec g >= 1 >= s: the extent is s throughout
        return -s ** 3 * math.cos(g) / 3.0
    gs = math.acos(1.0 / s)  # below gs the base plane is nearer than s
    if g <= gs:
        return 1.0 / (6.0 * math.cos(g) ** 2)
    return s * s / 6.0 + s ** 3 * (1.0 / s - math.cos(g)) / 3.0


def _tilt_integral(s: float, a: float, b: float) -> float:
    return _tilt_antiderivative(s, b) - _tilt_antiderivative(s, a)


def _sector_azimuth_density(rays: list[_Ray], psi: float) -> float:
    reach = [(g, ray.s) for ray in rays if (g := _fan_tilt(ray, psi)) is not None and g > math.pi / 4.0]
    if not reach:
        return 0.0
    reach.sort(key=lambda t: -t[0])
    total, s_max = 0.0, 0.0
    for k, (g_hi, s) in enumerate(reach):
        s_max = max(s_max, s)
        g_lo = reach[k + 1][0] if k + 1 < len(reach) else math.pi / 4.0
        if g_hi > g_lo:
            total += _tilt_integral(s_max, g_lo, g_hi)
    return total


def sector_gap_estimate(places: list[Place], n_sub: int = SECTOR_SUB, order: int = SECTOR_ORDER) -> tuple[float, float]:
    """(gap, error estimate) of the sector rule. See the module docstring."""
    rays = [r for r in (_ray(p) for p in places) if r.big_r > 1.0]
    if not rays:
        return 0.0, 0.0
    cuts = [x for r in rays for x in (r.theta, r.theta - r.phi_t, r.theta + r.phi_t)]
    for r in rays:
        if r.s > SQRT2:  # fan tilt meets arccos(1/s) where cos(phi_t - delta) = 1/sqrt(s^2 - 1)
            delta = r.phi_t - math.acos(min(1.0, 1.0 / math.sqrt(r.s * r.s - 1.0)))
            if 0.0 < delta < r.phi_t:
                cuts += [r.theta - delta, r.theta + delta]

    def density(psi: float) -> float:
        return _sector_azimuth_density(rays, psi)

    fine = _azimuth_integral(density, cuts, n_sub, order)
    coarse = _azimuth_integral(density, cuts, max(1, n_sub // 2), order)
    return fine, abs(fine - coarse)


def sector_rule(places: list[Place], n_sub: int = SECTOR_SUB, order: int = SECTOR_ORDER) -> RuleVolume:
    """Volume of C union the sectors Sec(p) (FINDINGS 11.2), same interface as hull_rule/shadow_rule.

    A candidate drawing rule reported beside the others; it is not selected.
    The empty volume is pi/3 exactly (no discretisation of the cone), and the
    bracket is the value plus or minus the half-pieces error estimate.
    """
    gap, err = sector_gap_estimate(places, n_sub, order)
    volume = cone_volume() + gap
    return RuleVolume("sector", volume, volume - err, volume + err, cone_volume())


# ---- interior share ------------------------------------------------------

def _opposition_floor(ray: _Ray, psi: float) -> float | None:
    """T_i(psi): cone directions at psi with tan(gamma) > T are opposed; None if none are."""
    c = math.cos(psi - ray.theta)
    if c >= 0.0:
        return None
    return 0.0 if math.isinf(ray.big_r) else 1.0 / (ray.big_r * (-c))


def interior_share_estimate(places: list[Place], n_sub: int = SECTOR_SUB, order: int = SECTOR_ORDER) -> tuple[float, float]:
    """(iota, error estimate): the share of the cone opposed by some place. See the module docstring."""
    rays = [r for r in (_ray(p) for p in places) if r.big_r > 1.0]
    if not rays:
        return 0.0, 0.0
    cuts = [x for r in rays for x in (r.theta + math.pi, r.theta + math.pi - r.phi_t, r.theta + math.pi + r.phi_t)]

    def density(psi: float) -> float:
        floors = [t for t in (_opposition_floor(r, psi) for r in rays) if t is not None]
        if not floors:
            return 0.0
        t = min(floors)
        return max(0.0, 1.0 - t * t)

    fine = _azimuth_integral(density, cuts, n_sub, order) / TAU
    coarse = _azimuth_integral(density, cuts, max(1, n_sub // 2), order) / TAU
    return fine, abs(fine - coarse)


def interior_share(places: list[Place]) -> float:
    """iota: the opposed share of the cone volume (a companion quantity, not a reading)."""
    return interior_share_estimate(places)[0]


# ---- closed forms (one cell) ---------------------------------------------

OMEGA_STABLE_BELOW = 1.1   # R below which tent_solid_angle sums its power series (tracker #28); the two
                           # forms meet there to about 5e-16 relative


def _omega_series(terms: int = 40) -> list[float]:
    """Coefficients c_0, c_1, ... with Omega(R) = sqrt(2) u^(3/2) sum c_n u^n, u = R^2 - 1.

    Omega = sqrt(2) atan(a) - 2 atan(b), a = sqrt(u), b = a / sqrt(2 + u) (the closed form below,
    rewritten with tan(arccos(1/R)) = a and tan(arccos(sqrt(1 + R^2) / (sqrt 2 R))) = b), so
    Omega / (sqrt(2) a) = sum_k (-1)^k u^k / (2k + 1) (1 - 2^-k (1 + u/2)^(-(2k + 1)/2)); its u^0
    term vanishes. Exact rationals, then floats; c_0 = 1/12, c_1 = -11/160. At u < 0.21 (R < 1.1)
    the terms fall at least as 0.21^n, so 40 terms leave a relative error below 1e-16.
    """
    from fractions import Fraction
    n_max = terms + 1
    coef = [Fraction(0)] * (n_max + 1)
    for k in range(n_max + 1):
        sign = Fraction((-1) ** k, 2 * k + 1)
        coef[k] += sign
        m = Fraction(2 * k + 1, 2)
        binom = Fraction(1)   # binomial(-m, j) / 2^j, j = 0, 1, ...
        for j in range(n_max - k + 1):
            coef[k + j] -= sign * Fraction(1, 2 ** k) * binom
            binom *= -(m + j) / (j + 1) / 2
    assert coef[0] == 0
    return [float(c) for c in coef[1:terms + 1]]


_OMEGA_SERIES = _omega_series()
# The same floats, highest power first, in the order Horner's rule uses them (tracker #34: built once,
# not reversed on every call; the sum is the same operations on the same floats, so bit-identical).
_OMEGA_HORNER = tuple(reversed(_OMEGA_SERIES))


def tent_solid_angle(tan_tilt: float) -> float:
    """Omega(R): solid angle the cell's fan adds to the cone's 45-degree cap (FINDINGS 11.2)."""
    big_r = float(tan_tilt)
    if big_r < 1.0:
        raise ValueError("R = tan(tilt) must be >= 1 for a cell.")
    if big_r == 1.0:
        return 0.0
    if big_r < OMEGA_STABLE_BELOW:
        # Near the surface the expression below cancels two terms of size sqrt(R - 1) to a value of
        # size (R - 1)^(3/2): its relative error is about 1e-15 / (R - 1)^2, and it turns negative
        # below R - 1 of about 1e-9 (-9e-9 at R = 1 + 4e-16; tracker #28). Here the same function is
        # summed as its power series in u = R^2 - 1 (``_OMEGA_SERIES``), which has no cancellation.
        u = (big_r - 1.0) * (big_r + 1.0)
        acc = 0.0
        for c in _OMEGA_HORNER:
            acc = acc * u + c
        return SQRT2 * math.sqrt(u) * u * acc
    return SQRT2 * math.acos(1.0 / big_r) + 2.0 * math.asin(math.sqrt(1.0 + big_r * big_r) / (SQRT2 * big_r)) - math.pi


def tan_minus_angle(tan_tilt: float) -> float:
    """E(R) = sqrt(R^2 - 1) - arccos(1/R), i.e. a - atan(a) with a = sqrt(R^2 - 1).

    Below OMEGA_STABLE_BELOW it is summed as a^3 (1/3 - u/5 + u^2/7 - ...), u = a^2: the direct
    difference cancels two terms of size a to a value of size a^3 / 3 and went negative near R = 1
    (-1.2e-16 at R = 1 + 1e-10 against +9.4e-16; tracker #28). Elsewhere the original expression.
    """
    big_r = float(tan_tilt)
    if big_r < OMEGA_STABLE_BELOW:
        u = (big_r - 1.0) * (big_r + 1.0)
        acc = 0.0
        for c in _E_HORNER:
            acc = acc * u + c
        return math.sqrt(u) * u * acc
    return math.sqrt(big_r * big_r - 1.0) - math.acos(1.0 / big_r)


_E_TERMS = 40   # u < 0.21 below OMEGA_STABLE_BELOW: terms fall at least as 0.21^k
# (-1)^(k+1) / (2k + 1) for k = _E_TERMS, ..., 1, highest power first. Until tracker #34 each call
# recomputed these inside its Horner loop (about 60% of the identifiability run's CPU, ident PROTOCOL
# §15); built once here they are the same floats, used in the same order by the same operations, so
# tan_minus_angle's values are bit-identical (archive/records/runs/20261026-software-housekeeping).
_E_HORNER = tuple((1.0 if k % 2 else -1.0) / (2 * k + 1) for k in range(_E_TERMS, 0, -1))


def sector_gap_one_cell(tan_tilt: float, distance: float) -> float:
    """(s^3 / 3) Omega(R), valid for 0 < s <= sqrt(2) (see the module docstring)."""
    if not 0.0 < distance <= SECTOR_CLOSED_FORM_MAX:
        raise ValueError("The one-cell sector closed form holds for 0 < s <= sqrt(2) only; use sector_rule beyond.")
    return distance ** 3 / 3.0 * tent_solid_angle(tan_tilt)


def shadow_gap_one_cell(height: float, tan_tilt: float) -> float:
    """(1 - h)(sqrt(R^2 - 1) - arccos(1/R)) / 3: the one-cell shadow gap, equal to the hull gap."""
    big_r = float(tan_tilt)
    if not 0.0 <= height < 1.0 or big_r < 1.0:
        raise ValueError("Needs 0 <= h < 1 and R >= 1.")
    return (1.0 - height) * tan_minus_angle(big_r) / 3.0


def interior_share_one_cell(tan_tilt: float) -> float:
    """(arccos a - a sqrt(1 - a^2)) / pi with a = 1/R (the circle-segment formula)."""
    big_r = float(tan_tilt)
    if big_r < 1.0:
        raise ValueError("R = tan(tilt) must be >= 1 for a cell.")
    a = 1.0 / big_r
    return (math.acos(a) - a * math.sqrt(max(0.0, 1.0 - a * a))) / math.pi


# ---- exact point membership ---------------------------------------------

def in_cone(q: Place, tol: float = 1e-12) -> bool:
    return 0.0 <= q.height <= 1.0 and q.axis_distance <= 1.0 - q.height + tol


def in_shadow_of(q: Place, p: Place, tol: float = 1e-10) -> bool:
    """Whether q lies in conv({p} union C).

    q = lam p + (1 - lam) c with c in C. The linear height constraints give
    lam in [0, lam_max]; the remaining condition g(lam) = (1 - h_q) - lam (1 - h_p)
    - |x_q - lam x_p| >= 0 is concave in lam, so its maximum is found by
    golden-section search.
    """
    if not 0.0 <= q.height <= 1.0:
        return False
    if in_cone(q, tol):
        return True
    lam_max = 1.0
    if p.height > 0.0:
        lam_max = min(lam_max, q.height / p.height)
    if p.height < 1.0:
        lam_max = min(lam_max, (1.0 - q.height) / (1.0 - p.height))
    if lam_max < 0.0:
        return False

    def g(lam: float) -> float:
        return (1.0 - q.height) - lam * (1.0 - p.height) - math.hypot(q.x - lam * p.x, q.y - lam * p.y)

    lo, hi = 0.0, lam_max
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
    return max(ga, gb, g(0.0), g(lam_max)) >= -tol


def _from_a(q: Place) -> tuple[float, float, float]:
    return (q.x, q.y, 1.0 - q.height)


def in_fan_of(direction: tuple[float, float, float], p: Place) -> bool:
    """Whether a direction from A lies in Cdir({p}) (exact; see the module docstring)."""
    x, y, z = direction
    if z <= 0.0:
        return z == 0.0 and x == 0.0 and y == 0.0
    tan_g = math.hypot(x, y) / z
    if tan_g <= 1.0 + 1e-12:
        return True
    ray = _ray(p)
    g = _fan_tilt(ray, math.atan2(y, x))
    return g is not None and tan_g <= math.tan(g) * (1.0 + 1e-12)


def in_sector_of(q: Place, p: Place, tol: float = 1e-12) -> bool:
    """Whether q lies in Sec(p) union C."""
    if not 0.0 <= q.height <= 1.0:
        return False
    if in_cone(q, tol):
        return True
    v = _from_a(q)
    return math.sqrt(sum(c * c for c in v)) <= _ray(p).s * (1.0 + tol) and in_fan_of(v, p)


def opposed_direction(direction: tuple[float, float, float], p: Place) -> bool:
    """B(v, p) < 0 for a direction v from A."""
    x, y, z = direction
    return x * p.x + y * p.y + z * (1.0 - p.height) < 0.0


def monte_carlo_gap(places: list[Place], rule: str, samples: int = 20_000, seed: int = 0) -> tuple[float, float]:
    """Independent membership-test estimate (gap, standard error) for 'shadow' or 'sector'.

    Slow pure-Python cross-check for tests and self-checks; not a reported value.
    """
    member = {"shadow": in_shadow_of, "sector": in_sector_of}.get(rule)
    if member is None:
        raise ValueError("rule must be 'shadow' or 'sector'.")
    snapped = [snap_to_surface(p) for p in places]
    reach = max([1.0] + [p.axis_distance for p in snapped])
    rng = random.Random(seed)
    box = (2.0 * reach) ** 2
    hits = 0
    for _ in range(samples):
        q = Place(rng.uniform(-reach, reach), rng.uniform(-reach, reach), rng.uniform(0.0, 1.0))
        if in_cone(q, 0.0):
            continue
        if any(member(q, p) for p in snapped):
            hits += 1
    fraction = hits / samples
    return fraction * box, math.sqrt(fraction * (1.0 - fraction) / samples) * box


# ---- self-check ----------------------------------------------------------

SELF_CHECK_CELLS = (
    # (height, tan_tilt): FINDINGS 11.6 rows P', P'', Q', and three more
    (0.9, 5.0),
    (0.81, 5.0),
    (0.7, 3.0),
    (0.5, 1.2),
    (0.3, 1.0 / 0.7),
    (0.95, 12.0),
    (0.5, 1.8),  # FINDINGS 11.6 row Q, s = 1.03
    (0.2, 1.1),  # s = 1.19
)


def self_check(tolerance: float = 1e-9) -> list[dict]:
    """Numeric sector rule and interior share against the one-cell closed forms.

    Returns one row per case; raises AssertionError if any difference exceeds
    ``tolerance`` (the estimator is exact in tilt and Gauss-Legendre in
    azimuth on smooth arcs, so agreement is to rounding).
    """
    rows = []
    for height, big_r in SELF_CHECK_CELLS:
        depth = 1.0 - height
        place = Place(big_r * depth, 0.0, height)
        s = math.hypot(big_r * depth, depth)
        numeric_iota = interior_share([place])
        closed_iota = interior_share_one_cell(big_r)
        row = {"height": height, "tan_tilt": big_r, "distance": s,
               "iota_numeric": numeric_iota, "iota_closed": closed_iota}
        if s <= SECTOR_CLOSED_FORM_MAX:
            row["sector_numeric"] = sector_rule([place]).gap
            row["sector_closed"] = sector_gap_one_cell(big_r, s)
        rows.append(row)
        if abs(numeric_iota - closed_iota) > tolerance:
            raise AssertionError(f"interior share mismatch {row}")
        if "sector_closed" in row and abs(row["sector_numeric"] - row["sector_closed"]) > tolerance:
            raise AssertionError(f"sector gap mismatch {row}")
    return rows


__all__ = [
    "RULE_STATUS",
    "RuleVolume",
    "SECTOR_CLOSED_FORM_MAX",
    "SURFACE_TOLERANCE",
    "in_cone",
    "in_fan_of",
    "in_sector_of",
    "in_shadow_of",
    "interior_share",
    "interior_share_estimate",
    "interior_share_one_cell",
    "monte_carlo_gap",
    "opposed_direction",
    "sector_gap_estimate",
    "sector_gap_one_cell",
    "sector_rule",
    "self_check",
    "shadow_gap_one_cell",
    "tan_minus_angle",
    "snap_to_surface",
    "tent_solid_angle",
]
