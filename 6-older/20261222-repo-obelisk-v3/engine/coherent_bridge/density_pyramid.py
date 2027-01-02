"""Unified 3D L^2(Omega) density-gradient modes and equal-area multiresolution pyramid on the cone.

Route A (Theorem 5): equal-area rings whose cell count grows with depth (m(D) ~ D^2), so that
fine angular harmonics exist only away from the apex.
Route B ([R-033]): each cell is a square-root density phi_i = sqrt(p_i) in L^2(Omega) with three
factors, phi_i = g_i(D) * alpha(theta - theta_i) * f_i(r): a meridional gradient between the two
setpoints, a smooth angular bump, and a radial profile anchored at the meridional swap partner.

Coordinates are canon's (canon/geometry.md): depth D = 1 - h, physical radius r, relative radius
rho = r / D. The cone interior has volume element dV = r dr dD dtheta = D^2 rho drho dD dtheta with
0 <= r <= D, and the boundary Gamma has area element sqrt(2) D dD dtheta.

A ring is a set of m cells sharing setpoint depths [D_a, D_b] (D_a = 1 - a, D_b = 1 - b = r),
evenly spaced in theta. Exact results checked in test_density_pyramid.py:

1. Ring reduction. Because every mode is a product (depth-radial part) x (angular part) and the
   cone's theta range does not depend on (r, D),
       G_(n,j),(n',j') = C_nn' * Ahat_nn'(theta_(n',j') - theta_(n,j)),
   where Ahat is the normalized angular overlap (the same on a cone and a cylinder) and C is the
   N x N ring-coherence matrix of the depth-radial parts. A cone and a cylinder with the same
   cells can differ only through C, however many cells there are.
2. Theorem 6, generalized. If the radial factor depends only on relative radius rho (any shell
   or profile), then for ANY meridional gradient g(D) and ANY angular bump alpha the cone's C
   equals the cylinder's C under the single height map z = int w(D) dD, where w = D^2 for L^2
   volume modes and w = D for area-balanced modes (engine/constraint_field/cone.py units, the
   u = D^2/2 of Theorem 6). This covers flat cells, the equal-area pyramid, smooth bumps and
   meridional gradients alike.
3. Physical-radius partner profiles f(r) make C feel the cone wall r <= D. Whether some height
   re-weighting of a cylinder still reproduces C is a counting question: see
   `best_cylinder_height_map`.
4. Per-ring QFT. Each ring's block is circulant, so that ring's DFT diagonalizes it exactly.
   Cross-ring blocks couple ring harmonic q of ring n to q' of ring n' only if
   q = q' (mod gcd(m_n, m_n')). With Fejer bumps band-limited to |k| <= (m_n - 1) // 2 on rings of
   odd size, cross-ring coupling preserves the continuous harmonic k exactly: G splits into
   harmonic blocks, and block k holds only the rings that resolve k (the apex ring only k = 0).

Canon status: [R-034] fixes a cell's two density peaks at P_r and P_v and requires a continuous,
finite-energy profile (canon/fields_and_state.md 2.10). The ModeSpec families here (ramp, partner Gaussian,
partner triangle, flat) jump at a setpoint or peak elsewhere, so they are audit objects, not native profiles.
The native family is engine/coherent_bridge/roughness.py.

The core is pure Python 3.9 stdlib. NumPy/SciPy helpers (`gram_numpy`, `harmonic_block_sqrt`,
`best_cylinder_height_map`, `bridge_identity_errors`) import them inside the function.
"""
from __future__ import annotations

import cmath
import math
from dataclasses import dataclass
from functools import lru_cache
from typing import Dict, List, Optional, Sequence, Tuple

TAU = 2.0 * math.pi
SQRT2 = math.sqrt(2.0)
_MERGE = 1e-12

MERIDIONAL_KINDS = ("flat", "ramp_up", "ramp_down", "twin", "ledger", "hat", "two_lobe")
FINITE_ENERGY_MERIDIONAL = ("hat", "two_lobe")  # vanish at both setpoints: finite gradient energy
RADIAL_KINDS = ("shell", "partner_gauss", "partner_triangle")
ANGULAR_KINDS = ("fejer", "indicator")


# ------------------------------------------------------------------------------------ quadrature


@lru_cache(maxsize=None)
def gauss_legendre(n: int) -> Tuple[Tuple[float, ...], Tuple[float, ...]]:
    """Gauss-Legendre nodes and weights on [-1, 1] by Newton iteration on P_n (stdlib only)."""
    if n < 1:
        raise ValueError("n must be >= 1")
    nodes: List[float] = []
    weights: List[float] = []
    for i in range(1, n + 1):
        x = math.cos(math.pi * (i - 0.25) / (n + 0.5))
        for _ in range(100):
            p0, p1 = 1.0, x
            for k in range(2, n + 1):
                p0, p1 = p1, ((2 * k - 1) * x * p1 - (k - 1) * p0) / k
            dp = n * (x * p1 - p0) / (x * x - 1.0) if n > 1 else 1.0
            dx = p1 / dp
            x -= dx
            if abs(dx) < 1e-16:
                break
        p0, p1 = 1.0, x
        for k in range(2, n + 1):
            p0, p1 = p1, ((2 * k - 1) * x * p1 - (k - 1) * p0) / k
        dp = n * (x * p1 - p0) / (x * x - 1.0) if n > 1 else 1.0
        nodes.append(x)
        weights.append(2.0 / ((1.0 - x * x) * dp * dp))
    return tuple(nodes), tuple(weights)


def gl_on(lo: float, hi: float, n: int) -> Tuple[List[float], List[float]]:
    """Gauss-Legendre nodes and weights mapped to [lo, hi]."""
    xs, ws = gauss_legendre(n)
    half, mid = 0.5 * (hi - lo), 0.5 * (hi + lo)
    return [mid + half * x for x in xs], [half * w for w in ws]


def _merged(values: Sequence[float]) -> List[float]:
    out: List[float] = []
    for v in sorted(values):
        if not out or v - out[-1] > _MERGE:
            out.append(v)
    return out


# ------------------------------------------------------------------------------------ rings


@dataclass(frozen=True)
class Ring:
    """m evenly spaced cells sharing setpoint depths.

    d_a: depth of the radial setpoint P_r (D_a = 1 - a; a is the cell's own height h).
    d_b: depth of the vertical setpoint P_v (D_b = 1 - b; equals the cell's radius r).
    m: number of cells; cell j sits at theta = offset + 2 pi j / m.
    width: optional indicator arc width overriding ModeSpec.width_factor.
    """

    d_a: float
    d_b: float
    m: int
    offset: float = 0.0
    width: Optional[float] = None

    def __post_init__(self) -> None:
        if not 0.0 < self.d_a < self.d_b <= 1.0:
            raise ValueError("a ring needs 0 < D_a < D_b <= 1 (canon fields 3.2: 0 <= b < a < 1)")
        if self.m < 1:
            raise ValueError("a ring needs at least one cell")

    @property
    def a(self) -> float:
        return 1.0 - self.d_a

    @property
    def b(self) -> float:
        return 1.0 - self.d_b

    @property
    def departure(self) -> float:
        """d = a - b = D_b - D_a, the common arm length (canon geometry 3.5, fields 3.2)."""
        return self.d_b - self.d_a

    @property
    def log_span(self) -> float:
        """Delta s = s(a) - s(b) = ln(D_b / D_a) (scale coordinate, canon geometry 4.1)."""
        return math.log(self.d_b / self.d_a)

    def theta(self, j: int) -> float:
        return (self.offset + TAU * j / self.m) % TAU

    def cell(self, j: int) -> Tuple[float, float, float]:
        """(r, theta, h) of cell j: canon fields 3.2 gives (r, h) = (1 - b, a) = (D_b, 1 - D_a)."""
        return (self.d_b, self.theta(j), 1.0 - self.d_a)

    def partner(self, j: int) -> Tuple[float, float, float]:
        """Meridional swap Phi(r, theta, h) = (1 - h, theta, 1 - r) = (D_a, theta, b)."""
        return (self.d_a, self.theta(j), 1.0 - self.d_b)

    @property
    def partner_relative_radius(self) -> float:
        """rho of Phi(P): radius D_a at depth D_b, so rho_Phi = D_a / D_b = exp(-Delta s) = J_3D."""
        return self.d_a / self.d_b

    def arc_width(self, width_factor: float) -> float:
        if self.width is not None:
            return min(TAU, self.width)
        return min(TAU, width_factor * TAU / self.m)

    def footprint_area(self, width: Optional[float] = None) -> float:
        """Area on Gamma of one footprint: sqrt(2) * width * (D_b^2 - D_a^2) / 2."""
        w = TAU / self.m if width is None else width
        return SQRT2 * w * 0.5 * (self.d_b * self.d_b - self.d_a * self.d_a)


def exact_pyramid(base: int = 3, n_rings: int = 5, band_rings: float = 2.0, d_max: float = 1.0) -> List[Ring]:
    """Theorem 5 with exact integer counts: ring n holds base**n cells.

    Ring tops are spaced by ln(sqrt(base)) in s = -ln D, so m(D_n) = base**n = c * D_n^2 exactly,
    and every footprint (width 2 pi / m) has the same area. Each band spans `band_rings` ring steps
    (2 means each band overlaps half of the next ring's band), and the last band ends at d_max.
    Offsets pi / m nest the rings: for odd base the middle child of a cell shares its centre.
    """
    if base < 2 or n_rings < 1 or band_rings <= 0.0:
        raise ValueError("need base >= 2, n_rings >= 1, band_rings > 0")
    q = math.sqrt(base)
    span = q ** band_rings
    d0 = d_max / (span * q ** (n_rings - 1))
    rings = []
    for n in range(n_rings):
        d_a = d0 * q ** n
        d_b = min(d_a * span, d_max)
        m = base ** n
        rings.append(Ring(d_a, d_b, m, offset=math.pi / m))
    return rings


def theorem5_pyramid(
    log_span: float,
    cell_area: float,
    d_top: float,
    d_max: float = 1.0,
    ring_step: Optional[float] = None,
) -> List[Ring]:
    """Theorem 5 as stated: equal log span ell and cell area A give m(D) = max(1, floor(c D^2)),
    c = pi sqrt(2) (e^{2 ell} - 1) / A. Ring tops at D_n = d_top e^{n ring_step} (default step ell).

    The max(1, .) is a declared apex-cap choice, not part of equal area: when c D^2 < 1 the whole
    band is smaller than one footprint of area A, so no equal-area cell fits there. exact_pyramid
    avoids the issue (its single apex cell has exactly area A).
    """
    if log_span <= 0.0 or cell_area <= 0.0 or d_top <= 0.0:
        raise ValueError("log_span, cell_area and d_top must be positive")
    step = log_span if ring_step is None else ring_step
    c = math.pi * SQRT2 * (math.exp(2.0 * log_span) - 1.0) / cell_area
    rings = []
    n = 0
    while True:
        d_a = d_top * math.exp(n * step)
        d_b = d_a * math.exp(log_span)
        if d_b > d_max + 1e-12:
            break
        m = max(1, int(math.floor(c * d_a * d_a)))
        rings.append(Ring(d_a, min(d_b, d_max), m, offset=math.pi / m))
        n += 1
    return rings


def constant_layout(
    m: int,
    n_rings: int,
    d_min: float,
    d_max: float = 1.0,
    band_rings: float = 2.0,
    spacing: str = "area",
) -> List[Ring]:
    """m cells in every ring (no pyramid).

    spacing="area": ring tops equally spaced in u = D^2 / 2, so every footprint has the same area
      (equal-area cells with m = const: Arms 2 and 3 of the three-arm comparison).
    spacing="log": equally spaced in s = -ln D, so every cell has the same shape up to the apex
      contraction T_c (areas grow as D^2).
    """
    if n_rings < 1 or m < 1 or not 0.0 < d_min < d_max <= 1.0:
        raise ValueError("bad constant layout parameters")
    steps = (n_rings - 1) + band_rings
    rings = []
    for n in range(n_rings):
        if spacing == "area":
            u0, u1 = 0.5 * d_min * d_min, 0.5 * d_max * d_max
        elif spacing == "log":
            u0, u1 = math.log(d_min), math.log(d_max)
        else:
            raise ValueError("spacing must be 'area' or 'log'")
        du = (u1 - u0) / steps
        ua, ub = u0 + n * du, u0 + (n + band_rings) * du
        if spacing == "area":
            d_a, d_b = math.sqrt(2.0 * ua), math.sqrt(2.0 * ub)
        else:
            d_a, d_b = math.exp(ua), math.exp(ub)
        rings.append(Ring(d_a, min(d_b, d_max), m, offset=math.pi / m))
    return rings


def isotropic_pyramid(
    n_rings: int,
    d_min: float,
    d_max: float = 1.0,
    band_rings: float = 2.0,
    cells_per_unit_depth: float = 10.0,
    odd: bool = True,
) -> List[Ring]:
    """Equal-area pyramid with roughly square cells: depth bands equally spaced in D and
    m(D) ~ 2 pi D * cells_per_unit_depth / sqrt(2) (arc ~ slant length), i.e. m(D) ~ D."""
    steps = (n_rings - 1) + band_rings
    dd = (d_max - d_min) / steps
    rings = []
    for n in range(n_rings):
        d_a = d_min + n * dd
        d_b = d_a + band_rings * dd
        d_mid = 0.5 * (d_a + d_b)
        m = max(1, int(round(TAU * d_mid * cells_per_unit_depth / SQRT2)))
        if odd and m % 2 == 0:
            m += 1
        rings.append(Ring(d_a, min(d_b, d_max), m, offset=math.pi / m))
    return rings


def layout_size(rings: Sequence[Ring]) -> int:
    return sum(r.m for r in rings)


def equal_area_family(
    alpha: float,
    n_rings: int,
    budget: int,
    d_min: float,
    d_max: float = 1.0,
    band_rings: float = 2.0,
    odd: bool = True,
) -> List[Ring]:
    """One-parameter family of equal-area ring layouts with m(D) ~ D^alpha.

    Ring tops are equally spaced in w = D^(2 - alpha) (in ln D for alpha = 2), so a band's
    D_b^2 - D_a^2 grows like D^alpha and, with m ~ D^alpha, every footprint keeps the same area
    (exactly for alpha = 0 and 2 before integer rounding, to leading order otherwise).
    alpha = 0: constant count on equal-area bands (Arms 2/3). alpha = 1: roughly square cells of
    one physical size (the cone's fixed gradient budget). alpha = 2: Theorem 5's pyramid.
    The count constant is tuned so the total is as close to `budget` as integer (odd) counts allow.
    """
    if n_rings < 1 or budget < n_rings or not 0.0 < d_min < d_max <= 1.0 or not 0.0 <= alpha <= 2.0:
        raise ValueError("bad equal-area family parameters")
    steps = (n_rings - 1) + band_rings
    if abs(alpha - 2.0) < 1e-12:
        w0, w1 = math.log(d_min), math.log(d_max)
        back = math.exp
    else:
        e = 2.0 - alpha
        w0, w1 = d_min ** e, d_max ** e

        def back(w: float, e: float = e) -> float:
            return w ** (1.0 / e)
    dw = (w1 - w0) / steps
    bands = []
    for n in range(n_rings):
        d_a = back(w0 + n * dw)
        d_b = min(back(w0 + (n + band_rings) * dw), d_max)
        bands.append((d_a, d_b))

    def counts(c: float) -> List[int]:
        out = []
        for d_a, d_b in bands:
            raw = c * (0.5 * (d_a + d_b)) ** alpha
            mm = max(1, int(round(raw)))
            if odd and mm % 2 == 0:
                mm = mm + 1 if raw >= mm else max(1, mm - 1)
            out.append(mm)
        return out

    lo, hi = 1e-6, 1e6
    best = counts(lo)
    for _ in range(200):
        mid = math.sqrt(lo * hi)
        cm = counts(mid)
        if abs(sum(cm) - budget) < abs(sum(best) - budget):
            best = cm
        if sum(cm) < budget:
            lo = mid
        else:
            hi = mid
        if hi / lo < 1.0 + 1e-12:
            break
    return [Ring(d_a, d_b, mm, offset=math.pi / mm) for (d_a, d_b), mm in zip(bands, best)]


# ------------------------------------------------------------------------------------ modes


@dataclass(frozen=True)
class ModeSpec:
    """The three factors of every cell's square-root density phi_i = g_i(D) alpha(theta - theta_i) f_i(r).

    angular: "fejer" (Fejer kernel band-limited to |k| <= (m - 1) // 2, nonnegative and smooth) or
             "indicator" (hard arc of width width_factor * 2 pi / m: the flat angular-width cell).
    meridional g on [D_a, D_b] (zero outside), with t = (D - D_a) / (D_b - D_a):
             "flat" 1, "ramp_up" t, "ramp_down" 1 - t, "twin" |2t - 1| (densest at both setpoints),
             "ledger" sqrt(artanh(D) / ln 2) (the setpoint ledger's returned-information gradient),
             "hat" sin(pi t) and "two_lobe" |sin(2 pi t)| (density lobes near both setpoints). Only hat
             and two_lobe vanish at both band edges, so only they have finite physical gradient
             energy; every other profile jumps at a setpoint.
    meridional_coordinate: "depth" (t linear in D: the cone's slant length) or "area_u" (t linear
             in u = D^2 / 2: the height of the area-matched cylinder, so a cylinder-native profile).
    radial:  "shell" 1[rho0 <= r / D < 1] (relative radius: the cylinder-equivalent control),
             "partner_gauss" exp(-(r - D_a)^2 / (2 sigma^2)), sigma = sigma_factor * (D_b - D_a)
             (or sigma_abs), peaked at the partner's physical radius D_a,
             "partner_triangle" 1[D_a <= r] (with the wall r <= D: the swap image of the cell's arm
             triangle, {D_a <= r <= D <= D_b}).
    convention: "volume" (phi = sqrt(p) in L^2(Omega, dV)) or "area" (amplitude^2 ~ 1 / D so each
             unit of footprint area carries unit norm: engine/constraint_field/cone.py units).
    """

    angular: str = "fejer"
    width_factor: float = 4.0 / 3.0
    meridional: str = "ramp_up"
    radial: str = "partner_gauss"
    rho0: float = 0.8
    sigma_factor: float = 0.5
    convention: str = "volume"
    sigma_abs: Optional[float] = None
    meridional_coordinate: str = "depth"

    def sigma(self, ring: "Ring") -> float:
        """Width of the partner Gaussian: sigma_abs if given, else sigma_factor * departure."""
        return self.sigma_abs if self.sigma_abs is not None else self.sigma_factor * ring.departure

    def __post_init__(self) -> None:
        if self.angular not in ANGULAR_KINDS:
            raise ValueError(f"angular must be one of {ANGULAR_KINDS}")
        if self.meridional not in MERIDIONAL_KINDS:
            raise ValueError(f"meridional must be one of {MERIDIONAL_KINDS}")
        if self.radial not in RADIAL_KINDS:
            raise ValueError(f"radial must be one of {RADIAL_KINDS}")
        if self.convention not in ("volume", "area"):
            raise ValueError("convention must be 'volume' or 'area'")
        if self.meridional_coordinate not in ("depth", "area_u"):
            raise ValueError("meridional_coordinate must be 'depth' or 'area_u'")
        if not 0.0 <= self.rho0 < 1.0 or self.sigma_factor <= 0.0 or self.width_factor <= 0.0:
            raise ValueError("need 0 <= rho0 < 1, sigma_factor > 0, width_factor > 0")


FLAT_AREA_CELLS = ModeSpec(angular="indicator", meridional="flat", radial="shell", convention="area")
PARTNER_GRADIENT_CELLS = ModeSpec()


def _band_coordinate(ring: Ring, depth: float, coordinate: str) -> Tuple[float, float]:
    """(t, dt/dD) of a depth inside the ring's band, t in [0, 1]."""
    if coordinate == "depth":
        return (depth - ring.d_a) / ring.departure, 1.0 / ring.departure
    span = ring.d_b * ring.d_b - ring.d_a * ring.d_a
    return (depth * depth - ring.d_a * ring.d_a) / span, 2.0 * depth / span


def meridional_value(ring: Ring, depth: float, kind: str, coordinate: str = "depth") -> float:
    if depth < ring.d_a or depth > ring.d_b:
        return 0.0
    t, _ = _band_coordinate(ring, depth, coordinate)
    if kind == "flat":
        return 1.0
    if kind == "ramp_up":
        return t
    if kind == "ramp_down":
        return 1.0 - t
    if kind == "twin":
        return abs(2.0 * t - 1.0)
    if kind == "ledger":
        return math.sqrt(math.atanh(min(depth, 1.0 - 1e-15)) / math.log(2.0))
    if kind == "hat":
        return math.sin(math.pi * t)
    if kind == "two_lobe":
        return abs(math.sin(2.0 * math.pi * t))
    raise ValueError(kind)


def meridional_derivative(ring: Ring, depth: float, kind: str, coordinate: str = "depth") -> float:
    """dg/dD inside the band. Defined only for profiles with finite gradient energy."""
    if kind not in FINITE_ENERGY_MERIDIONAL:
        raise ValueError(f"{kind!r} jumps at a setpoint: its gradient energy is infinite")
    if depth < ring.d_a or depth > ring.d_b:
        return 0.0
    t, dtd = _band_coordinate(ring, depth, coordinate)
    if kind == "hat":
        return math.pi * math.cos(math.pi * t) * dtd
    sgn = 1.0 if math.sin(2.0 * math.pi * t) >= 0.0 else -1.0
    return 2.0 * math.pi * math.cos(2.0 * math.pi * t) * sgn * dtd


def _meridional_breaks(ring: Ring, kind: str, coordinate: str = "depth") -> List[float]:
    out = [ring.d_a, ring.d_b]
    if kind in ("twin", "two_lobe"):
        if coordinate == "depth":
            out.append(0.5 * (ring.d_a + ring.d_b))
        else:
            out.append(math.sqrt(0.5 * (ring.d_a ** 2 + ring.d_b ** 2)))
    return out


def gauss_pair_radial_integral(a: float, s1: float, b: float, s2: float, upper: float) -> float:
    """int_0^upper r exp(-(r - a)^2 / (2 s1^2) - (r - b)^2 / (2 s2^2)) dr in closed form (erf)."""
    if upper <= 0.0:
        return 0.0
    tau = 1.0 / (s1 * s1) + 1.0 / (s2 * s2)
    mu = (a / (s1 * s1) + b / (s2 * s2)) / tau
    pref = math.exp(-((a - b) ** 2) / (2.0 * (s1 * s1 + s2 * s2)))
    c = math.sqrt(0.5 * tau)
    term1 = (math.exp(-0.5 * tau * mu * mu) - math.exp(-0.5 * tau * (upper - mu) ** 2)) / tau
    term2 = mu * math.sqrt(math.pi / (2.0 * tau)) * (math.erf(c * (upper - mu)) + math.erf(c * mu))
    return pref * (term1 + term2)


def radial_overlap(r1: Ring, r2: Ring, wall: float, spec: ModeSpec, rel_scale: float) -> float:
    """int f_1(r) f_2(r) r dr over 0 <= r <= wall.

    rel_scale is the length that relative radius rho is measured against: D on the cone, the wall
    radius R on a cylinder.
    """
    if spec.radial == "shell":
        lo, hi = spec.rho0 * rel_scale, min(rel_scale, wall)
        return 0.5 * (hi * hi - lo * lo) if hi > lo else 0.0
    if spec.radial == "partner_gauss":
        return gauss_pair_radial_integral(r1.d_a, spec.sigma(r1), r2.d_a, spec.sigma(r2), wall)
    if spec.radial == "partner_triangle":
        lo = max(r1.d_a, r2.d_a)
        return 0.5 * (wall * wall - lo * lo) if wall > lo else 0.0
    raise ValueError(spec.radial)


# ------------------------------------------------------------------------------------ geometry


@dataclass(frozen=True)
class Geometry:
    """Where the modes live.

    kind="cone": canon's interior, wall r <= D, depth weight 1 (volume) or 1 / D (area units).
    kind="cylinder": a solid cylinder of radius `radius` whose height axis z is a monotone
      re-parameterization of the cone depth, dz = omega(D) dD, with
      height_map "identity" (omega = 1), "area" (omega = D, z = D^2 / 2: Theorem 6's u),
      "volume" (omega = D^2, z = D^3 / 3), "power" (omega = D^power) or "piecewise"
      (`weights` = ((lo, hi, omega), ...)).
      The cylinder modes are the cone modes transplanted: g_i(D(z)) alpha(theta) f_i(r), r <= R.
    """

    kind: str = "cone"
    height_map: str = "volume"
    radius: float = 1.0
    weights: Tuple[Tuple[float, float, float], ...] = ()
    power: float = 0.0

    def __post_init__(self) -> None:
        if self.kind not in ("cone", "cylinder"):
            raise ValueError("kind must be 'cone' or 'cylinder'")
        if self.height_map not in ("identity", "area", "volume", "power", "piecewise"):
            raise ValueError("unknown height map")
        if self.radius <= 0.0:
            raise ValueError("radius must be positive")

    def depth_weight(self, depth: float, spec: ModeSpec) -> float:
        if self.kind == "cone":
            return 1.0 if spec.convention == "volume" else 1.0 / depth
        if self.height_map == "identity":
            return 1.0
        if self.height_map == "area":
            return depth
        if self.height_map == "volume":
            return depth * depth
        if self.height_map == "power":
            return depth ** self.power
        for lo, hi, val in self.weights:
            if lo <= depth < hi:
                return val
        return 0.0

    def breaks(self) -> List[float]:
        if self.kind == "cylinder" and self.height_map == "piecewise":
            return [v for lo, hi, _ in self.weights for v in (lo, hi)]
        return []


CONE = Geometry()


def _depth_pieces(rings: Sequence[Ring], spec: ModeSpec, geometry: Geometry) -> List[Tuple[float, float]]:
    pts: List[float] = []
    for ring in rings:
        pts += _meridional_breaks(ring, spec.meridional, spec.meridional_coordinate)
        if geometry.kind == "cone" and spec.radial == "partner_triangle":
            pts.append(ring.d_a)
    pts += geometry.breaks()
    pts = _merged(pts)
    pieces = [(lo, hi) for lo, hi in zip(pts[:-1], pts[1:]) if hi - lo > _MERGE]
    if spec.meridional == "ledger":
        refined: List[Tuple[float, float]] = []
        for lo, hi in pieces:
            if hi > 1.0 - 1e-9:
                cuts = [lo] + [hi - (hi - lo) * 0.5 ** j for j in range(1, 30)] + [hi]
                refined += [(c0, c1) for c0, c1 in zip(cuts[:-1], cuts[1:]) if c1 - c0 > 0.0]
            else:
                refined.append((lo, hi))
        pieces = refined
    return pieces


def ring_overlap_matrix(
    rings: Sequence[Ring],
    spec: ModeSpec = PARTNER_GRADIENT_CELLS,
    geometry: Geometry = CONE,
    n_gl: int = 24,
) -> List[List[float]]:
    """DR_nn' = int dD w(D) g_n(D) g_n'(D) int f_n f_n' r dr: the unnormalized depth-radial overlaps.

    Cone: wall r <= D and w = 1 (volume) or 1 / D (area units).
    Cylinder: wall r <= R and w = omega(D), the height map's density dz / dD.
    """
    n_r = len(rings)
    out = [[0.0] * n_r for _ in range(n_r)]
    for lo, hi in _depth_pieces(rings, spec, geometry):
        active = [n for n, ring in enumerate(rings) if ring.d_a < hi - _MERGE and ring.d_b > lo + _MERGE]
        if not active:
            continue
        depths, wts = gl_on(lo, hi, n_gl)
        for depth, wt in zip(depths, wts):
            weight = wt * geometry.depth_weight(depth, spec)
            if weight == 0.0:
                continue
            gv = [meridional_value(rings[n], depth, spec.meridional, spec.meridional_coordinate) for n in active]
            if geometry.kind == "cone":
                wall, scale = depth, depth
            else:
                wall, scale = geometry.radius, geometry.radius
            for ia, n in enumerate(active):
                if gv[ia] == 0.0:
                    continue
                for ib in range(ia, len(active)):
                    n2 = active[ib]
                    if gv[ib] == 0.0:
                        continue
                    h = radial_overlap(rings[n], rings[n2], wall, spec, scale)
                    out[n][n2] += weight * gv[ia] * gv[ib] * h
    for n in range(n_r):
        for n2 in range(n + 1, n_r):
            out[n2][n] = out[n][n2]
    return out


def normalized(mat: Sequence[Sequence[float]]) -> List[List[float]]:
    d = [math.sqrt(mat[i][i]) if mat[i][i] > 0.0 else 0.0 for i in range(len(mat))]
    return [
        [mat[i][j] / (d[i] * d[j]) if d[i] > 0.0 and d[j] > 0.0 else 0.0 for j in range(len(mat))]
        for i in range(len(mat))
    ]


# ------------------------------------------------------------------------------------ angles


def fejer_order(m: int) -> int:
    """Band limit K = (m - 1) // 2: the largest |k| a ring of m cells resolves without aliasing."""
    return (m - 1) // 2


def fejer_coefficient(m: int, k: int) -> float:
    big_k = fejer_order(m)
    return 1.0 - abs(k) / (big_k + 1.0) if abs(k) <= big_k else 0.0


def angular_fourier_coefficient(ring: Ring, spec: ModeSpec, k: int) -> float:
    """a(k) = (1 / 2 pi) int alpha(theta) e^{-i k theta} d theta for the ring's bump centred at 0."""
    if spec.angular == "fejer":
        return fejer_coefficient(ring.m, k)
    w = ring.arc_width(spec.width_factor)
    if k == 0:
        return w / TAU
    return math.sin(0.5 * k * w) / (math.pi * k)


def arc_overlap(c1: float, w1: float, c2: float, w2: float) -> float:
    """Length of the intersection of two arcs (centres c, widths w) on the circle."""
    if w1 >= TAU - 1e-15:
        return w2
    if w2 >= TAU - 1e-15:
        return w1
    start = (c2 - 0.5 * w2 - (c1 - 0.5 * w1)) % TAU
    total = 0.0
    for shift in (0.0, -TAU):
        lo = max(0.0, start + shift)
        hi = min(w1, start + shift + w2)
        total += max(0.0, hi - lo)
    return total


def angular_overlap(r1: Ring, r2: Ring, delta: float, spec: ModeSpec) -> float:
    """int alpha_1(theta) alpha_2(theta - delta) d theta (bumps centred at 0)."""
    if spec.angular == "fejer":
        big_k = min(fejer_order(r1.m), fejer_order(r2.m))
        total = fejer_coefficient(r1.m, 0) * fejer_coefficient(r2.m, 0)
        for k in range(1, big_k + 1):
            total += 2.0 * fejer_coefficient(r1.m, k) * fejer_coefficient(r2.m, k) * math.cos(k * delta)
        return TAU * total
    return arc_overlap(0.0, r1.arc_width(spec.width_factor), delta, r2.arc_width(spec.width_factor))


# ------------------------------------------------------------------------------------ Gram matrix


@dataclass
class DensityGram:
    rings: List[Ring]
    spec: ModeSpec
    geometry: Geometry
    G: List[List[float]]
    cells: List[Tuple[int, int]]
    starts: List[int]
    ring_overlap: List[List[float]]
    coherence: List[List[float]]

    @property
    def size(self) -> int:
        return len(self.cells)


def density_gram(
    rings: Sequence[Ring],
    spec: ModeSpec = PARTNER_GRADIENT_CELLS,
    geometry: Geometry = CONE,
    n_gl: int = 24,
) -> DensityGram:
    """Normalized Gram matrix G_ij = <phi_i, phi_j> / (|phi_i| |phi_j|) of every cell's mode."""
    rings = list(rings)
    dr = ring_overlap_matrix(rings, spec, geometry, n_gl)
    coh = normalized(dr)
    starts, cells = [], []
    for n, ring in enumerate(rings):
        starts.append(len(cells))
        cells += [(n, j) for j in range(ring.m)]
    self_ang = [angular_overlap(r, r, 0.0, spec) for r in rings]
    size = len(cells)
    g = [[0.0] * size for _ in range(size)]
    cache: Dict[Tuple[int, int, int], float] = {}
    for n, rn in enumerate(rings):
        for n2 in range(n, len(rings)):
            c = coh[n][n2]
            if c == 0.0:
                continue
            rn2 = rings[n2]
            norm = math.sqrt(self_ang[n] * self_ang[n2])
            for j in range(rn.m):
                th = rn.theta(j)
                for j2 in range(rn2.m):
                    delta = (rn2.theta(j2) - th) % TAU
                    key = (n, n2, int(round(delta * 1e9)))
                    val = cache.get(key)
                    if val is None:
                        val = angular_overlap(rn, rn2, delta, spec) / norm
                        cache[key] = val
                    i1, i2 = starts[n] + j, starts[n2] + j2
                    g[i1][i2] = c * val
                    g[i2][i1] = c * val
    return DensityGram(rings, spec, geometry, g, cells, starts, dr, coh)


def max_abs_diff(a: Sequence[Sequence[float]], b: Sequence[Sequence[float]]) -> float:
    return max(abs(x - y) for ra, rb in zip(a, b) for x, y in zip(ra, rb))


# ------------------------------------------------------------------------------------ per-ring QFT


def _dft_matrix(m: int) -> List[List[complex]]:
    scale = 1.0 / math.sqrt(m)
    return [[cmath.rect(scale, -TAU * q * j / m) for j in range(m)] for q in range(m)]


def harmonic_label(q: int, m: int) -> int:
    """Signed representative of a ring harmonic q in (-m/2, m/2]."""
    return q if q <= m // 2 else q - m


def ring_fourier_blocks(gram: DensityGram) -> Dict[Tuple[int, int], List[List[complex]]]:
    """Gtilde_nn' = F_n G_nn' F_n'^H with each ring's unitary DFT F (pure Python)."""
    rings, starts, g = gram.rings, gram.starts, gram.G
    dfts = [_dft_matrix(r.m) for r in rings]
    blocks: Dict[Tuple[int, int], List[List[complex]]] = {}
    for n, rn in enumerate(rings):
        for n2 in range(n, len(rings)):
            rn2 = rings[n2]
            s1, s2 = starts[n], starts[n2]
            sub = [[g[s1 + j][s2 + j2] for j2 in range(rn2.m)] for j in range(rn.m)]
            if all(v == 0.0 for row in sub for v in row):
                continue
            f1, f2 = dfts[n], dfts[n2]
            tmp = [[sum(f1[q][j] * sub[j][j2] for j in range(rn.m)) for j2 in range(rn2.m)] for q in range(rn.m)]
            out = [
                [sum(tmp[q][j2] * f2[q2][j2].conjugate() for j2 in range(rn2.m)) for q2 in range(rn2.m)]
                for q in range(rn.m)
            ]
            blocks[(n, n2)] = out
    return blocks


def ring_fourier_analysis(gram: DensityGram, tol: float = 1e-11) -> Dict[str, object]:
    """Exact per-ring QFT diagonalization and the cross-ring coupling pattern.

    Returns the largest off-diagonal entry inside any ring block (0 up to rounding: circulant),
    each ring's DFT eigenvalues, whether every cross-ring coupling obeys q = q' mod gcd(m, m'),
    and the connected components of the coupling graph on nodes (ring, harmonic).
    """
    rings = gram.rings
    blocks = ring_fourier_blocks(gram)
    within = 0.0
    ring_eigs: List[List[float]] = []
    for n, rn in enumerate(rings):
        blk = blocks.get((n, n))
        if blk is None:
            ring_eigs.append([0.0] * rn.m)
            continue
        ring_eigs.append([blk[q][q].real for q in range(rn.m)])
        for q in range(rn.m):
            for q2 in range(rn.m):
                if q != q2:
                    within = max(within, abs(blk[q][q2]))
    nodes = [(n, q) for n, r in enumerate(rings) for q in range(r.m)]
    index = {node: i for i, node in enumerate(nodes)}
    parent = list(range(len(nodes)))

    def find(i: int) -> int:
        while parent[i] != i:
            parent[i] = parent[parent[i]]
            i = parent[i]
        return i

    crt_ok = True
    label_ok = True
    edges = 0
    for (n, n2), blk in blocks.items():
        m1, m2 = rings[n].m, rings[n2].m
        gcd = math.gcd(m1, m2)
        for q in range(m1):
            for q2 in range(m2):
                if n == n2 and q == q2:
                    continue
                if abs(blk[q][q2]) > tol:
                    edges += 1
                    if (q - q2) % gcd != 0:
                        crt_ok = False
                    if harmonic_label(q, m1) != harmonic_label(q2, m2):
                        label_ok = False
                    a, b = find(index[(n, q)]), find(index[(n2, q2)])
                    if a != b:
                        parent[a] = b
    comps: Dict[int, List[Tuple[int, int]]] = {}
    for node in nodes:
        comps.setdefault(find(index[node]), []).append(node)
    components = sorted(comps.values(), key=lambda c: (-len(c), c))
    return {
        "within_ring_offdiag_max": within,
        "ring_eigenvalues": ring_eigs,
        "cross_ring_edges": edges,
        "crt_rule_holds": crt_ok,
        "couplings_preserve_harmonic": label_ok,
        "components": components,
        "component_sizes": sorted((len(c) for c in components), reverse=True),
    }


def pyramid_harmonic_blocks(rings: Sequence[Ring]) -> Dict[int, List[int]]:
    """Predicted harmonic blocks for Fejer bumps: harmonic k lives on the rings with K_n >= |k|."""
    k_max = max(fejer_order(r.m) for r in rings)
    return {k: [n for n, r in enumerate(rings) if fejer_order(r.m) >= abs(k)] for k in range(-k_max, k_max + 1)}


def power_law_cylinder_match(
    rings: Sequence[Ring],
    spec: ModeSpec = PARTNER_GRADIENT_CELLS,
    radius: float = 50.0,
    pair: Tuple[int, int] = (0, 1),
    lo: float = -1.5,
    hi: float = 3.0,
    n_gl: int = 24,
) -> Dict[str, float]:
    """Find the one power-law height map z ~ D^(p+1) (omega = D^p) whose cylinder matches the cone's
    coherence on `pair`, by bisection (stdlib), and report the resulting full-G gap.

    On a layout that is self-similar under the apex contraction T_c (exact_pyramid), every adjacent
    coherence is the same number on the cone and on a wall-free power-law cylinder, so matching one
    pair matches G exactly. `radius` defaults to 50 so the cylinder wall does not break that
    self-similarity.
    """
    rings = list(rings)
    cone = density_gram(rings, spec, CONE, n_gl)
    target = cone.coherence[pair[0]][pair[1]]

    def coh(p: float) -> float:
        cyl = ring_overlap_matrix(rings, spec, Geometry("cylinder", "power", radius, (), p), n_gl)
        return normalized(cyl)[pair[0]][pair[1]] - target

    f_lo, f_hi = coh(lo), coh(hi)
    if f_lo * f_hi > 0.0:
        raise ValueError("power-law bracket does not straddle the cone's coherence")
    for _ in range(200):
        mid = 0.5 * (lo + hi)
        f_mid = coh(mid)
        if f_lo * f_mid <= 0.0:
            hi, f_hi = mid, f_mid
        else:
            lo, f_lo = mid, f_mid
        if hi - lo < 1e-15:
            break
    p_star = 0.5 * (lo + hi)
    cyl = density_gram(rings, spec, Geometry("cylinder", "power", radius, (), p_star), n_gl)
    return {"power": p_star, "max_entry_gap": max_abs_diff(cone.G, cyl.G), "target_coherence": target}


# ------------------------------------------------------------------------------------ partner geometry


def partner_triangle(ring: Ring) -> Dict[str, Tuple[float, float]]:
    """Vertices, in the meridional (D, r) plane, of the swap image of the cell's arm triangle.

    The exterior arm triangle (P, P_r, P_v) maps under Phi onto (Phi(P), P_r, P_v): P_r and P_v lie
    on Gamma_0 and stay fixed, and Phi(P) = (r = D_a, depth D_b). Its interior is
    {D_a <= r <= D <= D_b}: bounded by the footprint on Gamma (r = D), the image of the radial arm
    (r = D_a) and the image of the vertical arm (D = D_b).
    """
    return {
        "radial_setpoint": (ring.d_a, ring.d_a),
        "vertical_setpoint": (ring.d_b, ring.d_b),
        "partner": (ring.d_b, ring.d_a),
    }


# ------------------------------------------------------------------------------------ physical gradient budget


def fejer_angular_energy_ratio(m: int) -> float:
    """int alpha'^2 / int alpha^2 for the ring's Fejer bump: sum k^2 c_k^2 / sum c_k^2."""
    big_k = fejer_order(m)
    num = sum(2.0 * k * k * fejer_coefficient(m, k) ** 2 for k in range(1, big_k + 1))
    den = 1.0 + sum(2.0 * fejer_coefficient(m, k) ** 2 for k in range(1, big_k + 1))
    return num / den


def surface_gradient_energy(
    rings: Sequence[Ring],
    spec: ModeSpec,
    metric: str = "cone",
    radius: float = 1.0,
    n_gl: int = 32,
) -> List[Dict[str, float]]:
    """Normalized physical Dirichlet energy E[phi] / |phi|^2 of each ring's surface modes.

    Modes phi = g(D) alpha(theta - theta_i) on the boundary, with the area element
    dA = sqrt(2) D dD dtheta shared by the cone and its area-matched cylinder (R dz = sqrt(2) D dD).
      cone:     |grad phi|^2 = (1/2) (d_D phi)^2 + (d_theta phi)^2 / D^2     (ds^2 = 2 dD^2 + D^2 dtheta^2)
      cylinder: |grad phi|^2 = (R^2 / (2 D^2)) (d_D phi)^2 + (d_theta phi)^2 / R^2   (ds^2 = dz^2 + R^2 dtheta^2)
    The two share every Gram entry (Theorem 8) but not this energy: a physical gradient budget is
    where the taper can act. Needs a finite-energy meridional profile and Fejer bumps.
    """
    if spec.angular != "fejer":
        raise ValueError("hard angular edges have infinite gradient energy")
    if spec.meridional not in FINITE_ENERGY_MERIDIONAL:
        raise ValueError("this meridional profile jumps at a setpoint: infinite gradient energy")
    if metric not in ("cone", "cylinder"):
        raise ValueError("metric must be 'cone' or 'cylinder'")
    out = []
    for ring in rings:
        mass = mer = inv = 0.0
        pts = _merged(_meridional_breaks(ring, spec.meridional, spec.meridional_coordinate))
        for lo, hi in zip(pts[:-1], pts[1:]):
            ds, ws = gl_on(lo, hi, n_gl)
            for d, w in zip(ds, ws):
                g = meridional_value(ring, d, spec.meridional, spec.meridional_coordinate)
                dg = meridional_derivative(ring, d, spec.meridional, spec.meridional_coordinate)
                mass += w * g * g * d
                inv += w * g * g / d
                if metric == "cone":
                    mer += w * 0.5 * dg * dg * d
                else:
                    mer += w * (radius * radius / (2.0 * d * d)) * dg * dg * d
        a_theta = fejer_angular_energy_ratio(ring.m)
        meridional = mer / mass
        angular = a_theta * inv / mass if metric == "cone" else a_theta / (radius * radius)
        out.append({"meridional": meridional, "angular": angular, "total": meridional + angular})
    return out


def apex_mass_bound(delta: float, k: int, energy: float) -> float:
    """Mass of a pure angular-k mode inside D <= delta is at most delta^2 E / k^2 (cone metric)."""
    if k == 0:
        raise ValueError("the bound is for nonzero angular harmonics")
    return delta * delta * energy / (k * k)


def volume_gradient_density(d_dphi: float, rho_dphi: float, theta_dphi: float, depth: float, rho: float) -> float:
    """|grad phi|^2 in the cone interior written in (D, rho, theta), rho = r / D:
    (d_D phi - (rho / D) d_rho phi)^2 + (d_rho phi)^2 / D^2 + (d_theta phi)^2 / (D^2 rho^2).
    The D-rho cross term is why the surface formula cannot be copied into the volume."""
    return ((d_dphi - (rho / depth) * rho_dphi) ** 2 + rho_dphi ** 2 / depth ** 2
            + theta_dphi ** 2 / (depth ** 2 * rho ** 2))


# ------------------------------------------------------------------------------------ NumPy helpers


def gram_numpy(gram: DensityGram) -> "object":
    import numpy as np

    return np.array(gram.G, dtype=float)


def harmonic_block_sqrt(gram: DensityGram, tol: float = 1e-11) -> Dict[str, "object"]:
    """sqrt(G) through the per-ring DFT and the coupling components (NumPy).

    Returns the dense sqrt(G), the component sizes, and the cost ratio sum(block^3) / m^3.
    """
    import numpy as np

    rings, starts = gram.rings, gram.starts
    size = gram.size
    g = gram_numpy(gram)
    f = np.zeros((size, size), dtype=np.complex128)
    for n, r in enumerate(rings):
        q = np.arange(r.m)
        f[starts[n]:starts[n] + r.m, starts[n]:starts[n] + r.m] = np.exp(-2j * np.pi * np.outer(q, q) / r.m) / np.sqrt(r.m)
    gt = f @ g @ f.conj().T
    adj = np.abs(gt) > tol
    seen = np.zeros(size, dtype=bool)
    comps = []
    for s in range(size):
        if seen[s]:
            continue
        stack, comp = [s], []
        seen[s] = True
        while stack:
            i = stack.pop()
            comp.append(i)
            for j in np.flatnonzero(adj[i] & ~seen):
                seen[j] = True
                stack.append(int(j))
        comps.append(sorted(comp))
    sqrt_t = np.zeros_like(gt)
    for comp in comps:
        idx = np.ix_(comp, comp)
        blk = 0.5 * (gt[idx] + gt[idx].conj().T)
        w, v = np.linalg.eigh(blk)
        sqrt_t[idx] = (v * np.sqrt(np.clip(w, 0.0, None))) @ v.conj().T
    sqrt_g = (f.conj().T @ sqrt_t @ f).real
    sizes = sorted((len(c) for c in comps), reverse=True)
    return {
        "sqrt_G": sqrt_g,
        "component_sizes": sizes,
        "cost_ratio": float(sum(s ** 3 for s in sizes)) / float(size ** 3),
        "G_tilde": gt,
    }


def bridge_identity_errors(g: "object", extra_interior: int = 7, seed: int = 20261122) -> Dict[str, float]:
    """Run the coherent polar bridge (engine/coherent_bridge/bridge.py) on a density Gram matrix.

    B = V sqrt(G) with V an isometry into a larger interior space (extra unaddressed modes), so
    R = sign(K) is genuinely non-invertible on the full space.
    """
    import numpy as np

    from engine.coherent_bridge.bridge import _polar_from_b_numpy

    g = np.asarray(g, dtype=float)
    m = g.shape[0]
    w, v = np.linalg.eigh(0.5 * (g + g.T))
    sqrt_g = (v * np.sqrt(np.clip(w, 0.0, None))) @ v.T
    rng = np.random.default_rng(seed)
    z = rng.normal(size=(m + extra_interior, m)) + 1j * rng.normal(size=(m + extra_interior, m))
    iso, _ = np.linalg.qr(z)
    b = iso @ sqrt_g
    res = _polar_from_b_numpy(b)
    k, r, pi, w_mat, s, q = res["K"], res["R"], res["Pi"], res["W"], res["S"], res["Q"]
    ident = np.eye(k.shape[0])
    n_op = math.sqrt(2.0) * r
    eta = 2.0 * pi - ident
    return {
        "rank": float(res["rank"]),
        "b_eq_qs": float(np.linalg.norm(res["B"] - q @ s)),
        "kw_eq_ws": float(np.linalg.norm(k @ w_mat - w_mat @ s)),
        "r2_eq_pi": float(np.linalg.norm(r @ r - pi)),
        "rk_commute": float(np.linalg.norm(r @ k - k @ r)),
        "ising_n2": float(np.linalg.norm(n_op @ n_op - (ident + eta))),
        "kernel_dim": float(k.shape[0] - 2 * res["rank"]),
        "kappa_G": float(np.max(w) / np.min(w[w > 1e-12])),
    }


def _piece_moments(rings: Sequence[Ring], spec: ModeSpec, pieces: Sequence[Tuple[float, float]], n_gl: int) -> "object":
    import numpy as np

    n_r = len(rings)
    out = np.zeros((len(pieces), n_r, n_r))
    for p, (lo, hi) in enumerate(pieces):
        depths, wts = gl_on(lo, hi, n_gl)
        gv = np.array([[meridional_value(r, d, spec.meridional, spec.meridional_coordinate) for d in depths] for r in rings])
        out[p] = (gv * np.array(wts)) @ gv.T
    return out


def best_cylinder_height_map(
    rings: Sequence[Ring],
    spec: ModeSpec = PARTNER_GRADIENT_CELLS,
    n_sub: int = 4,
    fit_radius: bool = True,
    n_gl: int = 24,
    restarts: int = 6,
    seed: int = 7,
) -> Dict[str, object]:
    """Search every monotone height map of a cylinder for the one that best reproduces the cone's G.

    The cylinder keeps the same cells and profiles (transplanted). By ring reduction its G differs
    from the cone's only through the ring coherences C_nn', and the height map enters only through
    the weight omega(D) = dz / dD. omega is taken piecewise constant on the depth pieces cut by
    every band edge, each subdivided n_sub times; the wall radius R is fitted too (optional).

    Returns the cell-level Frobenius and max gaps at three natural maps and at the fitted map,
    plus the constraint count (ring pairs that must be matched) and the free parameters.
    """
    import numpy as np
    from scipy.optimize import least_squares

    rings = list(rings)
    cone = density_gram(rings, spec, CONE, n_gl)
    c_target = np.array(cone.coherence)
    n_r = len(rings)
    # cell-level weight of each ring pair: Frobenius norm of the normalized angular block
    gm = np.array(cone.G)
    blockw = np.zeros((n_r, n_r))
    for n in range(n_r):
        for n2 in range(n_r):
            c = c_target[n, n2]
            s1, s2 = cone.starts[n], cone.starts[n2]
            if c != 0.0:
                blk = gm[s1:s1 + rings[n].m, s2:s2 + rings[n2].m] / c
                blockw[n, n2] = float(np.linalg.norm(blk))
            else:
                # angular block of a pair without depth overlap still weights any spurious cylinder coupling
                ang = np.array([[angular_overlap(rings[n], rings[n2], (rings[n2].theta(j2) - rings[n].theta(j)) % TAU, spec)
                                 for j2 in range(rings[n2].m)] for j in range(rings[n].m)])
                norm = math.sqrt(angular_overlap(rings[n], rings[n], 0.0, spec) * angular_overlap(rings[n2], rings[n2], 0.0, spec))
                blockw[n, n2] = float(np.linalg.norm(ang / norm))
    iu = np.triu_indices(n_r, k=1)
    pts = _merged([v for r in rings for v in _meridional_breaks(r, spec.meridional, spec.meridional_coordinate)])
    pieces: List[Tuple[float, float]] = []
    for lo, hi in zip(pts[:-1], pts[1:]):
        for t in range(n_sub):
            pieces.append((lo + (hi - lo) * t / n_sub, lo + (hi - lo) * (t + 1) / n_sub))
    mom = _piece_moments(rings, spec, pieces, n_gl)
    active_pairs = [(int(a), int(b)) for a, b in zip(*iu) if np.any(mom[:, a, b] > 0.0)]

    def radial_mat(radius: float) -> "object":
        return np.array([[radial_overlap(r1, r2, radius, spec, radius) for r2 in rings] for r1 in rings])

    def coherence(log_omega: "object", radius: float) -> "object":
        e = np.tensordot(np.exp(log_omega), mom, axes=1)
        dr = e * radial_mat(radius)
        d = np.sqrt(np.clip(np.diag(dr), 1e-300, None))
        return dr / np.outer(d, d)

    def cell_gaps(c_cyl: "object") -> Tuple[float, float]:
        diff = (c_cyl - c_target) * blockw
        frob = float(np.sqrt(np.sum(diff ** 2)))
        mx = float(np.max(np.abs(c_cyl - c_target) * (blockw > 0)))
        return frob, mx

    centers = np.array([0.5 * (lo + hi) for lo, hi in pieces])
    natural = {}
    for name in ("identity", "area", "volume"):
        cyl = density_gram(rings, spec, Geometry("cylinder", name, 1.0), n_gl)
        diff = gm - np.array(cyl.G)
        natural[name] = {
            "frobenius": float(np.linalg.norm(diff)),
            "max_entry_gap": float(np.max(np.abs(diff))),
        }

    def unpack(x: "object") -> Tuple["object", float]:
        if fit_radius:
            return x[:-1], 0.5 + math.exp(float(x[-1]))
        return x, 1.0

    def resid(x: "object") -> "object":
        lw, radius = unpack(x)
        c = coherence(lw, radius)
        return np.array([(c[a, b] - c_target[a, b]) * blockw[a, b] * SQRT2 for a, b in active_pairs])

    rng = np.random.default_rng(seed)
    starts_x = []
    for w in (np.ones_like(centers), centers, centers ** 2):
        x0 = np.log(w)
        starts_x.append(np.concatenate([x0, [math.log(0.5)]]) if fit_radius else x0)
    for _ in range(restarts):
        x0 = rng.normal(0.0, 1.5, size=len(pieces))
        starts_x.append(np.concatenate([x0, [rng.normal(0.0, 1.0)]]) if fit_radius else x0)
    best = None
    if active_pairs:
        for x0 in starts_x:
            sol = least_squares(resid, x0, method="trf", xtol=1e-15, ftol=1e-15, gtol=1e-15, max_nfev=4000)
            if best is None or sol.cost < best.cost:
                best = sol
        lw, radius = unpack(best.x)
    else:
        lw, radius = np.zeros(len(pieces)), 1.0
    frob, mx = cell_gaps(coherence(lw, radius))
    # independent check: build the fitted cylinder's Gram matrix directly and compare entrywise
    weights = tuple((lo, hi, float(w)) for (lo, hi), w in zip(pieces, np.exp(lw)))
    fitted = density_gram(rings, spec, Geometry("cylinder", "piecewise", radius, weights), n_gl)
    direct = float(np.max(np.abs(gm - np.array(fitted.G))))
    return {
        "natural_maps": natural,
        "best_frobenius": frob,
        "best_max_ring_coherence_gap": mx,
        "best_max_entry_gap_direct": direct,
        "best_radius": radius,
        "best_omega": (np.exp(lw) / np.max(np.exp(lw))).tolist(),
        "pieces": pieces,
        "n_constraints": len(active_pairs),
        "n_free_parameters": len(pieces) - 1 + (1 if fit_radius else 0),
        "cone_coherence": c_target.tolist(),
    }
