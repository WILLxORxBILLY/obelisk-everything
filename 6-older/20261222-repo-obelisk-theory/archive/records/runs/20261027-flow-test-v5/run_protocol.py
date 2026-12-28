# SPDX-License-Identifier: MIT
"""Driver for the frozen protocol records/runs/20261024-flow-protocol/PROTOCOL.md (v5, tracker #24).

v5 run record: records/runs/20261027-flow-test-v5/ (tracker #45). A copy of the v4 rerun's driver
(records/runs/20261025-flow-test-rerun/run_protocol.py) with only what PROTOCOL §13 requires: the v5
pins (flow.py e95d53385ea6, polar.py d218bc27c520, worlds/flow_world.py f2e499c779e5) and this
version label. v5 is PREPARED, NOT IN FORCE; v4 governs until Will's word (§13).

v4 run record: records/runs/20261025-flow-test-rerun/ (tracker #28, stage 2). A copy of the v3 driver
(records/runs/20261024-flow-test/run_protocol.py, tracker #26) with the changes PROTOCOL §12.2 lists:
the v4 pins; the §12.1 carry check (C0, C11-tent, C11-sector recomputed first and compared with
v3's JSON); FlowRun.bound_exhausted read for every run (worlds through a wrapper around
obelisk.worlds.flow_world.run), a nonzero count failing the job; C10 replaying the package's step
loop bit for bit and scoring (ii') or v2's clause per the authority rule (`run --c10-clause`);
the coincident-coverage report. It never modifies the package. Section references (§) are to
PROTOCOL.md.

Commands (always under /usr/bin/python3, standard library only):

    run_protocol.py check              # pinned blobs and interpreter (§2.6); exit 1 on mismatch
    run_protocol.py run --c10-clause iiprime|v2   # the whole protocol (§7.3, §12); the clause per §12.2
    run_protocol.py evaluate [OUT] [--c10-clause C]   # criteria (§5.3, §12) from the job JSONs
    run_protocol.py job ID [--out D]   # one job (used by the workers)
    run_protocol.py selftest           # bad inputs: wrong blob id, a job that raises, a timeout, the caps
    run_protocol.py smoke              # wiring on development seed 3 and tiny inputs (seconds)

Outputs of ``run``: out/<job>.json (one per job), logs/<job>.log (each job's stdout/stderr,
kept for killed jobs too), run.log (start, end, wall and CPU per job), jobs.json (status per
job), criteria.json and criteria.md.

Driver choices the protocol leaves to the driver, each named where it is made and listed in
RESULTS.md: job granularity (the lone-cell runs one job per drawing and criterion, the C6/C7
grid one job per drawing, step and start height; one reading job per world, as §7.2); the C7(d) reading of "at the apex" (landing height < h_max); the C6
time denominator (the smaller of the two landing times, the stricter choice); C5's tent
asymptote checked at h = 0.5 (#21's printed case) and recorded at 0.2, 0.8; C11's
toward-component taken at the default fd step, the 5e-5 value used only for the noise n;
C1's lone-only stratum has no coverage threshold (none is frozen); R1/R2's "≥ 10 resolved
windows" read as a coverage threshold (INCOMPLETE below it), as C1's and R3's are; C11's covered
cells must have the whole gradient exactly zero (the §5.4 no-interaction adversary gives a covered
cell a radial lone pull, caught only that way); C6 not PASS makes C7 INCOMPLETE (or FAIL if C7's
own jobs errored). Evaluator rules from the driver review: a criterion whose jobs all ran but
which made fewer checks than its frozen grid implies is FAIL (a driver defect); a data-dependent
stratum with no checks is INCOMPLETE (no evidence); C9, C10 and C12 runs must reach their
declared horizon (status "time" at max_time, or "landed" where landing ends the run), as guard
(i) requires of the worlds.
"""
from __future__ import annotations

import hashlib
import json
import math
import os
import random
import signal
import subprocess
import sys
import time
import traceback
import types
from dataclasses import replace

sys.dont_write_bytecode = True   # nothing written under package/ (driver review F8)

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, "..", "..", ".."))
SRC = os.path.join(ROOT, "package", "src")
PKG = os.path.join(SRC, "obelisk")

# ---- §2.6 frozen software and interpreter (v5 pins, §13.1) ------------------------

PINS = {
    "regions.py": "6fff659ebe70", "flow.py": "e95d53385ea6", "polar.py": "d218bc27c520",
    "window.py": "7b034de22895", "normalize.py": "df955819509d", "cells.py": "d38ca69ad3b9",
    "geometry.py": "bfa15e79a747", "worlds/flow_world.py": "f2e499c779e5",
    "worlds/reading.py": "47b0e0d817c6",
}
INTERPRETER = "/usr/bin/python3"
V3_OUT = os.path.join(ROOT, "records", "runs", "20261024-flow-test", "out")   # §12.1 carry check
CARRY = ("C0", "C11-tent", "C11-sector")
C10_CLAUSES = ("iiprime", "v2")
PY_VERSION = (3, 9, 6)

# ---- §7 budget (frozen) -----------------------------------------------------------------

WORKERS = 5
CPU_CAP = 20 * 3600.0     # 20 core-hours
WALL_CAP = 8 * 3600.0     # 8 hours
TIMEOUT = {"world": 2 * 3600.0, "C12": 1.5 * 3600.0, "step": 3600.0, "read": 1800.0, "other": 1800.0}

# ---- §2-§3 declared settings ----------------------------------------------------------

DR = ("tent", "sector", "sweep")
SEEDS = (101, 102, 103, 104, 105, 106, 107, 109)
HR, RR, AR = (0.4, 0.85), (0.6, 1.6), (0.5, 1.0)        # §2.5, §3.1
N_RECORDS, INTERVAL = 31, 0.2                            # §3.2
N_WIN = N_RECORDS - 1
INOPERATIVE, UNSIGNED = 4, 6                             # §3.3
STEP_LONE, STEP_HALF, STEP_MULTI = 0.005, 0.0025, 0.01   # §2.4
RIM = 1e-6                                               # §2.3
EPS_FLOOR = 2e-6                                         # §5.1
SQRT2 = math.sqrt(2.0)

C2_H = [round(0.025 + 0.05 * k, 3) for k in range(20)]
C2_D = [0.003, 0.03, 0.3, 3.0, 6.0]
C5_H = [0.2, 0.5, 0.8]
C7_H = [round(0.15 + 0.1 * k, 2) for k in range(9)]
C7_D = [0.1, 0.3, 0.6, 1.0, 1.5, 2.5]
# C8: #21 RESULTS §4's landing table, (r, h) -> (tent, sector, sweep); None = "rim".
C8 = {}
for _h, _row in ((0.9, ((0.627, 0.706, 0.608), (0.403, 0.552, 0.348), (0.124, 0.353, 0.001))),
                 (0.7, ((0.543, 0.573, 0.535), (0.324, 0.422, 0.287), (0.047, 0.222, None))),
                 (0.5, ((0.449, 0.452, 0.448), (0.238, 0.288, 0.217), (None, 0.056, None)))):
    for _r, _v in zip((0.6, 1.0, 1.5), _row):
        C8[(_r, _h)] = _v
C8[(1.0, 0.3)] = (0.146, 0.163, 0.138)
C8[(1.0, 0.1)] = (0.050, 0.051, 0.049)
C8[(1.5, 0.3)] = (None, None, None)
C8[(1.5, 0.1)] = (None, None, None)
for _h in (0.9, 0.7, 0.5, 0.3, 0.1):
    for _r in (2.0, 3.0):
        C8[(_r, _h)] = (None, None, None)
C8[(0.3, 0.9)] = (0.793, 0.820, 0.790)
C9_STARTS = [(0.8, 0.8), (1.0, 0.5), (2.0, 0.6)]          # (r, h)
C11_PLACES = [(0.3, 1.0), (0.6, 0.9), (0.6, 2.0), (0.85, 0.5)]   # (h, r)
C11_ANGLES = [10, 20, 30, 50, 70, 90]
C11_COVERAGE = {"tent": (32, 4), "sector": (32, 4), "sweep": (30, 6)}   # geo2.py, §5.3
C12_STARTS = [((0.45, 1.4), (0.45, 1.4), 40), ((0.45, 1.4), (0.45, 1.4), 90),
              ((0.75, 1.0), (0.6, 1.3), 40), ((0.75, 1.0), (0.75, 1.0), 90)]   # ((h, r), (h, r), deg)
C10_O, C10_P = (3.0, 0.0, 0.9), (2.0, 0.0, 0.6)          # (x, y, h)
C9_TIME, C10_TIME, C12_TIME = 50.0, 1.0, 12.0
SPLIT_WINDOWS, SPLIT_GRID = 4, 45

# MINI (OBELISK_FLOWTEST_MINI=1): an end-to-end wiring test of the orchestrator and the evaluator on
# development seed 3 with tiny grids and short times, written to OBELISK_FLOWTEST_DIR. Never the run.
MINI = os.environ.get("OBELISK_FLOWTEST_MINI") == "1"
if MINI:
    SEEDS = (3,)
    N_RECORDS = 8
    N_WIN = N_RECORDS - 1
    C2_H, C2_D = [0.5], [0.3, 6.0]
    C5_H = [0.5]
    C7_H, C7_D = [0.5], [0.2, 0.6]
    C8 = {(1.0, 0.5): C8[(1.0, 0.5)], (2.0, 0.5): C8[(2.0, 0.5)]}
    C9_STARTS = [(0.7, 0.5)]
    C11_PLACES, C11_ANGLES = [(0.5, 1.2), (0.5, 1.5)], [25]
    C12_STARTS = C12_STARTS[:1]
    C9_TIME, C10_TIME, C12_TIME = 2.0, 0.05, 0.05
    SPLIT_WINDOWS, SPLIT_GRID = 1, 6
STEP_SEED = SEEDS[0]                                     # §4.1: step-level gaps for seed 101
RUNDIR = os.environ.get("OBELISK_FLOWTEST_DIR", HERE) if MINI else HERE

# ---- blobs, interpreter, loading ------------------------------------------------------


def blob_id(path: str) -> str:
    with open(path, "rb") as fh:
        data = fh.read()
    return hashlib.sha1(b"blob %d\0" % len(data) + data).hexdigest()


def check_pins(pins: dict | None = None) -> list[str]:
    """Mismatches between the package files and the pinned blob ids (empty list: all match)."""
    bad = []
    for name, pin in (pins or PINS).items():
        path = os.path.join(PKG, name)
        if not os.path.exists(path):
            bad.append(f"{name}: missing")
            continue
        got = blob_id(path)
        if not got.startswith(pin):
            bad.append(f"{name}: blob {got[:12]} != pinned {pin}")
    return bad


def check_interpreter() -> list[str]:
    bad = []
    if tuple(sys.version_info[:3]) != PY_VERSION:
        bad.append(f"python {sys.version.split()[0]} != {'.'.join(map(str, PY_VERSION))}")
    try:
        ref = subprocess.run([INTERPRETER, "-c", "import sys; print(sys.executable)"], capture_output=True,
                             text=True, timeout=60).stdout.strip()
    except Exception as exc:  # noqa: BLE001
        ref = f"<{exc}>"
    if os.path.realpath(sys.executable) != os.path.realpath(ref):
        bad.append(f"interpreter {sys.executable} is not {INTERPRETER} ({ref})")
    return bad


def load_package():
    """Register package/src/obelisk without its __init__ (as 20261023-flow-tent-default/_load.py)."""
    if "obelisk" not in sys.modules:
        pkg = types.ModuleType("obelisk")
        pkg.__path__ = [PKG]
        sys.modules["obelisk"] = pkg
        sys.path.insert(0, SRC)
    import obelisk.flow as F
    import obelisk.regions as R
    import obelisk.normalize as N
    from obelisk.cells import Cell, Configuration
    from obelisk.geometry import Place
    from obelisk.worlds import flow_world as W, reading as RD
    return types.SimpleNamespace(F=F, R=R, N=N, W=W, RD=RD, Cell=Cell, Configuration=Configuration, Place=Place)


def nonstdlib_modules() -> list[str]:
    """Loaded modules from outside the standard library and this package (must be empty)."""
    base = os.path.realpath(sys.base_prefix)
    out = []
    for name, mod in list(sys.modules.items()):
        f = getattr(mod, "__file__", None)
        if not f:
            continue
        f = os.path.realpath(f)
        if f.startswith(os.path.realpath(PKG)) or f == os.path.realpath(__file__):
            continue
        if "site-packages" in f or "dist-packages" in f or not f.startswith(base):
            out.append(f"{name}: {f}")
    return out


# ---- small helpers -----------------------------------------------------------------------


def wrap_pi(a: float) -> float:
    return (a + math.pi) % (2.0 * math.pi) - math.pi


def l2_default(seed: int) -> list[float]:
    """The list generate_flow_world draws by default (random.Random(seed + 1), uniform(0.2, 1.0))."""
    rng = random.Random(seed + 1)
    return [rng.uniform(0.2, 1.0) for _ in range(N_WIN)]


def l2_declared(seed: int) -> list[float | None]:
    out: list[float | None] = list(l2_default(seed))
    out[INOPERATIVE] = None
    out[UNSIGNED] = None
    return out


def lone_cell(m, r: float, h: float):
    return m.F.FlowCell("x", r, 0.0, h)


def lone_run(m, r: float, h: float, setting, max_time: float = math.inf) -> dict:
    """A lone cell from (r, 0, h): the trajectory summary C3, C4, C5, C6, C7, C8 need.

    Status and time as obelisk.flow.one_cell_landing reports them ("landed" if the cell landed,
    else the run status; landing time, else the run time); run directly to keep the path."""
    out = m.F.run([lone_cell(m, r, h)], setting, max_time=max_time)
    path = out.trajectory["x"]
    landed = out.landed["x"]
    dh = [b[3] - a[3] for a, b in zip(path, path[1:])]
    dd = [b[4] - a[4] for a, b in zip(path, path[1:])]
    daz = [abs(wrap_pi(math.atan2(row[2], row[1]) - 0.0)) for row in path]
    t, x, y, hh, d = path[-1]
    return {"r0": r, "h0": h, "status": "landed" if landed is not None else out.status,
            "time": landed if landed is not None else out.time, "steps": out.steps,
            "end": [t, x, y, hh, d], "end_r": math.hypot(x, y), "land_h": hh,
            "max_rise_h": max(dh) if dh else 0.0, "max_rise_d": max(dd) if dd else 0.0,
            "max_daz": max(daz), "rows": len(path), "bound_exhausted": out.bound_exhausted}


def config_rows(conf) -> list[dict]:
    rows = []
    for c in conf.cells():
        p = c.place()
        rows.append({"label": c.label, "height": c.height, "azimuth": c.azimuth, "departure": c.departure,
                     "activation": c.activation, "x": p.x, "y": p.y})
    return rows


def configs_at_times(traj: dict, landed: dict):
    """Distinct step times of a trajectory and the configuration at each (last row at or before t)."""
    times = sorted({row[0] for rows in traj.values() for row in rows})
    labels = sorted(traj)
    idx = {k: 0 for k in labels}
    out = []
    for t in times:
        conf = []
        for k in labels:
            rows = traj[k]
            while idx[k] + 1 < len(rows) and rows[idx[k] + 1][0] <= t:
                idx[k] += 1
            row = rows[idx[k]]
            is_landed = landed.get(k) is not None and landed[k] <= t
            conf.append((k, row, is_landed))
        out.append((t, conf))
    return out


def coincident(m, traj: dict, landed: dict, d: str) -> dict:
    """§12.2: every recorded step at which two cells cover each other (regions.member both ways).

    Two landed cells both lie in K, so each passes member in the other trivially: those pairs are
    counted. Pairs with both cells off the surface, and pairs with exactly one landed cell (where
    regions.covered can depend on order; driver review v4, F3), are listed."""
    off, one, both = [], [], 0
    for t, conf in configs_at_times(traj, landed):
        pl = [(k, m.Place(row[1], row[2], row[3]), lnd) for (k, row, lnd) in conf]
        for i in range(len(pl)):
            for j in range(i + 1, len(pl)):
                if m.R.member(pl[i][1], pl[j][1], d) and m.R.member(pl[j][1], pl[i][1], d):
                    if pl[i][2] and pl[j][2]:
                        both += 1
                    elif pl[i][2] or pl[j][2]:
                        one.append([t, pl[i][0], pl[j][0]])
                    else:
                        off.append([t, pl[i][0], pl[j][0]])
    return {"off_surface": off, "one_landed": one, "both_landed": both}


def interacting(m, places) -> bool:
    return any(len(g) >= 2 for g in m.R.components(places))


def compact_state_law(res: dict) -> dict:
    return {k: res.get(k) for k in ("status", "raw_change", "l3", "v", "numeric_zero", "l1", "l2")}


def compact_reading(res: dict) -> dict:
    out = {"rules": {}}
    for d, entry in res["rules"].items():
        out["rules"][d] = {"start_gap": entry["start_gap"], "end_gap": entry["end_gap"],
                           "bracket": entry["bracket"], "status": entry["status"],
                           "state_law": {n: compact_state_law(r) for n, r in entry["state_law"].items()}}
    for k in ("interior_share", "routes", "planted_sign", "driving_drawing", "law_status", "activation_in_law"):
        if k in res:
            out[k] = res[k]
    return out


# ---- jobs ------------------------------------------------------------------------------------


def job_C0(m, seeds=SEEDS) -> dict:
    """§5.3 C0: velocity identical with the seeded activations and with all activations 1.0, at t = 0."""
    out = {}
    for d in DR:
        s = m.F.FlowSetting(drawing=d, max_step=STEP_MULTI)
        rows = []
        for seed in seeds:
            cells = m.W._start(seed, 3, HR, RR, AR)   # the start generate_flow_world builds (§3.1)
            ones = [replace(c, activation=1.0) for c in cells]
            v_seeded, v_ones = m.F.velocity(cells, s), m.F.velocity(ones, s)
            rows.append({"seed": seed, "equal": v_seeded == v_ones, "activations": [c.activation for c in cells],
                         "v_seeded": v_seeded, "v_ones": v_ones})
        out[d] = rows
    return out


def job_world(m, seed: int, d: str, n_records: int = N_RECORDS) -> dict:
    """§3: a three-cell world under driving drawing d, plus driver guard (i) (§4.1)."""
    setting = m.F.FlowSetting(drawing=d, max_step=STEP_MULTI)
    n_win = n_records - 1
    l2_full = l2_default(seed)[:n_win] if n_win <= N_WIN else None
    l2 = list(l2_full)
    if n_win > INOPERATIVE:
        l2[INOPERATIVE] = None
    if n_win > UNSIGNED:
        l2[UNSIGNED] = None
    # §12.2: generate_flow_world discards each interval's FlowRun, so the name run in its module is
    # wrapped (same call, same return) to sum bound_exhausted over the intervals.
    original, exhausted = m.W.run, [0, 0]

    def counted(*args, **kwargs):
        out = original(*args, **kwargs)
        exhausted[0] += out.bound_exhausted
        exhausted[1] += 1
        return out

    m.W.run = counted
    try:
        world = m.W.generate_flow_world(seed=seed, n_cells=3, n_records=n_records, interval=INTERVAL, setting=setting,
                                        height_range=HR, r_range=RR, activation_range=AR, l2=l2,
                                        inoperative_windows=(INOPERATIVE,))
    finally:
        m.W.run = original
    # Guard (i): every interval reaches t0 + interval, or every cell has landed by then.
    guard = {"ok": True, "short_intervals": []}
    for k in range(1, len(world.moments)):
        t_end = world.moments[k]
        for label, rows in world.trajectory.items():
            lt = world.landed[label]
            if lt is not None and lt <= t_end + 1e-12:
                continue
            last = max(r[0] for r in rows if r[0] <= t_end + 1e-9)
            if abs(last - t_end) > 1e-9:
                guard["ok"] = False
                guard["short_intervals"].append({"interval": k - 1, "label": label, "reached": last, "t_end": t_end})
    return {"seed": seed, "drawing": d, "setting": {"drawing": d, "max_step": STEP_MULTI, "speed_law": setting.speed_law,
                                                     "activation": setting.activation, "fd_step": setting.fd_step,
                                                     "surface_fraction": setting.surface_fraction, "h_max": setting.h_max,
                                                     "land_tol": setting.land_tol},
            "axiom_name": world.axiom_name, "moments": world.moments,
            "configurations": [config_rows(c) for c in world.configurations],
            "trajectory": world.trajectory, "landed": world.landed, "l1": world.l1, "l2": world.l2,
            "l2_default": l2_full, "scale": world.scale, "law_status": world.law_status, "guard_i": guard,
            "bound_exhausted_total": exhausted[0], "intervals_run": exhausted[1],
            "coincident": coincident(m, {k: [tuple(r) for r in v] for k, v in world.trajectory.items()}, world.landed, d)}


def rebuild_world(m, wj: dict):
    """The FlowWorld from its JSON, checked bit for bit against the stored places and scale."""
    setting = m.F.FlowSetting(drawing=wj["drawing"], max_step=STEP_MULTI)
    configs = []
    problems = []
    for rec in wj["configurations"]:
        conf = m.Configuration(m.Cell(c["label"], c["height"], c["azimuth"], c["departure"], c["activation"]) for c in rec)
        for c in rec:
            p = conf[c["label"]].place()
            if (p.x, p.y, p.height) != (c["x"], c["y"], c["height"]):
                problems.append(f"place of {c['label']} differs after rebuild")
        configs.append(conf)
    traj = {k: [tuple(r) for r in v] for k, v in wj["trajectory"].items()}
    world = m.W.FlowWorld(wj["axiom_name"], setting, wj["moments"], configs, traj, wj["landed"], wj["l1"], wj["l2"],
                          wj["scale"], wj["seed"])
    if m.F.drawn_gap(configs[0].places(), setting) != wj["scale"]:
        problems.append("scale differs after rebuild")
    return world, problems


def job_read(m, seed: int, d: str, wj: dict, n_split: int = SPLIT_WINDOWS, grid: int = SPLIT_GRID) -> dict:
    """§4.1, one job per world (§7.2): forward reading (read_flow_world), reversed reading (same L1, L2,
    scale), R4b, drawn gaps (R5), guard (ii), and the split of windows 0-3 under all three drawings."""
    world, problems = rebuild_world(m, wj)
    configs, n_win = world.configurations, world.n_windows
    law = m.F.LAW_STATUS
    fwd = [compact_reading(r) for r in m.W.read_flow_world(world)]
    vols = [m.R.all_drawings(c.places()) for c in configs]
    rev = []
    for w in range(n_win):
        r = m.RD.read_drawings_window(configs[w + 1], configs[w], world.l1[w], world.l2[w], world.scale,
                                      f"flow-{seed}-reversed", world.axiom_name, w,
                                      "synthetic flow world, reversed records; " + law, None, (vols[w + 1], vols[w]))
        rev.append(compact_reading(r))
    r4b = None
    if n_win > INOPERATIVE:
        r4b = compact_reading(m.RD.read_drawings_window(
            configs[INOPERATIVE], configs[INOPERATIVE + 1], 0, wj["l2_default"][INOPERATIVE], world.scale,
            f"flow-{seed}-R4b", world.axiom_name, INOPERATIVE, "synthetic flow world, R4b; " + law, None,
            (vols[INOPERATIVE], vols[INOPERATIVE + 1])))
    drawn = {dd: [m.F.drawn_gap(c.places(), m.F.FlowSetting(drawing=dd)) for c in configs] for dd in DR}
    splits = []
    for w in range(min(n_split, n_win)):
        for dd in DR:
            ws = m.R.window_split(configs[w].places(), configs[w + 1].places(), dd, n_tilt=grid, n_az=grid)
            net_gap = fwd[w]["rules"][dd]["end_gap"] - fwd[w]["rules"][dd]["start_gap"]
            splits.append({"window": w, "drawing": dd, "gained": ws.gained, "lost": ws.lost, "net": ws.net,
                           "net_from_gaps": net_gap, "consistency_gap": abs(ws.net - net_gap)})
    # Guard (ii): the first window in which a cell moves is reproduced by flow.run from its start.
    guard = {"ok": None, "window": None, "max_diff": None}
    for w in range(n_win):
        if fwd[w]["planted_sign"][d] == 1:
            out = m.F.run(configs[w], world.setting, max_time=INTERVAL)
            diff = 0.0
            for label in configs[w + 1].labels:
                _, x, y, h, _d = out.end(label)
                p = configs[w + 1][label].place()
                diff = max(diff, abs(x - p.x), abs(y - p.y), abs(h - p.height))
            guard = {"ok": diff <= 1e-9, "window": w, "max_diff": diff, "run_status": out.status,
                     "bound_exhausted": out.bound_exhausted}
            break
    if guard["ok"] is None:
        guard["ok"] = False
        guard["note"] = "no window in which a cell moves"
    return {"seed": seed, "drawing": d, "rebuild_problems": problems, "forward": fwd, "reversed": rev, "r4b": r4b,
            "drawn_gap": drawn, "splits": splits, "guard_ii": guard, "law_status": law,
            "bound_exhausted_total": guard.get("bound_exhausted", 0)}


def job_C2(m, d: str, heights=C2_H, deps=C2_D) -> dict:
    s = m.F.FlowSetting(drawing=d)
    rows = []
    for h in heights:
        for dep in deps:
            r = (1.0 - h) + dep
            g = m.F.gradient([lone_cell(m, r, h)], s)[0]
            rows.append({"h": h, "d": dep, "r": r, "s": math.hypot(r, 1.0 - h), "g": g})
    return {"drawing": d, "rows": rows}


def job_C5(m, d: str) -> dict:
    rows = []
    for h in C5_H:
        p4 = m.F.pull_size((1.0 - h) + 1e-4, h, d)
        p5 = m.F.pull_size((1.0 - h) + 1e-5, h, d)
        rows.append({"h": h, "pull_1e-4": p4, "pull_1e-5": p5, "ratio": p4 / p5})
    asym = []
    if d == "tent":
        for h in C5_H:
            p = m.F.pull_size((1.0 - h) + 1e-3, h, "tent")
            a = m.F.tent_pull_asymptote(1e-3, h)
            asym.append({"h": h, "pull": p, "asymptote": a, "ratio": p / a, "checked": h == 0.5})
    return {"drawing": d, "ratios": rows, "asymptote": asym}


def job_lone_grid(m, d: str, step: float, h: float, deps=C7_D) -> dict:
    s = m.F.FlowSetting(drawing=d, max_step=step)
    runs = [dict(lone_run(m, (1.0 - h) + dep, h, s), d=dep) for dep in deps]
    return {"drawing": d, "max_step": step, "h": h, "runs": runs,
            "bound_exhausted_total": sum(r["bound_exhausted"] for r in runs)}


def job_C8(m, d: str, starts=None) -> dict:
    s = m.F.FlowSetting(drawing=d, max_step=STEP_LONE)
    starts = starts or sorted(C8)
    runs = []
    for (r, h) in starts:
        run = lone_run(m, r, h, s)
        exp = C8.get((r, h), (None, None, None))[DR.index(d)] if (r, h) in C8 else None
        run["expected"] = exp
        runs.append(run)
    return {"drawing": d, "runs": runs, "bound_exhausted_total": sum(r["bound_exhausted"] for r in runs)}


def polyline_distance(pt, path) -> float:
    best = math.inf
    for a, b in zip(path, path[1:]):
        ab = [b[i] - a[i] for i in range(3)]
        ap = [pt[i] - a[i] for i in range(3)]
        L = sum(v * v for v in ab)
        t = 0.0 if L == 0.0 else max(0.0, min(1.0, sum(ab[i] * ap[i] for i in range(3)) / L))
        q = [a[i] + t * ab[i] for i in range(3)]
        best = min(best, math.dist(pt, q))
    if len(path) == 1:
        best = math.dist(pt, path[0])
    return best


def job_C9(m, d: str, starts=C9_STARTS, max_time: float = C9_TIME) -> dict:
    slow = m.F.FlowSetting(drawing=d, speed_law="gradient_x_departure", max_step=STEP_LONE)
    grad = m.F.FlowSetting(drawing=d, max_step=STEP_LONE)
    rows = []
    for (r, h) in starts:
        a = m.F.run([lone_cell(m, r, h)], slow, max_time=max_time)
        pa = a.trajectory["x"]
        b = m.F.run([lone_cell(m, r, h)], grad)
        pb = b.trajectory["x"]
        dec = [y[4] - x[4] for x, y in zip(pa, pa[1:])]
        end = pa[-1]
        rows.append({"r": r, "h": h, "status": a.status, "landed": a.landed["x"], "time": a.time, "steps": a.steps,
                     "end": list(end), "strictly_decreasing": all(v < 0.0 for v in dec),
                     "max_departure_change": max(dec) if dec else None,
                     "path_distance": polyline_distance(end[1:4], [row[1:4] for row in pb]),
                     "gradient_run": {"status": b.status, "landed": b.landed["x"], "end": list(pb[-1])},
                     "bound_exhausted": a.bound_exhausted + b.bound_exhausted})
    return {"drawing": d, "rows": rows, "bound_exhausted_total": sum(r["bound_exhausted"] for r in rows)}


def job_C10(m, d: str, max_time: float = C10_TIME) -> dict:
    """§5.3 C10 with §12.2: flow.run, then the same step loop replayed with the package's own
    functions (velocity, _step_size with the max_time clip and the shortening, the Euler fallback,
    _advance, the landing projection), asserted bit for bit against the run; per step it records
    p's coverage at the start and in the driving configuration (the midpoint, or the start on the
    Euler fallback), the first clause's robust coverage, and whether p moved."""
    F, R = m.F, m.R
    s = F.FlowSetting(drawing=d, max_step=STEP_MULTI)
    start = [F.FlowCell("o", *C10_O), F.FlowCell("p", *C10_P)]
    out = F.run([replace(c) for c in start], s, max_time=max_time)
    fd = 1e-4

    def robust(pp, oo) -> bool:
        if not R.member(pp, oo, d):
            return False
        for k in range(3):
            for sign in (1.0, -1.0):
                xs = [pp.x, pp.y, pp.height]
                xs[k] += sign * fd
                if not R.member(m.Place(*xs), oo, d):
                    return False
        return True

    cells = [replace(c) for c in start]
    traj = {c.label: [(0.0, c.x, c.y, c.height, c.departure)] for c in cells}
    landed = {c.label: (0.0 if c.landed else None) for c in cells}
    time, steps, status, exhausted = 0.0, 0, "steps", 0
    rows = []
    while steps < 20000:   # flow.run's default max_steps
        v0 = F.velocity(cells, s)
        dt = F._step_size(cells, v0, s)
        if dt is None:
            active = [c for c in cells if s.activation != "speed_factor" or c.activation > 0.0]
            status = "landed" if active and all(c.landed for c in active) else "still"
            break
        if time + dt > max_time:
            dt = max_time - time
            if dt <= 0.0:
                status = "time"
                break
        shortenings, euler, hit = 0, False, False
        for _ in range(F.STEP_BOUND_ITERATIONS):
            mid = F._advance(cells, v0, 0.5 * dt, s)
            if any(mm.departure <= 0.0 and not c.landed for mm, c in zip(mid, cells)):
                v1, euler = v0, True
            else:
                v1, euler = F.velocity(mid, s), False
            dt1 = F._step_size(cells, v1, s)
            if dt1 is None or dt <= dt1:
                hit = True
                break
            dt = dt1
            shortenings += 1
        if not hit:
            exhausted += 1
        drive = cells if euler else mid
        sp, dp, mp = [c.place() for c in cells], [c.place() for c in drive], [c.place() for c in mid]
        row = {"i": steps, "t": time, "dt": dt, "euler": euler, "shortenings": shortenings, "exhausted": not hit,
               "p_landed_start": cells[1].landed,
               "covered_start": R.covered(sp, d)[1], "covered_drive": R.covered(dp, d)[1],
               "member_start": R.member(sp[1], sp[0], d),
               "robust_start": robust(sp[1], sp[0]), "robust_mid": robust(mp[1], mp[0])}
        new = F._advance(cells, v1, dt, s)
        steps += 1
        for k, (c, n) in enumerate(zip(cells, new)):
            if c.landed:
                continue
            if n.departure <= s.land_tol:
                d0, d1 = c.departure, n.departure
                f = 1.0 if d0 - d1 <= 0.0 else min(1.0, max(0.0, d0 / (d0 - d1)))
                x, y = c.x + f * (n.x - c.x), c.y + f * (n.y - c.y)
                h = c.height + f * (n.height - c.height)
                x, y, h = F._onto_domain(x, y, h, s.h_max)
                r = math.hypot(x, y)
                if r > 0.0 and r != 1.0 - h:
                    x, y = x * (1.0 - h) / r, y * (1.0 - h) / r
                new[k] = replace(n, x=x, y=y, height=h, landed=True, landed_at=time + f * dt)
                landed[c.label] = time + f * dt
        row["p_moved"] = (new[1].x, new[1].y, new[1].height) != (cells[1].x, cells[1].y, cells[1].height)
        rows.append(row)
        cells = new
        time += dt
        for c in cells:
            rr = (c.landed_at if c.landed and c.landed_at is not None and c.landed_at > traj[c.label][-1][0] else time,
                  c.x, c.y, c.height, max(0.0, c.departure))
            if not (c.landed and traj[c.label][-1][1:4] == rr[1:4]):
                traj[c.label].append(rr)
        if time >= max_time:
            status = "time"
            break
    else:
        status = "steps"
    match = {"trajectory": traj == out.trajectory, "landed": landed == out.landed, "time": time == out.time,
             "steps": steps == out.steps, "status": status == out.status, "bound_exhausted": exhausted == out.bound_exhausted}
    return {"drawing": d, "status": out.status, "time": out.time, "steps": out.steps,
            "trajectory": out.trajectory, "landed": out.landed, "rows": rows, "replay_match": match,
            "replay_ok": all(match.values()), "bound_exhausted_total": out.bound_exhausted,
            "coincident": coincident(m, out.trajectory, out.landed, d)}


def covered_flags(m, pa, pb, d: str):
    """Which of two cells obelisk.regions.essential drops (its mutual-coverage rule kept)."""
    b_cov = m.R.member(pb, pa, d)
    a_cov = m.R.member(pa, pb, d) and not b_cov
    return a_cov, b_cov


def job_C11(m, d: str, places=C11_PLACES, angles=C11_ANGLES) -> dict:
    s_def = m.F.FlowSetting(drawing=d)                 # fd_step None: the package default
    s_fine = m.F.FlowSetting(drawing=d, fd_step=5e-5)
    rows = []
    for i in range(len(places)):
        for j in range(i + 1, len(places)):
            (h1, r1), (h2, r2) = places[i], places[j]
            for a in angles:
                th = math.radians(a)
                A = m.F.FlowCell("a", r1, 0.0, h1)
                B = m.F.FlowCell("b", r2 * math.cos(th), r2 * math.sin(th), h2)
                pa, pb = A.place(), B.place()
                cov = covered_flags(m, pa, pb, d)
                overlap = len(m.R.components([pa, pb])) == 1
                g_def = m.F.gradient([A, B], s_def)
                g_fine = m.F.gradient([A, B], s_fine)
                cells = []
                for k, (c, other) in enumerate(((A, B), (B, A))):
                    phi = math.atan2(c.y, c.x)
                    dphi = wrap_pi(math.atan2(other.y, other.x) - phi)
                    sgn = 1.0 if dphi > 0.0 else -1.0
                    e = (-math.sin(phi), math.cos(phi))
                    tw = [sgn * (-g[k][0] * e[0] - g[k][1] * e[1]) for g in (g_def, g_fine)]
                    cells.append({"covered": cov[k], "g_default": g_def[k], "g_fine": g_fine[k],
                                  "toward_default": tw[0], "toward_fine": tw[1], "noise": abs(tw[0] - tw[1])})
                rows.append({"first": [h1, r1], "second": [h2, r2], "angle": a, "overlap": overlap,
                             "kind": "covered" if any(cov) else ("overlap_uncovered" if overlap else "apart"),
                             "cells": cells})
    return {"drawing": d, "rows": rows}


def job_C12(m, k: int, d: str, max_time: float = C12_TIME) -> dict:
    (h1, r1), (h2, r2), a = C12_STARTS[k]
    th = math.radians(a)
    A = m.F.FlowCell("c1", r1, 0.0, h1)
    B = m.F.FlowCell("c2", r2 * math.cos(th), r2 * math.sin(th), h2)
    out = m.F.run([A, B], m.F.FlowSetting(drawing=d, max_step=STEP_MULTI), max_time=max_time)
    seps = []
    for t, conf in configs_at_times(out.trajectory, out.landed):
        (_, ra, _), (_, rb, _) = conf
        seps.append((t, math.degrees(abs(wrap_pi(math.atan2(rb[2], rb[1]) - math.atan2(ra[2], ra[1]))))))
    inc = [b[1] - a_[1] for a_, b in zip(seps, seps[1:])]
    return {"k": k, "drawing": d, "start": C12_STARTS[k], "status": out.status, "time": out.time, "steps": out.steps,
            "landed": out.landed, "trajectory": out.trajectory, "separations": seps,
            "initial": seps[0][1], "final": seps[-1][1], "max_increase": max(inc) if inc else 0.0,
            "bound_exhausted_total": out.bound_exhausted, "coincident": coincident(m, out.trajectory, out.landed, d)}


def job_step(m, d: str, traj: dict, landed: dict) -> dict:
    """§4.1 step-level gaps: drawing_rule (gap and bracket) at every distinct step time."""
    rows = []
    for t, conf in configs_at_times(traj, landed):
        places = [m.Place(row[1], row[2], row[3]) for (_, row, _) in conf]
        unlanded = [m.Place(row[1], row[2], row[3]) for (_, row, lnd) in conf if not lnd]
        rv = m.R.drawing_rule(places, d)
        rows.append([t, rv.gap, rv.lower, rv.upper, interacting(m, unlanded)])
    return {"drawing": d, "rows": rows}


def job_selftest(kind: str):
    if kind == "raise":
        raise ValueError("selftest: a job that raises")
    if kind == "sleep":
        time.sleep(60)
    if kind == "burn":
        t = time.time()
        while time.time() - t < 60:
            sum(i * i for i in range(10000))
    return {"kind": kind}


# ---- the job table (§7.3 execution order) ------------------------------------------------


def job_table() -> list[dict]:
    """Every job in the fixed queue order of §7.3: C0; the 24 worlds; C2-C9; C10; C11; C12; readings
    (taken as soon as their world finishes); step-level checks last."""
    # §12.1: the carry-check jobs (C0, C11-tent, C11-sector) are recomputed at the start of the rerun.
    jobs = [{"id": "C0", "kind": "other"}, {"id": "C11-tent", "kind": "other"}, {"id": "C11-sector", "kind": "other"}]
    for seed in SEEDS:
        for d in DR:
            jobs.append({"id": f"world-{seed}-{d}", "kind": "world"})
    for d in DR:
        jobs.append({"id": f"C2-{d}", "kind": "other"})
    for d in DR:
        jobs.append({"id": f"C5-{d}", "kind": "other"})
    for d in DR:
        for step in (STEP_LONE, STEP_HALF):
            for h in C7_H:
                jobs.append({"id": f"lone-{d}-{step}-{h}", "kind": "other"})
    for d in DR:
        jobs.append({"id": f"C8-{d}", "kind": "other"})
    for d in DR:
        jobs.append({"id": f"C9-{d}", "kind": "other"})
    for d in DR:
        jobs.append({"id": f"C10-{d}", "kind": "other"})
    jobs.append({"id": "C11-sweep", "kind": "other"})
    for k in range(len(C12_STARTS)):
        for d in DR:
            jobs.append({"id": f"C12-{k + 1}-{d}", "kind": "C12"})
    for seed in SEEDS:
        for d in DR:
            jobs.append({"id": f"read-{seed}-{d}", "kind": "read", "deps": [f"world-{seed}-{d}"], "priority": True})
    for d in DR:
        jobs.append({"id": f"step-world{STEP_SEED}-{d}", "kind": "step", "deps": [f"world-{STEP_SEED}-{d}"]})
    for k in range(len(C12_STARTS)):
        for d in DR:
            jobs.append({"id": f"step-C12-{k + 1}-{d}", "kind": "step", "deps": [f"C12-{k + 1}-{d}"]})
    for d in DR:
        jobs.append({"id": f"step-C10-{d}", "kind": "step", "deps": [f"C10-{d}"]})
    for j in jobs:
        j.setdefault("deps", [])
        j["timeout"] = TIMEOUT[j["kind"]]
    return jobs


def read_json(path: str):
    with open(path) as fh:
        return json.load(fh)


def run_job(jid: str, outdir: str):
    """Dispatch one job id; returns its result (raises on a package error)."""
    m = load_package()
    parts = jid.split("-")
    if parts[0] == "selftest":
        return job_selftest(parts[1])
    if jid == "C0":
        return job_C0(m)
    if parts[0] == "world":
        return job_world(m, int(parts[1]), parts[2])
    if parts[0] == "read":
        wj = read_json(os.path.join(outdir, f"world-{parts[1]}-{parts[2]}.json"))["result"]
        return job_read(m, int(parts[1]), parts[2], wj)
    if parts[0] == "C2":
        return job_C2(m, parts[1])
    if parts[0] == "C5":
        return job_C5(m, parts[1])
    if parts[0] == "lone":
        return job_lone_grid(m, parts[1], float(parts[2]), float(parts[3]))
    if parts[0] == "C8":
        return job_C8(m, parts[1])
    if parts[0] == "C9":
        return job_C9(m, parts[1])
    if parts[0] == "C10":
        return job_C10(m, parts[1])
    if parts[0] == "C11":
        return job_C11(m, parts[1])
    if parts[0] == "C12":
        return job_C12(m, int(parts[1]) - 1, parts[2])
    if parts[0] == "step":
        if parts[1] == f"world{STEP_SEED}":
            src = read_json(os.path.join(outdir, f"world-{STEP_SEED}-{parts[2]}.json"))["result"]
            d = parts[2]
        elif parts[1] == "C12":
            src = read_json(os.path.join(outdir, f"C12-{parts[2]}-{parts[3]}.json"))["result"]
            d = parts[3]
        else:
            src = read_json(os.path.join(outdir, f"C10-{parts[2]}.json"))["result"]
            d = parts[2]
        traj = {k: [tuple(r) for r in v] for k, v in src["trajectory"].items()}
        return job_step(m, d, traj, src["landed"])
    raise ValueError(f"unknown job {jid!r}")


def worker_main(jid: str, outdir: str) -> int:
    t0, c0 = time.time(), time.process_time()
    rec = {"job": jid, "ok": False, "error": None, "result": None, "python": sys.version, "executable": sys.executable,
           "started": time.strftime("%Y-%m-%dT%H:%M:%S%z")}
    try:
        bad = check_pins()
        if bad and MINI:
            rec["unpinned"] = bad          # a wiring test only, never the run
        elif bad and not jid.startswith("selftest-"):   # the self-test's dummy jobs do not load the package
            raise RuntimeError("pinned blobs differ: " + "; ".join(bad))
        want = os.environ.get("OBELISK_FLOWTEST_DRIVER_BLOB")
        if want and blob_id(os.path.abspath(__file__)) != want:
            raise RuntimeError("the driver changed after the run started")
        rec["result"] = run_job(jid, outdir)
        extra = nonstdlib_modules()
        if extra:
            raise RuntimeError("modules from outside the standard library were loaded: " + "; ".join(extra))
        rec["ok"] = True
    except Exception:  # noqa: BLE001  (a job that raises is recorded, §5.6)
        rec["error"] = traceback.format_exc()
        print(rec["error"], file=sys.stderr)
    rec["wall_self"] = time.time() - t0
    rec["cpu_self"] = time.process_time() - c0
    tmp = os.path.join(outdir, f".{jid}.json.tmp")
    with open(tmp, "w") as fh:
        json.dump(rec, fh)
    os.replace(tmp, os.path.join(outdir, f"{jid}.json"))
    return 0 if rec["ok"] else 1


# ---- the orchestrator (§7.3) ------------------------------------------------------------


def ps_cpu(pids: list[int]) -> dict[int, float] | None:
    """CPU seconds so far of running processes (macOS ps 'time' column); None if ps failed."""
    if not pids:
        return {}
    try:
        txt = subprocess.run(["ps", "-o", "pid=,time=", "-p", ",".join(map(str, pids))], capture_output=True,
                             text=True, timeout=30).stdout
    except Exception:  # noqa: BLE001
        return None
    out = {}
    for line in txt.splitlines():
        parts = line.split()
        if len(parts) != 2:
            continue
        val = parts[1]
        days = 0
        if "-" in val:
            dd, val = val.split("-", 1)
            days = int(dd)
        secs = 0.0
        for piece in val.split(":"):
            secs = secs * 60.0 + float(piece)
        out[int(parts[0])] = days * 86400.0 + secs
    return out


class Orchestrator:
    def __init__(self, rundir: str, jobs: list[dict], workers: int = WORKERS, cpu_cap: float = CPU_CAP,
                 wall_cap: float = WALL_CAP):
        self.rundir, self.jobs, self.workers = rundir, jobs, workers
        self.cpu_cap, self.wall_cap = cpu_cap, wall_cap
        self.outdir = os.path.join(rundir, "out")
        self.logdir = os.path.join(rundir, "logs")
        os.makedirs(self.outdir, exist_ok=True)
        os.makedirs(self.logdir, exist_ok=True)
        self.state = {j["id"]: {"status": "pending"} for j in jobs}
        self.by_id = {j["id"]: j for j in jobs}
        self.running: dict[int, dict] = {}
        self.cpu_done = 0.0
        self.logfh = open(os.path.join(rundir, "run.log"), "a")
        self.driver_blob = blob_id(os.path.abspath(__file__))

    def log(self, msg: str) -> None:
        line = f"{time.strftime('%Y-%m-%dT%H:%M:%S%z')} {msg}"
        self.logfh.write(line + "\n")
        self.logfh.flush()

    def save(self) -> None:
        tmp = os.path.join(self.rundir, ".jobs.json.tmp")
        with open(tmp, "w") as fh:
            json.dump({"state": self.state, "cpu_done": self.cpu_done, "cpu_cap": self.cpu_cap,
                       "c10_clause": getattr(self, "c10_clause", None),
                       "wall_cap": self.wall_cap, "workers": self.workers,
                       "order": [j["id"] for j in self.jobs]}, fh, indent=1)
        os.replace(tmp, os.path.join(self.rundir, "jobs.json"))

    def start(self, job: dict) -> None:
        logf = open(os.path.join(self.logdir, f"{job['id']}.log"), "w")
        env = dict(os.environ, OBELISK_FLOWTEST_DRIVER_BLOB=self.driver_blob)
        proc = subprocess.Popen([INTERPRETER, os.path.abspath(__file__), "job", job["id"], "--out", self.outdir],
                                stdout=logf, stderr=subprocess.STDOUT, start_new_session=True, cwd=ROOT, env=env)
        self.running[proc.pid] = {"job": job, "proc": proc, "t0": time.time(), "logf": logf}
        self.state[job["id"]] = {"status": "running", "start": time.strftime("%Y-%m-%dT%H:%M:%S%z"), "pid": proc.pid}
        self.log(f"START {job['id']} pid {proc.pid}")

    def finish(self, pid: int, rusage, code: int, reason: str | None) -> None:
        info = self.running.pop(pid)
        info["logf"].close()
        jid = info["job"]["id"]
        cpu = rusage.ru_utime + rusage.ru_stime
        wall = time.time() - info["t0"]
        self.cpu_done += cpu
        if reason is not None:          # killed by timeout or cap: INCOMPLETE, output not used (§7.3)
            status = "INCOMPLETE"
        else:
            path = os.path.join(self.outdir, f"{jid}.json")
            ok = os.path.exists(path) and read_json(path).get("ok") is True
            status = "DONE" if (code == 0 and ok) else "FAIL"
            reason = None if status == "DONE" else (f"exit {code}" + ("" if os.path.exists(path) else ", no JSON"))
        st = self.state[jid]
        st.update({"status": status, "reason": reason, "wall": wall, "cpu": cpu, "exit": code,
                   "end": time.strftime("%Y-%m-%dT%H:%M:%S%z")})
        st.pop("pid", None)
        self.log(f"END {jid} {status}{' (' + reason + ')' if reason else ''} wall {wall:.1f} s cpu {cpu:.1f} s")

    def kill(self, pid: int, reason: str) -> None:
        try:
            os.killpg(pid, signal.SIGTERM)
        except ProcessLookupError:
            pass
        deadline = time.time() + 10
        while time.time() < deadline:
            r = os.wait4(pid, os.WNOHANG)
            if r[0] != 0:
                self.finish(pid, r[2], r[1], reason)
                return
            time.sleep(0.2)
        try:
            os.killpg(pid, signal.SIGKILL)
        except ProcessLookupError:
            pass
        _, code, ru = os.wait4(pid, 0)
        self.finish(pid, ru, code, reason)

    def reap(self) -> None:
        for pid in list(self.running):
            r = os.wait4(pid, os.WNOHANG)
            if r[0] != 0:
                self.finish(pid, r[2], r[1], None)

    def pick(self):
        """The next job: a ready reading first (§7.3), else the first job in queue order whose
        dependencies are done. Jobs whose dependency failed or was stopped are settled here."""
        for j in self.jobs:
            if self.state[j["id"]]["status"] != "pending":
                continue
            dep_states = [self.state[d]["status"] for d in j["deps"]]
            if "FAIL" in dep_states:
                self.state[j["id"]] = {"status": "FAIL", "reason": "dependency failed (error): " + ", ".join(j["deps"])}
                self.log(f"SKIP {j['id']} FAIL (dependency error)")
            elif "INCOMPLETE" in dep_states:
                self.state[j["id"]] = {"status": "INCOMPLETE", "reason": "dependency incomplete: " + ", ".join(j["deps"])}
                self.log(f"SKIP {j['id']} INCOMPLETE (dependency incomplete)")
        ready = [j for j in self.jobs if self.state[j["id"]]["status"] == "pending"
                 and all(self.state[d]["status"] == "DONE" for d in j["deps"])]
        for j in ready:
            if j.get("priority"):
                return j
        return ready[0] if ready else None

    def cpu_total(self) -> float:
        import resource
        live = ps_cpu(list(self.running))
        now = time.time()
        if live is None:
            live = {}
            self.log("WARN ps failed: running jobs counted at their wall time against the CPU cap")
        # A job ps did not report is counted at its wall time (an upper bound for one thread).
        running = sum(live.get(pid, now - info["t0"]) for pid, info in self.running.items())
        own = resource.getrusage(resource.RUSAGE_SELF)
        return self.cpu_done + running + own.ru_utime + own.ru_stime

    def run(self) -> dict:
        t_start = time.time()
        self.log(f"RUN start: {len(self.jobs)} jobs, {self.workers} workers, caps cpu {self.cpu_cap:.0f} s, "
                 f"wall {self.wall_cap:.0f} s; driver blob {self.driver_blob}; MINI={int(MINI)} seeds {list(SEEDS)} "
                 f"records {N_RECORDS} C2 {len(C2_H)}x{len(C2_D)} C7 {len(C7_H)}x{len(C7_D)} C8 {len(C8)}")
        capped = None
        last_save = 0.0
        while True:
            self.reap()
            now = time.time()
            cpu = self.cpu_total()
            if capped is None and (cpu >= self.cpu_cap or now - t_start >= self.wall_cap):
                capped = "cpu cap" if cpu >= self.cpu_cap else "wall cap"
                self.log(f"CAP reached ({capped}): cpu {cpu:.0f} s, wall {now - t_start:.0f} s; killing running jobs")
                for pid in list(self.running):
                    self.kill(pid, capped)
                for j in self.jobs:
                    if self.state[j["id"]]["status"] == "pending":
                        self.state[j["id"]] = {"status": "INCOMPLETE", "reason": f"not started ({capped})"}
                break
            for pid, info in list(self.running.items()):
                if now - info["t0"] > info["job"]["timeout"]:
                    self.log(f"TIMEOUT {info['job']['id']} after {now - info['t0']:.0f} s")
                    self.kill(pid, "timeout")
            while len(self.running) < self.workers:
                j = self.pick()
                if j is None:
                    break
                self.start(j)
            if not self.running and self.pick() is None:
                break
            if now - last_save > 30:
                self.save()
                last_save = now
                self.log(f"STATUS cpu {cpu:.0f} s wall {now - t_start:.0f} s running "
                         f"{','.join(i['job']['id'] for i in self.running.values())}")
            time.sleep(2.0)
        wall = time.time() - t_start
        cpu = self.cpu_total()
        self.state["_totals"] = {"wall": wall, "cpu": cpu, "capped": capped}
        self.save()
        self.log(f"RUN end: wall {wall:.0f} s, cpu {cpu:.0f} s, capped {capped}")
        return self.state


# ---- evaluation (§5) ------------------------------------------------------------------------


class Crit:
    def __init__(self, cid: str, stratum: str, kind: str):
        self.cid, self.stratum, self.kind = cid, stratum, kind
        self.n = 0
        self.viol: list = []
        self.failed: list[str] = []
        self.incomplete: list[str] = []
        self.coverage: str | None = None
        self.coverage_ok = True
        self.forced: str | None = None
        self.notes: list[str] = []
        self.expected: int | None = None   # frozen check count (grids, starts, worlds); None: data-dependent

    def expect(self, n: int) -> "Crit":
        self.expected = n
        return self

    def check(self, ok: bool, detail=None) -> None:
        self.n += 1
        if not ok:
            self.viol.append(detail)

    @property
    def verdict(self) -> str:
        if self.forced:
            return self.forced
        if self.failed or self.viol:
            return "FAIL"
        if self.incomplete or not self.coverage_ok:
            return "INCOMPLETE"
        if self.expected is not None and self.n != self.expected:
            return "FAIL"          # every job ran, yet the frozen number of checks was not made: a driver defect
        if self.n == 0:
            return "INCOMPLETE"    # no evidence (a data-dependent stratum that never occurred)
        return "PASS"

    def row(self) -> dict:
        return {"criterion": self.cid, "stratum": self.stratum, "kind": self.kind, "verdict": self.verdict,
                "checked": self.n, "expected": self.expected, "violations": len(self.viol), "violation_detail": self.viol[:20],
                "failed_jobs": self.failed, "incomplete_jobs": self.incomplete, "coverage": self.coverage,
                "notes": self.notes}


class Evaluator:
    def __init__(self, outdir: str, state: dict | None, clause: str | None = None):
        self.outdir, self.state = outdir, state or {}
        self.clause = clause          # §12.2 authority rule: "iiprime" or "v2" (None: v2, the default)
        self.crits: list[Crit] = []
        self.recorded: dict = {"bound_exhausted_jobs": {}}

    def job(self, jid: str):
        """(status, result): DONE with its result, FAIL, or INCOMPLETE (stopped, not run, or missing)."""
        path = os.path.join(self.outdir, f"{jid}.json")
        st = self.state.get(jid, {}).get("status") if self.state else None
        if st in ("FAIL", "INCOMPLETE"):
            return st, None
        if not os.path.exists(path):
            return ("INCOMPLETE" if st in (None, "pending", "running", "DONE") else st), None
        rec = read_json(path)
        if not rec.get("ok"):
            return "FAIL", None
        res = rec["result"]
        if isinstance(res, dict) and res.get("bound_exhausted_total", 0):
            # §12.2: a run whose step bound was exhausted breaches §2.4; its job's criteria FAIL.
            self.recorded["bound_exhausted_jobs"][jid] = res["bound_exhausted_total"]
            return "FAIL", None
        parent = self.parent_of(jid)
        if parent is not None and self.job(parent)[0] == "FAIL":
            # A step-level check of a breached (or failed) run feeds nothing (driver review v4, F1).
            return "FAIL", None
        return "DONE", res

    @staticmethod
    def parent_of(jid: str) -> str | None:
        """The run a step-level job reads (step-world101-d -> world-101-d, step-C12-k-d, step-C10-d)."""
        for j in job_table():
            if j["id"] == jid and j["deps"]:
                return j["deps"][0]
        return None

    def raw(self, jid: str):
        """A job's recorded result whatever its status (for reported quantities only, never criteria)."""
        path = os.path.join(self.outdir, f"{jid}.json")
        if not os.path.exists(path):
            return None
        rec = read_json(path)
        return rec.get("result") if rec.get("ok") else None

    def use(self, crit: Crit, jid: str):
        st, res = self.job(jid)
        if st == "FAIL":
            crit.failed.append(jid)
        elif st == "INCOMPLETE":
            crit.incomplete.append(jid)
        return res

    def new(self, cid: str, stratum: str, kind: str) -> Crit:
        c = Crit(cid, stratum, kind)
        self.crits.append(c)
        return c

    # -- worlds, readings, step checks ----------------------------------------------------

    def window_strata(self, wj: dict, rd: dict, d: str) -> list[dict]:
        m = self.m
        out = []
        for w in range(len(wj["configurations"]) - 1):
            conf = wj["configurations"][w]
            unl = [m.Place(c["x"], c["y"], c["height"]) for c in conf if c["departure"] > m.F.LAND_TOL]
            ent = rd["forward"][w]["rules"][d]
            (l0, u0), (l1, u1) = ent["bracket"]["start"], ent["bracket"]["end"]
            eps = 0.5 * (u0 - l0) + 0.5 * (u1 - l1) + EPS_FLOOR
            moved = rd["forward"][w]["planted_sign"][d] == 1
            l1_on, l2_given = wj["l1"][w] == 1, wj["l2"][w] is not None
            fm = l1_on and l2_given and moved
            out.append({"w": w, "eps": eps, "rise": ent["end_gap"] - ent["start_gap"],
                        "interacting": interacting(m, unl), "forward_moved": fm,
                        "resolved": fm and abs(ent["start_gap"] - ent["end_gap"]) > eps,
                        "still": l1_on and l2_given and not moved})
        return out

    def eps_of(self, ent: dict) -> float:
        (l0, u0), (l1, u1) = ent["bracket"]["start"], ent["bracket"]["end"]
        return 0.5 * (u0 - l0) + 0.5 * (u1 - l1) + EPS_FLOOR

    def evaluate(self) -> dict:
        self.m = load_package()
        m = self.m
        N = m.N
        rec = self.recorded
        # C0
        for d in DR:
            c = self.new("C0", d, "F").expect(len(SEEDS))
            res = self.use(c, "C0")
            if res is not None:
                for row in res[d]:
                    c.check(row["equal"], {"seed": row["seed"]})
        # worlds and readings, per driving drawing
        rec["worlds"] = {}
        for d in DR:
            names = ("C1 interacting", "C1 lone-only", "C13", "R1", "R2", "R3", "R4", "R4b", "R5")
            kinds = {"C1 interacting": "O", "C1 lone-only": "O", "C13": "O/F", "R1": "R", "R2": "R", "R3": "R",
                     "R4": "R", "R4b": "R", "R5": "R"}
            cs = {n: self.new(n.split()[0], d + ("/" + n.split()[1] if " " in n else ""), kinds[n]) for n in names}
            names_n = len(N.ADMISSIBLE)
            cs["R4"].expect(len(SEEDS) * len(DR) * names_n * 2)
            cs["R4b"].expect(len(SEEDS) * len(DR) * names_n)
            counts = {"interacting_windows": 0, "lone_windows": 0, "resolved": 0, "below_resolution": 0, "still": 0,
                      "rises_above_0": 0, "max_rise": None, "max_rise_eps": None,
                      "nondriving_fell_resolved": {dd: [0, 0] for dd in DR if dd != d},
                      "nondriving_fell_resolved_interacting": {dd: [0, 0] for dd in DR if dd != d}}
            per_world = []
            for seed in SEEDS:
                wid, rid = f"world-{seed}-{d}", f"read-{seed}-{d}"
                wst, wj = self.job(wid)
                rst, rd = self.job(rid)
                for c in cs.values():
                    for jid, st in ((wid, wst), (rid, rst)):
                        if st == "FAIL":
                            c.failed.append(jid)
                        elif st == "INCOMPLETE":
                            c.incomplete.append(jid)
                if wj is None or rd is None:
                    continue
                guard_ok = (wj["guard_i"]["ok"] and rd["guard_ii"]["ok"] and not rd["rebuild_problems"]
                            and wj.get("intervals_run") == len(wj["moments"]) - 1)   # the wrapper saw every interval
                if not guard_ok:   # a guard failure makes the world's criteria FAIL (§4.1)
                    for c in cs.values():
                        c.failed.append(f"{wid} (guard)")
                strata = self.window_strata(wj, rd, d)
                scale = wj["scale"]
                for s in strata:
                    w = s["w"]
                    fwd, rev = rd["forward"][w], rd["reversed"][w]
                    ent = fwd["rules"][d]
                    # C1 (windows)
                    key = "C1 interacting" if s["interacting"] else "C1 lone-only"
                    cs[key].check(s["rise"] <= s["eps"], {"seed": seed, "w": w, "rise": s["rise"], "eps": s["eps"]})
                    counts["interacting_windows" if s["interacting"] else "lone_windows"] += 1
                    if s["rise"] > 0.0:
                        counts["rises_above_0"] += 1
                    if counts["max_rise"] is None or s["rise"] > counts["max_rise"]:
                        counts["max_rise"] = s["rise"]
                        counts["max_rise_eps"] = s["rise"] / s["eps"]
                    # R1
                    if s["resolved"]:
                        counts["resolved"] += 1
                        for name in N.ADMISSIBLE:
                            r = ent["state_law"][name]
                            cs["R1"].check(r["status"] == "reading" and r["l3"] is not None and r["l3"] > 0.0,
                                           {"seed": seed, "w": w, "name": name, "status": r["status"], "l3": r["l3"]})
                            rr = rev["rules"][d]["state_law"][name]
                            cs["R2"].check(rr["l3"] is not None and rr["l3"] < 0.0,
                                           {"seed": seed, "w": w, "name": name, "l3": rr["l3"]})
                        for dd in DR:
                            if dd == d:
                                continue
                            e2 = fwd["rules"][dd]
                            fell = e2["end_gap"] < e2["start_gap"]
                            counts["nondriving_fell_resolved"][dd][0] += fell
                            counts["nondriving_fell_resolved"][dd][1] += 1
                            if s["interacting"]:
                                counts["nondriving_fell_resolved_interacting"][dd][0] += fell
                                counts["nondriving_fell_resolved_interacting"][dd][1] += 1
                            else:   # C13: resolved lone-only windows, each non-driving drawing by its own ε
                                cs["C13"].check(e2["end_gap"] - e2["start_gap"] <= self.eps_of(e2),
                                                {"seed": seed, "w": w, "drawing": dd,
                                                 "rise": e2["end_gap"] - e2["start_gap"], "eps": self.eps_of(e2)})
                    elif s["forward_moved"]:
                        counts["below_resolution"] += 1
                        for name in N.ADMISSIBLE:
                            r = ent["state_law"][name]
                            cs["R1"].check(not (r["l3"] is not None and r["l3"] < -s["eps"] / scale),
                                           {"seed": seed, "w": w, "name": name, "below_resolution": True, "l3": r["l3"]})
                    # R3
                    if s["still"]:
                        counts["still"] += 1
                        for dd in DR:
                            for name in N.ADMISSIBLE:
                                r = fwd["rules"][dd]["state_law"][name]
                                cs["R3"].check(r["raw_change"] == 0.0 and r["l3"] == 0.0 and r["numeric_zero"] is True,
                                               {"seed": seed, "w": w, "drawing": dd, "name": name})
                    # R5
                    for dd in DR:
                        e2 = fwd["rules"][dd]
                        cs["R5"].check(abs(e2["start_gap"] - rd["drawn_gap"][dd][w]) <= 1e-12
                                       and abs(e2["end_gap"] - rd["drawn_gap"][dd][w + 1]) <= 1e-12,
                                       {"seed": seed, "w": w, "drawing": dd, "what": "gap vs drawn_gap",
                                        "diff": [e2["start_gap"] - rd["drawn_gap"][dd][w],
                                                 e2["end_gap"] - rd["drawn_gap"][dd][w + 1]]})
                        for name, fn in N.ADMISSIBLE.items():
                            r = e2["state_law"][name]
                            if r["l3"] is None:
                                continue
                            exp = fn(e2["start_gap"] - e2["end_gap"], scale)
                            ok = abs(r["l3"] - exp) <= 1e-15 * abs(exp) if exp != 0.0 else r["l3"] == 0.0
                            vexp = wj["l2"][w] * r["l3"]
                            ok_v = abs(r["v"] - vexp) <= 1e-15 * abs(vexp) if vexp != 0.0 else r["v"] == 0.0
                            cs["R5"].check(ok and ok_v, {"seed": seed, "w": w, "drawing": dd, "name": name,
                                                         "what": "l3/v", "l3": r["l3"], "l3_expected": exp})
                # R4, R4b
                for dd in DR:
                    for name in N.ADMISSIBLE:
                        a = rd["forward"][INOPERATIVE]["rules"][dd]["state_law"][name]
                        b = rd["forward"][UNSIGNED]["rules"][dd]["state_law"][name]
                        cs["R4"].check(a["status"] == "inoperative" and a["l3"] is None,
                                       {"seed": seed, "w": INOPERATIVE, "drawing": dd, "status": a["status"]})
                        cs["R4"].check(b["status"] == "unsigned" and b["l3"] is None,
                                       {"seed": seed, "w": UNSIGNED, "drawing": dd, "status": b["status"]})
                        c4 = rd["r4b"]["rules"][dd]["state_law"][name]
                        cs["R4b"].check(c4["status"] == "contradictory" and c4["l3"] is None,
                                        {"seed": seed, "drawing": dd, "status": c4["status"]})
                per_world.append(self.world_record(wj, rd, d))
            # C1 step-level
            int_steps = 0
            step_ids = [f"step-world{STEP_SEED}-{d}"] + [f"step-C12-{k + 1}-{d}" for k in range(len(C12_STARTS))] + [f"step-C10-{d}"]
            step_counts = {}
            for sid in step_ids:
                st, res = self.job(sid)
                for key in ("C1 interacting", "C1 lone-only"):
                    if st == "FAIL":
                        cs[key].failed.append(sid)
                    elif st == "INCOMPLETE":
                        cs[key].incomplete.append(sid)
                if res is None:
                    continue
                rows = res["rows"]
                n_int = 0
                mx = None
                for a, b in zip(rows, rows[1:]):
                    rise = b[1] - a[1]
                    eps = 0.5 * (a[3] - a[2]) + 0.5 * (b[3] - b[2]) + EPS_FLOOR
                    key = "C1 interacting" if a[4] else "C1 lone-only"
                    cs[key].check(rise <= eps, {"job": sid, "t": a[0], "rise": rise, "eps": eps})
                    if a[4]:
                        n_int += 1
                    if mx is None or rise > mx[0]:
                        mx = (rise, rise / eps)
                int_steps += n_int
                step_counts[sid] = {"steps": len(rows) - 1, "interacting_steps": n_int,
                                    "max_rise": mx[0] if mx else None, "max_rise_eps": mx[1] if mx else None}
            ci = cs["C1 interacting"]
            ci.coverage = f"{counts['interacting_windows']} interacting windows (need >= 8) or {int_steps} interacting steps (need >= 100)"
            ci.coverage_ok = counts["interacting_windows"] >= 8 or int_steps >= 100
            cs["C1 lone-only"].coverage = f"{counts['lone_windows']} lone-only windows"
            cs["R1"].coverage = f"{counts['resolved']} resolved windows (need >= 10)"
            cs["R1"].coverage_ok = counts["resolved"] >= 10
            cs["R2"].coverage = cs["R1"].coverage
            cs["R2"].coverage_ok = cs["R1"].coverage_ok
            cs["R3"].coverage = f"{counts['still']} still windows (need >= 3)"
            cs["R3"].coverage_ok = counts["still"] >= 3
            rec["worlds"][d] = {"counts": counts, "step_level": step_counts, "per_world": per_world}
        self.lone()
        self.pairs()
        self.carry()
        self.coincidences()
        rows = [c.row() for c in self.crits]
        verdicts = [r["verdict"] for r in rows]
        overall = "no" if "FAIL" in verdicts else ("yes" if all(v == "PASS" for v in verdicts) else "not established")
        return {"overall": overall, "criteria": rows, "recorded": rec}

    def carry(self) -> None:
        """§12.1: C0, C11-tent and C11-sector recomputed on the v4 blobs, compared with v3's JSON on
        `result`, `ok` and `error`; the v4 result is the one evaluated either way."""
        out = {}
        for jid in CARRY:
            p4, p3 = os.path.join(self.outdir, f"{jid}.json"), os.path.join(V3_OUT, f"{jid}.json")
            if not (os.path.exists(p4) and os.path.exists(p3)):
                out[jid] = "not compared (missing)"
                continue
            a, b = read_json(p4), read_json(p3)
            same = all(a.get(k) == b.get(k) for k in ("result", "ok", "error"))
            out[jid] = "carried, bit-identical on v4" if same else "differs from v3: v4 result used, job counts as affected"
        self.recorded["carry_check"] = out

    def coincidences(self) -> None:
        """§12.2: configurations in which two cells cover each other, from every multi-cell run."""
        found = {}
        for j in job_table():
            jid = j["id"]
            if not (jid.startswith("world-") or jid.startswith("C10-") or jid.startswith("C12-")):
                continue
            res = self.raw(jid)   # breached runs are reported too (driver review v4, F1)
            if res is not None:
                found[jid] = res.get("coincident", "not recorded")
        self.recorded["coincident_coverage_off_surface"] = {k: v["off_surface"] for k, v in found.items()
                                                            if isinstance(v, dict) and v.get("off_surface")}
        self.recorded["coincident_coverage_one_landed"] = {k: v["one_landed"] for k, v in found.items()
                                                           if isinstance(v, dict) and v.get("one_landed")}
        self.recorded["coincident_coverage_both_landed_count"] = {k: v["both_landed"] for k, v in found.items()
                                                                  if isinstance(v, dict) and v.get("both_landed")}
        self.recorded["coincident_coverage_checked"] = len(found)

    def world_record(self, wj: dict, rd: dict, d: str) -> dict:
        """§4.3 / §5.5 recorded quantities for one world."""
        m = self.m
        last = wj["configurations"][-1]
        az = [c["azimuth"] for c in last]
        seps = [math.degrees(abs(wrap_pi(az[i] - az[j]))) for i in range(len(az)) for j in range(i + 1, len(az))]
        covered_any = False
        for conf in wj["configurations"]:
            places = [m.Place(c["x"], c["y"], c["height"]) for c in conf if c["departure"] > m.F.LAND_TOL]
            if len(m.R.essential(places, d)) < len(places):
                covered_any = True
                break
        splits = []
        for s in rd["splits"]:
            tot = s["gained"] + s["lost"]
            splits.append(dict(s, gained_share=(s["gained"] / tot if tot > 0 else None),
                               grid_inadequate=s["consistency_gap"] > 0.05 * abs(s["net_from_gaps"])))
        return {"seed": wj["seed"], "landed": wj["landed"],
                "landing_heights": {c["label"]: c["height"] for c in last if c["departure"] <= m.F.LAND_TOL},
                "end_separations_deg": seps, "cluster_within_5deg": any(s < 5.0 for s in seps),
                "covered_cell_occurs": covered_any, "scale": wj["scale"], "splits": splits,
                "guard_i": wj["guard_i"], "guard_ii": rd["guard_ii"], "law_status": rd["law_status"],
                "interior_share_first_last": [rd["forward"][0].get("interior_share", {}).get("start"),
                                              rd["forward"][-1].get("interior_share", {}).get("end")]}

    # -- lone cells ---------------------------------------------------------------------

    def lone(self) -> None:
        rec = self.recorded
        rec["lone"] = {}
        c7_runs, c6_status = {}, {}
        for d in DR:
            # C2
            c = self.new("C2", d, "O (sector s > sqrt 2) / F").expect(len(C2_H) * len(C2_D))
            res = self.use(c, f"C2-{d}")
            if res is not None:
                n_big = 0
                for row in res["rows"]:
                    gx, gy, gh = row["g"]
                    c.check(gx > 1e-9 and gh > 1e-9, {"h": row["h"], "d": row["d"], "g": row["g"]})
                    n_big += row["s"] > SQRT2
                c.notes.append(f"{n_big} starts with s > sqrt 2 (protocol: 43)")
            # lone runs: C3, C4 over C6-C8; C5 landing part over the C7 runs at 0.005
            n_lone = 2 * len(C7_H) * len(C7_D) + len(C8)
            c3 = self.new("C3", d, "O (sector s > sqrt 2) / F").expect(n_lone)
            c4 = self.new("C4", d, "F").expect(n_lone)
            c5 = self.new("C5", d, "F").expect(len(C5_H) + (1 if d == "tent" else 0) + len(C7_H) * len(C7_D))
            c6 = self.new("C6", d, "F (numerics)").expect(len(C7_H) * len(C7_D))
            runs = {STEP_LONE: {}, STEP_HALF: {}}
            for step in (STEP_LONE, STEP_HALF):
                for h in C7_H:
                    jid = f"lone-{d}-{step}-{h}"
                    targets = [c3, c4, c6] + ([c5] if step == STEP_LONE else [])
                    st, res = self.job(jid)
                    for t in targets:
                        if st == "FAIL":
                            t.failed.append(jid)
                        elif st == "INCOMPLETE":
                            t.incomplete.append(jid)
                    if res is None:
                        continue
                    for r in res["runs"]:
                        runs[step][(h, r["d"])] = r
            st, c8 = self.job(f"C8-{d}")
            for t in (c3, c4):
                if st == "FAIL":
                    t.failed.append(f"C8-{d}")
                elif st == "INCOMPLETE":
                    t.incomplete.append(f"C8-{d}")
            allruns = list(runs[STEP_LONE].values()) + list(runs[STEP_HALF].values()) + (c8["runs"] if c8 else [])
            for r in allruns:
                c3.check(r["max_rise_h"] <= 1e-12 and r["max_rise_d"] <= 1e-12 and r["land_h"] <= r["h0"],
                         {"r0": r["r0"], "h0": r["h0"], "max_rise_h": r["max_rise_h"], "max_rise_d": r["max_rise_d"]})
                c4.check(r["max_daz"] <= 1e-12, {"r0": r["r0"], "h0": r["h0"], "max_daz": r["max_daz"]})
            # C5
            r5 = self.use(c5, f"C5-{d}")
            if r5 is not None:
                for row in r5["ratios"]:
                    c5.check(abs(row["ratio"] / math.sqrt(10.0) - 1.0) <= 0.005, {"h": row["h"], "ratio": row["ratio"]})
                for row in r5["asymptote"]:
                    if row["checked"]:
                        c5.check(abs(row["ratio"] - 1.0) <= 0.01, {"h": row["h"], "asymptote_ratio": row["ratio"]})
            for r in runs[STEP_LONE].values():
                c5.check(r["status"] == "landed" and math.isfinite(r["time"]),
                         {"r0": r["r0"], "h0": r["h0"], "status": r["status"]})
            # C6
            for key, a in runs[STEP_LONE].items():
                b = runs[STEP_HALF].get(key)
                if b is None:
                    continue
                ok = (a["status"] == "landed" and b["status"] == "landed"
                      and abs(a["land_h"] - b["land_h"]) <= 1e-3
                      and abs(a["time"] - b["time"]) / min(a["time"], b["time"]) <= 2e-3)
                c6.check(ok, {"h": key[0], "d": key[1], "dh": a["land_h"] - b["land_h"], "t": [a["time"], b["time"]]})
            c6_status[d] = c6
            c7_runs[d] = runs[STEP_LONE]
            # C7 (b), (c), (d)
            for part in ("b", "c", "d"):
                c7 = self.new(f"C7({part})", d, "O").expect(
                    {"b": len(C7_H) * (len(C7_D) - 1), "c": len(C7_H), "d": len(C7_H) * len(C7_D)}[part])
                for step_h in C7_H:
                    self.use(c7, f"lone-{d}-{STEP_LONE}-{step_h}")
                for h in C7_H:
                    row = [runs[STEP_LONE].get((h, dep)) for dep in C7_D]
                    if any(r is None for r in row):
                        continue
                    if part == "b":
                        for a, b in zip(row, row[1:]):
                            c7.check(b["land_h"] <= a["land_h"] + 1e-3, {"h": h, "d": [a["d"], b["d"]],
                                                                         "land_h": [a["land_h"], b["land_h"]]})
                    elif part == "c":
                        rim = [r["land_h"] <= RIM for r in row]
                        first = rim.index(True) if True in rim else len(rim)
                        c7.check(all(rim[first:]), {"h": h, "rim": rim})
                    else:
                        for r in row:   # on the surface (landed, departure <= land_tol), never at the apex (h < h_max)
                            c7.check(r["status"] == "landed" and r["end"][4] <= 1e-9 and r["land_h"] < 0.999,
                                     {"h": h, "d": r["d"], "status": r["status"], "end": r["end"]})
                self.c7_gate(c7, c6, d)
            # C8
            c = self.new("C8", d, "F (regression)").expect(len(C8))
            res = self.use(c, f"C8-{d}")
            if res is not None:
                for r in res["runs"]:
                    exp = r["expected"]
                    ok = (r["land_h"] <= RIM) if exp is None else abs(r["land_h"] - exp) <= 1.5e-3
                    c.check(ok, {"r": r["r0"], "h": r["h0"], "land_h": r["land_h"], "expected": exp or "rim"})
            # C9
            c = self.new("C9", d, "F").expect(len(C9_STARTS))
            res = self.use(c, f"C9-{d}")
            if res is not None:
                for r in res["rows"]:
                    reached = r["status"] == "time" and abs(r["time"] - C9_TIME) <= 1e-9   # not a max_steps stop
                    c.check(reached and r["landed"] is None and r["strictly_decreasing"] and r["path_distance"] <= 1e-3,
                            {"r": r["r"], "h": r["h"], "status": r["status"], "time": r["time"], "landed": r["landed"],
                             "decreasing": r["strictly_decreasing"], "path_distance": r["path_distance"]})
                c.notes.append("status/time: " + ", ".join(f"{r['status']} {r['time']:.6g}" for r in res["rows"]))
            rec["lone"][d] = {
                "c7_landing": {f"{h},{dep}": [r["land_h"], r["time"]] for (h, dep), r in sorted(runs[STEP_LONE].items())},
                "c6_landing_0.0025": {f"{h},{dep}": [r["land_h"], r["time"]] for (h, dep), r in sorted(runs[STEP_HALF].items())},
                "c8": [[r["r0"], r["h0"], r["land_h"], r["expected"]] for r in (c8["runs"] if c8 else [])],
                "c5": r5}
        # C7 (a), across drawings
        for pair in (("sector", "tent"), ("tent", "sweep")):
            hi, lo = pair
            c = self.new("C7(a)", f"{hi} >= {lo}", "O").expect(len(C7_H) * len(C7_D))
            for d in pair:
                for h in C7_H:
                    self.use(c, f"lone-{d}-{STEP_LONE}-{h}")
            n_rim_all = 0
            for key in c7_runs["tent"]:
                if key in c7_runs[hi] and key in c7_runs[lo]:
                    c.check(c7_runs[hi][key]["land_h"] >= c7_runs[lo][key]["land_h"] - 1e-3,
                            {"h": key[0], "d": key[1], hi: c7_runs[hi][key]["land_h"], lo: c7_runs[lo][key]["land_h"]})
            for key in c7_runs["tent"]:
                if all(key in c7_runs[dd] and c7_runs[dd][key]["land_h"] <= RIM for dd in DR):
                    n_rim_all += 1
            c.notes.append(f"{n_rim_all} starts land on the rim under all three drawings (pass trivially)")
            for d in pair:
                if d in c6_status:
                    self.c7_gate(c, c6_status[d], d)

    def c7_gate(self, c7: Crit, c6: Crit, d: str) -> None:
        """§5.3 C6: a drawing failing C6 has C7 INCOMPLETE (numerically inadequate), not FAIL."""
        if c6.verdict == "PASS":
            return
        if c7.failed:
            c7.forced = "FAIL"
            c7.notes.append(f"C6 {d} is {c6.verdict}; C7 jobs errored")
        else:
            c7.forced = "INCOMPLETE"
            c7.notes.append(f"C6 {d} is {c6.verdict}: C7 marked INCOMPLETE (numerically inadequate or not established)")

    # -- pairs and the tucked cell -----------------------------------------------------------

    def pairs(self) -> None:
        rec = self.recorded
        rec["pairs"] = {}
        for d in DR:
            # C10 (§5.3 with §12.2): first clause; replay match; horizon; second clause per the authority rule
            c = self.new("C10", d, "F")
            res = self.use(c, f"C10-{d}")
            if res is None and self.raw(f"C10-{d}") is not None:
                res_raw = self.raw(f"C10-{d}")   # breached: criteria FAIL by the job; quantities still reported
                c.notes.append("job FAIL (bound_exhausted); reported quantities from its recorded result")
            else:
                res_raw = None
            c10rec = None
            src = res if res is not None else res_raw
            chk = c.check if res is not None else (lambda *args, **kw: None)   # criteria only on a valid job
            if src is not None:
                res = src
                rows = res["rows"]
                chk(len(rows) > 0, {"what": "the run has steps"})
                chk(res["replay_ok"], {"what": "replay matches flow.run bit for bit", "match": res["replay_match"]})
                for r in rows:
                    if r["robust_start"] and r["robust_mid"]:
                        chk(not r["p_moved"], {"clause": "first", "i": r["i"], "t": r["t"]})
                    chk(not r["exhausted"], {"what": "bound_exhausted on this step", "i": r["i"]})
                reached = res["status"] == "landed" or (res["status"] == "time" and abs(res["time"] - C10_TIME) <= 1e-9)
                chk(reached, {"status": res["status"], "time": res["time"], "what": "run reached max_time"})
                # (ii'): on every step while p is not landed, p moves iff uncovered in the driving configuration
                iip = [r for r in rows if not r["p_landed_start"] and r["p_moved"] != (not r["covered_drive"])]
                iip_ok = len(rows) > 0 and not iip
                # v2's clause as v3 read it: coverage (membership in o's region) at step starts, one-step window
                mv = next((r["i"] for r in rows if r["p_moved"]), None)
                un = next((r["i"] for r in rows if not r["member_start"]), None)
                last = len(rows) - 1
                if mv is None and un is None:
                    v2_ok = True
                elif mv is None:
                    v2_ok = un + 1 > last
                elif un is None:
                    v2_ok = False
                else:
                    v2_ok = abs(mv - un) <= 1
                scored = self.clause or "v2"
                if scored == "iiprime":
                    for r in iip:
                        chk(False, {"clause": "ii'", "i": r["i"], "t": r["t"], "p_moved": r["p_moved"],
                                        "covered_drive": r["covered_drive"], "euler": r["euler"]})
                    chk(len(rows) > 0, {"clause": "ii'", "what": "at least one step"})
                else:
                    chk(v2_ok, {"clause": "v2", "first_move_step": mv, "first_uncovered_step": un})
                stall, longest = 0, 0
                for r in rows:
                    stall = stall + 1 if (not r["covered_start"] and r["covered_drive"]) else 0
                    longest = max(longest, stall)
                un_c = next((r["i"] for r in rows if not r["covered_start"]), None)
                c10rec = {"scored_clause": scored, "iiprime_verdict": "PASS" if iip_ok else "FAIL",
                          "iiprime_violations": len(iip), "v2_clause_verdict": "PASS" if v2_ok else "FAIL",
                          "first_move_step": mv, "first_uncovered_step_member": un, "first_uncovered_step_covered": un_c,
                          "uncovering_time": rows[un_c]["t"] if un_c is not None else None,
                          "release_lag": (mv - un_c) if (mv is not None and un_c is not None) else None,
                          "longest_start_uncovered_drive_covered": longest,
                          "start_uncovered_drive_covered_steps": sum(1 for r in rows if not r["covered_start"] and r["covered_drive"]),
                          "euler_steps": sum(r["euler"] for r in rows), "shortened_steps": sum(r["shortenings"] > 0 for r in rows),
                          "steps": len(rows), "status": res["status"], "replay_ok": res["replay_ok"],
                          "coincident": res["coincident"]}
                c.notes.append(f"scored clause: {'(ii′)' if scored == 'iiprime' else 'v2'}; (ii′) {c10rec['iiprime_verdict']}, "
                               f"v2 clause {c10rec['v2_clause_verdict']}; status {res['status']} at t = {res['time']:.6g}")
            # C11
            c = self.new("C11", d, "O").expect(2 * len(C11_ANGLES) * len(C11_PLACES) * (len(C11_PLACES) - 1) // 2)
            res = self.use(c, f"C11-{d}")
            c11rec = None
            if res is not None:
                kinds = {"overlap_uncovered": 0, "covered": 0, "apart": 0}
                for r in res["rows"]:
                    kinds[r["kind"]] += 1
                    for cell in r["cells"]:
                        if cell["covered"]:
                            c.check(tuple(cell["g_default"]) == (0.0, 0.0, 0.0) and tuple(cell["g_fine"]) == (0.0, 0.0, 0.0),
                                    {"case": [r["first"], r["second"], r["angle"]], "covered": True})
                        else:
                            c.check(cell["toward_default"] >= -max(1e-6, 3.0 * cell["noise"]),
                                    {"case": [r["first"], r["second"], r["angle"]], "toward": cell["toward_default"],
                                     "noise": cell["noise"]})
                exp = C11_COVERAGE[d]
                c.coverage = f"overlapping-uncovered / covered = {kinds['overlap_uncovered']} / {kinds['covered']} (geo2.py: {exp[0]} / {exp[1]}); apart {kinds['apart']}"
                c11rec = kinds
            # C12
            parts = {p: self.new(f"C12({p})", d, "O").expect(len(C12_STARTS)) for p in ("a", "b", "c")}
            c12rec = []
            for k in range(len(C12_STARTS)):
                jid = f"C12-{k + 1}-{d}"
                res = None
                for p in parts.values():
                    res = self.use(p, jid)
                if res is None:
                    continue
                i0, f = res["initial"], res["final"]
                # "until both land or max_time = 12": a max_steps stop fails every part it feeds
                reached = res["status"] == "landed" or (res["status"] == "time" and abs(res["time"] - C12_TIME) <= 1e-9)
                st = {"status": res["status"], "time": res["time"]}
                parts["a"].check(reached and res["max_increase"] <= 1e-6, dict(st, start=k + 1, max_increase_deg=res["max_increase"]))
                parts["b"].check(reached and f <= i0 - 1e-3, dict(st, start=k + 1, initial=i0, final=f))
                parts["c"].check(reached and f >= 0.5 * i0, dict(st, start=k + 1, initial=i0, final=f))
                for p in parts.values():
                    p.notes.append(f"start {k + 1}: {res['status']} at t = {res['time']:.6g}")
                c12rec.append({"start": k + 1, "initial": i0, "final": f, "drift": i0 - f, "status": res["status"],
                               "time": res["time"], "landed": res["landed"]})
            rec["pairs"][d] = {"C10": c10rec, "C11_kinds": c11rec, "C12": c12rec}


def write_criteria(rundir: str, outdir: str, state: dict | None, clause: str | None = None) -> dict:
    ev = Evaluator(outdir, state, clause).evaluate()
    ev["c10_scored_clause"] = clause or "v2"
    with open(os.path.join(rundir, "criteria.json"), "w") as fh:
        json.dump(ev, fh, indent=1)
    lines = [f"# Criteria (generated by run_protocol.py evaluate)", "",
             f"**Overall answer (§5.6): {ev['overall']}**", "",
             f"C10's second clause scored: {'(ii′) (Will' + chr(39) + 's word recorded before the rerun)' if ev['c10_scored_clause'] == 'iiprime' else 'v2' + chr(39) + 's clause (§12.2 authority rule)'}; carry check: {json.dumps(ev['recorded'].get('carry_check'))}", "",
             "| criterion | stratum | kind | verdict | checked | violations | coverage / notes | failed / incomplete jobs |",
             "|---|---|---|---|---:|---:|---|---|"]
    for r in ev["criteria"]:
        notes = "; ".join(([r["coverage"]] if r["coverage"] else []) + r["notes"])
        jobs = ", ".join(r["failed_jobs"] + [f"{j} (incomplete)" for j in r["incomplete_jobs"]])
        lines.append(f"| {r['criterion']} | {r['stratum']} | {r['kind']} | **{r['verdict']}** | {r['checked']} | "
                     f"{r['violations']} | {notes} | {jobs} |")
    with open(os.path.join(rundir, "criteria.md"), "w") as fh:
        fh.write("\n".join(lines) + "\n")
    return ev


# ---- self-test and smoke ------------------------------------------------------------------------


def selftest() -> int:
    """Bad inputs handled as the protocol says (driver-review item): wrong blob id, a job that
    raises, a timeout, a dependency on a failed job, the CPU cap. Writes into a scratch folder."""
    import tempfile
    ok = True
    wrong = dict(PINS, **{"flow.py": "000000000000"})
    bad = check_pins(wrong)
    print("wrong blob id ->", bad)
    ok &= any(b.startswith("flow.py: blob") and b.endswith("!= pinned 000000000000") for b in bad)
    rc = subprocess.run([INTERPRETER, os.path.abspath(__file__), "run", "--pins-test-wrong"], capture_output=True, text=True)
    print("run with a wrong pin -> exit", rc.returncode, rc.stdout.strip().splitlines()[-1:] if rc.stdout else rc.stderr[-200:])
    ok &= rc.returncode == 2
    tmp = tempfile.mkdtemp(prefix="flowtest-selftest-")
    jobs = [{"id": "selftest-ok", "kind": "other", "deps": [], "timeout": 60},
            {"id": "selftest-raise", "kind": "other", "deps": [], "timeout": 60},
            {"id": "selftest-sleep", "kind": "other", "deps": [], "timeout": 3},
            {"id": "selftest-okdep", "kind": "other", "deps": ["selftest-raise"], "timeout": 60},
            {"id": "selftest-okafter", "kind": "other", "deps": ["selftest-sleep"], "timeout": 60}]
    st = Orchestrator(tmp, jobs, workers=2).run()
    got = {k: v["status"] for k, v in st.items() if not k.startswith("_")}
    print("orchestrator statuses:", got)
    ok &= got == {"selftest-ok": "DONE", "selftest-raise": "FAIL", "selftest-sleep": "INCOMPLETE",
                  "selftest-okdep": "FAIL", "selftest-okafter": "INCOMPLETE"}
    tmp2 = tempfile.mkdtemp(prefix="flowtest-selftest-cap-")
    jobs2 = [{"id": "selftest-burn", "kind": "other", "deps": [], "timeout": 600},
             {"id": "selftest-ok", "kind": "other", "deps": ["selftest-burn"], "timeout": 600},
             {"id": "selftest-later", "kind": "other", "deps": [], "timeout": 600}]
    st2 = Orchestrator(tmp2, jobs2, workers=1, cpu_cap=4.0).run()
    got2 = {k: (v["status"], v.get("reason")) for k, v in st2.items() if not k.startswith("_")}
    print("CPU cap 4 s:", got2, "totals", st2["_totals"])
    ok &= got2["selftest-burn"] == ("INCOMPLETE", "cpu cap") and got2["selftest-later"][0] == "INCOMPLETE" \
        and got2["selftest-ok"][0] == "INCOMPLETE"
    tmp3 = tempfile.mkdtemp(prefix="flowtest-selftest-wall-")
    st3 = Orchestrator(tmp3, [{"id": "selftest-sleep", "kind": "other", "deps": [], "timeout": 600}], workers=1,
                       wall_cap=3.0).run()
    print("wall cap 3 s:", {k: (v["status"], v.get("reason")) for k, v in st3.items() if not k.startswith("_")})
    ok &= st3["selftest-sleep"]["status"] == "INCOMPLETE" and st3["selftest-sleep"]["reason"] == "wall cap"
    # The evaluator: a raising C2 job is FAIL for C2 only; missing jobs are INCOMPLETE.
    out = os.path.join(tmp, "eval")
    os.makedirs(out)
    with open(os.path.join(out, "C2-tent.json"), "w") as fh:
        json.dump({"job": "C2-tent", "ok": False, "error": "ValueError", "result": None}, fh)
    ev = Evaluator(out, {"C2-tent": {"status": "FAIL"}}).evaluate()
    v = {(r["criterion"], r["stratum"]): r["verdict"] for r in ev["criteria"]}
    print("evaluator with a raising C2-tent job:", v[("C2", "tent")], v[("C2", "sector")], "overall", ev["overall"])
    ok &= v[("C2", "tent")] == "FAIL" and v[("C2", "sector")] == "INCOMPLETE" and ev["overall"] == "no"
    # Driver review F4 / F5: an empty result is not a PASS; a run stopped by max_steps is not a PASS.
    out2 = os.path.join(tmp, "eval2")
    os.makedirs(out2)
    with open(os.path.join(out2, "C2-tent.json"), "w") as fh:
        json.dump({"job": "C2-tent", "ok": True, "result": {"drawing": "tent", "rows": []}}, fh)
    row = {"r": 0.8, "h": 0.8, "status": "steps", "landed": None, "time": 3.0, "strictly_decreasing": True,
           "path_distance": 0.0}
    with open(os.path.join(out2, "C9-tent.json"), "w") as fh:
        json.dump({"job": "C9-tent", "ok": True, "result": {"drawing": "tent", "rows": [row] * len(C9_STARTS)}}, fh)
    st = {"C2-tent": {"status": "DONE"}, "C9-tent": {"status": "DONE"}}
    v2 = {(r["criterion"], r["stratum"]): r["verdict"] for r in Evaluator(out2, st).evaluate()["criteria"]}
    print("evaluator with empty C2 rows:", v2[("C2", "tent")], "; with C9 stopped at t = 3 by max_steps:", v2[("C9", "tent")])
    ok &= v2[("C2", "tent")] == "FAIL" and v2[("C9", "tent")] == "FAIL"
    # §12.2: a run with bound_exhausted > 0 makes its job FAIL.
    out3 = os.path.join(tmp, "eval3")
    os.makedirs(out3)
    row = {"r": 0.8, "h": 0.8, "status": "time", "landed": None, "time": C9_TIME, "strictly_decreasing": True,
           "path_distance": 0.0, "bound_exhausted": 1}
    with open(os.path.join(out3, "C9-tent.json"), "w") as fh:
        json.dump({"job": "C9-tent", "ok": True, "result": {"drawing": "tent", "rows": [row] * len(C9_STARTS),
                                                            "bound_exhausted_total": 1}}, fh)
    v3 = {(r["criterion"], r["stratum"]): r["verdict"] for r in Evaluator(out3, {"C9-tent": {"status": "DONE"}}).evaluate()["criteria"]}
    print("evaluator with a C9 run whose step bound was exhausted:", v3[("C9", "tent")])
    ok &= v3[("C9", "tent")] == "FAIL"
    print("SELFTEST", "PASS" if ok else "FAIL", "(scratch:", tmp, tmp2, tmp3, ")")
    return 0 if ok else 1


def smoke() -> int:
    """Wiring on development seed 3 (§3.1: a development seed) and tiny inputs; no frozen start."""
    m = load_package()
    t = time.time()
    wj = json.loads(json.dumps(job_world(m, 3, "sector", n_records=8)))
    print(f"world seed 3 sector, 8 records: {time.time() - t:.1f} s; guard (i) {wj['guard_i']['ok']}; scale {wj['scale']:.5f}")
    t = time.time()
    rd = json.loads(json.dumps(job_read(m, 3, "sector", wj, n_split=1, grid=6)))
    print(f"reading: {time.time() - t:.1f} s; guard (ii) {rd['guard_ii']}; rebuild problems {rd['rebuild_problems']}")
    print("  w4 status", rd["forward"][4]["rules"]["tent"]["state_law"]["signed_tanh"]["status"],
          "w6", rd["forward"][6]["rules"]["tent"]["state_law"]["signed_tanh"]["status"],
          "R4b", rd["r4b"]["rules"]["tent"]["state_law"]["signed_tanh"]["status"],
          "w0 l3", rd["forward"][0]["rules"]["sector"]["state_law"]["signed_tanh"]["l3"],
          "reversed w0 l3", rd["reversed"][0]["rules"]["sector"]["state_law"]["signed_tanh"]["l3"])
    t = time.time()
    c2 = job_C2(m, "sector", heights=[0.5], deps=[0.3, 6.0])
    print(f"C2 two starts: {time.time() - t:.1f} s", [r["g"] for r in c2["rows"]])
    t = time.time()
    lr = job_lone_grid(m, "tent", STEP_LONE, 0.5, deps=[0.2])
    print(f"lone run tent (r 0.7, h 0.5): {time.time() - t:.1f} s", {k: lr["runs"][0][k] for k in ("status", "land_h", "time")})
    t = time.time()
    c9 = job_C9(m, "tent", starts=[(0.7, 0.5)], max_time=2.0)
    print(f"C9-like slow run to t = 2: {time.time() - t:.1f} s", {k: c9["rows"][0][k] for k in ("landed", "strictly_decreasing", "path_distance")})
    t = time.time()
    c11 = job_C11(m, "tent", places=[(0.5, 1.2), (0.5, 1.5)], angles=[25])
    print(f"C11-like pair: {time.time() - t:.1f} s", c11["rows"][0]["kind"], [c["toward_default"] for c in c11["rows"][0]["cells"]])
    t = time.time()
    c10 = job_C10(m, "sector", max_time=0.05)
    print(f"C10 to t = 0.05 (sector): {time.time() - t:.1f} s; steps {len(c10['rows'])}; p covered at start {c10['rows'][0]['covered']}")
    t = time.time()
    st = job_step(m, "sector", {k: [tuple(r) for r in v] for k, v in c10["trajectory"].items()}, c10["landed"])
    print(f"step-level on it: {time.time() - t:.1f} s; rows {len(st['rows'])}")
    print("non-stdlib modules:", nonstdlib_modules())
    print("jobs in the table:", len(job_table()))
    return 0


def main(argv: list[str]) -> int:
    if not argv:
        print(__doc__)
        return 2
    cmd = argv[0]
    if cmd == "job":
        out = argv[argv.index("--out") + 1] if "--out" in argv else os.path.join(RUNDIR, "out")
        return worker_main(argv[1], out)
    if cmd == "check":
        bad = check_pins() + check_interpreter()
        print("check:", "OK" if not bad else "; ".join(bad))
        return 0 if not bad else 1
    if cmd == "run":
        clause = argv[argv.index("--c10-clause") + 1] if "--c10-clause" in argv else None
        if clause not in C10_CLAUSES and not MINI and "--pins-test-wrong" not in argv:
            print("REFUSED: run needs --c10-clause iiprime|v2 (PROTOCOL §12.2 authority rule).")
            return 2
        if MINI and os.path.realpath(RUNDIR).startswith(os.path.realpath(HERE)):
            print("REFUSED: MINI needs OBELISK_FLOWTEST_DIR outside the run folder.")
            return 2
        if MINI:   # a wiring test: unpinned code allowed and labelled; the interpreter is still checked
            if check_pins():
                print("MINI wiring test on UNPINNED code:", "; ".join(check_pins()))
            bad = check_interpreter()
        else:
            pins = dict(PINS, **{"flow.py": "000000000000"}) if "--pins-test-wrong" in argv else None
            bad = check_pins(pins) + check_interpreter()
        if bad:
            print("REFUSED: the run does not start (§2.6): " + "; ".join(bad))
            return 2
        if os.path.exists(os.path.join(RUNDIR, "out")) and os.listdir(os.path.join(RUNDIR, "out")):
            print("REFUSED: out/ is not empty; a run starts from an empty record.")
            return 2
        orch = Orchestrator(RUNDIR, job_table())
        orch.c10_clause = clause
        orch.log(f"C10 second clause scored: {clause}")
        orch.log("CHECK pinned blobs and interpreter OK: " + json.dumps({k: blob_id(os.path.join(PKG, k))[:12] for k in PINS})
                 + f" python {sys.version.split()[0]} {sys.executable}")
        state = orch.run()
        ev = write_criteria(RUNDIR, orch.outdir, state, clause)
        orch.log(f"EVALUATED: overall {ev['overall']}")
        print("overall:", ev["overall"])
        return 0
    if cmd == "evaluate":
        out = argv[1] if len(argv) > 1 else os.path.join(RUNDIR, "out")
        jpath = os.path.join(os.path.dirname(out), "jobs.json")
        jobs = read_json(jpath) if os.path.exists(jpath) else {}
        state = jobs.get("state")
        clause = jobs.get("c10_clause")
        if "--c10-clause" in argv:
            asked = argv[argv.index("--c10-clause") + 1]
            if clause is not None and asked != clause:
                print(f"REFUSED: the run fixed C10's clause as {clause!r} before it started (§12.2); it is not re-scored.")
                return 2
            if asked not in C10_CLAUSES:
                print("REFUSED: --c10-clause must be iiprime or v2.")
                return 2
            clause = asked
        ev = write_criteria(os.path.dirname(out), out, state, clause)
        print("overall:", ev["overall"])
        return 0
    if cmd == "selftest":
        return selftest()
    if cmd == "smoke":
        bad = check_pins()
        if bad and "--unpinned" not in argv:
            print("REFUSED: smoke on unpinned code (" + "; ".join(bad) + "); pass --unpinned to run it labelled as such.")
            return 2
        if bad:
            print("UNPINNED smoke:", "; ".join(bad))
        return smoke()
    print(__doc__)
    return 2


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
