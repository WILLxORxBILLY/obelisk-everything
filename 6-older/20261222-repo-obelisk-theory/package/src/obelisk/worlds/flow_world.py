# SPDX-License-Identifier: MIT
"""ERA: history. Not the current model; kept runnable and tested as software. Rests on a picture a later ruling
ended: cells that travel under the made-up flow (W-090) and the archived drawings (W-085, W-086). Rulings:
W-090 (2026-11-10, "a fixed place"); W-085 (2026-11-10, "the tent is dead"); W-086 (2026-11-10, "archive it.
no longer part of the theory"). Agent-written 2026-11-14 (tracker #231); it adopts and retires nothing. The
current model is stated in theory/CURRENT-POSITION.md (theory/current.md opens with it in plain words); this
module's group and evidence are in package/ERAS.json.

A planted world driven by the flow: records at moments from a dynamics, read end to end.

STATUS. The dynamics is obelisk.flow's steepest shrinking of the drawn
region, *a declared synthetic law for test worlds only* (Will, W-030,
2026-10-24; not a claim about real systems; obelisk.flow.LAW_STATUS). This world exists so that the reading pipeline
(obelisk.worlds.reading.read_drawings_window -> obelisk.window.assess) computes
L3 and V from a dynamics end to end; nothing it produces is evidence about
real systems.

World choices, declared here and not theory:

- Start: ``n_cells`` labelled cells at evenly spaced azimuths (jittered by the
  seed), heights in ``height_range`` and axis distances in ``r_range``, or a
  supplied Configuration.
- The flow runs under ``setting`` (drawing, speed law, step); records are
  taken at moments 0, interval, 2 interval, ... by integrating exactly to
  each moment.
- Activation per cell is supplied (by the seed in ``activation_range``, or
  by the supplied configuration) and carried on the records. It does not
  move cells unless the setting says ``activation="speed_factor"``, an
  declared choice Will has not made (obelisk.flow; W-030); the default
  setting ignores it. It is never aggregated. L2 per window is a separate supplied
  scalar (``l2``), as everywhere in the package (D5 open). L1 is 1 throughout
  unless ``inoperative_windows`` says otherwise.
- The normalization scale is declared before the run: the driving drawing's
  gap at the first record unless ``scale`` is supplied.

Planted truth. A gradient flow cannot raise the gap it descends: d gap / dt =
- sum_i activation_i speed_i |grad_i gap|^2 <= 0. So under the *driving*
drawing every window's L3 is >= 0 by construction (planted sign +1 when some
cell moved, 0 when none did). Under the other two drawings no sign is
planted: their readings are reported, not checked.
"""
from __future__ import annotations

import math
import random
from dataclasses import dataclass, field, replace

from obelisk.cells import Cell, Configuration
from obelisk.flow import ACTIVATION_STATUS, LAW_STATUS, FlowCell, FlowSetting, drawn_gap, run
from obelisk.regions import DRAWINGS, all_drawings
from obelisk.worlds.reading import read_drawings_window


@dataclass
class FlowWorld:
    axiom_name: str
    setting: FlowSetting
    moments: list[float]
    configurations: list[Configuration]
    trajectory: dict[str, list[tuple[float, float, float, float, float]]]
    landed: dict[str, float | None]
    l1: list[int]
    l2: list[float | None]
    scale: float
    seed: int
    law_status: str = LAW_STATUS
    notes: dict = field(default_factory=dict)

    @property
    def n_windows(self) -> int:
        return len(self.configurations) - 1

    def driving_gaps(self) -> list[float]:
        return [drawn_gap(c.places(), self.setting) for c in self.configurations]

    def planted_sign(self, window: int, drawing: str | None = None) -> int | None:
        """+1: the driving drawing's gap falls (L3 > 0); 0: nothing moved; None: no sign planted."""
        if drawing is not None and drawing != self.setting.drawing:
            return None
        a, b = self.configurations[window], self.configurations[window + 1]
        moved = any(a[k].place().x != b[k].place().x or a[k].height != b[k].height or a[k].place().y != b[k].place().y
                    for k in a.labels)
        return 1 if moved else 0


def _start(seed: int, n_cells: int, height_range, r_range, activation_range) -> list[FlowCell]:
    rng = random.Random(seed)
    spacing = 2.0 * math.pi / n_cells
    cells = []
    for i in range(n_cells):
        theta = i * spacing + rng.uniform(-0.15, 0.15) * spacing
        h = rng.uniform(*height_range)
        r = max(rng.uniform(*r_range), 1.0 - h + 0.05)
        act = rng.uniform(*activation_range)
        cells.append(FlowCell(f"c{i + 1}", r * math.cos(theta), r * math.sin(theta), h, act))
    return cells


def _configuration(cells: list[FlowCell]) -> Configuration:
    return Configuration(c.to_cell() for c in cells)


def generate_flow_world(
    seed: int = 0,
    n_cells: int = 3,
    n_records: int = 6,
    interval: float = 0.25,
    setting: FlowSetting = FlowSetting(),
    start: Configuration | None = None,
    height_range: tuple[float, float] = (0.4, 0.85),
    r_range: tuple[float, float] = (0.6, 1.6),
    activation_range: tuple[float, float] = (0.5, 1.0),
    l2: list[float | None] | None = None,
    inoperative_windows: tuple[int, ...] = (),
    scale: float | None = None,
    axiom_name: str = "A-W1f (toy axiom fixed by construction; flow-driven world)",
) -> FlowWorld:
    """Records at ``n_records`` moments of the declared synthetic law (see the module docstring)."""
    cells = [FlowCell.from_cell(c) for c in start.cells()] if start is not None else _start(
        seed, n_cells, height_range, r_range, activation_range)
    configs = [_configuration(cells)]
    moments = [0.0]
    traj = {c.label: [(0.0, c.x, c.y, c.height, c.departure)] for c in cells}
    landed: dict[str, float | None] = {c.label: None for c in cells}
    for k in range(1, n_records):
        out = run(cells, setting, max_time=interval)
        t0 = moments[-1]
        for label, path in out.trajectory.items():
            traj[label].extend((t0 + t, x, y, h, d) for (t, x, y, h, d) in path[1:])
            if out.landed[label] is not None and landed[label] is None:
                landed[label] = t0 + out.landed[label]
        ends = {label: out.end(label) for label in out.trajectory}
        cells = [replace(c, x=ends[c.label][1], y=ends[c.label][2], height=ends[c.label][3],
                         landed=c.landed or out.landed[c.label] is not None) for c in cells]
        configs.append(_configuration(cells))
        moments.append(t0 + interval)
    rng = random.Random(seed + 1)
    n_w = n_records - 1
    l2_values = list(l2) if l2 is not None else [rng.uniform(0.2, 1.0) for _ in range(n_w)]
    if len(l2_values) != n_w:
        raise ValueError("One supplied L2 per window.")
    l1 = [0 if w in inoperative_windows else 1 for w in range(n_w)]
    if scale is None:
        scale = drawn_gap(configs[0].places(), setting)
        if scale <= 0.0:
            scale = 1.0
    return FlowWorld(axiom_name, setting, moments, configs, traj, landed, l1, l2_values, scale, seed,
                     notes={"interval": interval, "height_range": height_range, "r_range": r_range,
                            "activation_range": activation_range})


def read_flow_world(world: FlowWorld, presence_gate: float | None = None) -> list[dict]:
    """Every window of the world read under tent, sector and sweep (read_drawings_window)."""
    volumes = [all_drawings(c.places(presence_gate)) for c in world.configurations]
    out = []
    for w in range(world.n_windows):
        result = read_drawings_window(
            world.configurations[w], world.configurations[w + 1], world.l1[w], world.l2[w], world.scale,
            f"flow-{world.seed}", world.axiom_name, w,
            "synthetic flow world; " + LAW_STATUS, presence_gate, (volumes[w], volumes[w + 1]))
        result["driving_drawing"] = world.setting.drawing
        result["planted_sign"] = {d: world.planted_sign(w, d) for d in DRAWINGS}
        result["law_status"] = LAW_STATUS
        result["activation_in_law"] = ACTIVATION_STATUS[world.setting.activation]
        out.append(result)
    return out


__all__ = ["FlowWorld", "generate_flow_world", "read_flow_world"]
