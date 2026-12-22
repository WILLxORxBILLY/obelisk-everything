"""The 3D cone and the ring law in one field: each cell of reality sits at a point (D, rho, theta) outside A's cone, its
window alpha = arccos(D / rho) decides which cells it exchanges with, and persuasive uptake moves it along its own
level of reality toward its setpoint. Agent-written 2026-11-09, on Billy's order of 20:13 CST (verbatim in
notes/reconciliation-20261107/DECISIONS.md). Standard library only. Nothing fitted; no data.

Geometry (UNIFIED-MODEL §3.5, §3.6, R9; Obelisk theory/proofs/lean/Obelisk/, read 2026-11-09 at HEAD ef50064):
  depth D >= 0 (Obelisk 1 - h), lean rho (Obelisk |x|), direction theta; reality is rho > D.
  departure d = rho - D;  separation sigma = sqrt(rho^2 - D^2) = sqrt(d (d + 2 D));  4 Area(A, s*, q) = sigma^2 (R9(c)).
  setpoint s* = ((D + rho)/2)(1, u_theta);  gap g = |q s*| = d / sqrt(2);  |A s*| = (rho + D)/sqrt(2);
  g |A s*| = sigma^2 / 2 (R9(d)).
  window alpha = arccos(D / rho), 0 when rho <= D (Wedges.lean `halfWidth`, line 197); equivalently
  tan(alpha / 2) = d / sigma, so alpha = 2 arctan(sqrt(2) g / sigma).
  WedgesApart(p, q): alpha_p + alpha_q <= angle(p, q) (Wedges.lean line 261); the windows then miss each other.
  interior share (alpha - sin alpha cos alpha) / pi (CircleSegment.lean `interior_share_single`, line 632, with
  segA = D / rho = cos alpha).
  unionGap (Wedges.lean line 420): the drawn volume of the cone with its cells' regions, minus the cone's. Here for the
  tent drawing (Interior.lean `shadowOf p` = convex hull of p and the cone), in Obelisk's unit slab 0 <= D <= 1, on a
  grid (union_gap below); `unionGap_union` (line 442): for cells whose windows miss, gaps add.

ConeField (the law of UNIFIED §5 with the cells placed in the cone):
  - Links (Ruling 4 derived from R9(b)): cells i and j exchange iff their windows overlap, i.e. not WedgesApart:
    circular distance(theta_i, theta_j) < alpha_i + alpha_j. Each link carries the law's weights: the cell ahead in
    angle (counter-clockwise, the loop's source side) sends with w_f, the one behind with w_b, through the gate
    g_ij = gate(pi_i, pi_j). [Agent's choice, not ruled: every link carries the same (w_f, w_b) whatever its length.]
  - Level motion (R9(d)): with eta_g > 0, after each moment s,
        g_i(s + 1) = g_i(s) exp(-eta_g pi_i(s) u_i(s)),
    u_i(s) >= 0 the gated exchange current cell i received at s (both species). sigma_i and theta_i stay; D_i, rho_i,
    alpha_i, |A s*_i| follow from (sigma_i, g_i). Windows only narrow, so links only close. g_i > 0 for every finite s
    (Obelisk's positive_gap_barrier with k = eta_g pi u). eta_g = 0 (the default) keeps every cell where it is.
  - The cells move only inside moments, so across quiet calendar windows (no moment ticks) the geometry is frozen
    bitwise while fatigue and resting gates relax per window (Ruling 1, 18:08): Obelisk's C-036.
"""
import math

from integrated_law import IntegratedField

SQ2 = math.sqrt(2.0)
TWO_PI = 2 * math.pi


# ------------------------------------------------------------------------------------------- the dictionary
class ConeCell:
    """One cell of reality at depth D, lean rho > D, direction theta (radians)."""
    __slots__ = ("D", "rho", "theta")

    def __init__(self, D, rho, theta=0.0):
        if not (D >= 0 and rho > D):
            raise ValueError("a cell of reality needs rho > D >= 0, got D=%r rho=%r" % (D, rho))
        self.D, self.rho, self.theta = float(D), float(rho), float(theta)

    # Obelisk's coordinates
    @property
    def h(self):
        return 1.0 - self.D

    @property
    def d(self):                       # departure
        return self.rho - self.D

    @classmethod
    def from_obelisk(cls, h, d, theta=0.0):
        D = 1.0 - h
        return cls(D, D + d, theta)

    # R9's coordinates
    @property
    def sigma(self):
        return math.sqrt(self.d * (self.d + 2 * self.D))

    @property
    def g(self):                       # gap |q s*|
        return self.d / SQ2

    @property
    def depth_setpoint(self):          # |A s*|
        return (self.rho + self.D) / SQ2

    @property
    def s_star(self):                  # (depth, horizontal vector)
        r = (self.D + self.rho) / 2
        return (r, (r * math.cos(self.theta), r * math.sin(self.theta)))

    @property
    def alpha(self):
        return half_width(self.D, self.rho)

    @property
    def seg_a(self):                   # Obelisk segA h d = (1 - h) / ((1 - h) + d) = D / rho = cos alpha
        return (1.0 - self.h) / ((1.0 - self.h) + self.d)

    def area(self):
        """Area of the triangle A, s*, q in the cell's plane (depth, lean): A = (0, 0), q = (D, rho)."""
        a = (self.D + self.rho) / 2
        return 0.5 * abs(a * self.rho - a * self.D)

    @classmethod
    def from_level(cls, sigma, g, theta=0.0):
        """The cell on level sigma with gap g: d = sqrt(2) g, D = (sigma^2 - d^2) / (2 d), rho = D + d (needs
        g <= sigma / sqrt(2) for D >= 0)."""
        d = SQ2 * g
        D = (sigma * sigma - d * d) / (2 * d)
        return cls(D, D + d, theta)


def half_width(D, rho):
    """Wedges.lean `halfWidth`: 0 when the cell is no farther from the axis than the cone at its depth, else
    arccos(D / rho)."""
    if rho <= D:
        return 0.0
    return math.acos(D / rho)


def circ_dist(a, b):
    """The unoriented angle between two horizontal directions, in [0, pi] (Lean's `angle p.1 q.1`)."""
    x = (a - b) % TWO_PI
    return min(x, TWO_PI - x)


def wedges_apart(ci, cj):
    """Wedges.lean `WedgesApart`: halfWidth p + halfWidth q <= angle(p, q)."""
    return ci.alpha + cj.alpha <= circ_dist(ci.theta, cj.theta)


def interior_share(alpha):
    """CircleSegment.lean `interior_share_single`, (arccos a - a sqrt(1 - a^2)) / pi with a = cos alpha."""
    return (alpha - math.sin(alpha) * math.cos(alpha)) / math.pi


# ---------------------------------------------------------------- the tent drawing and its gap, on a grid
def in_cone(x1, x2, D):
    """Obelisk's cone in the unit slab (Geometry.lean `cone`, with D = 1 - h): 0 <= D <= 1, |x| <= D."""
    return 0.0 <= D <= 1.0 and math.hypot(x1, x2) <= D


def in_tent(y, p, eps=1e-12):
    """Is y = (x1, x2, D) in the tent of cell p = (x1, x2, D), the convex hull of p and the cone (Interior.lean
    `shadowOf`)? y = (1 - t) c + t p with c in the cone and t in [0, 1]. For t < 1, c = (y - t p)/(1 - t) is in the cone
    iff D_y - t D_p >= 0, D_y - t D_p <= 1 - t and |x_y - t x_p| <= D_y - t D_p; the last is a quadratic
    A t^2 + B t + C <= 0 with A = |x_p|^2 - D_p^2 > 0 for a cell outside the cone. Exact up to rounding."""
    yx1, yx2, yD = y
    px1, px2, pD = p
    if in_cone(yx1, yx2, yD):
        return True
    if abs(yx1 - px1) < eps and abs(yx2 - px2) < eps and abs(yD - pD) < eps:
        return True
    A = px1 * px1 + px2 * px2 - pD * pD
    B = -2 * (yx1 * px1 + yx2 * px2 - yD * pD)
    C = yx1 * yx1 + yx2 * yx2 - yD * yD
    disc = B * B - 4 * A * C
    if disc < 0:
        return False
    r = math.sqrt(disc)
    lo, hi = (-B - r) / (2 * A), (-B + r) / (2 * A)
    lo = max(lo, 0.0)
    hi = min(hi, 1.0)
    if pD > 0:
        hi = min(hi, yD / pD)
    if pD < 1:
        hi = min(hi, (1 - yD) / (1 - pD))
    elif yD > 1:
        return False
    return lo <= hi and lo < 1.0


def union_gap(cells, n=36, extent=None):
    """The tent gap in volume units: union_gap_count(...) times the grid cell's volume (see union_gap_count)."""
    R = extent if extent is not None else max([1.0] + [c.rho for c in cells])
    return union_gap_count(cells, n, R) * (2 * R / n) ** 2 / n


def union_gap_count(cells, n=36, extent=None):
    """The tent drawing's gap for a set of cells in the unit slab (Wedges.lean `unionGap shadowOf X`): the volume of
    cone u (union of tents) minus the cone's, estimated by counting the points of one fixed grid (n^2 x n points over
    |x_k| <= extent, 0 <= D <= 1). The cone's volume is counted on the same grid, so for cells whose windows miss
    (unionGap_union) the identity count(U(X u Y)) + count(cone) = count(U X) + count(U Y) is a fact about point sets,
    and the counts add exactly. Returns the number of grid points in the union of tents but not in the cone."""
    pts = [(c.rho * math.cos(c.theta), c.rho * math.sin(c.theta), c.D) for c in cells]
    for c in cells:
        if c.D > 1:
            raise ValueError("the tent drawing is defined in Obelisk's unit slab, D <= 1")
    R = extent if extent is not None else max([1.0] + [c.rho for c in cells])
    dx, dD = 2 * R / n, 1.0 / n
    extra = 0
    for a in range(n):
        x1 = -R + (a + 0.5) * dx
        for b in range(n):
            x2 = -R + (b + 0.5) * dx
            for k in range(n):
                D = (k + 0.5) * dD
                y = (x1, x2, D)
                if not in_cone(x1, x2, D) and any(in_tent(y, p) for p in pts):
                    extra += 1
    return extra


# --------------------------------------------------------------------------------------- the cone field
class ConeField(IntegratedField):
    """IntegratedField whose cells sit in the cone. D, rho: scalars or one per cell (or cells: ConeCell list);
    theta: one angle per cell, default 2 pi i / n. eta_g >= 0: the rate of level motion (0: the cells stay put)."""

    def __init__(self, *args, D=None, rho=None, cells=None, theta=None, eta_g=0.0, **kw):
        if kw.get("couplings") is not None:
            raise ValueError("ConeField derives its links from the windows; do not pass couplings")
        super().__init__(*args, **kw)
        n = self.n
        if cells is None:
            Ds = [D] * n if isinstance(D, (int, float)) else list(D)
            rs = [rho] * n if isinstance(rho, (int, float)) else list(rho)
            th = [TWO_PI * i / n for i in range(n)] if theta is None else list(theta)
            cells = [ConeCell(Ds[i], rs[i], th[i]) for i in range(n)]
        if len(cells) != n:
            raise ValueError("need %d cells" % n)
        self.cells = list(cells)
        self.sigma = [c.sigma for c in self.cells]      # each cell's level: kept by the motion
        self.gap = [c.g for c in self.cells]
        self.eta_g = float(eta_g)
        self.lattice = theta is None and all(abs(c.theta - TWO_PI * i / n) < 1e-15 for i, c in enumerate(self.cells))
        self.geo_hist = [self.geometry()]
        self.uptake_cells = []                          # u_i(s) per moment, when eta_g > 0
        self.relink()

    # ---- links from windows
    def relink(self):
        n, C = self.n, self.cells
        self.linked = [[(i != j) and not wedges_apart(C[i], C[j]) for j in range(n)] for i in range(n)]
        # ahead[i][j]: j lies counter-clockwise of i by less than half a turn (j sends to i with w_f)
        self.groups = []
        for i in range(n):
            gl = []
            if self.lattice:
                for d in range(1, (n + 1) // 2 + 1):
                    up, dn = (i + d) % n, (i - d) % n
                    if up == dn:                            # the opposite cell: never linked (alpha <= pi/2 each)
                        if self.linked[i][up]:
                            gl.append((up, None))
                        continue
                    gu = up if self.linked[i][up] else None
                    gd = dn if self.linked[i][dn] else None
                    if gu is not None or gd is not None:
                        gl.append((gu, gd, d))
            else:
                for j in range(n):
                    if self.linked[i][j]:
                        ahead = 0 < (C[j].theta - C[i].theta) % TWO_PI < math.pi
                        gl.append((j, None, 0) if ahead else (None, j, 0))
            self.groups.append(gl)
        self.n_links = sum(map(sum, self.linked)) // 2

    def links(self):
        return {(i, j) for i in range(self.n) for j in range(i + 1, self.n) if self.linked[i][j]}

    def exchange(self, i, a, p, g):
        """Gated exchange into cell i over its window links. For lattice cells linked at offset 1 on both sides this is
        IntegratedField's nearest-neighbour expression exactly (same terms, same order)."""
        n = self.n
        u = 0.0
        for grp in self.groups[i]:
            up, dn = grp[0], grp[1]
            d = grp[2] if len(grp) > 2 else 0
            if d == 1 and up is not None and dn is not None:
                u += g[i] * self.wf * a[up] + g[(i - 1) % n] * self.wb * a[dn]
            elif up is not None and dn is not None:
                u += self.gate(p[i], p[up]) * self.wf * a[up] + self.gate(p[dn], p[i]) * self.wb * a[dn]
            elif up is not None:
                gu = g[i] if (d == 1) else self.gate(p[i], p[up])
                u += gu * self.wf * a[up]
            elif dn is not None:
                gd = g[(i - 1) % n] if (d == 1) else self.gate(p[dn], p[i])
                u += gd * self.wb * a[dn]
        return u

    def lit_neighbours(self, i):
        return sum(self.a[X][j] for X in ("M", "K") for j in range(self.n) if self.linked[i][j])

    # ---- level motion
    def geometry(self):
        return [(c.D, c.rho, c.theta) for c in self.cells]

    def step(self):
        if self.eta_g == 0.0:
            super().step()
            self.geo_hist.append(self.geo_hist[-1])
            return
        s = self.s
        a_s = {X: list(self.a[X]) for X in ("M", "K")}
        super().step()
        p = list(self.pi) if self.pi_law else self.pi_fn(s)
        n = self.n
        gl = [self.gate(p[i], p[(i + 1) % n]) for i in range(n)]
        u = [self.exchange(i, a_s["M"], p, gl) + self.exchange(i, a_s["K"], p, gl) for i in range(n)]
        self.uptake_cells.append(u)
        moved = False
        for i in range(n):
            k = self.eta_g * p[i] * u[i]
            if k > 0.0:
                self.gap[i] = self.gap[i] * math.exp(-k)
                self.cells[i] = ConeCell.from_level(self.sigma[i], self.gap[i], self.cells[i].theta)
                moved = True
        if moved:
            self.relink()
        self.geo_hist.append(self.geometry())


def nearest_neighbour_alpha_range(n=24):
    """The uniform windows that link each cell to exactly its two neighbours: pi / n < alpha <= 2 pi / n."""
    return math.pi / n, TWO_PI / n
