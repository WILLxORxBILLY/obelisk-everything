"""Cone model of a localized social system: the mathematics of FORMAL-MODEL.md as code.

Standard library only (Python 3.9+). Every public function names the theorem or definition it implements.
Agent-written, 2026-11-07; version 3 additions (section "Version 3" below: S8, S9, FORMAL-MODEL section 10),
version 4 additions (section "Version 4": FORMAL-MODEL section 11) and version 6 additions (section "Version 6": the
chart that draws the inside to scale; it replaces tanh(rho/2) for every radius of version 4) agent-written
2026-11-08. Version 5's room layer (room_rings, room_layer) was removed in version 7 on Billy's word; the expression
waves of version 7 are in slice_wave.py. Version 9 adds the level shapes (section "Version 9"), version 10 the two readings of depth, the walk and the
order-only picture (section "Version 10"). Coordinates are centred: x, z in (-1, 1), y in [-1, 1], depth d = 1 - y in
[0, 2]. The apex is a point c = (x_A, z_A) of the disc.
"""
import math
import cmath
from typing import Dict, List, Optional, Sequence, Tuple

Point2 = Tuple[float, float]


# ---------------------------------------------------------------- hyperbolic geometry (Section 3)
def hyp_dist(p: Point2, c: Point2) -> float:
    """Hyperbolic distance between two points of the Poincare disc (curvature -1).
    d = 2 artanh |(p - c) / (1 - conj(c) p)|. Infinite if either point is on or beyond the boundary."""
    P, C = complex(*p), complex(*c)
    if abs(P) >= 1 or abs(C) >= 1:
        return math.inf
    r = abs((P - C) / (1 - C.conjugate() * P))
    return 2 * math.atanh(r)


def to_apex_chart(p: Point2, c: Point2) -> Point2:
    """The isometry g(w) = (w - c)/(1 - conj(c) w) sending the apex c to the origin (Theorem 3A.1, 6.3)."""
    P, C = complex(*p), complex(*c)
    q = (P - C) / (1 - C.conjugate() * P)
    return (q.real, q.imag)


def from_apex_chart(w: Point2, c: Point2) -> Point2:
    """Inverse of to_apex_chart: f(w) = (w + c)/(1 + conj(c) w)."""
    W, C = complex(*w), complex(*c)
    q = (W + C) / (1 + C.conjugate() * W)
    return (q.real, q.imag)


def hyp_circle(c: Point2, rho: float) -> Tuple[float, float, float]:
    """Euclidean centre and radius of the hyperbolic circle of radius rho about c (Fact 3.4 generalised)."""
    t = math.tanh(rho / 2)
    c2 = c[0] ** 2 + c[1] ** 2
    den = 1 - c2 * t * t
    return (c[0] * (1 - t * t) / den, c[1] * (1 - t * t) / den, t * (1 - c2) / den)


def area_h2(rho: float) -> float:
    """Area of the hyperbolic disc of radius rho: 2 pi (cosh rho - 1) = 4 pi sinh^2(rho/2) (Fact 3.2)."""
    return 2 * math.pi * (math.cosh(rho) - 1)


def vol_h3(rho: float) -> float:
    """Volume of the hyperbolic 3-ball of radius rho: pi (sinh 2 rho - 2 rho) (Theorem 4C.1)."""
    return math.pi * (math.sinh(2 * rho) - 2 * rho)


def drawn_radius(rho: float) -> float:
    """Poincare-disc radius of a point at hyperbolic distance rho from the centre: tanh(rho/2) (Fact 3.4)."""
    return math.tanh(rho / 2)


# ---------------------------------------------------------------- the cone (Section 4)
def count_law(kappa: float, d: float) -> float:
    """N(d) = 2 pi (cosh(kappa d) - 1), representations at depth d, unit hyperbolic area each (Theorem 4.2)."""
    return area_h2(kappa * d)


def count_law_euclid(kappa: float, d: float) -> float:
    """The same straight cone in a Euclidean slice: pi (kappa d)^2 (Theorem 4.3)."""
    return math.pi * (kappa * d) ** 2


def count_law_h3(kappa: float, d: float) -> float:
    """Three-coordinate slice: pi (sinh 2 kappa d - 2 kappa d), rate 2 kappa (Theorem 4C.1)."""
    return vol_h3(kappa * d)


def exponential_rate(f, kappa: float, d1: float = 20.0, d2: float = 30.0) -> float:
    """Empirical rate (log N(d2) - log N(d1)) / (d2 - d1), which tends to lambda."""
    return (math.log(f(kappa, d2)) - math.log(f(kappa, d1))) / (d2 - d1)


def verdict(fact_xyz: Tuple[float, float, float], apex: Point2, kappa: float) -> Dict[str, object]:
    """Corollary 2.2: the only readable relation of a fact to the cone. Inside iff rho <= kappa d."""
    x, y, z = fact_xyz
    d = 1 - y
    if math.hypot(x, z) >= 1:
        return {"d": d, "rho": math.inf, "kd": kappa * d, "status": "beyond the ideal boundary"}
    rho = hyp_dist((x, z), apex)
    kd = kappa * d
    if d < 0:
        st = "above the ceiling"
    else:
        st = "inside" if rho <= kd else "outside"
    return {"d": d, "rho": rho, "kd": kd, "status": st}


# ---------------------------------------------------------------- version 3: S8, S9, FORMAL-MODEL section 10
# Version 3 geometry: every slice hyperbolic, facts on or outside the cone. Kept as the record of version 3;
# version 4 (below) replaces the verdicts and the bound. The radial quantities (cone_depth, theta, rho,
# delta, from_polar) are still exact in version 4 (FORMAL-MODEL 11.2).
# Page depth d = 1 - y is in [0, 2]; depth in curvature units is D = H d / 2, where H is the depth of the floor
# in curvature units (Definition 10.1). By S8 the cone's hyperbolic radius at page depth d is D, so its drawn
# radius in the apex chart is tanh(D / 2). H = 8 is version 2's slope kappa = 4.
POLAR_ON_TOL = 1e-9

POLAR_WORDS = {
    "on": "on the cone",
    "outside": "outside",
    "inside": "inside: excluded by S9",
    "beyond": "beyond the boundary",
    "above": "above the ceiling",
}


def cone_depth(H: float, d: float) -> float:
    """D = H d / 2: page depth d in curvature units, which by S8 is also the cone's radius there (Definition 10.1)."""
    return H * d / 2


def polar(fact_xyz: Tuple[float, float, float], apex: Point2, H: float) -> Dict[str, object]:
    """Definition 10.4 on the page's coordinates: depth d, D = H d / 2, direction theta (degrees, angle of the
    apex-chart position from the x direction toward the z direction, in (-180, 180]), radius rho (hyperbolic
    distance from the apex's axis), departure delta = rho - D, and the version 3 verdict:
    "on" if |delta| < 1e-9, "outside" if delta > 0, "inside" if delta < 0 (excluded by S9), "beyond" if
    x^2 + z^2 >= 1, "above" if y > 1. Words for the codes are in POLAR_WORDS.
    For a point beyond the boundary theta is the chart angle of its radial projection onto the boundary
    circle (where the page draws it), rho and delta are infinite."""
    x, y, z = fact_xyz
    d = 1 - y
    D = cone_depth(H, d)
    r = math.hypot(x, z)
    if r >= 1:
        u = to_apex_chart((x / r, z / r), apex)
        th = math.degrees(math.atan2(u[1], u[0]))
        return {"d": d, "D": D, "theta": 180.0 if th <= -180.0 else th,
                "rho": math.inf, "delta": math.inf, "status": "beyond"}
    u = to_apex_chart((x, z), apex)
    th = math.degrees(math.atan2(u[1], u[0]))
    if th <= -180.0:
        th = 180.0
    rho = hyp_dist((x, z), apex)
    delta = rho - D
    if d < 0:
        st = "above"
    elif abs(delta) < POLAR_ON_TOL:
        st = "on"
    else:
        st = "outside" if delta > 0 else "inside"
    return {"d": d, "D": D, "theta": th, "rho": rho, "delta": delta, "status": st}


def from_polar(y: float, theta_deg: float, delta: float, apex: Point2, H: float) -> Point2:
    """Theorem 10.5(c): w = g^-1(tanh((D + delta)/2) e^{i theta}), the slice position of the point at height y,
    direction theta and departure delta. Needs D + delta >= 0."""
    D = cone_depth(H, 1 - y)
    t = math.tanh((D + delta) / 2)
    a = math.radians(theta_deg)
    return from_apex_chart((t * math.cos(a), t * math.sin(a)), apex)


def h_max(facts_xyz: Sequence[Sequence[float]], apex: Point2) -> Optional[float]:
    """Theorem 10.7 on page coordinates: the largest H at which no fact lies inside the cone,
    the least rho / (d / 2) over facts with d > 0 inside the disc; None if there are none."""
    best = None
    for f in facts_xyz:
        x, y, z = f[0], f[1], f[2]
        d = 1 - y
        if d <= 0 or math.hypot(x, z) >= 1:
            continue
        v = hyp_dist((x, z), apex) / (d / 2)
        if best is None or v < best:
            best = v
    return best


def count_inside(facts_xyz: Sequence[Sequence[float]], apex: Point2, H: float) -> int:
    """How many facts polar() places inside the cone (delta < 0, not on it) at floor depth H."""
    return sum(1 for f in facts_xyz if polar(tuple(f), apex, H)["status"] == "inside")


def floor_ratio(H: float) -> float:
    """Theorem 10.2: the floor's cross-section over that of a Euclidean 45 degree cone of the same height,
    2 (cosh H - 1) / H^2, computed as (2 sinh(H/2) / H)^2 to avoid cancellation; 1 at H = 0 (the limit)."""
    if H == 0:
        return 1.0
    return (2 * math.sinh(H / 2) / H) ** 2


def cone_volume(H: float) -> float:
    """Theorem 10.2: the cone's volume in curvature units, integral_0^H 2 pi (cosh D - 1) dD = 2 pi (sinh H - H)."""
    return 2 * math.pi * (math.sinh(H) - H)


def smallest_arc_deg(thetas: Sequence[float]) -> Optional[float]:
    """Length in degrees of the smallest arc of the circle containing every direction in thetas (degrees);
    0 for one direction, None for none. Used for the ray rule (FORMAL-MODEL 10.7)."""
    if not thetas:
        return None
    t = sorted(((a % 360.0) + 360.0) % 360.0 for a in thetas)
    if len(t) == 1:
        return 0.0
    gaps = [t[i + 1] - t[i] for i in range(len(t) - 1)] + [t[0] + 360.0 - t[-1]]
    return 360.0 - max(gaps)


def fact_weighted_mean(fact: Dict, tk: str) -> Optional[List[float]]:
    """Weighted mean (x, y, z) of a record fact's component means at time key tk; None if nothing is recorded."""
    sw, acc = 0.0, [0.0, 0.0, 0.0]
    for C in fact["components"]:
        m = C["m"].get(tk)
        if m is None:
            continue
        w = C.get("w", 1.0)
        if isinstance(w, dict):
            w = w.get(tk, 0.0)
        sw += w
        for i in range(3):
            acc[i] += w * m[i]
    if sw <= 0:
        return None
    return [v / sw for v in acc]


def ray_rule(fact: Dict, times: Sequence[str], apexes: Sequence[Point2]) -> Dict[str, object]:
    """Obelisk's ray rule as a hypothesis (FORMAL-MODEL 10.7): over the moments where the fact's weighted mean is
    inside the disc, the range of its height y and the smallest arc containing its directions theta, each moment
    read in the apex chart of that moment's apex (apexes[i] for times[i])."""
    ys, ths = [], []
    for tk, apex in zip(times, apexes):
        m = fact_weighted_mean(fact, tk)
        if m is None or math.hypot(m[0], m[2]) >= 1:
            continue
        u = to_apex_chart((m[0], m[2]), apex)
        ys.append(m[1])
        ths.append(math.degrees(math.atan2(u[1], u[0])))
    return {"n": len(ys), "height_range": (max(ys) - min(ys)) if ys else None, "arc": smallest_arc_deg(ths)}


# ---------------------------------------------------------------- version 6: the chart (SPEC "Version 6")
# The picture draws the inside of the cone to scale and squeezes only the outside. At page depth d the cone is drawn
# at radius R_c = 0.45 d (a straight cone in the cube, floor radius 0.9); one curvature unit is drawn as s = 0.9 / H.
# A page position w is read as a model point through r = |g(w)| (g the apex recentring, now a recentring of the
# picture, not an isometry) and model_radius. Every radius of versions 4 and 5 goes through these two functions.
CONE_DRAWN_SLOPE = 0.45


def _chart_depth(d: float) -> float:
    """Page depth used by the chart, clamped to the cube's [0, 2] (above the ceiling reads as the ceiling, below the
    floor as the floor), so that R_c stays in [0, 0.9]."""
    return min(max(d, 0.0), 2.0)


def cone_drawn_radius(d: float) -> float:
    """R_c(d) = 0.45 d: the cone's drawn radius at page depth d."""
    return CONE_DRAWN_SLOPE * _chart_depth(d)


def chart_radius(rho: float, d: float, H: float) -> float:
    """Drawn radius of a point at radius rho about the axis at page depth d: s rho inside the cone (rho <= D, to
    scale), R_c + (1 - R_c) tanh(s (rho - D)/(1 - R_c)) outside (same slope s at the surface, never reaching 1)."""
    dc = _chart_depth(d)
    Rc, s, D = CONE_DRAWN_SLOPE * dc, 0.9 / H, H * dc / 2
    if math.isinf(rho):
        return 1.0
    if rho <= D:
        return s * rho
    return Rc + (1 - Rc) * math.tanh(s * (rho - D) / (1 - Rc))


def model_radius(r: float, d: float, H: float) -> float:
    """Inverse of chart_radius: r / s if r <= R_c; D + ((1 - R_c)/s) artanh((r - R_c)/(1 - R_c)) if R_c < r < 1;
    infinite if r >= 1."""
    dc = _chart_depth(d)
    Rc, s, D = CONE_DRAWN_SLOPE * dc, 0.9 / H, H * dc / 2
    if r >= 1:
        return math.inf
    if r <= Rc:
        return r / s
    return D + ((1 - Rc) / s) * math.atanh((r - Rc) / (1 - Rc))


def polar_v6(fact_xyz: Sequence[float], apex: Point2, H: float) -> Dict[str, object]:
    """As polar (Definition 10.4), but the radius is read through the version 6 chart: rho = model_radius(|g(w)|).
    Returns d, D, theta, rho, delta and the code on / inside / outside / beyond / above (no ceiling code; see
    verdict_v4). theta is as in version 3."""
    x, y, z = fact_xyz[0], fact_xyz[1], fact_xyz[2]
    d = 1 - y
    D = cone_depth(H, d)
    rr = math.hypot(x, z)
    if rr >= 1:
        u = to_apex_chart((x / rr, z / rr), apex)
        th = math.degrees(math.atan2(u[1], u[0]))
        return {"d": d, "D": D, "theta": 180.0 if th <= -180.0 else th, "rho": math.inf, "delta": math.inf,
                "status": "beyond"}
    u = to_apex_chart((x, z), apex)
    th = math.degrees(math.atan2(u[1], u[0]))
    if th <= -180.0:
        th = 180.0
    rho = model_radius(math.hypot(u[0], u[1]), d, H)
    delta = rho - D
    if d < 0:
        st = "above"
    elif abs(delta) < POLAR_ON_TOL:
        st = "on"
    else:
        st = "outside" if delta > 0 else "inside"
    return {"d": d, "D": D, "theta": th, "rho": rho, "delta": delta, "status": st}


def from_polar_v6(y: float, theta_deg: float, delta: float, apex: Point2, H: float) -> Point2:
    """Inverse of polar_v6: the page position (x, z) at height y, direction theta and departure delta (D + delta >= 0)."""
    d = 1 - y
    t = chart_radius(cone_depth(H, d) + delta, d, H)
    a = math.radians(theta_deg)
    return from_apex_chart((t * math.cos(a), t * math.sin(a)), apex)


# ---------------------------------------------------------------- version 4: FORMAL-MODEL section 11
# Facts sit on or inside a flat 45 degree cone; expressions lie on or outside it, in the hyperbolic outside.
# Radius rho, direction theta and depth D = H d / 2 are as in version 3 (page depth d = 1 - y in [0, 2]).
V4_WORDS = {
    "inside": "inside",
    "on": "on the cone",
    "outside": "outside: excluded, facts sit inside",
    "ceiling": "at the ceiling off the axis: excluded",
    "beyond": "beyond the boundary: excluded",
    "above": "above the ceiling: excluded",
}
V4_ALLOWED = ("inside", "on")


def slice_profile(D: float, rho: float) -> float:
    """f_D of Definition 11.1: rho inside the cone (rho <= D), D cosh(rho - D) + sinh(rho - D) outside."""
    if rho <= D:
        return rho
    t = rho - D
    return D * math.cosh(t) + math.sinh(t)


def cone_area(D: float) -> float:
    """Theorem 11.3(a): the cone's cross-section at depth D, pi D^2 (flat inside)."""
    return math.pi * D * D


def cone_volume_flat(H: float) -> float:
    """Theorem 11.2(b): volume of the flat inside, a Euclidean right cone of height and base radius H: pi H^3 / 3."""
    return math.pi * H ** 3 / 3


def outside_band_area(D: float, delta: float) -> float:
    """Theorem 11.2(c): area at depth D of the outside points within departure delta of the surface,
    2 pi (D sinh delta + cosh delta - 1)."""
    return 2 * math.pi * (D * math.sinh(delta) + math.cosh(delta) - 1)


def room_at_compatibility(D: float, c: float) -> float:
    """Theorem 11.5(d): room at depth D for expressions with compatibility at least c under Delta(c) = -ln c,
    pi [(D + 1)/c + (1 - D) c - 2]."""
    return math.pi * ((D + 1) / c + (1 - D) * c - 2)


def departure_of_compatibility(c: float) -> float:
    """Definition 11.4, the declared default Delta(c) = -ln c, for c in (0, 1]."""
    if not (0 < c <= 1):
        raise ValueError("compatibility must be in (0, 1]")
    return -math.log(c)


def verdict_v4(fact_xyz: Sequence[float], apex: Point2, H: float) -> Dict[str, object]:
    """Definition 11.4 (S9 revised) and Theorem 11.7 on page coordinates. Returns d, D, theta (degrees), rho,
    delta = rho - D and the code: beyond (x^2 + z^2 >= 1), above (y > 1), ceiling (d = 0 with rho > 0: the cone
    at the ceiling is the apex alone), on (|rho - D| < 1e-9), inside (rho < D), outside (rho > D).
    Allowed: inside and on; the rest are excluded. Words in V4_WORDS. Version 6: rho is read through the chart
    (polar_v6), so a fact is inside iff its drawn radius is at most R_c = 0.45 d, whatever H is."""
    P = polar_v6(tuple(fact_xyz), apex, H)
    st = P["status"]
    if st not in ("beyond", "above"):
        if abs(P["d"]) < 1e-12 and P["rho"] >= POLAR_ON_TOL:
            st = "ceiling"
        elif st != "on":
            st = "inside" if P["delta"] < 0 else "outside"
    return {"d": P["d"], "D": P["D"], "theta": P["theta"], "rho": P["rho"], "delta": P["delta"], "status": st}


def expression(fact_xyz: Sequence[float], c: float, apex: Point2, H: float) -> Optional[Dict[str, object]]:
    """Definition 11.4: the expression of an allowed fact with compatibility c, at the fact's depth and direction,
    radius rho_e = D + Delta(c) with Delta(c) = -ln c. Returns D, theta, delta_e = -ln c, rho_e, the drawn
    apex-chart position chart_radius(rho_e) e^{i theta} (version 6) and its page position (x, y, z); None for an
    excluded fact.
    A fact on the axis has no direction of its own; theta is then 0 (the version 3 convention)."""
    V = verdict_v4(fact_xyz, apex, H)
    if V["status"] not in V4_ALLOWED:
        return None
    de = departure_of_compatibility(c)
    rho_e = V["D"] + de
    t = chart_radius(rho_e, V["d"], H)
    a = math.radians(V["theta"])
    chart = (t * math.cos(a), t * math.sin(a))
    w = from_apex_chart(chart, apex)
    return {"D": V["D"], "theta": V["theta"], "delta_e": de, "rho_e": rho_e,
            "chart": chart, "model": (w[0], fact_xyz[1], w[1])}


def never_inside(fact_xyz: Sequence[float], apex: Point2) -> bool:
    """Theorem 11.7: a fact that no H puts on or inside the cone: beyond the boundary, above the ceiling, or at
    the ceiling off the axis."""
    return verdict_v4(fact_xyz, apex, 1.0)["status"] in ("beyond", "above", "ceiling")


def h_min(facts_xyz: Sequence[Sequence[float]], apex: Point2, H: float) -> Tuple[Optional[float], int]:
    """Theorem 11.7 on page coordinates: (H_min, k). H_min is the largest rho / (d / 2) over facts with d > 0 inside
    the disc (None if there are none); k counts the facts that can never be inside (never_inside).
    Version 6: rho is read through the chart at floor depth H, so H_min itself depends on H. A fact inside has
    rho / (d / 2) = H r / R_c <= H and one outside has rho / (d / 2) > H, so H >= H_min iff cone_fill <= 1: no
    choice of H changes whether the facts are all inside."""
    best, k = None, 0
    for f in facts_xyz:
        if never_inside(f, apex):
            k += 1
            continue
        d = 1 - f[1]
        if d <= 0:
            continue
        v = polar_v6(f, apex, H)["rho"] / (d / 2)
        if best is None or v > best:
            best = v
    return best, k


def cone_fill(facts_xyz: Sequence[Sequence[float]], apex: Point2) -> Optional[float]:
    """Version 6: the largest drawn radius over drawn cone radius, |g(w)| / R_c(d), over facts with d > 0 inside the
    disc that can be inside (None if none). It does not depend on H; the facts are all on or inside iff it is <= 1."""
    best = None
    for f in facts_xyz:
        if never_inside(f, apex):
            continue
        d = 1 - f[1]
        if d <= 0:
            continue
        u = to_apex_chart((f[0], f[2]), apex)
        v = math.hypot(u[0], u[1]) / cone_drawn_radius(d)
        if best is None or v > best:
            best = v
    return best


def count_status_v4(facts_xyz: Sequence[Sequence[float]], apex: Point2, H: float, status: str) -> int:
    """How many facts verdict_v4 gives the code `status` at floor depth H."""
    return sum(1 for f in facts_xyz if verdict_v4(f, apex, H)["status"] == status)


# ---------------------------------------------------------------- version 9: level shapes (SPEC "Version 9")
# A level is the set of places equal in a quantity the ontology defines, measured from A. In the inside's ordinary
# metric a place at depth D and radius rho (curvature units) is the point (rho cos theta, rho sin theta, D) with A at
# the origin. Kinds: 'flat' (equal y: the plane of constant depth), 'sphere' (equal distance from A, sqrt(D^2 + rho^2),
# drawn inside the cone only), 'light' (equal light-time from A, sqrt(D^2 - rho^2): the hyperboloid, the cone read as
# A's light cone). The level's own value on the axis at depth D0 is y0 = 1 - 2 D0 / H (flat) or D0 (the other two).
LEVEL_KINDS = ("flat", "sphere", "light")
LEVEL_TICK = 0.02


def level_value(fact_xyz: Sequence[float], kind: str, apex: Point2, H: float) -> Optional[float]:
    """The fact's value of the level's defining quantity: y (flat); sqrt(D^2 + rho^2) (sphere) and sqrt(D^2 - rho^2)
    (light) for a fact on or inside the cone, where the inside's ordinary metric applies; None otherwise (outside the
    cone, beyond the boundary or above the ceiling). D and rho as in verdict_v4 (the version 6 chart)."""
    if kind not in LEVEL_KINDS:
        raise ValueError("kind must be one of " + ", ".join(LEVEL_KINDS))
    if kind == "flat":
        return fact_xyz[1]
    V = verdict_v4(fact_xyz, apex, H)
    if V["status"] not in V4_ALLOWED:
        return None
    D, rho = V["D"], V["rho"]
    if kind == "sphere":
        return math.sqrt(D * D + rho * rho)
    return math.sqrt(max((D - rho) * (D + rho), 0.0))   # factored: on the cone D - rho is ~1e-16 and the root
                                                       # amplifies it, so the value there is only good to ~1e-7


def level_offset(fact_xyz: Sequence[float], kind: str, apex: Point2, H: float, d0: float) -> Optional[float]:
    """SPEC Version 9 item 3, the "on this level" column: the fact's value minus the level's, for the level whose axis
    point is at page depth d0: y - y0 (page units) for 'flat', value - D0 (curvature units, D0 = H d0 / 2) otherwise."""
    v = level_value(fact_xyz, kind, apex, H)
    if v is None:
        return None
    if kind == "flat":
        return v - (1 - d0)
    return v - cone_depth(H, d0)


def cap_rim(D0: float) -> Tuple[float, float]:
    """Where the sphere of radius D0 about A meets the 45-degree cone: depth D0/sqrt 2 and radius D0/sqrt 2."""
    r = D0 / math.sqrt(2)
    return (r, r)


def cap_points(D0: float, n: int = 16) -> List[Tuple[float, float]]:
    """(D, rho) along the cap from the axis (D0, 0) to the rim: D = D0 cos phi, rho = D0 sin phi, phi in [0, 45 deg]."""
    return [(D0 * math.cos(math.pi / 4 * i / n), D0 * math.sin(math.pi / 4 * i / n)) for i in range(n + 1)]


def hyperboloid_points(D0: float, H: float, n: int = 16) -> List[Tuple[float, float]]:
    """(D, rho) along the light-time level D^2 - rho^2 = D0^2 from the axis to the floor (D = H), D0 <= H."""
    rmax = math.sqrt(max(H * H - D0 * D0, 0.0))
    out = []
    for i in range(n + 1):
        rho = rmax * i / n
        out.append((math.sqrt(D0 * D0 + rho * rho), rho))
    return out


# ---------------------------------------------------------------- version 10: depth like time or like distance (SPEC "Version 10")
# Two readings of depth inside the cone (FORMAL-MODEL section 12, Premise L). Under "time" the inside is flat 2+1
# Minkowski space with A at the origin and the 45-degree cone as A's light cone; the curved level is the bowl of equal
# light-time D^2 - rho^2 = tau^2 ('light'). Under "plain distance" it is the cap of equal distance D^2 + rho^2 = D0^2
# ('sphere'). The flat level ('flat') stays under both.
READINGS = {"time": "light", "distance": "sphere"}
WALK_ETA_MAX = 8.0


def compactify(D: float, rho: float) -> Tuple[float, float]:
    """The order-only (Penrose) picture of a point inside the cone: u = D - rho, v = D + rho, U = arctan u,
    V = arctan v; drawn depth d' = (2/pi)(U + V), drawn radius r' = (V - U)/pi. The cone (U = 0) becomes the straight
    line r' = d'/2, running to its end, the circle d' = 1, r' = 1/2 (V = pi/2)."""
    U, V = math.atan(D - rho), math.atan(D + rho)
    return (2 / math.pi * (U + V), (V - U) / math.pi)


def compactify_null(u: float, v: float) -> Tuple[float, float]:
    """The same picture from the null coordinates u = D - rho, v = D + rho directly (exact for the bowl, where
    u = tau e^{-eta} and v = tau e^{eta} lose nothing to cancellation)."""
    U, V = math.atan(u), math.atan(v)
    return (2 / math.pi * (U + V), (V - U) / math.pi)


def walk(kind: str, D0: float, s: float) -> Dict[str, float]:
    """SPEC Version 10 item 3: a marker walked outward along the level through the axis point at depth D0, in the
    direction theta = 0, for s in [0, 1]. Returns its depth D, radius rho, its gap to the cone D - rho, the level's own
    measure of it from A (the same all along the level), and the length walked along the level:
      'light' (time): rapidity eta = 8 s, D = D0 cosh eta, rho = D0 sinh eta, gap D0 e^{-eta} (never 0; FORMAL-MODEL
               Theorem 12.2), light-time D0, walked D0 eta (the level's own metric, Theorem 12.2(c));
      'sphere' (plain distance): angle phi = (pi/4) s from the axis, D = D0 cos phi, rho = D0 sin phi,
               gap sqrt2 D0 sin(pi/4 - phi) (0 at the rim, s = 1), distance D0, walked D0 phi;
      'flat': rho = D0 s at depth D0, gap D0 (1 - s) (0 at the rim), walked rho."""
    if kind == "light":
        eta = WALK_ETA_MAX * s
        return {"D": D0 * math.cosh(eta), "rho": D0 * math.sinh(eta), "gap": D0 * math.exp(-eta), "measure": D0,
                "walked": D0 * eta, "eta": eta, "u": D0 * math.exp(-eta), "v": D0 * math.exp(eta)}
    if kind == "sphere":
        phi = math.pi / 4 * s
        D, rho = D0 * math.cos(phi), D0 * math.sin(phi)
        return {"D": D, "rho": rho, "gap": math.sqrt(2) * D0 * math.sin(math.pi / 4 - phi), "measure": D0,
                "walked": D0 * phi, "phi": phi, "u": D - rho, "v": D + rho}
    if kind == "flat":
        rho = D0 * s
        return {"D": D0, "rho": rho, "gap": D0 * (1 - s), "measure": D0, "walked": rho, "u": D0 - rho, "v": D0 + rho}
    raise ValueError("kind must be one of " + ", ".join(LEVEL_KINDS))


def level_family(kind: str, D0: float, n: int = 6) -> List[float]:
    """SPEC Version 10 item 2: the axis depths of a family of n levels of one kind, D0 k / n for k = 1..n."""
    if kind not in LEVEL_KINDS:
        raise ValueError("kind must be one of " + ", ".join(LEVEL_KINDS))
    return [D0 * k / n for k in range(1, n + 1)]


# ---------------------------------------------------------------- depth geometry (Section 4A)
def h3_geodesic_cone_foot(t: float, theta: float) -> Tuple[float, float]:
    """Theorem 4A.1: a geodesic ray in H^3 at angle theta from the axis, at distance t from the apex,
    has axial foot s with tanh s = tanh t cos theta and perpendicular distance r with sinh r = sinh t sin theta."""
    s = math.atanh(math.tanh(t) * math.cos(theta))
    r = math.asinh(math.sinh(t) * math.sin(theta))
    return (s, r)


def h3_cone_reach(theta: float) -> float:
    """s_max = artanh(cos theta): the finite axial reach of a geodesic cone in H^3 (Theorem 4A.1)."""
    return math.atanh(math.cos(theta))


def h3_foot_numeric(t: float, theta: float, n: int = 200000) -> float:
    """Brute-force check of the foot: minimise cosh distance from the ray point to the axis Q(s) in the hyperboloid model."""
    best = (math.inf, 0.0)
    smax = min(t, 10.0)
    for i in range(n + 1):
        s = smax * i / n
        val = math.cosh(t) * math.cosh(s) - math.sinh(t) * math.cos(theta) * math.sinh(s)
        if val < best[0]:
            best = (val, s)
    return best[1]


# ---------------------------------------------------------------- octant operator (Remark 4C.4; playground)
def norm_cdf(z: float) -> float:
    """Standard normal cdf via math.erf (exact to double precision)."""
    return 0.5 * (1 + math.erf(z / math.sqrt(2)))


def component_octant_masses(m: Sequence[float], s: Sequence[float], apex: Point2 = (0.0, 0.0)) -> List[float]:
    """Mass of an axis-independent normal (mean m, spreads s) in the eight octants about the apex axis and y = 0.
    Index bits: 4 = x above apex, 2 = y above midpoint, 1 = z above apex."""
    px = 1 - norm_cdf((apex[0] - m[0]) / max(s[0], 1e-9))
    py = 1 - norm_cdf((0 - m[1]) / max(s[1], 1e-9))
    pz = 1 - norm_cdf((apex[1] - m[2]) / max(s[2], 1e-9))
    out = []
    for i in range(8):
        out.append((px if i & 4 else 1 - px) * (py if i & 2 else 1 - py) * (pz if i & 1 else 1 - pz))
    return out


def fact_octant_masses(fact: Dict, tk: str, apex: Point2 = (0.0, 0.0)) -> Optional[List[float]]:
    q = [0.0] * 8
    sw = 0.0
    for C in fact["components"]:
        m = C["m"].get(tk)
        if m is None:
            continue
        w = C.get("w", 1.0)
        if isinstance(w, dict):
            w = w.get(tk, 0.0)
        sg = C.get("s", {}).get(tk)
        if sg is None:
            idx = (4 if m[0] > apex[0] else 0) + (2 if m[1] > 0 else 0) + (1 if m[2] > apex[1] else 0)
            qc = [0.0] * 8
            qc[idx] = 1.0
        else:
            qc = component_octant_masses(m, sg, apex)
        sw += w
        for i in range(8):
            q[i] += w * qc[i]
    if sw <= 0:
        return None
    return [v / sw for v in q]


def series_transitions(series: Dict, apex: Point2 = (0.0, 0.0), times: Optional[List[str]] = None):
    """Pooled consecutive-slice transitions (q_t, q_{t+1}) across all facts, restricted to `times` if given."""
    ts = times if times is not None else series["times"]
    pairs = []
    for F in series["facts"]:
        prev = None
        for tk in ts:
            q = fact_octant_masses(F, tk, apex)
            if q is not None and prev is not None:
                pairs.append((prev, q))
            if q is not None:
                prev = q
    return pairs


def step(x: Sequence[float], P: Sequence[Sequence[float]]) -> List[float]:
    y = [0.0] * 8
    for i in range(8):
        if x[i]:
            for j in range(8):
                y[j] += x[i] * P[i][j]
    return y


def sq_error(pairs, P) -> float:
    e = 0.0
    for q0, q1 in pairs:
        y = step(q0, P)
        e += sum((y[j] - q1[j]) ** 2 for j in range(8))
    return e


def project_simplex(v: Sequence[float]) -> List[float]:
    u = sorted(v, reverse=True)
    css, theta = 0.0, 0.0
    for i, ui in enumerate(u):
        css += ui
        tt = (css - 1) / (i + 1)
        if ui - tt > 0:
            theta = tt
    return [max(x - theta, 0.0) for x in v]


def estimate_P(pairs, iters: int = 3000, lr: float = 0.5):
    """Row-stochastic P minimising the mean squared one-step error by projected gradient descent
    (gradient averaged over pairs). Rows for octants that never carry mass are held at the identity (stay-put)."""
    P = [[1.0 if i == j else 0.0 for j in range(8)] for i in range(8)]
    row_mass = [sum(q0[i] for q0, _ in pairs) for i in range(8)]
    n = max(len(pairs), 1)
    for _ in range(iters):
        G = [[0.0] * 8 for _ in range(8)]
        for q0, q1 in pairs:
            y = step(q0, P)
            for i in range(8):
                if q0[i] == 0:
                    continue
                for j in range(8):
                    G[i][j] += 2 * q0[i] * (y[j] - q1[j]) / n
        for i in range(8):
            if row_mass[i] <= 1e-12:
                continue
            P[i] = project_simplex([P[i][j] - lr * G[i][j] for j in range(8)])
    return P, [m <= 1e-12 for m in row_mass]


def identity_P():
    return [[1.0 if i == j else 0.0 for j in range(8)] for i in range(8)]


def uniform_P():
    return [[1 / 8] * 8 for _ in range(8)]


def stationary(P, iters: int = 5000) -> List[float]:
    x = [1 / 8] * 8
    for _ in range(iters):
        x = step(x, P)
    return x
