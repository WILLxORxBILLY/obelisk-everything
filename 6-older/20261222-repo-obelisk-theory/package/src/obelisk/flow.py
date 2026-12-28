# SPDX-License-Identifier: MIT
"""ERA: history. Not the current model; kept runnable and tested as software. Rests on a picture a later ruling
ended: cells that travel through space (W-090: a cell is a fixed place) and a drawn region taken from the
archived tent, sector and sweep (W-085, W-086). Rulings: W-090 (2026-11-10, "a fixed place"); W-085
(2026-11-10, "the tent is dead"); W-086 (2026-11-10, "archive it. no longer part of the theory").
Agent-written 2026-11-14 (tracker #231); it adopts and retires nothing. The current model is stated in
theory/CURRENT-POSITION.md (theory/current.md opens with it in plain words); this module's group and evidence
are in package/ERAS.json.

Steepest shrinking of the drawn region: a declared synthetic law for test worlds only.

STATUS (W-030, 2026-10-24, theory/APPROVALS.jsonl). Will answered "okay
agreed" to the question "Do we adopt 'each cell moves to shrink its drawn
region fastest' as our own declared rule for test worlds?". The rest of this
paragraph is W-030's scope as the recorder wrote it, not Will's words. As
recorded, the law of motion here is adopted *only as a declared synthetic law
for driving test worlds and experiments*: it is labelled ours and is not a
claim about real systems, and it says nothing about H1 (its finite-time
landing is a property of the law). The speed law and whether activation
enters at all stay explicit declared choices that Will has not made;
activation is off unless Will says otherwise. Nothing computed from it is
evidence about what real cells do. ``LAW_STATUS`` and ``ACTIVATION_STATUS``
state this wherever a run or world reports itself (tracker #34). The law
comes from archive/records/runs/20261023-where-cells-go/PACKET.md (tracker #20),
which proposed it as "the one parameter-free law the geometry offers,
written down so that its consequences can be judged".

The law. Each cell moves in the direction that shrinks the drawn region's
gap fastest:

    velocity_i = - speed_i * grad_i gap(configuration)

where grad_i is the gradient in the cell's (x, y, height) and

- ``speed_law = "gradient"``: speed_i = 1 (the packet's law; near the
  surface the pull is proportional to the square root of the departure, so a
  cell lands in finite time, #20 W2);
- ``speed_law = "gradient_x_departure"``: speed_i = departure_i (a speed that
  dies at the surface, so the approach is asymptotic, the alternative #20 W2
  names). Which one, if either, is a choice Will has not made (W-030); both
  are declared parameters here. ``"gradient"`` is the default *for testing*
  (the #20 packet's law), not a selection.

Activation does not enter the law by default (``activation="ignored"``):
how activation would enter a law of motion is unspecified (CLAUDE.md
standing facts), and W-030's recorded scope keeps activation off unless Will
says otherwise.
``activation="speed_factor"`` multiplies speed_i by the cell's supplied
activation (activation 0 then holds a cell still); it is *a declared choice
Will has not made* and is offered so that the question can be put to him.
Activation is carried on every cell either way, never computed, and never
aggregated to L2 (D5 open).

The drawing is a parameter: ``"tent"`` (the default selection for testing,
Will 2026-10-23, "Run the tests with tent as default"; not a ruling),
``"sector"`` or ``"sweep"``. Reports should run all three (obelisk.regions).

Declared numerical and domain choices (package choices, not theory):

- Cells stay in the slab: height is held in [0, ``H_MAX``]; at the floor a
  downward velocity component is dropped, so a cell slides along the floor.
- Cells never enter the cone. A cell whose departure falls to ``LAND_TOL``
  is *landed* on the surface and stops: on the surface its own region is the
  cone's, and the law says nothing further there. A step that would carry a
  cell inside lands it on the surface at the crossing point (linear in the
  step), with the crossing time.
- Gradient: central differences of the gap. With one cell not covered by
  another (``obelisk.regions.essential``) the gap is the closed form
  (sector beyond s = sqrt(2): quadrature), else the deterministic N-cell
  volume (tent and sweep: exact sections, obelisk.regions; sector:
  obelisk.polar.sector_rule). A shifted point inside the cone is moved onto
  the surface along its radius (it then contributes nothing); a shift that
  hits the floor or ``H_MAX`` is clipped and the difference divided by the
  actual step. A covered cell has gradient exactly zero while it stays
  covered (its region lies in the covering cell's region).
- Integration: explicit midpoint (RK2) in time. Each step's time increment is
  chosen so that no moving cell travels more than ``max_step`` or more than
  ``surface_fraction`` (default 0.1) of its current departure (but at least
  ``LAND_TOL``), so landings are resolved and the asymptotic law cannot
  overshoot into the cone.
"""
from __future__ import annotations

import math
from dataclasses import dataclass, field, replace

from obelisk.cells import Cell, Configuration
from obelisk.geometry import Place
from obelisk.regions import (
    DEFAULT_DRAWING,
    DRAWINGS,
    check_drawing,
    components,
    covered,
    drawing_gap,
    essential,
    gap_one_cell,
)

# W-030 (2026-10-24, theory/APPROVALS.jsonl): the scope of the law, stated wherever a run reports itself. Will's
# words were "okay agreed" to adopting the law as our own declared rule for test worlds; the clauses after the
# first semicolon are facts about the package and about choices not yet made (tracker #34 review F3).
LAW_STATUS = ("a declared synthetic law for test worlds only (Will, W-030, 2026-10-24); not a claim about real "
              "systems; the speed law and whether activation enters are unmade choices; activation off by default")
SPEED_LAWS = ("gradient", "gradient_x_departure")
ACTIVATION_MODES = ("ignored", "speed_factor")
ACTIVATION_STATUS = {
    "ignored": ("activation carried, not used by the law (the default: off unless Will says otherwise, per "
                "W-030's scope as recorded, not Will's words; whether and how activation enters motion is an "
                "unmade choice)"),
    "speed_factor": ("activation as a speed factor: a declared choice Will has not made (W-030's scope as "
                     "recorded, not Will's words: activation off unless Will says otherwise)"),
}
H_MAX = 0.999
LAND_TOL = 1e-9
STEP_BOUND_ITERATIONS = 30   # step shortenings tried until the midpoint velocity respects the reach


@dataclass(frozen=True)
class FlowSetting:
    """Every choice the flow needs, declared in one place."""

    drawing: str = DEFAULT_DRAWING
    speed_law: str = "gradient"          # default for testing; not selected (an unmade choice, W-030)
    activation: str = "ignored"          # or "speed_factor": a declared choice Will has not made (W-030)
    max_step: float = 0.005          # largest distance a cell moves in one step
    fd_step: float | None = None     # finite-difference step; None: 1e-6 on closed forms, 1e-4 otherwise
    land_tol: float = LAND_TOL
    surface_fraction: float = 0.1    # a step moves a cell at most this fraction of its departure
    h_max: float = H_MAX
    section_settings: dict = field(default_factory=dict)   # to obelisk.regions (z_sub, z_order, probes)
    sector_settings: dict = field(default_factory=dict)    # to obelisk.polar.sector_rule (n_sub, order)

    def __post_init__(self) -> None:
        check_drawing(self.drawing)
        if self.speed_law not in SPEED_LAWS:
            raise ValueError(f"speed_law must be one of {SPEED_LAWS}.")
        if self.activation not in ACTIVATION_MODES:
            raise ValueError(f"activation must be one of {ACTIVATION_MODES}.")
        if not self.max_step > 0.0:
            raise ValueError("max_step must be positive.")


@dataclass
class FlowCell:
    """A cell in motion: label, place (x, y, height), supplied activation (carried; used only
    under ``activation="speed_factor"``), landed flag."""

    label: str
    x: float
    y: float
    height: float
    activation: float = 1.0
    landed: bool = False
    landed_at: float | None = None

    @property
    def r(self) -> float:
        return math.hypot(self.x, self.y)

    @property
    def departure(self) -> float:
        return self.r - (1.0 - self.height)

    def place(self) -> Place:
        return Place(self.x, self.y, self.height)

    @classmethod
    def from_cell(cls, cell: Cell) -> "FlowCell":
        act = 1.0 if cell.activation is None else cell.activation
        return cls(cell.label, cell.x, cell.y, cell.height, act, cell.departure <= LAND_TOL)

    def to_cell(self) -> Cell:
        return Cell(self.label, self.height, math.atan2(self.y, self.x), max(0.0, self.departure), self.activation)


# ---- the gap and its gradient ------------------------------------------------

def drawn_gap(places: list[Place], setting: FlowSetting) -> float:
    """The drawn region's gap under the setting's drawing.

    Cells covered by another are dropped (obelisk.regions.essential); the rest
    are split into groups with overlapping wedges (obelisk.regions.components),
    whose regions are disjoint outside the cone, and the groups' gaps added; a
    group of one cell uses its closed form.
    """
    extra = setting.sector_settings if setting.drawing == "sector" else setting.section_settings
    # obelisk.regions.drawing_gap is this sum (regions._group_terms), so the gap the flow descends
    # and the gap a reading reports (regions.drawing_rule) are one computation (tracker #28).
    return drawing_gap(places, setting.drawing, **extra)


def _onto_domain(x: float, y: float, h: float, h_max: float) -> tuple[float, float, float]:
    h = min(h_max, max(0.0, h))
    r = math.hypot(x, y)
    if r < 1.0 - h:   # inside the cone: onto the surface along the radius
        if r == 0.0:
            return (1.0 - h, 0.0, h)
        f = (1.0 - h) / r
        x, y = x * f, y * f
    return x, y, h


def _group_of(places: list[Place], i: int) -> set[int]:
    for group in components(places):
        if i in group:
            return set(group)
    return {i}


def gradient(cells: list[FlowCell], setting: FlowSetting, which: list[int] | None = None) -> list[tuple[float, float, float]]:
    """Central-difference gradient of the gap in each listed cell's (x, y, height).

    The gap is additive over wedge groups (obelisk.regions.components), so each
    difference is taken over the cells of cell i's group in either shifted
    configuration; the other groups cancel exactly and are not computed. A cell
    alone in its wedge is differentiated in (r, h) on its closed form.
    """
    places = [c.place() for c in cells]
    which = range(len(cells)) if which is None else which
    out: list[tuple[float, float, float]] = [(0.0, 0.0, 0.0)] * len(cells)
    # A declared convention (tracker #28): a covered cell's gradient is exactly zero. Strictly inside
    # its coverer's region the gap does not depend on it, so this is the gradient there; on the
    # coverage edge the gap is not differentiable and zero is the choice made, decided at the cell's
    # own place, not by differences, which near the edge straddled it and handed a covered cell part
    # of its own pull. With coincident cells (mutual coverage) essential keeps the first, so the
    # first moves and the later ones are held: the motion then depends on cell order.
    is_covered = covered(places, setting.drawing)
    for i in which:
        c = cells[i]
        if is_covered[i]:
            continue
        base_group = _group_of(places, i)
        single = len(essential([places[k] for k in sorted(base_group)], setting.drawing)) <= 1
        step = setting.fd_step if setting.fd_step is not None else (1e-6 if single else 1e-4)
        if base_group == {i} and c.r > 0.0:
            # A cell alone in its wedge: the gap depends on (r, h) only, so differentiate the
            # closed form in r and h and point the horizontal part along the radius (a lone
            # cell's azimuth is then conserved exactly).
            r, h = c.r, c.height
            h_hi, h_lo = min(setting.h_max, h + step), max(0.0, h - step)
            r_lo = max(r - step, 1.0 - h)
            gr = (gap_one_cell(r + step, h, setting.drawing) - gap_one_cell(r_lo, h, setting.drawing)) / (r + step - r_lo)
            gh = ((gap_one_cell(max(r, 1.0 - h_hi), h_hi, setting.drawing) - gap_one_cell(r, h_lo, setting.drawing))
                  / (h_hi - h_lo)) if h_hi > h_lo else 0.0
            out[i] = (gr * c.x / r, gr * c.y / r, gh)
            continue
        g = []
        for k in range(3):
            ends = []
            for sign in (1.0, -1.0):
                xs = [c.x, c.y, c.height]
                xs[k] += sign * step
                xs = list(_onto_domain(*xs, setting.h_max))
                ends.append((xs, [Place(*xs) if j == i else p for j, p in enumerate(places)]))
            (xp, cp), (xm, cm) = ends
            span = xp[k] - xm[k]
            if span <= 0.0:
                g.append(0.0)
                continue
            local = sorted(_group_of(cp, i) | _group_of(cm, i))
            g.append((drawn_gap([cp[j] for j in local], setting) - drawn_gap([cm[j] for j in local], setting)) / span)
        out[i] = (g[0], g[1], g[2])
    return out


def velocity(cells: list[FlowCell], setting: FlowSetting) -> list[tuple[float, float, float]]:
    """The law's velocity for every cell (zero for landed cells, and under
    ``activation="speed_factor"`` for activation-0 cells).

    LAW_STATUS: a declared synthetic law for test worlds only (W-030).
    """
    use_act = setting.activation == "speed_factor"
    moving = [i for i, c in enumerate(cells) if not c.landed and (not use_act or c.activation > 0.0)]
    grads = gradient(cells, setting, moving)
    out: list[tuple[float, float, float]] = [(0.0, 0.0, 0.0)] * len(cells)
    for i in moving:
        c = cells[i]
        speed = (c.activation if use_act else 1.0) * (max(0.0, c.departure) if setting.speed_law == "gradient_x_departure" else 1.0)
        vx, vy, vh = (-speed * g for g in grads[i])
        if c.height <= 0.0 and vh < 0.0:
            vh = 0.0
        if c.height >= setting.h_max and vh > 0.0:
            vh = 0.0
        out[i] = (vx, vy, vh)
    return out


# ---- integration ----------------------------------------------------------------

@dataclass
class FlowRun:
    """A run of the flow: per-label trajectories and landings, under one setting.

    ``trajectory[label]`` is a list of (time, x, y, height, departure).
    ``status`` is "landed" (every cell that can move has landed),
    "time" (max_time reached), "steps" (max_steps reached) or "still" (no
    cell can move and some active cell has not landed, or none is active).
    """

    setting: FlowSetting
    trajectory: dict[str, list[tuple[float, float, float, float, float]]]
    landed: dict[str, float | None]
    time: float
    steps: int
    status: str
    law_status: str = LAW_STATUS
    bound_exhausted: int = 0   # steps where STEP_BOUND_ITERATIONS shortenings did not bring every move within its reach

    @property
    def activation_status(self) -> str:
        return ACTIVATION_STATUS[self.setting.activation]

    def end(self, label: str) -> tuple[float, float, float, float, float]:
        return self.trajectory[label][-1]

    def configuration_at(self, time: float) -> Configuration:
        """The cells at a moment, read off the trajectories (last recorded point at or before ``time``)."""
        cells = []
        for label, path in self.trajectory.items():
            pt = path[0]
            for row in path:
                if row[0] <= time + 1e-12:
                    pt = row
                else:
                    break
            _, x, y, h, d = pt
            cells.append(Cell(label, h, math.atan2(y, x), max(0.0, d)))
        return Configuration(cells)


def _advance(cells: list[FlowCell], vel, dt: float, setting: FlowSetting) -> list[FlowCell]:
    out = []
    for c, (vx, vy, vh) in zip(cells, vel):
        if c.landed or (vx == 0.0 and vy == 0.0 and vh == 0.0):
            out.append(replace(c))
            continue
        x, y, h = c.x + dt * vx, c.y + dt * vy, min(setting.h_max, max(0.0, c.height + dt * vh))
        out.append(replace(c, x=x, y=y, height=h))
    return out


def _step_size(cells: list[FlowCell], vel, setting: FlowSetting) -> float | None:
    dt = math.inf
    for c, v in zip(cells, vel):
        speed = math.sqrt(sum(a * a for a in v))
        if c.landed or speed == 0.0:
            continue
        reach = min(setting.max_step, max(setting.surface_fraction * c.departure, setting.land_tol))
        dt = min(dt, reach / speed)
    return None if math.isinf(dt) else dt


def run(start: list[FlowCell] | Configuration, setting: FlowSetting = FlowSetting(),
        max_time: float = math.inf, max_steps: int = 20000) -> FlowRun:
    """Integrate the declared synthetic law from ``start`` (see the module docstring)."""
    cells = [FlowCell.from_cell(c) for c in start.cells()] if isinstance(start, Configuration) else [replace(c) for c in start]
    for c in cells:   # declared: no silent clipping of a start outside the law's domain
        if not 0.0 <= c.height <= setting.h_max:
            raise ValueError(f"cell {c.label!r}: start height {c.height} outside [0, h_max = {setting.h_max}].")
    traj = {c.label: [(0.0, c.x, c.y, c.height, c.departure)] for c in cells}
    landed: dict[str, float | None] = {c.label: (0.0 if c.landed else None) for c in cells}
    time, steps, status = 0.0, 0, "steps"
    exhausted = 0
    while steps < max_steps:
        v0 = velocity(cells, setting)
        dt = _step_size(cells, v0, setting)
        if dt is None:
            active = [c for c in cells if setting.activation != "speed_factor" or c.activation > 0.0]
            status = "landed" if active and all(c.landed for c in active) else "still"
            break
        if time + dt > max_time:
            dt = max_time - time
            if dt <= 0.0:
                status = "time"
                break
        for _ in range(STEP_BOUND_ITERATIONS):
            mid = _advance(cells, v0, 0.5 * dt, setting)
            if any(m.departure <= 0.0 and not c.landed for m, c in zip(mid, cells)):
                v1 = v0   # the half step already touches the surface: Euler for this step
            else:
                v1 = velocity(mid, setting)
            # The step moves each cell by dt * v1: bound that, for every cell that moves, by the same
            # reach as dt was chosen with (a cell still at the start but pulled at the midpoint, e.g.
            # one uncovered within the step, moved up to 1.2 max_step before; tracker #28).
            dt1 = _step_size(cells, v1, setting)
            if dt1 is None or dt <= dt1:
                break
            dt = dt1
        else:
            exhausted += 1   # recorded on the run; the move is still from the last, shortest dt
        new = _advance(cells, v1, dt, setting)
        steps += 1
        for k, (c, n) in enumerate(zip(cells, new)):
            if c.landed:
                continue
            if n.departure <= setting.land_tol:
                d0, d1 = c.departure, n.departure
                f = 1.0 if d0 - d1 <= 0.0 else min(1.0, max(0.0, d0 / (d0 - d1)))
                x, y = c.x + f * (n.x - c.x), c.y + f * (n.y - c.y)
                h = c.height + f * (n.height - c.height)
                x, y, h = _onto_domain(x, y, h, setting.h_max)
                r = math.hypot(x, y)
                if r > 0.0 and r != 1.0 - h:   # exactly onto the surface along the radius
                    x, y = x * (1.0 - h) / r, y * (1.0 - h) / r
                new[k] = replace(n, x=x, y=y, height=h, landed=True, landed_at=time + f * dt)
                landed[c.label] = time + f * dt
        cells = new
        time += dt
        for c in cells:
            row = (c.landed_at if c.landed and c.landed_at is not None and c.landed_at > traj[c.label][-1][0] else time,
                   c.x, c.y, c.height, max(0.0, c.departure))
            if not (c.landed and traj[c.label][-1][1:4] == row[1:4]):
                traj[c.label].append(row)
        if time >= max_time:
            status = "time"
            break
    else:
        status = "steps"
    return FlowRun(setting, traj, landed, time, steps, status, bound_exhausted=exhausted)


# ---- one-cell conveniences (#20 W1, W2) ---------------------------------------

def one_cell_landing(r: float, height: float, setting: FlowSetting = FlowSetting(),
                     max_time: float = math.inf, max_steps: int = 20000) -> dict:
    """Where and when a lone cell starting at axis distance r and height h lands."""
    cell = FlowCell("x", r, 0.0, height)
    if cell.departure <= setting.land_tol:
        return {"status": "on surface", "r": r, "height": height, "time": 0.0, "path_length": 0.0}
    out = run([cell], setting, max_time=max_time, max_steps=max_steps)
    path = out.trajectory["x"]
    length = sum(math.dist(a[1:4], b[1:4]) for a, b in zip(path, path[1:]))
    _, x, y, h, d = path[-1]
    return {"status": "landed" if out.landed["x"] is not None else out.status, "r": math.hypot(x, y), "height": h,
            "time": out.landed["x"] if out.landed["x"] is not None else out.time, "path_length": length,
            "departure": d, "steps": out.steps}


def landing_map(heights: list[float], distances: list[float], setting: FlowSetting = FlowSetting()) -> list[list[dict | None]]:
    """#20's landing map: rows by start height, columns by start axis distance; None inside the cone."""
    return [[None if r <= 1.0 - h else one_cell_landing(r, h, setting) for r in distances] for h in heights]


def pull_size(r: float, height: float, drawing: str = DEFAULT_DRAWING, eps: float = 1e-6) -> float:
    """|grad gap| for one cell at (r, h), from the closed form (#20 W2's speed of approach)."""
    h_lo, h_hi = max(0.0, height - eps), min(H_MAX, height + eps)
    gr = (gap_one_cell(r + eps, height, drawing) - gap_one_cell(r - eps, height, drawing)) / (2.0 * eps)
    gh = (gap_one_cell(r, h_hi, drawing) - gap_one_cell(r, h_lo, drawing)) / (h_hi - h_lo)
    return math.hypot(gr, gh)


def tent_pull_asymptote(departure: float, height: float) -> float:
    """(2/3) sqrt(d / t): the tent's pull near the surface (#20 W2, proved there from the closed form)."""
    return 2.0 / 3.0 * math.sqrt(departure / (1.0 - height))


__all__ = [
    "ACTIVATION_MODES",
    "ACTIVATION_STATUS",
    "DRAWINGS",
    "FlowCell",
    "FlowRun",
    "FlowSetting",
    "H_MAX",
    "LAND_TOL",
    "LAW_STATUS",
    "SPEED_LAWS",
    "drawn_gap",
    "gradient",
    "landing_map",
    "one_cell_landing",
    "pull_size",
    "run",
    "tent_pull_asymptote",
    "velocity",
]
