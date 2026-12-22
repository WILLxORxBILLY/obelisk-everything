# SPDX-License-Identifier: MIT
"""ERA: history. Not the current model; kept runnable and tested as software. Rests on a picture a later ruling
ended: cells that travel under made-up laws (W-090) with the gap taken from the archived drawings (W-085,
W-086). Rulings: W-090 (2026-11-10, "a fixed place"); W-085 (2026-11-10, "the tent is dead"); W-086
(2026-11-10, "archive it. no longer part of the theory"). Agent-written 2026-11-14 (tracker #231); it adopts
and retires nothing. The current model is stated in theory/CURRENT-POSITION.md (theory/current.md opens with
it in plain words); this module's group and evidence are in package/ERAS.json.

Rival made-up dynamics for the rival-dynamics loop (tracker #99; protocol tracker #98).

Built against archive/records/runs/20261029-rival-dynamics/PROTOCOL.md v3 (in force for the build at
commit 74dc8d6); section marks (§) below are that protocol's. Pure Python, standard library only.

STATUS. Every dynamic here is made up and labelled ours; none is a theory claim, and nothing
computed from them is evidence about real systems or selects a drawing.

- D1 "ours" is obelisk.flow's steepest shrinking of the drawn region. W-030 (Will, 2026-10-24,
  "okay agreed") adopted it "ONLY as a declared synthetic law for driving test worlds and
  experiments: it is labelled ours and is not a claim about real systems; it says nothing about
  H1 ...; the speed law ... and whether activation enters at all stay explicit declared choices,
  activation off unless Will says otherwise ...; The drawing rule stays unselected" (W-030's
  recorded scope, quoted in PROTOCOL §0). Here: speed law "gradient", activation off.
- D2 "reversed" (cells move to grow the drawn region fastest), D3 bounded confidence
  (Hegselmann-Krause form) under the unrolled-coordinate mapping of §3.3, D4 null drift and
  D5 shuffled time are made up, ours, for this run only. The bounded-confidence mapping into
  the cone is a declared synthetic mapping, ours (§3.3).

This module computes what the protocol declares; every number of §3-§5 is a named constant
below. It edits no pinned package file; the reversed law reuses obelisk.flow's gradient,
step-size rule and midpoint step (flow._advance, flow._step_size) with the sign flipped and no
landing (§3.2 D2).
"""
from __future__ import annotations

import math
import random
from dataclasses import replace

from obelisk.cells import Cell, Configuration
from obelisk.flow import (
    H_MAX,
    STEP_BOUND_ITERATIONS,
    FlowCell,
    FlowSetting,
    _advance,
    _step_size,
    gradient,
    run,
)
from obelisk.geometry import Place

TRACKER = "tracker #99 (build; protocol tracker #98, PROTOCOL.md v3)"
STATUS = (
    "Made up, ours (tracker #98/#99). D1 'ours' is obelisk.flow's law, adopted by W-030 (Will, "
    "2026-10-24, 'okay agreed') ONLY as a declared synthetic law for driving test worlds and "
    "experiments: labelled ours, not a claim about real systems, says nothing about H1; speed law "
    "'gradient' and activation off are declared choices, not selections; the drawing stays unselected. "
    "D2 reversed, D3 bounded confidence (Hegselmann-Krause form, unrolled-coordinate mapping into the "
    "cone, PROTOCOL v3 §3.3), D4 null drift and D5 shuffled time are made up, ours; the mapping is ours. "
    "None is a theory claim; no output selects a drawing."
)
DYNAMIC_STATUS = {
    "ours": "made up, ours: obelisk.flow's law under W-030's scope (a declared synthetic law for test worlds only)",
    "reversed": "made up, ours: the negative of ours (cells move to grow the drawn region fastest)",
    "hk0.3": "made up, ours: bounded confidence, eps 0.3, unrolled-coordinate mapping of §3.3 (ours)",
    "hk0.7": "made up, ours: bounded confidence, eps 0.7, unrolled-coordinate mapping of §3.3 (ours)",
    "null": "made up, ours: null drift, independent small random steps, no attraction",
    "shuffled": "made up, ours: known-false control, the records of a world in a random order",
}

PREFIX = "rival98"                       # key prefix of every stream (§3.2, §4.1, §5.1, §7)
DRAWINGS = ("tent", "sector", "sweep")   # §3.1; the fin is out of this run (§14)
H_LIMIT = H_MAX                          # 0.999 (§3.2, §3.4)
N_RECORDS = 6                            # §4.3
N_WINDOWS = N_RECORDS - 1
INTERVAL = 0.25                          # flow time between records, ours and reversed (§3.2, §4.3)
L2_WINDOW = 0.5                          # the supplied L2 per window (§2.4, §3.2 D1)
OURS_MAX_STEP = 0.005                    # D1 max_step [head's judgement] (§3.2, §2.10)
REVERSED_MAX_STEP = 0.02                 # D2 max_step (§3.2)
REVERSED_MAX_STEPS = 20000               # D2 steps per record interval (§3.2)
REFERENCE_MAX_STEP = 0.0025              # V1 reference (§9.2)
EPSILONS = {"hk0.3": 0.3, "hk0.7": 0.7}  # D3a, D3b (§3.2)
KAPPA = 0.25                             # §3.3
SUBSTEPS = 4                             # per record interval (§3.3)
NULL_STEP = 0.05                         # s of D4 (§3.2)
TIE_RESULTANT = 1e-12                    # circular-mean tie rule (§3.3)
START_HEIGHT = (0.2, 0.85)               # §4.1
START_DEPARTURE = (0.05, 0.8)            # §4.1
START_OFFSET_DEG = {"F1": 75.0, "F2": 30.0}   # azimuth offsets (§4.1)
START_FAMILIES = ("F1", "F2")
SIGMAS = (0.0, 0.01, 0.03, 0.1)          # blur, fractions of the cone's height (§1, §5.1)
READING_DRAWS = 2                        # draws per sigma > 0 for readings (§5.1)
MOTION_DRAWS = 20                        # draws per sigma > 0 for motion observables (§5.1)
MLOOK_DRAWS = 20                         # independent-label draws per drawing for the offset (§7)
REDUCED_QUADRATURE = {"z_sub": 2, "z_order": 6}   # tent and sweep at sigma > 0 (§3.4)
DYNAMICS = ("ours", "reversed", "hk0.3", "hk0.7", "null")   # dynamic names in keys (§3.2)
TAU = 2.0 * math.pi


# ---- small helpers -------------------------------------------------------------------------

def wrap_pi(angle: float) -> float:
    """An angle wrapped into (-pi, pi]."""
    a = math.fmod(angle + math.pi, TAU)
    if a <= 0.0:
        a += TAU
    return a - math.pi


def reflect(value: float, lo: float, hi: float) -> float:
    """Reflect repeatedly into [lo, hi] (§3.2 D4, 'refl')."""
    while value < lo or value > hi:
        if value < lo:
            value = 2.0 * lo - value
        if value > hi:
            value = 2.0 * hi - value
    return value


def state_of(cell: FlowCell) -> list[float]:
    """(h, theta, d) of a cell in motion: height, azimuth in (-pi, pi], departure (§3.3)."""
    return [cell.height, math.atan2(cell.y, cell.x), cell.departure]


def _cell_from_state(label: str, state: list[float], activation: float = 1.0) -> Cell:
    h, theta, d = state
    return Cell(label, h, theta, d, activation)


def records_places(records) -> list[list[tuple[float, float, float]]]:
    """Records as lists of (x, y, h) in label order; accepts Configurations or place lists."""
    out = []
    for rec in records:
        if isinstance(rec, Configuration):
            out.append([(c.x, c.y, c.height) for c in rec.cells()])
        else:
            out.append([tuple(p) for p in rec])
    return out


# ---- §4.1 starts ---------------------------------------------------------------------------

def start_states(key: str, start_family: str, n: int) -> list[tuple[str, float, float, float]]:
    """(label, h, theta, d) of the §4.1 stream from ``random.Random(key)``, consumed: theta_1, then
    per cell (offset, h, d). F1: cell 1 at theta_1 (its offset drawn and discarded), cell i >= 2 at
    theta_1 + offset_i. F2: odd-numbered cells at theta_1 + offset, even-numbered at theta_1 + 180 deg
    + offset."""
    if start_family not in START_FAMILIES:
        raise ValueError(f"start_family must be one of {START_FAMILIES}.")
    if start_family == "F2" and n < 3:
        raise ValueError("F2 (two bunches) is used for n >= 3 only (§4.1).")
    rng = random.Random(key)
    half = math.radians(START_OFFSET_DEG[start_family])
    theta1 = rng.uniform(0.0, TAU)
    out = []
    for i in range(1, n + 1):
        offset = rng.uniform(-half, half)
        h = rng.uniform(*START_HEIGHT)
        d = rng.uniform(*START_DEPARTURE)
        if start_family == "F1":
            theta = theta1 if i == 1 else theta1 + offset
        else:
            theta = theta1 + offset if i % 2 == 1 else theta1 + math.pi + offset
        out.append((f"c{i}", h, theta, d))
    return out


def cells_from_states(states) -> list[FlowCell]:
    cells = []
    for label, h, theta, d in states:
        r = (1.0 - h) + d
        cells.append(FlowCell(label, r * math.cos(theta), r * math.sin(theta), h, 1.0))
    return cells


def start_key(start_family: str, n: int, k: int, prefix: str = PREFIX) -> str:
    return f"{prefix}-start|{start_family}|{n}|{k}"


def rival_start(start_family: str, n: int, k: int, *, prefix: str = PREFIX) -> list[FlowCell]:
    """The start of §4.1 for (family, n, k): labels c1..cn, activation 1.0 (carried, unused)."""
    return cells_from_states(start_states(start_key(start_family, n, k, prefix), start_family, n))


def hk_distance(a, b) -> float:
    """delta(i, j) of §3.3 on states (h, theta, d): a half-turn counts 1."""
    return math.sqrt((a[0] - b[0]) ** 2 + (a[2] - b[2]) ** 2 + (abs(wrap_pi(a[1] - b[1])) / math.pi) ** 2)


def interacting(start: list[FlowCell], eps: float) -> bool:
    """True when some pair of the start's cells is within eps (§3.3 metric) at record 0 (§4.2)."""
    st = [state_of(c) for c in start]
    return any(hk_distance(st[i], st[j]) <= eps for i in range(len(st)) for j in range(i + 1, len(st)))


def interacting_keys(start_family: str, n: int, eps: float, count: int, *, prefix: str = PREFIX) -> list[int]:
    """The first ``count`` interacting start keys k = 0, 1, 2, ... in key order (§4.2). The number of
    keys passed over is ``ks[-1] + 1 - count``."""
    ks: list[int] = []
    k = 0
    while len(ks) < count:
        if interacting(rival_start(start_family, n, k, prefix=prefix), eps):
            ks.append(k)
        k += 1
    return ks


# ---- D1 ours ---------------------------------------------------------------------------------

def ours_setting(drawing: str, max_step: float = OURS_MAX_STEP) -> FlowSetting:
    """§3.2 D1: speed law 'gradient', activation off, every other field the package default."""
    return FlowSetting(drawing=drawing, speed_law="gradient", activation="ignored", max_step=max_step)


def ours_world(start: list[FlowCell], drawing: str, max_step: float = OURS_MAX_STEP,
               detail: dict | None = None) -> tuple[list[Configuration], list[str], int]:
    """D1: repeats obelisk.worlds.flow_world.generate_flow_world's loop exactly (§3.2), with
    C = Configuration([c.to_cell() for c in start]), cells = [FlowCell.from_cell(c) for c in C.cells()],
    one flow.run(cells, setting, max_time=0.25) per interval and landed flags carried as it does.
    Returns (records, per-interval statuses, summed bound_exhausted). ``detail``, when given, receives
    the raw cells at each record and the steps per interval (an addition; no frozen quantity changes)."""
    setting = ours_setting(drawing, max_step)
    start_conf = Configuration([c.to_cell() for c in start])
    cells = [FlowCell.from_cell(c) for c in start_conf.cells()]
    configs = [Configuration(c.to_cell() for c in cells)]
    statuses: list[str] = []
    exhausted = 0
    raw = [[(c.x, c.y, c.height, c.departure) for c in cells]]
    steps = []
    for _ in range(1, N_RECORDS):
        out = run(cells, setting, max_time=INTERVAL)
        ends = {label: out.end(label) for label in out.trajectory}
        cells = [replace(c, x=ends[c.label][1], y=ends[c.label][2], height=ends[c.label][3],
                         landed=c.landed or out.landed[c.label] is not None) for c in cells]
        configs.append(Configuration(c.to_cell() for c in cells))
        statuses.append(out.status)
        exhausted += out.bound_exhausted
        raw.append([(c.x, c.y, c.height, c.departure) for c in cells])
        steps.append(out.steps)
    if detail is not None:
        detail.update({"raw": raw, "steps": steps, "max_step": max_step})
    return configs, statuses, exhausted


# ---- D2 reversed -------------------------------------------------------------------------------

def reversed_velocity(cells: list[FlowCell], setting: FlowSetting) -> list[tuple[float, float, float]]:
    """velocity_i = + grad_i gap_X (speed 1), flow.gradient (covered cells exactly zero); the downward
    component dropped at the floor and the upward one at h_max, as flow.velocity does with the sign
    flipped (§3.2 D2). Landed cells (none occur: there is no landing) stay still."""
    moving = [i for i, c in enumerate(cells) if not c.landed]
    grads = gradient(cells, setting, moving)
    out: list[tuple[float, float, float]] = [(0.0, 0.0, 0.0)] * len(cells)
    for i in moving:
        c = cells[i]
        vx, vy, vh = grads[i]
        if c.height <= 0.0 and vh < 0.0:
            vh = 0.0
        if c.height >= setting.h_max and vh > 0.0:
            vh = 0.0
        out[i] = (vx, vy, vh)
    return out


def reversed_run(cells: list[FlowCell], setting: FlowSetting, max_time: float,
                 max_steps: int = REVERSED_MAX_STEPS) -> tuple[list[FlowCell], str, int, int]:
    """flow.run's explicit midpoint with its step-size rule and STEP_BOUND_ITERATIONS loop, on the
    reversed velocity, with no landing (§3.2 D2). Returns (cells, status, steps, bound_exhausted);
    status is 'time', 'steps' or 'still' as flow.run's."""
    cells = [replace(c) for c in cells]
    time, steps, status, exhausted = 0.0, 0, "steps", 0
    while steps < max_steps:
        v0 = reversed_velocity(cells, setting)
        dt = _step_size(cells, v0, setting)
        if dt is None:
            status = "still"
            break
        if time + dt > max_time:
            dt = max_time - time
            if dt <= 0.0:
                status = "time"
                break
        for _ in range(STEP_BOUND_ITERATIONS):
            mid = _advance(cells, v0, 0.5 * dt, setting)
            if any(m.departure <= 0.0 and not c.landed for m, c in zip(mid, cells)):
                v1 = v0   # as flow.run: the half step touches the surface, Euler for this step
            else:
                v1 = reversed_velocity(mid, setting)
            dt1 = _step_size(cells, v1, setting)
            if dt1 is None or dt <= dt1:
                break
            dt = dt1
        else:
            exhausted += 1
        cells = _advance(cells, v1, dt, setting)
        steps += 1
        time += dt
        if time >= max_time:
            status = "time"
            break
    else:
        status = "steps"
    return cells, status, steps, exhausted


def reversed_world(start: list[FlowCell], drawing: str, max_step: float = REVERSED_MAX_STEP,
                   interval: float = INTERVAL, n_records: int = N_RECORDS,
                   detail: dict | None = None) -> tuple[list[Configuration], list[str]]:
    """D2: records at moments 0, 0.25, ..., 1.25 of the reversed law (§3.2, §4.3), starting from the
    same conversion as ours (Configuration of to_cell, then FlowCell.from_cell). Returns (records,
    per-interval statuses); ``detail`` receives raw cells, steps and the summed bound_exhausted."""
    setting = ours_setting(drawing, max_step)
    start_conf = Configuration([c.to_cell() for c in start])
    cells = [FlowCell.from_cell(c) for c in start_conf.cells()]
    configs = [Configuration(c.to_cell() for c in cells)]
    statuses: list[str] = []
    raw = [[(c.x, c.y, c.height, c.departure) for c in cells]]
    steps, exhausted = [], 0
    for _ in range(1, n_records):
        cells, status, n_steps, ex = reversed_run(cells, setting, interval)
        configs.append(Configuration(c.to_cell() for c in cells))
        statuses.append(status)
        raw.append([(c.x, c.y, c.height, c.departure) for c in cells])
        steps.append(n_steps)
        exhausted += ex
    if detail is not None:
        detail.update({"raw": raw, "steps": steps, "bound_exhausted": exhausted, "max_step": max_step})
    return configs, statuses


# ---- D3 bounded confidence ----------------------------------------------------------------------

def hk_substep(states: list[list[float]], eps: float, kappa: float = KAPPA) -> list[list[float]]:
    """One synchronous substep of §3.3 on states (h, theta, d)."""
    n = len(states)
    out = []
    for i in range(n):
        si = states[i]
        nb = [states[j] for j in range(n) if hk_distance(si, states[j]) <= eps]
        m = len(nb)
        h_bar = sum(s[0] for s in nb) / m
        d_bar = sum(s[2] for s in nb) / m
        sin_bar = sum(math.sin(s[1]) for s in nb) / m
        cos_bar = sum(math.cos(s[1]) for s in nb) / m
        theta_bar = si[1] if math.hypot(sin_bar, cos_bar) < TIE_RESULTANT else math.atan2(sin_bar, cos_bar)
        out.append([si[0] + kappa * (h_bar - si[0]),
                    wrap_pi(si[1] + kappa * wrap_pi(theta_bar - si[1])),
                    si[2] + kappa * (d_bar - si[2])])
    return out


def hk_world(start: list[FlowCell], eps: float, kappa: float = KAPPA, substeps: int = SUBSTEPS,
             n_records: int = N_RECORDS) -> list[Configuration]:
    """D3: records after 0, 4, ..., 20 synchronous substeps (§3.3, §4.3)."""
    labels = [c.label for c in start]
    st = [state_of(c) for c in start]
    recs = [Configuration(_cell_from_state(lab, s) for lab, s in zip(labels, st))]
    for _ in range(1, n_records):
        for _ in range(substeps):
            st = hk_substep(st, eps, kappa)
        recs.append(Configuration(_cell_from_state(lab, s) for lab, s in zip(labels, st)))
    return recs


# ---- D4 null drift --------------------------------------------------------------------------------

def null_key(start_family: str, n: int, k: int, prefix: str = PREFIX) -> str:
    return f"{prefix}-null|{start_family}|{n}|{k}"


def null_world(start: list[FlowCell], start_family: str, n: int, k: int, s: float = NULL_STEP,
               n_records: int = N_RECORDS, *, prefix: str = PREFIX) -> list[Configuration]:
    """D4: once per record interval, for each cell in label order, h <- refl(h + s g1) into
    [0, h_max]; d <- |d + s g2|; theta <- theta + pi s g3; g from the null key, consumed interval,
    cell, (h, d, theta) (§3.2)."""
    rng = random.Random(null_key(start_family, n, k, prefix))
    labels = [c.label for c in start]
    st = [state_of(c) for c in start]
    recs = [Configuration(_cell_from_state(lab, x) for lab, x in zip(labels, st))]
    for _ in range(1, n_records):
        new = []
        for h, theta, d in st:
            g1 = rng.gauss(0.0, 1.0)
            g2 = rng.gauss(0.0, 1.0)
            g3 = rng.gauss(0.0, 1.0)
            new.append([reflect(h + s * g1, 0.0, H_LIMIT), theta + math.pi * s * g3, abs(d + s * g2)])
        st = new
        recs.append(Configuration(_cell_from_state(lab, x) for lab, x in zip(labels, st)))
    return recs


# ---- D5 shuffled time, blur, reading --------------------------------------------------------------

def shuffle_order(dynamic: str, start_family: str, n: int, k: int, *, prefix: str = PREFIX) -> list[int]:
    """One permutation of the six records: rng.shuffle of [0..5] from the shuffle key, redrawn (a
    fresh [0..5] shuffled again from the same generator) until neither the identity nor the reversal
    (§3.2 D5). The key has no drawing in it."""
    if dynamic not in DYNAMICS:
        raise ValueError(f"dynamic must be one of {DYNAMICS}.")
    rng = random.Random(f"{prefix}-shuffle|{dynamic}|{start_family}|{n}|{k}")
    ident = list(range(N_RECORDS))
    rev = ident[::-1]
    while True:
        perm = list(range(N_RECORDS))
        rng.shuffle(perm)
        if perm != ident and perm != rev:
            return perm


def blur_key(dynamic: str, start_family: str, n: int, k: int, sigma: float, draw: int,
             suffix: str = "", *, prefix: str = PREFIX) -> str:
    """§5.1's key (shared draws: the dynamic, never the drawing). ``suffix`` extends it: '|mlook|{X}'
    for the many-look offset's independent draws (§7), '|{label}' for scorer null N2 (§9.3)."""
    return f"{prefix}-blur|{dynamic}|{start_family}|{n}|{k}|{sigma!r}|{draw}{suffix}"


def blur(records, sigma: float, key: str) -> list[list[tuple[float, float, float]]]:
    """Each recorded place (x, y, h) gets sigma * g on each coordinate, g = rng.gauss(0.0, 1.0) of
    random.Random(key), consumed record 0..5, cells in label order, (x, y, h) (§5.1). sigma = 0: the
    places unchanged (one draw, no noise)."""
    places = records_places(records)
    if sigma == 0.0:
        return [list(rec) for rec in places]
    rng = random.Random(key)
    out = []
    for rec in places:
        row = []
        for x, y, h in rec:
            gx = rng.gauss(0.0, 1.0)
            gy = rng.gauss(0.0, 1.0)
            gh = rng.gauss(0.0, 1.0)
            row.append((x + sigma * gx, y + sigma * gy, h + sigma * gh))
        out.append(row)
    return out


def project_for_reading(x: float, y: float, h: float) -> Place:
    """§5.2: clip h to [0, 0.999]; a place inside the cone (r < 1 - h) is moved onto the surface
    along its radius (azimuth 0 if r = 0) and adds nothing."""
    h = min(H_LIMIT, max(0.0, h))
    r = math.hypot(x, y)
    if r < 1.0 - h:
        if r == 0.0:
            x, y = 1.0 - h, 0.0
        else:
            f = (1.0 - h) / r
            x, y = x * f, y * f
    return Place(x, y, h)


__all__ = [
    "DRAWINGS", "DYNAMICS", "DYNAMIC_STATUS", "EPSILONS", "H_LIMIT", "INTERVAL", "KAPPA", "L2_WINDOW",
    "MLOOK_DRAWS", "MOTION_DRAWS", "NULL_STEP", "N_RECORDS", "N_WINDOWS", "OURS_MAX_STEP", "PREFIX",
    "READING_DRAWS", "REDUCED_QUADRATURE", "REFERENCE_MAX_STEP", "REVERSED_MAX_STEP", "REVERSED_MAX_STEPS",
    "SIGMAS", "START_DEPARTURE", "START_FAMILIES", "START_HEIGHT", "START_OFFSET_DEG", "STATUS", "SUBSTEPS",
    "TRACKER", "blur", "blur_key", "cells_from_states", "hk_distance", "hk_substep", "hk_world",
    "interacting", "interacting_keys", "null_key", "null_world", "ours_setting", "ours_world",
    "project_for_reading", "records_places", "reflect", "reversed_run", "reversed_velocity",
    "reversed_world", "rival_start", "shuffle_order", "start_key", "start_states", "state_of", "wrap_pi",
]
