# SPDX-License-Identifier: MIT
"""ERA: history. Not the current model; kept runnable and tested as software. Rests on a picture a later ruling
ended: cells moved between moments (W-090), planted truth for the shadow, sector and hull drawings (W-085,
W-086, W-028) and the interior share (W-091). Rulings: W-090 (2026-11-10, "a fixed place"); W-091 (2026-11-10,
"the angle test from A has no meaning"); W-085 (2026-11-10, "the tent is dead"); W-086 (2026-11-10, "archive
it. no longer part of the theory"). Agent-written 2026-11-14 (tracker #231); it adopts and retires nothing.
The current model is stated in theory/CURRENT-POSITION.md (theory/current.md opens with it in plain words);
this module's group and evidence are in package/ERAS.json.

World W1: planted worlds with known truth for instrument recovery (rung 2).

Two generators live here.

``generate_cells`` (current; theory/changes/TC-020, Will 2026-10-22: the cell
is the unit, its height and azimuth may change, identity is by label, motion
along a ray from A is measured change). It plants labelled cells and, per
window, one move kind applied to every cell (each with its own magnitude):

- ``depart_out`` / ``depart_in``: departure up or down at fixed height and azimuth;
- ``rise`` / ``fall``: height up or down at fixed axis distance and azimuth;
- ``turn``: azimuth change at fixed height and departure (same cell, D7);
- ``ray_out`` / ``ray_in``: along the cell's ray from A (tilt and azimuth fixed);
- ``tilt_up`` / ``tilt_down``: tilt change at fixed distance from A (FINDINGS 8 path b);
- ``tilt_out_draw_in`` / ``tilt_in_draw_out``: tilt up while coming nearer to A,
  and the reverse (FINDINGS 5's P -> P' move, the mixed move of FINDINGS 11.4);
- ``hold``; ``mixed`` (each cell draws its own kind).

The planted truth is recorded per quantity, because one move can be "out"
for one quantity and "in" for another: for the shadow gap, the sector gap,
the hull gap (reference only, D16) and the interior share. Each entry says
whether the quantity rises, falls or holds, or is not planted, and how the
generator knows (the generator's own reasoning: it never integrates a
volume, but the sector and fan membership tests share the fan-boundary
formula with the sector estimator in obelisk.polar, so those two are not
fully independent; membership uses tolerances of 1e-10 to 1e-12, so a sign
whose witness lies within that band is not proved):

- "closed form": when the cells' azimuth wedges are pairwise disjoint
  (|theta_i - theta_j| >= phi_i + phi_j with phi = arccos(1/tan(alpha))), each
  cell's region outside the cone, and its opposed set inside it, lies in its
  own wedge, so the shadow gap, the interior share and (when every
  s <= sqrt(2), obelisk.polar) the sector gap are sums of the one-cell closed forms of obelisk.polar;
- "inclusion": a set-inclusion certificate from exact point-membership tests.
  If every old cell lies in some new cell's region (shadow: conv(p u C);
  sector: Sec(p); both are closure operators), the new space contains the
  old; a new cell outside the old space makes it strictly larger (a
  neighbourhood of that cell in its own region has positive volume). For the
  interior the regions are fans (RULES T25: a direction in Cdir({p}) is
  opposed by less than p), and strictness needs a witness cone direction
  opposed after and not before. For the hull, old-in-new uses the shadow
  test and strictness a separating plane against cone and old cells;
- "not planted": neither argument applies.

``generate`` (pre-TC-020, kept so earlier runs reproduce): K content rays
(height, direction) fixed across records, one expression per content per
record, only departure moves. This encodes the rule "content fixes the ray",
which TC-020 withdrew; it is a world choice, not theory. Its planted sign:
"in" (every positive departure strictly decreases: some expression is an
extreme point of the hull and leaves the new state space, so hull and shadow
strictly shrink), "out" (every departure strictly increases; both strictly
grow), "hold", "mixed" (not planted). RULES T27 gives the converse direction
for that encoding.

Both plant L2 per window in (0, 1] or missing, and L1 per window; some
windows are planted inoperative (L1 = 0, L2 missing) or contradictory
(L1 = 0 with a known positive L2) so that the State Law's non-reading
outcomes are exercised. L2 stays a supplied scalar: nothing aggregates cell
activations. Nothing is fitted. The instrument under test is the chain in
obelisk.worlds.reading. ``generate`` needs numpy (optional extra
``worlds``); ``generate_cells`` is pure Python.
"""
from __future__ import annotations

import math
from dataclasses import dataclass, field

import random

try:
    import numpy as np
except ImportError:  # pragma: no cover - generate() needs numpy; generate_cells() does not
    np = None

from obelisk.cells import Cell, Configuration, azimuth_difference
from obelisk.geometry import Place
from obelisk.polar import (
    SECTOR_CLOSED_FORM_MAX,
    in_cone,
    in_fan_of,
    in_sector_of,
    in_shadow_of,
    interior_share_one_cell,
    opposed_direction,
    sector_gap_one_cell,
    shadow_gap_one_cell,
)

MOVE_TYPES = ("in", "out", "hold", "mixed")


@dataclass
class PlantedWorld:
    axiom_name: str
    rays: list[tuple[float, float]]  # (height, direction) per content
    departures: list[list[float]]  # records x contents
    move_types: list[str]  # per window
    l2: list[float | None]  # per window
    l1: list[int]  # per window
    seed: int
    notes: dict = field(default_factory=dict)

    @property
    def n_records(self) -> int:
        return len(self.departures)

    @property
    def n_windows(self) -> int:
        return len(self.move_types)

    def places(self, record: int) -> list[Place]:
        out = []
        for (height, theta), departure in zip(self.rays, self.departures[record]):
            radius = (1.0 - height) + departure
            out.append(Place(radius * math.cos(theta), radius * math.sin(theta), height))
        return out

    def planted_sign(self, window: int) -> int | None:
        """+1: gap falls (L3 > 0); -1: gap rises; 0: hold; None: mixed (not planted)."""
        return {"in": 1, "out": -1, "hold": 0, "mixed": None}[self.move_types[window]]


def generate(
    seed: int,
    n_contents: int = 5,
    n_windows: int = 12,
    max_departure: float = 0.8,  # starting range only; "out" windows may exceed it
    step: float = 0.15,
    missing_l2_windows: tuple[int, ...] = (),
    inoperative_windows: tuple[int, ...] = (),
    contradictory_windows: tuple[int, ...] = (),
    axiom_name: str = "A-W1 (toy axiom fixed by construction)",
) -> PlantedWorld:
    """The pre-TC-020 fixed-ray world (see the module docstring). Needs numpy."""
    if np is None:
        raise ImportError("obelisk.worlds.planted.generate needs numpy: install the 'worlds' extra.")
    rng = np.random.default_rng(seed)
    rays = [(float(rng.uniform(0.1, 0.9)), float(rng.uniform(0.0, 2.0 * math.pi))) for _ in range(n_contents)]
    current = [float(rng.uniform(0.2, max_departure)) for _ in range(n_contents)]
    departures = [list(current)]
    move_types: list[str] = []
    cycle = ["in", "out", "hold", "mixed"]
    for w in range(n_windows):
        kind = cycle[w % len(cycle)]
        move_types.append(kind)
        nxt = list(current)
        if kind == "in":
            # Every positive departure strictly decreases. An extreme point of
            # the hull is then no longer in the new state space, so both rules
            # strictly shrink (see the module docstring and RULES T27).
            for k in range(n_contents):
                if current[k] > 0.0:
                    nxt[k] = max(0.0, current[k] - float(rng.uniform(0.02, step)))
                    if nxt[k] >= current[k]:
                        nxt[k] = current[k] * 0.5
        elif kind == "out":
            # Every departure strictly increases; the new extreme point lies
            # outside the old state space, so both rules strictly grow.
            for k in range(n_contents):
                nxt[k] = current[k] + float(rng.uniform(0.02, step))
        elif kind == "hold":
            pass
        else:  # mixed
            half = n_contents // 2
            for k in range(n_contents):
                delta = float(rng.uniform(0.02, step))
                nxt[k] = max(0.0, current[k] - delta) if k < half else min(max_departure, current[k] + delta)
        current = nxt
        departures.append(list(current))
    # Inoperative: L1 = 0 and L2 not known positive (missing here).
    # Contradictory: L1 = 0 with a known positive L2 (THEORY section 7, no verdict).
    l2 = [
        None if (w in missing_l2_windows or w in inoperative_windows) else float(rng.uniform(0.2, 1.0))
        for w in range(n_windows)
    ]
    l1 = [0 if (w in inoperative_windows or w in contradictory_windows) else 1 for w in range(n_windows)]
    return PlantedWorld(axiom_name, rays, departures, move_types, l2, l1, seed, {"step": step, "max_departure": max_departure})



# ---------------------------------------------------------------------------
# Cells (TC-020)
# ---------------------------------------------------------------------------

CELL_MOVES = (
    "depart_out",
    "depart_in",
    "rise",
    "fall",
    "turn",
    "ray_out",
    "ray_in",
    "tilt_up",
    "tilt_down",
    "tilt_out_draw_in",
    "tilt_in_draw_out",
    "hold",
    "mixed",
)
QUANTITIES = ("shadow", "sector", "hull", "interior")
GAP_RULES = ("shadow", "sector", "hull")
CHANGE_TOLERANCE = 1e-12


@dataclass(frozen=True)
class PlantedChange:
    """The planted change of one quantity over one window."""

    change: str | None  # "rises", "falls", "holds", or None (not planted)
    source: str  # "closed form", "inclusion", or "not planted"
    start: float | None = None  # closed-form values when the source is "closed form"
    end: float | None = None

    @property
    def l3_sign(self) -> int | None:
        """For a gap: +1 gap falls (L3 > 0), -1 gap rises, 0 holds, None not planted."""
        return {"falls": 1, "rises": -1, "holds": 0, None: None}[self.change]


@dataclass
class PlantedCellWorld:
    axiom_name: str
    configurations: list[Configuration]  # one per record
    move_types: list[str]  # per window
    moves: list[dict[str, str]]  # per window: label -> kind applied (or "held (domain)")
    truth: list[dict[str, PlantedChange]]  # per window: quantity -> planted change
    l2: list[float | None]  # per window, supplied
    l1: list[int]  # per window
    seed: int
    notes: dict = field(default_factory=dict)

    @property
    def n_records(self) -> int:
        return len(self.configurations)

    @property
    def n_windows(self) -> int:
        return len(self.move_types)

    def places(self, record: int) -> list[Place]:
        return self.configurations[record].places()

    def planted_sign(self, window: int, rule: str = "shadow") -> int | None:
        """+1: the rule's gap falls (L3 > 0); -1: rises; 0: holds; None: not planted."""
        if rule not in GAP_RULES:
            raise ValueError(f"No gap for {rule!r}; the interior share has a change, not an L3 sign.")
        return self.truth[window][rule].l3_sign

    def planted_change(self, window: int, quantity: str) -> str | None:
        return self.truth[window][quantity].change


# ---- the generator's own certificates -----------------------------------

def _wedges_disjoint(cells: list[Cell]) -> bool:
    phis = [math.acos(1.0 / c.tan_tilt) for c in cells]
    for i in range(len(cells)):
        for j in range(i + 1, len(cells)):
            if abs(azimuth_difference(cells[i].azimuth, cells[j].azimuth)) < phis[i] + phis[j]:
                return False
    return True


def _closed_forms(config: Configuration) -> dict[str, float | None] | None:
    cells = config.cells()
    if not _wedges_disjoint(cells):
        return None
    out: dict[str, float | None] = {
        "shadow": sum(shadow_gap_one_cell(c.height, c.tan_tilt) for c in cells),
        "interior": sum(interior_share_one_cell(c.tan_tilt) for c in cells),
        "sector": None,
    }
    if all(c.distance <= SECTOR_CLOSED_FORM_MAX for c in cells):
        out["sector"] = sum(sector_gap_one_cell(c.tan_tilt, c.distance) for c in cells)
    return out


def _region_inclusion(old: list[Place], new: list[Place], member) -> bool:
    return all(in_cone(o) or any(member(o, n) for n in new) for o in old)


def _escapes(new: list[Place], old: list[Place], member) -> bool:
    return any(not in_cone(n) and not any(member(n, o) for o in old) for n in new)


def _hull_separated(point: Place, others: list[Place]) -> bool:
    """A plane separates the point from conv(C u others) (sufficient test, a few normals)."""
    theta = math.atan2(point.y, point.x)
    for dt in (-0.4, -0.2, 0.0, 0.2, 0.4):
        for wz in (-3.0, -1.5, -1.0, -0.5, 0.0, 0.5, 1.0, 1.5, 3.0):
            wx, wy = math.cos(theta + dt), math.sin(theta + dt)
            value = wx * point.x + wy * point.y + wz * point.height
            support = max(wz, 1.0)  # cone = conv(apex (0, 0, 1), unit base disc at height 0)
            for o in others:
                support = max(support, wx * o.x + wy * o.y + wz * o.height)
            if value > support + 1e-9:
                return True
    return False


_CONE_DIRECTIONS = [
    (math.sin(g) * math.cos(a), math.sin(g) * math.sin(a), math.cos(g))
    for g in [(k + 0.5) / 24 * (math.pi / 4.0) for k in range(24)]
    for a in [(m + 0.5) / 96 * 2.0 * math.pi for m in range(96)]
]


def _opposed_by(direction, places: list[Place]) -> bool:
    return any(opposed_direction(direction, p) for p in places)


def _from_a(p: Place) -> tuple[float, float, float]:
    return (p.x, p.y, 1.0 - p.height)


def _inclusion_change(quantity: str, old: list[Place], new: list[Place]) -> str | None:
    if quantity in ("shadow", "sector"):
        member = in_shadow_of if quantity == "shadow" else in_sector_of
        up = _region_inclusion(old, new, member)
        down = _region_inclusion(new, old, member)
        if up and down:
            return "holds"
        if up and _escapes(new, old, member):
            return "rises"
        if down and _escapes(old, new, member):
            return "falls"
        return None
    if quantity == "hull":
        up = _region_inclusion(old, new, in_shadow_of)
        down = _region_inclusion(new, old, in_shadow_of)
        if up and down:
            return "holds"
        if up and any(_hull_separated(n, old) for n in new):
            return "rises"
        if down and any(_hull_separated(o, new) for o in old):
            return "falls"
        return None
    # interior: fans and witness directions
    def fan_inclusion(a: list[Place], b: list[Place]) -> bool:
        return all(in_cone(p) or any(in_fan_of(_from_a(p), q) for q in b) for p in a)

    up, down = fan_inclusion(old, new), fan_inclusion(new, old)
    if up and down:
        return "holds"
    if up and any(_opposed_by(v, new) and not _opposed_by(v, old) for v in _CONE_DIRECTIONS):
        return "rises"
    if down and any(_opposed_by(v, old) and not _opposed_by(v, new) for v in _CONE_DIRECTIONS):
        return "falls"
    return None


def _same_points(a: Configuration, b: Configuration) -> bool:
    if set(a) != set(b):
        return False
    return all(
        math.isclose(a[k].x, b[k].x, abs_tol=1e-15)
        and math.isclose(a[k].y, b[k].y, abs_tol=1e-15)
        and math.isclose(a[k].height, b[k].height, abs_tol=1e-15)
        for k in a
    )


def plant_changes(before: Configuration, after: Configuration) -> dict[str, PlantedChange]:
    """The planted change of every quantity between two configurations (see the module docstring)."""
    if _same_points(before, after):
        return {q: PlantedChange("holds", "identical configurations") for q in QUANTITIES}
    old, new = before.places(), after.places()
    c0, c1 = _closed_forms(before), _closed_forms(after)
    out: dict[str, PlantedChange] = {}
    for q in QUANTITIES:
        if c0 is not None and c1 is not None and c0.get(q) is not None and c1.get(q) is not None:
            delta = c1[q] - c0[q]
            change = "holds" if abs(delta) <= CHANGE_TOLERANCE else ("rises" if delta > 0 else "falls")
            out[q] = PlantedChange(change, "closed form", c0[q], c1[q])
            continue
        change = _inclusion_change(q, old, new)
        out[q] = PlantedChange(change, "inclusion" if change is not None else "not planted")
    return out


# ---- moves ---------------------------------------------------------------

def _apply(cell: Cell, kind: str, rng: random.Random, step: float, tilt_step: float,
           ray_step: float, max_tilt: float) -> Cell | None:
    """One move of one cell, or None if it would leave the declared domain."""
    u = rng.uniform(0.3, 1.0)
    try:
        if kind == "depart_out":
            return cell.moved(departure=cell.departure + u * step)
        if kind == "depart_in":
            return cell.moved(departure=max(0.0, cell.departure - u * step))
        if kind in ("rise", "fall"):
            r = cell.axis_distance
            h = cell.height + (u * step if kind == "rise" else -u * step)
            h = max(h, 1.0 - r, 0.0)
            new = cell.moved(height=h, departure=max(0.0, r - (1.0 - h)))
        elif kind == "turn":
            new = cell.moved(azimuth=cell.azimuth + rng.choice((-1.0, 1.0)) * u * 0.6)
        elif kind in ("ray_out", "ray_in"):
            factor = 1.0 + u * ray_step if kind == "ray_out" else 1.0 - u * ray_step
            new = cell.moved_polar(distance=cell.distance * factor)
        elif kind in ("tilt_up", "tilt_down"):
            alpha = cell.tilt + (u * tilt_step if kind == "tilt_up" else -u * tilt_step)
            new = cell.moved_polar(tilt=min(max_tilt, max(math.pi / 4.0, alpha)))
        elif kind == "tilt_out_draw_in":
            # A small tilt rise with a large draw toward A, so that the gaps can fall
            # while the interior share rises (FINDINGS 5); the reverse undoes it.
            new = cell.moved_polar(tilt=min(max_tilt, cell.tilt + 0.5 * u * tilt_step),
                                   distance=cell.distance * (1.0 - u * min(0.6, 2.5 * ray_step)))
        elif kind == "tilt_in_draw_out":
            new = cell.moved_polar(tilt=max(math.pi / 4.0, cell.tilt - 0.5 * u * tilt_step),
                                   distance=cell.distance / (1.0 - u * min(0.6, 2.5 * ray_step)))
        elif kind == "hold":
            return cell
        else:
            raise ValueError(f"Unknown move {kind!r}.")
    except ValueError:
        return None
    if new.tilt > max_tilt + 1e-12:
        return None
    return new


def generate_cells(
    seed: int,
    n_cells: int = 3,
    n_windows: int = 13,
    step: float = 0.12,
    tilt_step: float = 0.12,
    ray_step: float = 0.2,
    max_tilt: float = math.radians(80.0),
    tilt_range: tuple[float, float] = (math.radians(47.0), math.radians(57.0)),
    distance_range: tuple[float, float] = (0.35, 0.9),
    moves: tuple[str, ...] = CELL_MOVES,
    missing_l2_windows: tuple[int, ...] = (),
    inoperative_windows: tuple[int, ...] = (),
    contradictory_windows: tuple[int, ...] = (),
    axiom_name: str = "A-W1c (toy axiom fixed by construction)",
) -> PlantedCellWorld:
    """A planted world of labelled cells with free height and azimuth (pure Python).

    World choices, declared here and not theory: cells start at evenly spaced
    azimuths (jittered) with tilts in ``tilt_range`` and distances from A in
    ``distance_range``, so that at the start the wedges are disjoint and the
    closed forms apply; the window's move kind cycles through ``moves``; a
    move that would leave the domain (height in [0, 1), departure >= 0, tilt
    <= ``max_tilt``, above the base plane) is halved up to four times, and the
    cell holds if it still fails (recorded as "held (domain)").
    """
    rng = random.Random(seed)
    spacing = 2.0 * math.pi / n_cells
    cells = []
    for i in range(n_cells):
        theta = i * spacing + rng.uniform(-0.1, 0.1) * spacing
        alpha = rng.uniform(*tilt_range)
        s = rng.uniform(*distance_range)
        cells.append(Cell.from_polar(f"c{i + 1}", alpha, theta, s))
    configs = [Configuration(cells)]
    move_types: list[str] = []
    applied: list[dict[str, str]] = []
    truth: list[dict[str, PlantedChange]] = []
    simple = [m for m in moves if m not in ("hold", "mixed")]
    for w in range(n_windows):
        kind = moves[w % len(moves)]
        move_types.append(kind)
        current = configs[-1]
        nxt, record = [], {}
        for label in current.labels:
            cell = current[label]
            this = rng.choice(simple) if kind == "mixed" else kind
            new = None
            scale = 1.0
            for _ in range(5):
                new = _apply(cell, this, rng, step * scale, tilt_step * scale, ray_step * scale, max_tilt)
                if new is not None:
                    break
                scale *= 0.5
            if new is None:
                new, this = cell, "held (domain)"
            nxt.append(new)
            record[label] = this
        after = Configuration(nxt)
        configs.append(after)
        applied.append(record)
        truth.append(plant_changes(current, after))
    l2 = [
        None if (w in missing_l2_windows or w in inoperative_windows) else rng.uniform(0.2, 1.0)
        for w in range(n_windows)
    ]
    l1 = [0 if (w in inoperative_windows or w in contradictory_windows) else 1 for w in range(n_windows)]
    notes = {"step": step, "tilt_step": tilt_step, "ray_step": ray_step, "max_tilt": max_tilt,
             "tilt_range": tilt_range, "distance_range": distance_range}
    return PlantedCellWorld(axiom_name, configs, move_types, applied, truth, l2, l1, seed, notes)


__all__ = [
    "CELL_MOVES",
    "MOVE_TYPES",
    "PlantedCellWorld",
    "PlantedChange",
    "PlantedWorld",
    "QUANTITIES",
    "generate",
    "generate_cells",
    "plant_changes",
]
