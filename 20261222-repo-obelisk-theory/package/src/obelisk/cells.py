# SPDX-License-Identifier: MIT
"""ERA: history. Not the current model; kept runnable and tested as software. Rests on a picture a later ruling
ended: cells whose height and azimuth change between moments and keep one identity by label (W-024, W-025,
W-026), and measures from A (tilt, fan, A-dominance) that belong to the angle test. Rulings: W-090
(2026-11-10, "a fixed place"); W-091 (2026-11-10, "the angle test from A has no meaning"). Agent-written
2026-11-14 (tracker #231); it adopts and retires nothing. The current model is stated in
theory/CURRENT-POSITION.md (theory/current.md opens with it in plain words); this module's group and evidence
are in package/ERAS.json. Parts in another group: Cell, Configuration (not-settled). Every other public name
here is history.

Cells: labelled occupants of A's space, read in place or in polar form at A.

Sources: theory/changes/TC-020 (Will, 2026-10-22) and the proposal in
archive/records/runs/20261022-what-occupies/FINDINGS.md sections 1, 2 and 11 (not
adopted as a whole; only what TC-020 rules is theory).

What TC-020 rules, and this module encodes:

- the cell is the sole unit; identity across moments is by label;
- a cell's height may differ between moments and its azimuth may change
  without it becoming another cell;
- a cell sits on or outside the cone (departure >= 0) and no cell is at height 1;
- motion along a ray from A is measured change (the record keeps distance
  from A, so a reading can see it);
- L2 is activation, a degree supplied by the application. A cell may carry
  a supplied ``activation`` value; nothing here computes it, aggregates it
  to L2, or lets it change the geometry.

Two equivalent views of one cell's place:

- in place: (height h, azimuth theta, departure d), with axis distance
  r = (1 - h) + d;
- polar at A: (tilt alpha, azimuth theta, distance s), with
  tan(alpha) = r / (1 - h) and s = |fromA p| = hypot(r, 1 - h).

Conversions: h = 1 - s cos(alpha), r = s sin(alpha), d = s (sin(alpha) - cos(alpha)).
The surface is alpha = 45 degrees; height 1 would be alpha = 90 degrees.

Open, and not decided here (theory/changes/TC-020, "left open"): whether a
cell with activation 0 is present (D13); whether the envelope must contain
every cell (D2); how per-cell activation aggregates to L2 (D5); which drawing
rule L3 is built on (D6). Where a caller needs one of these, it is a visible
parameter (for D13, ``Configuration.places(presence_gate=...)``, default no
gate, which is this package's behaviour before TC-020).

Pure Python; no optional extra needed.
"""
from __future__ import annotations

import math
import re
from dataclasses import dataclass
from typing import Iterable, Iterator, Mapping

from obelisk.geometry import GeometryDomainError, Place, departure

TAU = 2.0 * math.pi
QUARTER = math.pi / 4.0


def _finite(value: object, label: str) -> float:
    if isinstance(value, bool) or not isinstance(value, (int, float)) or not math.isfinite(float(value)):
        raise GeometryDomainError([f"{label} must be finite."])
    return float(value)


def wrap_azimuth(theta: float) -> float:
    """Azimuth in [0, 2 pi)."""
    value = math.fmod(theta, TAU)
    if value < 0.0:
        value += TAU
    return 0.0 if value == TAU else value


def azimuth_difference(a: float, b: float) -> float:
    """Signed smallest difference b - a in (-pi, pi]."""
    value = wrap_azimuth(b - a)
    return value - TAU if value > math.pi else value


@dataclass(frozen=True)
class Polar:
    """A cell's place read from A: tilt from the axis, azimuth, distance from A."""

    tilt: float
    azimuth: float
    distance: float

    @property
    def tan_tilt(self) -> float:
        return math.tan(self.tilt)


@dataclass(frozen=True)
class Cell:
    """One labelled cell at one moment (theory/changes/TC-020).

    ``label`` carries identity across moments. ``height`` is in [0, 1),
    ``azimuth`` is any finite angle (stored wrapped to [0, 2 pi)) and
    ``departure`` is >= 0. ``activation`` is an optional supplied degree in
    [0, 1]; it is carried, never computed, and never changes the geometry.
    """

    label: str
    height: float
    azimuth: float
    departure: float
    activation: float | None = None

    def __post_init__(self) -> None:
        errors = []
        if not isinstance(self.label, str) or not self.label:
            errors.append("A cell needs a non-empty string label.")
        height = _finite(self.height, "Cell height")
        azimuth = _finite(self.azimuth, "Cell azimuth")
        dep = _finite(self.departure, "Cell departure")
        if not 0.0 <= height < 1.0:
            errors.append("Cell height must lie in [0, 1): a point level with A is not an occupant (TC-020).")
        if dep < 0.0:
            errors.append("Cell departure must be >= 0: a cell sits on or outside the cone (TC-020).")
        if self.activation is not None:
            act = _finite(self.activation, "Cell activation")
            if not 0.0 <= act <= 1.0:
                errors.append("A supplied activation must lie in [0, 1].")
            object.__setattr__(self, "activation", act)
        if errors:
            raise GeometryDomainError(errors)
        object.__setattr__(self, "height", height)
        object.__setattr__(self, "azimuth", wrap_azimuth(azimuth))
        object.__setattr__(self, "departure", 0.0 if dep == 0.0 else dep)

    # ---- place view -------------------------------------------------
    @property
    def axis_distance(self) -> float:
        return (1.0 - self.height) + self.departure

    @property
    def x(self) -> float:
        return self.axis_distance * math.cos(self.azimuth)

    @property
    def y(self) -> float:
        return self.axis_distance * math.sin(self.azimuth)

    def place(self) -> Place:
        return Place(self.x, self.y, self.height)

    # ---- polar view at A --------------------------------------------
    @property
    def depth(self) -> float:
        """1 - h: the vertical component of fromA p (the theory's sign convention)."""
        return 1.0 - self.height

    @property
    def tan_tilt(self) -> float:
        """tan(alpha) = r / (1 - h), the Lean ``tanTilt``; >= 1 for every cell."""
        return self.axis_distance / self.depth

    @property
    def tilt(self) -> float:
        return math.atan2(self.axis_distance, self.depth)

    @property
    def distance(self) -> float:
        """s = |fromA p|, distance from A."""
        return math.hypot(self.axis_distance, self.depth)

    @property
    def relative_departure(self) -> float:
        """rho = d / (1 - h) = tan(alpha) - 1."""
        return self.departure / self.depth

    def polar(self) -> Polar:
        return Polar(self.tilt, self.azimuth, self.distance)

    def from_a(self) -> tuple[float, float, float]:
        """fromA p = (x, y, 1 - h)."""
        return (self.x, self.y, self.depth)

    def unit_direction(self) -> tuple[float, float, float]:
        s = self.distance
        x, y, z = self.from_a()
        return (x / s, y / s, z / s)

    # ---- constructors -----------------------------------------------
    @classmethod
    def from_polar(
        cls, label: str, tilt: float, azimuth: float, distance: float, activation: float | None = None
    ) -> "Cell":
        """Build a cell from (alpha, theta, s). alpha in [pi/4, pi/2), s > 0, s cos(alpha) <= 1."""
        alpha = _finite(tilt, "Cell tilt")
        s = _finite(distance, "Cell distance from A")
        errors = []
        if not QUARTER - 1e-15 <= alpha < math.pi / 2.0:
            errors.append("Cell tilt must lie in [pi/4, pi/2): outside the cone and below A's level.")
        if s <= 0.0:
            errors.append("Cell distance from A must be positive: A is not an occupant.")
        if errors:
            raise GeometryDomainError(errors)
        depth = s * math.cos(alpha)
        if depth > 1.0 + 1e-15:
            raise GeometryDomainError(["s cos(alpha) must be <= 1: the cell would lie below the base plane."])
        r = s * math.sin(alpha)
        return cls(label, max(0.0, 1.0 - depth), azimuth, max(0.0, r - depth), activation)

    @classmethod
    def from_place(cls, label: str, place: Place, activation: float | None = None) -> "Cell":
        """Build a cell from a Place (the pre-TC-020 API). The place must be a cell position."""
        if place.height >= 1.0:
            raise GeometryDomainError(["A place level with A is not a cell position (TC-020)."])
        d = departure(place)
        if d < 0.0:
            raise GeometryDomainError(["A place inside the cone is not a cell position (TC-020)."])
        if place.axis_distance == 0.0:  # pragma: no cover - excluded by d >= 0 and h < 1
            raise GeometryDomainError(["A cell has a horizontal direction."])
        return cls(label, place.height, math.atan2(place.y, place.x), d, activation)

    def moved(self, **changes: float) -> "Cell":
        """The same label at new coordinates (place view): height, azimuth, departure, activation."""
        data = {
            "height": self.height,
            "azimuth": self.azimuth,
            "departure": self.departure,
            "activation": self.activation,
        }
        data.update(changes)
        return Cell(self.label, data["height"], data["azimuth"], data["departure"], data["activation"])

    def moved_polar(self, **changes: float) -> "Cell":
        """The same label at new polar coordinates: tilt, azimuth, distance."""
        data = {"tilt": self.tilt, "azimuth": self.azimuth, "distance": self.distance}
        data.update(changes)
        return Cell.from_polar(self.label, data["tilt"], data["azimuth"], data["distance"], self.activation)


def _natural_key(label: str) -> list:
    """Order labels with embedded numbers numerically: c2 before c10."""
    return [(0, int(part)) if part.isdigit() else (1, part) for part in re.split(r"(\d+)", label)]


class Configuration(Mapping[str, Cell]):
    """The labelled cells at one moment. Identity is by label; order is by label, numbers numerically.

    Two labels may share one point: whether that is allowed is open (D8), and
    nothing here forbids or merges it.

    ``places()`` gives the pre-TC-020 list of Place objects, so every function
    that takes places keeps working. ``presence_gate`` makes the open D13
    choice visible: None (the default) keeps every cell; a number keeps only
    cells whose supplied activation is above it (cells without a supplied
    activation are kept). The package does not decide D13.
    """

    def __init__(self, cells: Iterable[Cell] = ()):
        table: dict[str, Cell] = {}
        for cell in cells:
            if not isinstance(cell, Cell):
                raise TypeError("A configuration holds Cell records.")
            if cell.label in table:
                raise GeometryDomainError([f"Duplicate cell label {cell.label!r} at one moment."])
            table[cell.label] = cell
        self._cells = dict(sorted(table.items(), key=lambda kv: _natural_key(kv[0])))

    def __getitem__(self, label: str) -> Cell:
        return self._cells[label]

    def __iter__(self) -> Iterator[str]:
        return iter(self._cells)

    def __len__(self) -> int:
        return len(self._cells)

    def __repr__(self) -> str:
        return f"Configuration({list(self._cells.values())!r})"

    @property
    def labels(self) -> list[str]:
        return list(self._cells)

    def cells(self, presence_gate: float | None = None) -> list[Cell]:
        out = list(self._cells.values())
        if presence_gate is None:
            return out
        return [c for c in out if c.activation is None or c.activation > presence_gate]

    def places(self, presence_gate: float | None = None) -> list[Place]:
        return [c.place() for c in self.cells(presence_gate)]

    @classmethod
    def from_places(cls, places: Iterable[Place], labels: Iterable[str] | None = None) -> "Configuration":
        """Wrap a list of places (old API). Without labels, cells are named c1, c2, ... by position."""
        places = list(places)
        names = list(labels) if labels is not None else [f"c{i + 1}" for i in range(len(places))]
        if len(names) != len(places):
            raise ValueError("One label per place.")
        return cls(Cell.from_place(n, p) for n, p in zip(names, places))


# ---- route bookkeeping --------------------------------------------------
# Names follow theory/proofs/lean/Obelisk/Cells.lean (Ceased, Appeared, Persists,
# DrewIn, DrewOut, TiltRose, TiltFell, Turned, Growth/ShrinkEvent in the
# departure and tilt senses). "Moved along its A-ray" and the A-dominance flag
# are this package's additions: the first records the distance from A, which
# TC-020 rules is measured change; the second is FINDINGS section 11.4's
# proposal (the sector rule's dominance), reported, not adopted.

ROUTE_TOLERANCE = 1e-12


@dataclass(frozen=True)
class CellRoute:
    """What one label did between two moments."""

    label: str
    appeared: bool
    ceased: bool
    persists: bool
    drew_out: bool = False  # departure sense: departure rose
    drew_in: bool = False  # departure sense: departure fell
    tilt_rose: bool = False  # tilt sense: tan(alpha) rose
    tilt_fell: bool = False
    turned: bool = False  # azimuth changed
    rose: bool = False  # height rose
    fell: bool = False  # height fell
    farther_from_a: bool = False  # distance s from A rose
    nearer_to_a: bool = False
    along_a_ray: bool = False  # same direction from A, distance changed
    a_dominated_out: bool = False  # FINDINGS 11.4: old point A-dominated by new (sector proposal)
    a_dominated_in: bool = False  # new point A-dominated by old
    d_departure: float = 0.0
    d_tan_tilt: float = 0.0
    d_azimuth: float = 0.0
    d_height: float = 0.0
    d_distance: float = 0.0


def direction_in_fan(direction: tuple[float, float, float], cell: Cell) -> bool:
    """Whether a direction from A lies in Cdir({p}): the cone of directions spanned by
    the reference cone and the cell's direction (FINDINGS 10-11).

    Exact test: inside the reference cone (tilt <= 45 degrees), or within the
    tangency half-angle phi_t = arccos(1/R) of the cell's azimuth with
    tan(tilt) <= sec(phi_t - |psi|). Directions with nonpositive vertical
    component are outside.
    """
    x, y, z = direction
    horizontal = math.hypot(x, y)
    if z <= 0.0:
        return False
    tan_g = horizontal / z
    if tan_g <= 1.0 + 1e-15:
        return True
    big_r = cell.tan_tilt
    if big_r <= 1.0:
        return False
    phi_t = math.acos(1.0 / big_r)
    psi = abs(azimuth_difference(cell.azimuth, math.atan2(y, x)))
    if psi > phi_t:
        return False
    return tan_g <= 1.0 / math.cos(phi_t - psi) * (1.0 + 1e-12)


def a_dominates(old: Cell, new: Cell) -> bool:
    """ADom old new (FINDINGS 11.4): new's fan covers old's direction and new is at least as far from A."""
    return direction_in_fan(old.unit_direction(), new) and old.distance <= new.distance * (1.0 + 1e-12)


def _sign(delta: float, tol: float) -> int:
    return 0 if abs(delta) <= tol else (1 if delta > 0.0 else -1)


def route(label: str, before: Cell | None, after: Cell | None, tol: float = ROUTE_TOLERANCE) -> CellRoute:
    if before is None and after is None:
        raise ValueError("A route needs the label at one moment at least.")
    if before is None:
        return CellRoute(label, appeared=True, ceased=False, persists=False)
    if after is None:
        return CellRoute(label, appeared=False, ceased=True, persists=False)
    dd = after.departure - before.departure
    dt = after.tan_tilt - before.tan_tilt
    da = azimuth_difference(before.azimuth, after.azimuth)
    dh = after.height - before.height
    ds = after.distance - before.distance
    same_direction = _sign(dt, tol) == 0 and _sign(da, tol) == 0
    return CellRoute(
        label,
        appeared=False,
        ceased=False,
        persists=True,
        drew_out=_sign(dd, tol) > 0,
        drew_in=_sign(dd, tol) < 0,
        tilt_rose=_sign(dt, tol) > 0,
        tilt_fell=_sign(dt, tol) < 0,
        turned=_sign(da, tol) != 0,
        rose=_sign(dh, tol) > 0,
        fell=_sign(dh, tol) < 0,
        farther_from_a=_sign(ds, tol) > 0,
        nearer_to_a=_sign(ds, tol) < 0,
        along_a_ray=same_direction and _sign(ds, tol) != 0,
        a_dominated_out=a_dominates(before, after),
        a_dominated_in=a_dominates(after, before),
        d_departure=dd,
        d_tan_tilt=dt,
        d_azimuth=da,
        d_height=dh,
        d_distance=ds,
    )


@dataclass(frozen=True)
class RouteBook:
    """Per-label routes for one window, with the Lean growth/shrink events in both senses."""

    routes: dict[str, CellRoute]

    def _any(self, attr: str) -> bool:
        return any(getattr(r, attr) for r in self.routes.values())

    @property
    def appeared(self) -> list[str]:
        return [k for k, r in self.routes.items() if r.appeared]

    @property
    def ceased(self) -> list[str]:
        return [k for k, r in self.routes.items() if r.ceased]

    @property
    def growth_event_departure(self) -> bool:
        return self._any("appeared") or self._any("drew_out")

    @property
    def shrink_event_departure(self) -> bool:
        return self._any("ceased") or self._any("drew_in")

    @property
    def growth_event_tilt(self) -> bool:
        return self._any("appeared") or self._any("tilt_rose")

    @property
    def shrink_event_tilt(self) -> bool:
        return self._any("ceased") or self._any("tilt_fell")

    @property
    def turned(self) -> list[str]:
        return [k for k, r in self.routes.items() if r.turned]

    def summary(self) -> dict:
        names = ("drew_out", "drew_in", "tilt_rose", "tilt_fell", "turned", "rose", "fell",
                 "farther_from_a", "nearer_to_a", "along_a_ray")
        out = {"appeared": self.appeared, "ceased": self.ceased}
        for name in names:
            out[name] = [k for k, r in self.routes.items() if getattr(r, name)]
        out["growth_event"] = {"departure": self.growth_event_departure, "tilt": self.growth_event_tilt}
        out["shrink_event"] = {"departure": self.shrink_event_departure, "tilt": self.shrink_event_tilt}
        return out


def route_book(before: Configuration, after: Configuration, tol: float = ROUTE_TOLERANCE) -> RouteBook:
    """Compare two configurations by label (a turned cell is the same cell: TC-020, D7)."""
    labels = sorted(set(before) | set(after))
    return RouteBook({k: route(k, before.get(k), after.get(k), tol) for k in labels})


__all__ = [
    "Cell",
    "CellRoute",
    "Configuration",
    "Polar",
    "RouteBook",
    "a_dominates",
    "azimuth_difference",
    "direction_in_fan",
    "route",
    "route_book",
    "wrap_azimuth",
]
