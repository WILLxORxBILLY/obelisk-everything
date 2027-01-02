"""Canon's cone, its cells, their footprints, and the interior modes the footprints cast.

Canon fixes the cone, the cells and each cell's two setpoints: `canon/geometry.md` 2 and 4,
`canon/fields.md` 1 to 3. This file adds two declared choices of the persistent constraint
field adopted on 21 November 2026 (`lab/specs/constraint-field-adoption.md`):

1. each cell's angular width, so that its footprint is the patch of the boundary Gamma between
   its two setpoint heights b and a, over that width;
2. one radial depth profile behind Gamma, so that each footprint casts an interior mode.

With both, the inner product of two cells' interior modes equals their shared boundary area
divided by the geometric mean of their two areas ("balanced units"). Coordinates are canon's
(r, theta, h). Gamma is r = 1 - h, and its area element is sqrt(2) (1 - t) dt dtheta at height t.
"""
from dataclasses import dataclass

import numpy as np

SQRT2 = np.sqrt(2.0)
TAU = 2.0 * np.pi
MERGE = 1e-12  # breakpoints closer than this are the same breakpoint


def band(lo, hi):
    """Integral of (1 - t) dt from lo to hi: how Gamma's circles shrink between two heights."""
    return (hi - lo) * (1.0 - 0.5 * (hi + lo))


@dataclass(frozen=True)
class Cell:
    """A fixed cell, given by its setpoint heights (canon fields 3.2) and a declared width.

    a: height of the radial setpoint P_r, which is also the cell's own height h.
    b: height of the vertical setpoint P_v. The cell's radius is r = 1 - b.
    theta: the cell's angle. It carries no label (canon geometry 1.4).
    width: the declared angular extent of the footprint, in radians.
    """

    a: float
    b: float
    theta: float
    width: float

    def __post_init__(self):
        if not 0.0 <= self.b < self.a < 1.0:
            raise ValueError("a footprint with area needs 0 <= b < a < 1, so departure a - b > 0")
        if not 0.0 < self.width <= TAU:
            raise ValueError("the width must lie in (0, 2 pi]")

    @property
    def location(self):
        """(r, theta, h) of the cell: canon fields 3.2 gives (r, h) = (1 - b, a)."""
        return (1.0 - self.b, self.theta % TAU, self.a)

    @property
    def departure(self):
        """Canon geometry 4.6 and fields 3.2.3: d = r + h - 1 = a - b, each arm's length."""
        return self.a - self.b

    @property
    def partner(self):
        """Canon geometry 6.5: the meridional swap sends (r, theta, h) to (1 - h, theta, 1 - r)."""
        r, theta, h = self.location
        return (1.0 - h, theta, 1.0 - r)

    @property
    def area(self):
        """Boundary area of the footprint, with Gamma's taper."""
        return SQRT2 * self.width * band(self.b, self.a)

    def covers(self, t, phi):
        """Whether the boundary point at height t and angle phi lies in this footprint."""
        t = np.asarray(t, dtype=float)
        phi = np.asarray(phi, dtype=float)
        in_height = (t >= self.b) & (t <= self.a)
        if self.width >= TAU:
            return in_height & np.ones_like(phi, dtype=bool)
        return in_height & (((phi - (self.theta - self.width / 2)) % TAU) < self.width)


def arc_overlap(c1, w1, c2, w2):
    """Length of the intersection of two arcs of angle, given by centres and widths."""
    if w1 >= TAU:
        return w2
    if w2 >= TAU:
        return w1
    start = (c2 - w2 / 2 - (c1 - w1 / 2)) % TAU
    total = 0.0
    for shift in (0.0, -TAU):
        lo = max(0.0, start + shift)
        hi = min(w1, start + shift + w2)
        total += max(0.0, hi - lo)
    return total


def shared_area(ci, cj):
    """Exact boundary area of the intersection of two footprints."""
    lo, hi = max(ci.b, cj.b), min(ci.a, cj.a)
    if hi <= lo:
        return 0.0
    return SQRT2 * arc_overlap(ci.theta, ci.width, cj.theta, cj.width) * band(lo, hi)


def area_overlaps(cells):
    """The symmetric matrix of shared boundary areas, area(F_i cap F_j)."""
    n = len(cells)
    out = np.zeros((n, n))
    for i in range(n):
        for j in range(i, n):
            out[i, j] = out[j, i] = shared_area(cells[i], cells[j])
    return out


def balanced_overlaps(cells):
    """K_ij = area(F_i cap F_j) / sqrt(area_i area_j): the Gram matrix of the interior modes."""
    shared = area_overlaps(cells)
    areas = np.diag(shared).copy()
    return shared / np.sqrt(np.outer(areas, areas))


def _merged(values):
    out = []
    for v in sorted(values):
        if not out or v - out[-1] > MERGE:
            out.append(v)
    return out


@dataclass
class Tiling:
    """Boundary tiles cut by every footprint edge. Each footprint is a union of tiles.

    The interior coefficients x live on the orthonormal tile basis: tile tau's basis function is
    the declared depth profile behind tau, normalized to unit norm (see `mode_value`). Then
    phi_i = sum over tiles tau in F_i of sqrt(area_tau / area_i) e_tau, and B holds those weights.
    """

    lo: np.ndarray        # lower height of each tile
    hi: np.ndarray        # upper height of each tile
    start: np.ndarray     # starting angle of each tile, in [0, 2 pi)
    span: np.ndarray      # angular extent of each tile
    area: np.ndarray      # exact boundary area of each tile
    members: list         # members[tau]: the cells whose footprint contains tile tau
    B: np.ndarray         # tiles x cells: the write operator in the orthonormal tile basis

    def tiles_of(self, i):
        idx = np.flatnonzero(self.B[:, i])
        return idx, self.B[idx, i]


def tile(cells):
    """Cut Gamma along every footprint edge and build the write operator B."""
    heights = _merged([c.a for c in cells] + [c.b for c in cells])
    edges = []
    for c in cells:
        if c.width < TAU:
            edges += [(c.theta - c.width / 2) % TAU, (c.theta + c.width / 2) % TAU]
    angles = _merged(edges) or [0.0]
    if len(angles) > 1 and TAU - angles[-1] + angles[0] <= MERGE:
        angles = angles[:-1]
    los, his, starts, spans, areas, members = [], [], [], [], [], []
    for t0, t1 in zip(heights[:-1], heights[1:]):
        for k, phi0 in enumerate(angles):
            phi1 = angles[k + 1] if k + 1 < len(angles) else angles[0] + TAU
            tm, pm = 0.5 * (t0 + t1), (0.5 * (phi0 + phi1)) % TAU
            inside = [i for i, c in enumerate(cells) if c.covers(tm, pm)]
            if not inside:
                continue
            los.append(t0)
            his.append(t1)
            starts.append(phi0)
            spans.append(phi1 - phi0)
            areas.append(SQRT2 * (phi1 - phi0) * band(t0, t1))
            members.append(inside)
    area = np.array(areas)
    B = np.zeros((len(area), len(cells)))
    cell_areas = np.array([c.area for c in cells])
    for tau, inside in enumerate(members):
        for i in inside:
            B[tau, i] = np.sqrt(area[tau] / cell_areas[i])
    return Tiling(np.array(los), np.array(his), np.array(starts), np.array(spans), area, members, B)


# ---------------------------------------------------------------- the depth profile (declared)

RHO0 = 0.8  # the interior shell behind Gamma: relative radius r / (1 - h) in [RHO0, 1)


def shell_constant(rho0=RHO0):
    """c_g = integral of rho d rho over the shell, for the flat profile g = 1 on [rho0, 1)."""
    return 0.5 * (1.0 - rho0 * rho0)


def mode_value(cell, r, theta, h, rho0=RHO0):
    """phi_i at interior points, from its definition, without the tiling.

    phi_i(r, theta, h) = 1[(h, theta) in F_i] 1[rho0 <= r / (1 - h) < 1]
                         sqrt(sqrt(2) / ((1 - h) c_g)) / sqrt(area_i).
    The amplitude grows toward the apex so that every unit of boundary area carries unit norm
    behind it, whatever the height. That is what makes <phi_i, phi_j> an area overlap.
    """
    r, theta, h = (np.asarray(v, dtype=float) for v in (r, theta, h))
    rel = r / (1.0 - h)
    shell = (rel >= rho0) & (rel < 1.0)
    amp = np.sqrt(SQRT2 / ((1.0 - h) * shell_constant(rho0))) / np.sqrt(cell.area)
    return np.where(cell.covers(h, theta) & shell, amp, 0.0)


def gram_by_quadrature(cells, n_h=1000, n_theta=4096, n_r=4096, rho0=RHO0):
    """Integrate phi_i phi_j r dr dtheta dh over the interior on a midpoint grid.

    This is an independent route to the Gram matrix: it evaluates `mode_value` at interior
    points and integrates with canon's volume element (canon geometry 6.5.6, measurement 3.2).
    """
    n = len(cells)
    gram = np.zeros((n, n))
    dh, dth = 1.0 / n_h, TAU / n_theta
    thetas = (np.arange(n_theta) + 0.5) * dth
    for h in (np.arange(n_h) + 0.5) * dh:
        depth = 1.0 - h
        dr = depth / n_r
        radii = (np.arange(n_r) + 0.5) * dr
        rel = radii / depth
        shell_r = np.sum(radii[(rel >= rho0) & (rel < 1.0)]) * dr  # integral of r dr on the shell
        members = np.array([c.covers(h, thetas) for c in cells], dtype=float)  # cells x thetas
        amp = np.array([np.sqrt(SQRT2 / (depth * shell_constant(rho0))) / np.sqrt(c.area)
                        for c in cells])
        gram += (members @ members.T) * np.outer(amp, amp) * shell_r * dth * dh
    return gram


def areas_by_quadrature(cells, n_h=2000, n_theta=4096):
    """Boundary area of each footprint by direct quadrature of sqrt(2)(1 - t) dt dtheta."""
    dh, dth = 1.0 / n_h, TAU / n_theta
    thetas = (np.arange(n_theta) + 0.5) * dth
    out = np.zeros(len(cells))
    for t in (np.arange(n_h) + 0.5) * dh:
        weight = SQRT2 * (1.0 - t) * dh * dth
        for i, c in enumerate(cells):
            out[i] += weight * np.count_nonzero(c.covers(t, thetas))
    return out


# ---------------------------------------------------------------- layouts used by the checks

def reference_layout():
    """24 overlapping footprints: three cells at each of eight angles.

    At every angle the three cells have setpoint heights (a, b) = (0.30, 0.05), (0.55, 0.20)
    and (0.85, 0.40), with widths 1.5, 1 and 1.75 angle steps of pi/4. Their height intervals
    overlap, neighbouring angles overlap, and the taper makes the areas unequal. (Widths of
    exactly 2 steps would make the eight top footprints' alternating sum vanish, so the 24 modes
    would span only 23 dimensions.)
    """
    step = TAU / 8
    rows = [(0.30, 0.05, 1.5), (0.55, 0.20, 1.0), (0.85, 0.40, 1.75)]
    return [Cell(a, b, k * step, w * step) for k in range(8) for (a, b, w) in rows]


def acceptance_layout(a=0.6, b=0.2):
    """The conversation's first example on the cone: two disjoint equal patches and their union.

    Cells A and B share setpoint heights and width 1 radian, side by side. Cell C has the same
    heights and width 2, centred between them, so its footprint is exactly the union of theirs.
    """
    return [Cell(a, b, 0.5, 1.0), Cell(a, b, 1.5, 1.0), Cell(a, b, 1.0, 2.0)]
