# SPDX-License-Identifier: MIT
"""Driver for records/runs/20261029-rival-dynamics/PROTOCOL.md v3.2 (tracker #99; protocol tracker #98).

Written by ratchet (tracker #99) against PROTOCOL v3 (in force for the build at 74dc8d6), patched to v3.2
(§18 rulings 1-3, 6 and 7: commits 8d2ca59, b951214, 0927fb3). The
run itself is in force only after starscream has checked and pinned this driver and the two modules
(PROTOCOL §12 "Driver review") and the head says so: ``run`` and ``pilot`` refuse to start unless
pins.txt carries a REVIEWED line and an IN-FORCE line and every NEW file's blob matches its pin.
Section marks (§) are PROTOCOL v3.2's. Every dynamic is made up, ours (obelisk.worlds.rivals.STATUS);
nothing here selects a drawing or adopts a claim.

    /usr/bin/python3 run_rivals.py check            # §3.5 pins, loader, interpreter, resolution, NEW pins
    /usr/bin/python3 run_rivals.py pins             # candidate pins (blobs, interacting-start lists) -> build/
    /usr/bin/python3 run_rivals.py selftest         # driver selftests in a scratch folder; writes no run output
    /usr/bin/python3 run_rivals.py pilot            # P only (timing), into pilot/; gated like run
    /usr/bin/python3 run_rivals.py run              # P, ladder, J0, J1 J2 J6 J3 J4 J5, J7 (§10.3); gated
    /usr/bin/python3 run_rivals.py run --dry        # wiring test: "dry98" keys, a handful of starts, writes
                                                    # only into dry-run-scratch/, never into out/ or pins.txt
    /usr/bin/python3 run_rivals.py report [DIR]     # J7 again from DIR/out and DIR/state.json.gz (no simulation)

Structure. Every job is one forked process with RLIMIT_CPU set to the job's CPU limit (§10.3: limits
on CPU time, not wall); a job killed by SIGXCPU is INCOMPLETE and never rerun. The child writes its
own out/<job>.json.gz and sends the parent a small summary. Six such processes run at once (§10.3).
The parent alone keeps the plan, the caps (v3.2 §18.6, from the start of P: no job starts after 150 min,
running jobs killed at 165 min, J7 by 180 min), stop propagation and state.json.gz. ``pilot`` alone in
real mode writes into pilot-only/, never the run folder's state (driver review m4).

Driver choices the protocol leaves open are marked BUILD READING here and listed in RESULTS.md §Build.
"""
from __future__ import annotations

import gzip
import hashlib
import json
import math
import multiprocessing as mp
import os
import re
import resource
import shutil
import signal
import subprocess
import sys
import tempfile
import time
import traceback

sys.dont_write_bytecode = True
HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, "..", "..", ".."))
SRC = os.path.join(ROOT, "package", "src")
PKG = os.path.join(SRC, "obelisk")
LOADER = os.path.join(ROOT, "records", "runs", "20261023-flow-tent-default", "_load.py")
sys.path.insert(0, os.path.dirname(LOADER))
sys.path.insert(0, HERE)
import _load  # noqa: E402,F401  (loads package/src/obelisk without its __init__)

from obelisk.cells import Configuration  # noqa: E402
from obelisk.flow import FlowCell  # noqa: E402
from obelisk.worlds import rival_scoring as SC  # noqa: E402
from obelisk.worlds import rivals as RV  # noqa: E402
from obelisk.worlds.flow_world import generate_flow_world  # noqa: E402
import obelisk.worlds.reading  # noqa: E402,F401
import obelisk.window  # noqa: E402,F401
import obelisk.normalize  # noqa: E402,F401
import obelisk.polar  # noqa: E402,F401

TRACKER = "tracker #99"
VERSION = "driver for PROTOCOL v3.2 (v3 with the head's §18 rulings 1-7; tracker #98), build tracker #99"

# ---- §3.5 frozen software -----------------------------------------------------------------------
PACKAGE_PINS = {"regions.py": "6fff659ebe70", "flow.py": "e95d53385ea6", "polar.py": "d218bc27c520",
                "window.py": "7b034de22895", "normalize.py": "df955819509d", "cells.py": "d38ca69ad3b9",
                "geometry.py": "bfa15e79a747", "drawing.py": "f1c4797cd6df",
                "worlds/flow_world.py": "f2e499c779e5", "worlds/reading.py": "47b0e0d817c6",
                "worlds/__init__.py": "e25dd52f7940"}
LOADER_PIN = "c7c55fb3b956"
INTERPRETER, PY_VERSION = "/usr/bin/python3", (3, 9, 6)
NEW_FILES = {"worlds/rivals.py": os.path.join(PKG, "worlds", "rivals.py"),
             "worlds/rival_scoring.py": os.path.join(PKG, "worlds", "rival_scoring.py"),
             "run_rivals.py": os.path.join(HERE, "run_rivals.py"),
             "rivals_report.py": os.path.join(HERE, "rivals_report.py")}
PINS_TXT = os.path.join(HERE, "pins.txt")

# ---- §10 budget, order, caps, CPU limits -------------------------------------------------------------
WORKERS = 6
START_CAP, KILL_CAP, J7_CAP = 150 * 60.0, 165 * 60.0, 180 * 60.0   # v3.2 §18.6
CPU_LIMIT = {"ours": 1200, "reversed": 1200, "R2": 300, "R3": 300, "R5": 600, "R6": 900, "J0": 1200,
             "J0_P4_ref": 2400}   # v3.1 §18.2: the three P4-at-0.0025 jobs only
LADDER_THRESHOLD_MIN = 105.0   # v3.2 §18.6
EFFICIENCY = 5.8
SERIAL_MIN = 10.0
OVERHEAD = 1.1
# The pilot times only the J1-J5 kinds (§10.4); J0, J6 and J7 enter the ladder's formula at fixed
# CPU-minutes: J0 at 120 (v3.1 §18.3, the head's ruling), J6 and J7 at §10.2's 5 and 25.
FROZEN_BLOCK_CPU_MIN = {"J0": 120.0, "J6": 5.0, "J7": 25.0}
# v3.1 §18.3: each cost kind's pilot mean is floored at §10.2's per-job figure (CPU-seconds):
# J1 140 CPU-min / 72 jobs, J3 42 / 30, J2 32 / 360 (n = 2, 3), J4 31 / 72 (n = 5), J5 18 / 30 (n = 6).
PER_JOB_FLOOR_S = {"ours": 140 * 60 / 72, "reversed": 42 * 60 / 30, 2: 32 * 60 / 360, 3: 32 * 60 / 360,
                   5: 31 * 60 / 72, 6: 18 * 60 / 30}
V1_DYNAMIC_LABEL = {"ours": "D1", "reversed": "D2"}
DYN_ORDER = {"hk0.3": 0, "hk0.7": 1, "null": 2}
R_DYNAMICS = ("hk0.3", "hk0.7", "null")
NULL_N = (2, 3)          # the drift worlds of J2 feed the nulls (§9.3, §10.3)
NULL_LABELS = ("X", "Y", "Z")

# §4.2 maxima: (F1, F2) per n
FULL_COUNTS = {"ours": 24, "reversed": 10, "R": {2: (60, 0), 3: (30, 30), 5: (12, 12), 6: (5, 5)}}
DRY_COUNTS = {"ours": 2, "reversed": 1, "R": {2: (4, 0), 3: (2, 2), 5: (1, 1), 6: (1, 1)}}
LADDER = ("L1", "L2", "L3", "L4", "L5", "L6")

V1_PAIRS = {"P1": [(1.0, 0.5, 0.0), (1.0, 0.5, 3.0)], "P2": [(1.2, 0.3, 0.0), (1.1, 0.35, 5.0)]}
V1_DYNAMIC = {"P1": "ours", "P2": "ours", "P3": "ours", "P4": "reversed"}
V1_RUN_STEP = {"ours": RV.OURS_MAX_STEP, "reversed": RV.REVERSED_MAX_STEP}
V2_TOL = 1e-4
V2_SIGN_WINDOWS, V2_SIGN_MIN = 200, 199
C1_BAND = (0.25, 0.75)


# ---- pins, interpreter, resolution ------------------------------------------------------------------

def blob_id(path: str) -> str:
    with open(path, "rb") as fh:
        data = fh.read()
    return hashlib.sha1(b"blob %d\0" % len(data) + data).hexdigest()


def sha256(path: str) -> str:
    with open(path, "rb") as fh:
        return hashlib.sha256(fh.read()).hexdigest()


def check_package_pins(pins: dict | None = None, pkg: str = PKG) -> list[str]:
    bad = []
    for name, pin in (pins or PACKAGE_PINS).items():
        got = blob_id(os.path.join(pkg, name))
        if not got.startswith(pin):
            bad.append(f"{name}: {got[:12]} != {pin}")
    got = blob_id(LOADER)
    if not got.startswith(LOADER_PIN):
        bad.append(f"_load.py: {got[:12]} != {LOADER_PIN}")
    return bad


def check_interpreter() -> list[str]:
    bad = []
    if tuple(sys.version_info[:3]) != PY_VERSION:
        bad.append(f"python {sys.version.split()[0]} is not {'.'.join(map(str, PY_VERSION))}")
    ref = subprocess.run([INTERPRETER, "-c", "import sys; print(sys.executable)"], capture_output=True, text=True).stdout.strip()
    if os.path.realpath(sys.executable) != os.path.realpath(ref):
        bad.append(f"interpreter {sys.executable} is not {INTERPRETER}")
    return bad


def read_pins(path: str = PINS_TXT) -> dict:
    """pins.txt: 'NEW <name> <blob12>', 'INTERACTING <dyn> <family> <n> <count> <passed> <k,k,...>',
    'REVIEWED <text>', 'IN-FORCE <text>' lines; '#' comments; driver-appended LADDER and V1-BEARING."""
    out = {"new": {}, "interacting": {}, "reviewed": None, "in_force": None, "appended": []}
    if not os.path.exists(path):
        return out
    for line in open(path):
        parts = line.strip().split()
        if not parts or parts[0].startswith("#"):
            continue
        if parts[0] == "NEW" and len(parts) >= 3:
            out["new"][parts[1]] = parts[2]
        elif parts[0] == "INTERACTING" and len(parts) >= 7:
            out["interacting"][(parts[1], parts[2], int(parts[3]))] = [int(x) for x in parts[6].split(",")]
        elif parts[0] == "REVIEWED":
            out["reviewed"] = line.strip()
        elif parts[0] == "IN-FORCE":
            out["in_force"] = line.strip()
        else:
            out["appended"].append(line.rstrip("\n"))
    return out


def check_new_pins(pins: dict) -> list[str]:
    bad = []
    for name, path in NEW_FILES.items():
        pin = pins["new"].get(name)
        got = blob_id(path)
        if pin is None:
            bad.append(f"{name}: not pinned (blob {got[:12]})")
        elif not re.fullmatch(r"[0-9a-f]{12}", pin):   # driver review m2: exactly 12 hex characters
            bad.append(f"{name}: pin {pin!r} is not 12 hex characters")
        elif not got.startswith(pin):
            bad.append(f"{name}: {got[:12]} != pinned {pin}")
    return bad


def module_scope(pins: dict | None, require_new: bool) -> tuple[list, list[str]]:
    """§3.5 whole-scope identity: every obelisk.* module in sys.modules, its path and blob; every one
    must be pinned and resolve inside this worktree's package/src."""
    rows, bad = [], []
    allowed = {f"obelisk.{n[:-3].replace('/', '.')}".replace(".__init__", ""): p for n, p in PACKAGE_PINS.items()}
    for n in NEW_FILES:
        if n.startswith("worlds/"):
            allowed[f"obelisk.{n[:-3].replace('/', '.')}"] = (pins or {}).get("new", {}).get(n) if require_new else "unpinned"
    for name in sorted(m for m in sys.modules if m == "obelisk" or m.startswith("obelisk.")):
        mod = sys.modules[name]
        path = getattr(mod, "__file__", None)
        if name == "obelisk":
            ok = list(getattr(mod, "__path__", [])) == [PKG] and path is None
            rows.append([name, "(loader package, no file)", "-", ok])
            if not ok:
                bad.append("obelisk package not the loader's")
            continue
        real = os.path.realpath(path) if path else None
        blob = blob_id(real)[:12] if real else "-"
        inside = bool(real) and real.startswith(os.path.realpath(SRC) + os.sep)
        pin = allowed.get(name)
        ok = inside and pin is not None and (pin == "unpinned" or blob.startswith(pin))
        rows.append([name, os.path.relpath(real, ROOT) if real else None, blob, ok])
        if not ok:
            bad.append(f"{name}: {real} blob {blob} pin {pin}")
    return rows, bad


# ---- the plan (§4.2, §10.4) ------------------------------------------------------------------------

def interacting_list(dyn: str, family: str, n: int, count: int, prefix: str) -> list[int]:
    return RV.interacting_keys(family, n, RV.EPSILONS[dyn], count, prefix=prefix)


def make_plan(counts: dict, prefix: str) -> dict:
    """Starts per stratum. D3 strata use the first S interacting starts in key order (§4.2); D1, D2,
    D4 use k = 0, 1, 2, ... ; F2 only for n >= 3."""
    plan = {"M": {"ours": list(range(counts["ours"])), "reversed": list(range(counts["reversed"]))}, "R": {}}
    for dyn in R_DYNAMICS:
        plan["R"][dyn] = {}
        for n, (c1, c2) in sorted(counts["R"].items()):
            row = {}
            for fam, c in (("F1", c1), ("F2", c2)):
                if c == 0:
                    continue
                row[fam] = interacting_list(dyn, fam, n, c, prefix) if dyn in RV.EPSILONS else list(range(c))
            plan["R"][dyn][str(n)] = row
    return plan


def apply_ladder(counts: dict, steps: list[str]) -> dict:
    c = json.loads(json.dumps({"ours": counts["ours"], "reversed": counts["reversed"],
                               "R": {str(k): list(v) for k, v in counts["R"].items()}}))
    for s in steps:
        if s == "L1":
            c["R"].pop("6", None)
        elif s == "L2" and "5" in c["R"]:
            c["R"]["5"] = [min(6, c["R"]["5"][0]), min(6, c["R"]["5"][1])]
        elif s == "L3" and "3" in c["R"]:
            c["R"]["3"] = [min(15, c["R"]["3"][0]), min(15, c["R"]["3"][1])]
        elif s == "L4":
            c["ours"] = min(16, c["ours"])
        elif s == "L5" and "2" in c["R"]:
            c["R"]["2"] = [min(30, c["R"]["2"][0]), 0]
        elif s == "L6":
            c["reversed"] = 0
    c["R"] = {int(k): tuple(v) for k, v in c["R"].items()}
    return c


def floor_of(kind: str) -> float:
    """§10.2's per-job CPU-seconds for a cost kind 'ours:<X>', 'reversed:<X>' or 'R:<dyn>:<n>'."""
    parts = kind.split(":")
    return PER_JOB_FLOOR_S[parts[0]] if parts[0] in ("ours", "reversed") else PER_JOB_FLOOR_S[int(parts[2])]


def floored(cpu_s: dict) -> dict:
    """v3.1 §18.3: the larger of the pilot's mean CPU and §10.2's per-job figure, per cost kind."""
    return {k: max(v, floor_of(k)) for k, v in cpu_s.items()}


def projected_wall_min(counts: dict, cpu_s: dict) -> float:
    """§10.4 as amended by v3.1 §18.3: 1.1 x sum(count x mean CPU) / 5.8 + 10 min over J0-J7, each
    kind's mean floored at §10.2's per-job figure. cpu_s: pilot mean CPU seconds per job kind:
    'ours:<X>', 'reversed:<X>', 'R:<dyn>:<n>' (a kind the pilot did not measure is a KeyError: the
    run does not start)."""
    cpu_s = floored(cpu_s)
    total = 0.0
    for X in RV.DRAWINGS:
        total += counts["ours"] * cpu_s[f"ours:{X}"]
        total += counts["reversed"] * cpu_s[f"reversed:{X}"]
    for dyn in R_DYNAMICS:
        for n, (c1, c2) in counts["R"].items():
            total += (c1 + c2) * cpu_s[f"R:{dyn}:{n}"]
    total_min = total / 60.0 + sum(FROZEN_BLOCK_CPU_MIN.values())
    return OVERHEAD * total_min / EFFICIENCY + SERIAL_MIN


def ladder_decision(counts: dict, cpu_s: dict) -> dict:
    steps, rows = [], []
    w = projected_wall_min(counts, cpu_s)
    rows.append(["none", w])
    for s in LADDER:
        if w <= LADDER_THRESHOLD_MIN:
            break
        steps.append(s)
        w = projected_wall_min(apply_ladder(counts, steps), cpu_s)
        rows.append([s, w])
    return {"steps": steps, "projected": rows, "start": w <= LADDER_THRESHOLD_MIN,
            "counts": apply_ladder(counts, steps), "floored_cpu_s": floored(cpu_s),
            "frozen_block_cpu_min": dict(FROZEN_BLOCK_CPU_MIN)}


# ---- jobs (run in forked children) ------------------------------------------------------------------

def v1_pair(name: str, prefix: str) -> list[FlowCell]:
    if name in V1_PAIRS:
        return [FlowCell(f"c{i + 1}", r * math.cos(math.radians(az)), r * math.sin(math.radians(az)), h, 1.0)
                for i, (r, h, az) in enumerate(V1_PAIRS[name])]
    return RV.cells_from_states(RV.start_states(f"{prefix}-V1|0", "F1", 2))   # P3, and P4 = P3 under D2


def _cells_rows(recs) -> list:
    return [[[c.label, c.height, c.azimuth, c.departure] for c in r.cells()] for r in recs]


def simulate_m(dyn: str, start: list[FlowCell], X: str, max_step: float) -> dict:
    """One drawing's world under ours or reversed, its noise-free gaps and its F checks (§9.1)."""
    detail: dict = {}
    if dyn == "ours":
        recs, statuses, ex = RV.ours_world(start, X, max_step, detail)
    else:
        recs, statuses = RV.reversed_world(start, X, max_step, detail=detail)
        ex = detail["bound_exhausted"]
    places = RV.records_places(recs)
    gaps0 = SC.record_gaps(places, 0.0)
    f3 = SC.f3_check(places, dyn, max_step)
    f3["bound_exhausted"] = ex
    checks = {"F3": f3, "F4": SC.f4_check(places, detail["raw"]), "F6": SC.f6_check(gaps0),
              "F9": {"statuses": statuses, "fail": [], "incomplete": "steps" in statuses}}
    if dyn == "ours":
        checks["F1"] = SC.f1_check(places, gaps0[X], f3, max_step)
    else:
        checks["F2"] = SC.f2_check(gaps0[X])
    return {"dynamic": dyn, "drawing": X, "max_step": max_step, "records": places, "cells": _cells_rows(recs),
            "raw": detail["raw"], "steps": detail["steps"], "statuses": statuses, "bound_exhausted": ex,
            "gaps0": gaps0, "checks": checks, "fails": [k for k, v in checks.items() if v["fail"]]}


def job_m(p: dict) -> dict:
    """§3.2 D1/D2 job: one (start, drawing). All of the world's sigma values and draws are computed
    here after the simulation (§10.3)."""
    dyn, k, X, prefix = p["dynamic"], p["k"], p["drawing"], p["prefix"]
    start = RV.rival_start("F1", 2, k, prefix=prefix)
    out = simulate_m(dyn, start, X, V1_RUN_STEP[dyn])
    out.update({"family": "F1", "n": 2, "k": k})
    places = out["records"]
    out["still"] = SC.still_windows(places)
    out["unresolved"] = SC.unresolved_windows(out["gaps0"], out["still"])
    out["shuffle"] = RV.shuffle_order(dyn, "F1", 2, k, prefix=prefix)
    blurred, mlook, looks = {}, {}, {}
    for sg in RV.SIGMAS[1:]:
        blurred[repr(sg)] = [RV.blur(places, sg, RV.blur_key(dyn, "F1", 2, k, sg, j, prefix=prefix))
                             for j in range(RV.MOTION_DRAWS)]
        mlook[repr(sg)] = [RV.blur(places, sg, RV.blur_key(dyn, "F1", 2, k, sg, j, f"|mlook|{X}", prefix=prefix))
                           for j in range(RV.MLOOK_DRAWS)]
        looks[repr(sg)] = [SC.record_gaps(blurred[repr(sg)][j], sg) for j in range(RV.READING_DRAWS)]
    out.update({"blurred": blurred, "mlook": mlook, "looks": looks})
    return out


def job_r(p: dict) -> dict:
    """§3.2 D3/D4 job: one world, read by the three drawings from one record list (F7)."""
    dyn, fam, n, k, prefix = p["dynamic"], p["family"], p["n"], p["k"], p["prefix"]
    start = RV.rival_start(fam, n, k, prefix=prefix)
    recs = RV.hk_world(start, RV.EPSILONS[dyn]) if dyn in RV.EPSILONS else RV.null_world(start, fam, n, k, prefix=prefix)
    places = RV.records_places(recs)
    record_hash = hashlib.sha256(json.dumps(places).encode()).hexdigest()
    gaps0, hashes = {}, {}
    for d in RV.DRAWINGS:
        hashes[d] = hashlib.sha256(json.dumps(places).encode()).hexdigest()
        gaps0.update(SC.record_gaps(places, 0.0, drawings=(d,)))
    still = SC.still_windows(places)
    out = {"dynamic": dyn, "family": fam, "n": n, "k": k, "records": places, "cells": _cells_rows(recs),
           "gaps0": gaps0, "still": still, "unresolved": SC.unresolved_windows(gaps0, still),
           "shuffle": RV.shuffle_order(dyn, fam, n, k, prefix=prefix)}
    looks = {}
    for sg in RV.SIGMAS[1:]:
        looks[repr(sg)] = [SC.record_gaps(RV.blur(places, sg, RV.blur_key(dyn, fam, n, k, sg, j, prefix=prefix)), sg)
                           for j in range(RV.READING_DRAWS)]
    out["looks"] = looks
    checks = {"F4": SC.f4_check(places), "F6": SC.f6_check(gaps0),
              "F7": {"hash": record_hash, "per_drawing": hashes,
                     "note": "holds by construction: the three readings are taken from one record list (driver review m3)",
                     "fail": [d for d, h in hashes.items() if h != record_hash]}}
    if dyn in RV.EPSILONS and n == 2:
        checks["F3"] = SC.f3_check(places, dyn)
    out["checks"] = checks
    out["fails"] = [c for c, v in checks.items() if v["fail"]]
    if dyn == "null" and n in p.get("null_n", NULL_N):
        n2 = {}
        for lab in NULL_LABELS:
            n2[lab] = {repr(sg): [SC.record_gaps(RV.blur(places, sg, RV.blur_key(dyn, fam, n, k, sg, j, f"|{lab}", prefix=prefix)),
                                                 sg, drawings=("sector",))["sector"] for j in range(RV.READING_DRAWS)]
                       for sg in RV.SIGMAS[1:]}
        out["null_reading_n2"] = n2
        if n == 2:
            out["null_motion_shared"] = {repr(sg): [RV.blur(places, sg, RV.blur_key(dyn, fam, n, k, sg, j, prefix=prefix))
                                                    for j in range(RV.MOTION_DRAWS)] for sg in RV.SIGMAS[1:]}
            out["null_motion_n2"] = {lab: {repr(sg): [RV.blur(places, sg, RV.blur_key(dyn, fam, n, k, sg, j, f"|{lab}", prefix=prefix))
                                                      for j in range(RV.MOTION_DRAWS)] for sg in RV.SIGMAS[1:]}
                                     for lab in NULL_LABELS}
    return out


def job_v1(p: dict) -> dict:
    """§9.2 V1 world: a fixed pair under one drawing at one step; P3 at the run step also serves V0."""
    start = v1_pair(p["pair"], p["prefix"])
    out = simulate_m(p["dynamic"], start, p["drawing"], p["max_step"])
    out["pair"] = p["pair"]
    out["motion"] = SC.motion_values(out["records"], 0.0)
    return out


def job_v0(p: dict) -> dict:
    """§9.2 V0: generate_flow_world on P3 under one drawing, for comparison with ours_world's records."""
    start = v1_pair("P3", p["prefix"])
    c = Configuration([cell.to_cell() for cell in start])
    world = generate_flow_world(seed=0, start=c, n_records=RV.N_RECORDS, interval=RV.INTERVAL,
                                setting=RV.ours_setting(p["drawing"]), l2=[RV.L2_WINDOW] * RV.N_WINDOWS)
    return {"drawing": p["drawing"], "cells": _cells_rows(world.configurations), "fails": []}


def v2_configurations(prefix: str, ns=(2, 3, 5, 6), n_starts: int = 5) -> list:
    """§9.2 V2's configurations. BUILD READINGS: each start is also blurred once at sigma 0.1 from
    random.Random('{prefix}-V2-blur|{family}|{n}|{j}') and clipped (§5.2); near-apex pair j (j = 0..4):
    c1 at h 0.999, azimuth 0, c2 at h 0.98, azimuth 10 + 10 j degrees, both at departure
    0.05 + 0.1125 j; ceiling configuration j: three cells at h 0.999, azimuths 0, 10 (j + 1),
    20 (j + 1) degrees, departures 0.05 + 0.1 j, 0.15 + 0.1 j, 0.3 + 0.05 j."""
    confs = []
    for n in ns:
        for fam in (("F1",) if n == 2 else ("F1", "F2")):
            for j in range(n_starts):
                st = RV.cells_from_states(RV.start_states(f"{prefix}-V2|{fam}|{n}|{j}", fam, n))
                pl = [(c.x, c.y, c.height) for c in st]
                confs.append((f"start {fam} n{n} j{j}", pl))
                bl = RV.blur([pl], 0.1, f"{prefix}-V2-blur|{fam}|{n}|{j}")[0]
                proj = [RV.project_for_reading(*q) for q in bl]
                confs.append((f"blurred {fam} n{n} j{j}", [(q.x, q.y, q.height) for q in proj]))

    def cell(h, az, d):
        r = 1.0 - h + d
        return (r * math.cos(math.radians(az)), r * math.sin(math.radians(az)), h)
    for j in range(5):
        d = 0.05 + 0.1125 * j
        confs.append((f"near-apex {j}", [cell(0.999, 0.0, d), cell(0.98, 10.0 + 10.0 * j, d)]))
    for j in range(5):
        confs.append((f"ceiling {j}", [cell(0.999, 0.0, 0.05 + 0.1 * j), cell(0.999, 10.0 * (j + 1), 0.15 + 0.1 * j),
                                       cell(0.999, 20.0 * (j + 1), 0.3 + 0.05 * j)]))
    return confs


def job_v2(p: dict) -> dict:
    from obelisk.geometry import Place
    from obelisk.regions import drawing_gap
    rows, fails = [], []
    if p["part"] == "configs":
        for name, pl in v2_configurations(p["prefix"], tuple(p.get("ns", (2, 3, 5, 6))), p.get("n_starts", 5)):
            places = [Place(*q) for q in pl]
            for d in ("tent", "sweep"):
                a = drawing_gap(places, d)
                b = drawing_gap(places, d, **RV.REDUCED_QUADRATURE)
                rows.append([name, d, a, b, abs(a - b)])
                if abs(a - b) > V2_TOL:
                    fails.append([name, d, abs(a - b)])
        return {"part": "configs", "rows": rows, "fails": fails}
    # BUILD READING: the 200 blurred windows are, for j = 0..199, the start of
    # random.Random('{prefix}-V2|sign|{j}') through the F1 stream (n = 3) blurred twice at sigma 0.01
    # (keys '...|a', '...|b'), the two blurs taken as the window's records; per drawing (tent, sweep)
    # at least 199 of 200 signs must be equal under the two quadrature settings.
    n_win = p.get("windows", V2_SIGN_WINDOWS)
    equal = {"tent": 0, "sweep": 0}
    for j in range(n_win):
        st = RV.cells_from_states(RV.start_states(f"{p['prefix']}-V2|sign|{j}", "F1", 3))
        pl = [(c.x, c.y, c.height) for c in st]
        a = [RV.project_for_reading(*q) for q in RV.blur([pl], 0.01, f"{p['prefix']}-V2|sign|{j}|a")[0]]
        b = [RV.project_for_reading(*q) for q in RV.blur([pl], 0.01, f"{p['prefix']}-V2|sign|{j}|b")[0]]
        for d in ("tent", "sweep"):
            s_def = SC.sign(drawing_gap(a, d) - drawing_gap(b, d))
            s_red = SC.sign(drawing_gap(a, d, **RV.REDUCED_QUADRATURE) - drawing_gap(b, d, **RV.REDUCED_QUADRATURE))
            equal[d] += int(s_def == s_red)
    need = n_win - (V2_SIGN_WINDOWS - V2_SIGN_MIN)
    fails = [d for d, e in equal.items() if e < need]
    return {"part": "signs", "windows": n_win, "equal": equal, "need": need, "fails": fails}


def job_selftest(p: dict) -> dict:
    if p["what"] == "burn":
        x = 0
        while True:
            x += 1
    if p["what"] == "sleep":
        time.sleep(p["seconds"])
        return {"fails": []}
    if p["what"] == "fail":
        return {"fails": ["F4"]}
    raise ValueError(p["what"])


JOBS = {"m": job_m, "r": job_r, "v1": job_v1, "v0": job_v0, "v2": job_v2, "selftest": job_selftest}


def _write_gz(path: str, obj) -> None:
    tmp = path + ".tmp"
    with gzip.open(tmp, "wt") as fh:
        json.dump(obj, fh)
    os.replace(tmp, path)


def _child(conn, kind: str, payload: dict, cpu_limit: float, out_path: str | None) -> None:
    soft = int(math.ceil(cpu_limit))
    _cur_soft, cur_hard = resource.getrlimit(resource.RLIMIT_CPU)
    hard = soft + 10 if cur_hard == resource.RLIM_INFINITY or cur_hard > soft + 10 else cur_hard
    resource.setrlimit(resource.RLIMIT_CPU, (soft, hard))
    t0, c0 = time.time(), time.process_time()
    summary = {"status": "DONE", "error": None, "fails": []}
    try:
        res = JOBS[kind](payload)
        summary["fails"] = list(res.get("fails", []))
        res["cpu"] = time.process_time() - c0
        res["wall"] = time.time() - t0
        res["modules"] = sorted(m for m in sys.modules if m == "obelisk" or m.startswith("obelisk."))
        if out_path:
            _write_gz(out_path, res)
    except Exception:  # noqa: BLE001
        summary.update(status="FAIL", error=traceback.format_exc())
    summary["cpu"] = time.process_time() - c0
    summary["wall"] = time.time() - t0
    conn.send(summary)
    conn.close()


class Job:
    def __init__(self, jid, kind, payload, cpu_limit, block, out=True, ready=None):
        self.jid, self.kind, self.payload, self.cpu_limit, self.block, self.out = jid, kind, payload, cpu_limit, block, out
        self.ready = ready


class Pool:
    """Forked process per job, at most ``workers`` at once, CPU limit per job, wall caps from t_start."""

    def __init__(self, run, workers=WORKERS):
        self.run, self.workers = run, workers
        self.ctx = mp.get_context("fork")

    def go(self, jobs: list[Job], on_done) -> str:
        pending, running = list(jobs), {}
        reason = "done"
        while pending or running:
            now = self.run.elapsed()
            if self.run.stop_reason is None and now < self.run.start_cap:
                while len(running) < self.workers:
                    j = next((j for j in pending if j.ready is None or j.ready()), None)
                    if j is None:
                        break
                    pending.remove(j)
                    running[j.jid] = self._start(j)
            for jid, r in list(running.items()):
                summ = None
                if r["conn"].poll():
                    try:
                        summ = r["conn"].recv()
                    except EOFError:
                        summ = None
                    r["p"].join()
                elif r["p"].exitcode is not None:
                    code = r["p"].exitcode
                    why = "CPU limit" if code == -signal.SIGXCPU else f"exit code {code}"
                    summ = {"status": "INCOMPLETE", "error": why, "fails": [], "cpu": None,
                            "wall": time.time() - r["t0"]}
                else:
                    continue
                if summ is None:
                    code = r["p"].exitcode
                    summ = {"status": "INCOMPLETE", "error": "CPU limit" if code == -signal.SIGXCPU else f"exit code {code}",
                            "fails": [], "cpu": None, "wall": time.time() - r["t0"]}
                del running[jid]
                on_done(r["job"], summ)
            now = self.run.elapsed()
            if now >= self.run.kill_cap and (running or pending):
                reason = "wall cap"
                self.run.log(f"CAP kill at {now / 60:.1f} min: killing {len(running)} running jobs, {len(pending)} not started")
                self._kill_all(running, on_done, f"killed at the wall kill cap ({self.run.kill_cap / 60:.1f} min)")
                self._not_started(pending, on_done, f"not started (wall kill cap, {self.run.kill_cap / 60:.1f} min)")
                break
            if self.run.stop_reason is not None:
                reason = "stopped"
                self._kill_all(running, on_done, f"killed: run stopped ({self.run.stop_reason})")
                self._not_started(pending, on_done, f"not started: run stopped ({self.run.stop_reason})")
                break
            if now >= self.run.start_cap and not running and pending:
                reason = "start cap"
                self._not_started(pending, on_done, f"not started (start cap, {self.run.start_cap / 60:.1f} min)")
                break
            if pending and not running and not any(j.ready is None or j.ready() for j in pending):
                raise RuntimeError("no ready job and none running")
            time.sleep(0.05)
        return reason

    def _start(self, j: Job) -> dict:
        a, b = self.ctx.Pipe(duplex=False)
        out_path = os.path.join(self.run.outdir, f"{j.jid}.json.gz") if j.out else None
        p = self.ctx.Process(target=_child, args=(b, j.kind, j.payload, j.cpu_limit, out_path), daemon=True)
        p.start()
        b.close()
        self.run.log(f"START {j.jid} (cpu limit {j.cpu_limit} s)")
        return {"p": p, "conn": a, "job": j, "t0": time.time()}

    def _kill_all(self, running, on_done, why):
        for jid, r in list(running.items()):
            r["p"].kill()
            r["p"].join()
            del running[jid]
            on_done(r["job"], {"status": "INCOMPLETE", "error": why, "fails": [], "cpu": None,
                               "wall": time.time() - r["t0"]})

    def _not_started(self, pending, on_done, why):
        for j in list(pending):
            pending.remove(j)
            on_done(j, {"status": "INCOMPLETE", "error": why, "fails": [], "cpu": 0.0, "wall": 0.0, "not_started": True})


# ---- the run ------------------------------------------------------------------------------------------

class Run:
    def __init__(self, rundir: str, prefix: str, dry: bool, caps=(START_CAP, KILL_CAP, J7_CAP)):
        self.rundir, self.prefix, self.dry = rundir, prefix, dry
        self.outdir = os.path.join(rundir, "out")
        os.makedirs(self.outdir, exist_ok=True)
        self.start_cap, self.kill_cap, self.j7_cap = caps
        self.t0 = time.time()
        self.stop_reason = None
        self.state = {"tracker": TRACKER, "version": VERSION, "dry": dry, "prefix": prefix, "jobs": {},
                      "checks": {}, "ladder": None, "plan": None, "outcome": None, "times": {}}
        self.logfh = open(os.path.join(rundir, "run.log"), "a")

    def elapsed(self) -> float:
        return time.time() - self.t0

    def log(self, msg: str) -> None:
        line = f"[{time.strftime('%Y-%m-%d %H:%M:%S')} +{self.elapsed():8.1f}s] {msg}"
        self.logfh.write(line + "\n")
        self.logfh.flush()
        print(line, flush=True)

    def save(self) -> None:
        _write_gz(os.path.join(self.rundir, "state.json.gz"), self.state)

    def stop(self, why: str) -> None:
        if self.stop_reason is None:
            self.stop_reason = why
            self.log(f"STOP {why}")

    def record(self, job: Job, summ: dict) -> None:
        self.state["jobs"][job.jid] = {"kind": job.kind, "payload": job.payload, "block": job.block,
                                       "status": summ["status"], "error": summ.get("error"), "fails": summ.get("fails", []),
                                       "cpu": summ.get("cpu"), "wall": summ.get("wall"), "cpu_limit": job.cpu_limit,
                                       "end": self.elapsed(), "not_started": summ.get("not_started", False)}
        cpu = summ.get("cpu")
        self.log(f"END {job.jid} {summ['status']} cpu={'-' if cpu is None else f'{cpu:.1f}'} "
                 f"fails={summ.get('fails')} {('error: ' + summ['error'].strip().splitlines()[-1]) if summ.get('error') else ''}")
        if summ["status"] == "FAIL":
            # BUILD READING: a job that raises is a software fault; the run is STOPPED (no verdict).
            self.stop(f"job error in {job.jid}")
        elif summ.get("fails"):
            self.stop(f"check FAIL {summ['fails']} in {job.jid}")
        self.save()

    def load(self, jid: str) -> dict:
        with gzip.open(os.path.join(self.outdir, f"{jid}.json.gz"), "rt") as fh:
            return json.load(fh)


def m_jid(block, dyn, k, X):
    return f"{block}-{dyn}-F1-n2-k{k:03d}-{X}"


def r_jid(block, dyn, fam, n, k):
    return f"{block}-{dyn}-{fam}-n{n}-k{k:03d}"


def r_block(n: int) -> str:
    return "J2" if n in (2, 3) else ("J4" if n == 5 else "J5")


def r_limit(n: int) -> int:
    return CPU_LIMIT[f"R{n}"]


def build_queue(run: Run, plan: dict) -> list[Job]:
    """§10.3: J1 (ours, by k then tent, sector, sweep), J2 (R n = 2, 3), J3 (reversed), J4 (n = 5),
    J5 (n = 6); within an R block by position in the stratum list, then n, family, dynamic D3a, D3b,
    D4 (BUILD READING: for D3 the 'k' of the queue order is the position in the interacting list)."""
    jobs = []
    for k in plan["M"]["ours"]:
        for X in RV.DRAWINGS:
            jobs.append(Job(m_jid("J1", "ours", k, X), "m", {"dynamic": "ours", "k": k, "drawing": X, "prefix": run.prefix},
                            CPU_LIMIT["ours"], "J1"))

    def r_jobs(ns):
        rows = []
        for dyn in R_DYNAMICS:
            for n in ns:
                for fam, ks in plan["R"][dyn].get(str(n), {}).items():
                    for i, k in enumerate(ks):
                        rows.append(((i, n, fam, DYN_ORDER[dyn]),
                                     Job(r_jid(r_block(n), dyn, fam, n, k), "r",
                                         {"dynamic": dyn, "family": fam, "n": n, "k": k, "prefix": run.prefix},
                                         r_limit(n), r_block(n))))
        return [j for _, j in sorted(rows, key=lambda t: t[0])]
    jobs += r_jobs((2, 3))
    for k in plan["M"]["reversed"]:
        for X in RV.DRAWINGS:
            jobs.append(Job(m_jid("J3", "reversed", k, X), "m", {"dynamic": "reversed", "k": k, "drawing": X,
                                                                 "prefix": run.prefix}, CPU_LIMIT["reversed"], "J3"))
    jobs += r_jobs((5,))
    jobs += r_jobs((6,))
    return jobs


# ---- J0 checks and selftests ---------------------------------------------------------------------------

def f5_selftest(run: Run, plan: dict, pinned_interacting: dict | None) -> dict:
    """F5 (§9.1): a within-eps pair moves toward its mean by kappa per substep; a beyond-eps pair
    holds; null steps follow the key stream and stay in the domain; the interacting-start lists
    equal the ones in pins.txt."""
    import random
    probs = []
    a, b = [0.5, 0.0, 0.3], [0.55, 0.2, 0.35]
    new = RV.hk_substep([a, b], 0.3)
    want_a = [0.5 + 0.25 * 0.025, 0.25 * 0.1, 0.3 + 0.25 * 0.025]
    if max(abs(x - y) for x, y in zip(new[0], want_a)) > 1e-12:
        probs.append(f"within-eps substep {new[0]} != {want_a}")
    far = [0.3, 2.5, 0.7]
    if RV.hk_substep([a, far], 0.3) != [a, far]:
        probs.append("beyond-eps pair moved")
    start = RV.rival_start("F1", 3, 0, prefix=run.prefix)
    recs = RV.records_places(RV.null_world(start, "F1", 3, 0, prefix=run.prefix))
    rng = random.Random(RV.null_key("F1", 3, 0, run.prefix))
    st = [RV.state_of(c) for c in start]
    for rec in recs[1:]:
        nxt = []
        for h, th, d in st:
            g1, g2, g3 = rng.gauss(0.0, 1.0), rng.gauss(0.0, 1.0), rng.gauss(0.0, 1.0)
            nxt.append([RV.reflect(h + 0.05 * g1, 0.0, 0.999), th + math.pi * 0.05 * g3, abs(d + 0.05 * g2)])
        st = nxt
        for (x, y, h), (hs, ths, ds) in zip(rec, st):
            r = 1.0 - hs + ds
            if abs(x - r * math.cos(ths)) > 1e-12 or abs(y - r * math.sin(ths)) > 1e-12 or abs(h - hs) > 1e-15:
                probs.append("null stream mismatch")
            if not (0.0 <= h <= 0.999) or ds < 0.0:
                probs.append("null left the domain")
    lists = {}
    for dyn in RV.EPSILONS:
        for n, row in plan["R"][dyn].items():
            for fam, ks in row.items():
                lists[f"{dyn} {fam} {n}"] = ks
                if pinned_interacting is not None:
                    pin = pinned_interacting.get((dyn, fam, int(n)))
                    if pin is None or pin[:len(ks)] != ks:
                        probs.append(f"interacting list {dyn} {fam} n{n} differs from pins.txt")
    return {"fail": probs, "interacting": lists, "pins_compared": pinned_interacting is not None}


def c1_key_share(plan: dict, prefix: str) -> dict:
    """§2.3: the share of shuffled windows read with the planted sign when every window moves, fixed
    by the shuffle keys before any simulation (a monotone gap: + iff perm[j] < perm[j + 1])."""
    out = {}
    for dyn in ("ours", "reversed"):
        up = tot = 0
        for k in plan["M"][dyn]:
            perm = RV.shuffle_order(dyn, "F1", 2, k, prefix=prefix)
            up += sum(perm[j] < perm[j + 1] for j in range(RV.N_WINDOWS))
            tot += RV.N_WINDOWS
        out[dyn] = {"windows_per_drawing": tot, "planted": up, "share": up / tot if tot else None}
    return out


def k3_selftest(prefix: str) -> dict:
    """K3 (§9.3): world Y = world X with every record-5 height raised by 0.05; M3 at sigma 0.01 must be
    DIFFER and E = 1 at sigma 0. BUILD READING: 12 synthetic still pair worlds (the F1 n = 2 starts of
    '{prefix}-K3' keys repeated over six records), shared draws '{prefix}-K3|{j}|{draw}'."""
    probs, res = [], {}
    for sg in (0.0, 0.01):
        units = []
        for j in range(12):
            st = RV.rival_start("F1", 2, j, prefix=f"{prefix}-K3")
            rec = [[(c.x, c.y, c.height) for c in st] for _ in range(RV.N_RECORDS)]
            rec_y = [list(r) for r in rec]
            rec_y[-1] = [(x, y, h + 0.05) for x, y, h in rec_y[-1]]
            n_draw = 1 if sg == 0.0 else RV.MOTION_DRAWS
            vx = [SC.motion_values(RV.blur(rec, sg, f"{prefix}-K3|{j}|{d}"), sg)["M3"] for d in range(n_draw)]
            vy = [SC.motion_values(RV.blur(rec_y, sg, f"{prefix}-K3|{j}|{d}"), sg)["M3"] for d in range(n_draw)]
            units.append((j, (j,), {"X": vx, "Y": vy}))
        cell = SC.score_cell("M3", "K3", ("X", "Y"), sg, units, indicator=SC.indicator_for("M3", sg), prefix=prefix)
        res[repr(sg)] = {"E": cell["E"], "interval": cell["interval"], "verdict": cell["verdict"]}
        if sg == 0.0 and cell["E"] != 1.0:
            probs.append(f"K3 sigma 0: E = {cell['E']}")
        if sg == 0.01 and cell["verdict"] != SC.DIFFER:
            probs.append(f"K3 sigma 0.01: {cell['verdict']}")
    return {"fail": probs, "cells": res}


def v1_evaluate(results: dict, pairs: tuple = tuple(V1_DYNAMIC)) -> dict:
    """§9.2 V1: each M observable's noise-free value at the run step against the 0.0025 reference.
    Categorical (M1, M2, M7) equal, M1 and M2 not tested on P1, and a reference whose two
    displacements differ by at most 2 tau_M1 passes with either value; M3-M5 within tau_O (M5:
    5e-4 / r_bar, BUILD READING: the reference's r_bar). v3.1 §18.1: an observable passes per
    dynamic, under D1 if it passes on P1-P3 under every drawing, under D2 if it passes on P4 under every
    drawing; a missing (incomplete or step-limit) job counts against its own dynamic only. ``results``: (pair, drawing, 'run'|'ref') -> job output or None."""
    table, status = [], {}
    for pair in pairs:
        dyn = V1_DYNAMIC[pair]
        for X in RV.DRAWINGS:
            run_o, ref_o = results.get((pair, X, "run")), results.get((pair, X, "ref"))
            for obs in SC.MOTION_OBS_BY_DYNAMIC[dyn]:
                if obs in ("M1", "M2") and pair == "P1":
                    table.append([pair, X, obs, None, None, None, "not tested (symmetric pair)"])
                    continue
                if run_o is None or ref_o is None:
                    table.append([pair, X, obs, None, None, None, "missing (job incomplete or step limit)"])
                    status.setdefault((dyn, obs), []).append(False)
                    continue
                a, b = run_o["motion"], ref_o["motion"]
                if obs in ("M1", "M2"):
                    disp = b["disp01" if obs == "M1" else "disp05"]
                    near_tie = abs(disp[0] - disp[1]) <= 2.0 * SC.TAU_M1
                    ok = a[obs] == b[obs] or near_tie
                    table.append([pair, X, obs, a[obs], b[obs], abs(disp[0] - disp[1]),
                                  "pass" if ok else "fail"])
                elif obs == "M7":
                    ok = a[obs] == b[obs]
                    table.append([pair, X, obs, a[obs], b[obs], None, "pass" if ok else "fail"])
                elif obs == "M5":
                    diff = abs(RV.wrap_pi(a["M5"][0] - b["M5"][0]))
                    tol = SC.TAU_M5_NUM / b["M5"][1]
                    ok = diff <= tol
                    table.append([pair, X, obs, a["M5"], b["M5"], diff, "pass" if ok else "fail"])
                else:
                    diff = abs(a[obs] - b[obs])
                    tol = SC.TAU_M3 if obs == "M3" else SC.TAU_M4
                    ok = diff <= tol
                    table.append([pair, X, obs, a[obs], b[obs], diff, "pass" if ok else "fail"])
                status.setdefault((dyn, obs), []).append(ok)
    by_dyn = {}
    for dyn, lab in V1_DYNAMIC_LABEL.items():
        obs_d = SC.MOTION_OBS_BY_DYNAMIC[dyn]
        ok = [o for o in obs_d if status.get((dyn, o)) and all(status[(dyn, o)])]
        by_dyn[lab] = {"bearing": ok, "not_validated": [o for o in obs_d if o not in ok],
                       "pairs": [p for p in pairs if V1_DYNAMIC[p] == dyn]}
    return {"table": table, "by_dynamic": by_dyn}


def run_j0(run: Run, plan: dict, pins: dict | None) -> bool:
    """J0 (§10.3): checks, V0, V1, V2, selftests; barrier."""
    run.log("J0 begin")
    ck = {"F5": f5_selftest(run, plan, pins["interacting"] if pins else None),
          "C1_keys": c1_key_share(plan, run.prefix), "K3": k3_selftest(run.prefix)}
    k4 = SC.run_adversarial_tables()
    ck["K4"] = {"tables": k4, "fail": [t for t, p in k4.items() if p]}
    run.state["checks"].update(ck)
    for name in ("F5", "K3", "K4"):
        run.log(f"J0 {name}: {'FAIL ' + str(ck[name]['fail']) if ck[name]['fail'] else 'pass'}")
        if ck[name]["fail"]:
            run.stop(f"{name} FAIL")
    run.save()
    if run.stop_reason:
        return False
    jobs = []
    pairs = ("P3", "P4") if run.dry else ("P1", "P2", "P3", "P4")
    for pair in pairs:
        dyn = V1_DYNAMIC[pair]
        for X in RV.DRAWINGS:
            for tag, step in (("run", V1_RUN_STEP[dyn]), ("ref", RV.REFERENCE_MAX_STEP)):
                limit = CPU_LIMIT["J0_P4_ref"] if (pair == "P4" and tag == "ref") else CPU_LIMIT["J0"]
                jobs.append(Job(f"J0-V1-{pair}-{X}-{tag}", "v1", {"pair": pair, "dynamic": dyn, "drawing": X,
                                                                   "max_step": step, "prefix": run.prefix},
                                limit, "J0"))
    for X in RV.DRAWINGS:
        jobs.append(Job(f"J0-V0-{X}", "v0", {"drawing": X, "prefix": run.prefix}, CPU_LIMIT["J0"], "J0"))
    v2 = {"ns": (2, 3), "n_starts": 2, "windows": 10} if run.dry else {}
    jobs.append(Job("J0-V2-configs", "v2", dict(part="configs", prefix=run.prefix, **v2), CPU_LIMIT["J0"], "J0"))
    jobs.append(Job("J0-V2-signs", "v2", dict(part="signs", prefix=run.prefix, **v2), CPU_LIMIT["J0"], "J0"))
    Pool(run).go(jobs, run.record)
    if run.stop_reason:
        return False
    done = {jid for jid, j in run.state["jobs"].items() if j["status"] == "DONE"}
    res = {}
    for pair in pairs:
        for X in RV.DRAWINGS:
            for tag in ("run", "ref"):
                jid = f"J0-V1-{pair}-{X}-{tag}"
                out = run.load(jid) if jid in done else None
                # BUILD READING: a V1 world that hits the step limit (F9) cannot validate; its pair counts
                # as missing for the observables defined on it.
                if out is not None and out["checks"]["F9"]["incomplete"]:
                    out = None
                res[(pair, X, tag)] = out
    v1 = v1_evaluate(res, pairs)
    v0 = {"fail": []}
    for X in RV.DRAWINGS:
        a, b = f"J0-V1-P3-{X}-run", f"J0-V0-{X}"
        if a not in done or b not in done or run.load(a)["cells"] != run.load(b)["cells"]:
            v0["fail"].append(X)
    v2r = {part: run.load(f"J0-V2-{part}") if f"J0-V2-{part}" in done else None for part in ("configs", "signs")}
    v2c = {"configs_max": max((r[4] for r in v2r["configs"]["rows"]), default=None) if v2r["configs"] else None,
           "signs": v2r["signs"] and {k: v2r["signs"][k] for k in ("equal", "need", "windows")},
           "fail": ([] if v2r["configs"] and v2r["signs"] else ["V2 job incomplete"]) +
                   (v2r["configs"]["fails"] if v2r["configs"] else []) + (v2r["signs"]["fails"] if v2r["signs"] else [])}
    run.state["checks"].update({"V0": v0, "V1": v1, "V2": v2c})
    rows, bad = module_scope(pins, require_new=not run.dry)
    run.state["checks"]["scope_J0"] = {"rows": rows, "fail": bad}
    run.log(f"J0 V0: {'FAIL ' + str(v0['fail']) if v0['fail'] else 'pass'}; V1 verdict-bearing by dynamic: "
            f"{ {k: v['bearing'] for k, v in v1['by_dynamic'].items()} } (not validated: "
            f"{ {k: v['not_validated'] for k, v in v1['by_dynamic'].items()} }); V2: {'FAIL ' + str(v2c['fail']) if v2c['fail'] else 'pass'} "
            f"(largest |diff| {v2c['configs_max']}); module scope: {'FAIL ' + str(bad) if bad else 'pass'}")
    for name, c in (("V0", v0), ("V2", v2c), ("module scope", {"fail": bad})):
        if c["fail"]:
            run.stop(f"{name} FAIL")
    if not run.dry and not run.stop_reason:
        with open(PINS_TXT, "a") as fh:
            for lab, d in v1["by_dynamic"].items():
                fh.write(f"V1-BEARING {lab} {','.join(d['bearing']) or '-'} NOT-VALIDATED {','.join(d['not_validated']) or '-'}"
                         f"  # appended by run_rivals.py at J0 end, {time.strftime('%Y-%m-%d %H:%M:%S')}\n")
    run.save()
    return run.stop_reason is None


# ---- checks during the queue: F8, C1, nulls ------------------------------------------------------------

def f8_check(run: Run, dyn: str, k: int) -> list:
    outs = [run.load(m_jid("J1" if dyn == "ours" else "J3", dyn, k, X)) for X in RV.DRAWINGS]
    bad = []
    for sg in outs[0]["blurred"]:
        for j in range(len(outs[0]["blurred"][sg])):
            r0 = [o["blurred"][sg][j][0] for o in outs]
            if not (r0[0] == r0[1] == r0[2]):
                bad.append([sg, j])
    return bad


def c1_measured(run: Run, dyn: str, ks: list[int]) -> dict:
    """C1 (§9.3) at sigma 0: the share of moving, resolved shuffled windows of D1 (D2) worlds read
    with the planted sign by their driving drawing."""
    planted = 1 if dyn == "ours" else -1
    hit = tot = 0
    for k in ks:
        for X in RV.DRAWINGS:
            jid = m_jid("J1" if dyn == "ours" else "J3", dyn, k, X)
            if run.state["jobs"].get(jid, {}).get("status") != "DONE":
                continue
            o = run.load(jid)
            perm = o["shuffle"]
            recs = [o["records"][i] for i in perm]
            gaps = {d: [g[i] for i in perm] for d, g in o["gaps0"].items()}
            still = SC.still_windows(recs)
            unres = SC.unresolved_windows(gaps, still)
            for w in range(RV.N_WINDOWS):
                if still[w] or unres[w]:
                    continue
                tot += 1
                hit += int(SC.sign(gaps[X][w] - gaps[X][w + 1]) == planted)
    share = hit / tot if tot else None
    return {"windows": tot, "planted": hit, "share": share,
            "fail": [] if share is None or C1_BAND[0] <= share <= C1_BAND[1] else [f"share {share}"]}


def null_check(run: Run, plan: dict) -> dict:
    import rivals_report
    res = rivals_report.null_cells(run.rundir, run.state, plan, run.prefix)
    run.state["checks"]["nulls"] = res
    return res


def run_queue(run: Run, plan: dict) -> None:
    jobs = build_queue(run, plan)
    j2 = {j.jid for j in jobs if j.block == "J2"}
    j1 = {j.jid for j in jobs if j.block == "J1"}
    j3 = {j.jid for j in jobs if j.block == "J3"}
    flags = {"nulls": False, "c1_ours": False, "c1_reversed": False}
    m_done: dict = {}

    def on_done(job, summ):
        run.record(job, summ)
        if run.stop_reason:
            return
        if job.kind == "m" and summ["status"] == "DONE":
            key = (job.payload["dynamic"], job.payload["k"])
            m_done[key] = m_done.get(key, 0) + 1
            if m_done[key] == 3:
                bad = f8_check(run, *key)
                run.state["checks"].setdefault("F8", {"fail": []})["fail"] += [[key[0], key[1]] + b for b in bad]
                if bad:
                    run.stop(f"F8 FAIL {key}")
        finished = {jid for jid, j in run.state["jobs"].items()}
        if not flags["c1_ours"] and j1 <= finished:
            flags["c1_ours"] = True
            c1 = c1_measured(run, "ours", plan["M"]["ours"])
            run.state["checks"]["C1_ours"] = c1
            run.log(f"C1 ours: {c1}")
            if c1["fail"]:
                run.stop("C1 FAIL (ours)")
        if not flags["c1_reversed"] and j3 and j3 <= finished:
            flags["c1_reversed"] = True
            c1 = c1_measured(run, "reversed", plan["M"]["reversed"])
            run.state["checks"]["C1_reversed"] = c1
            run.log(f"C1 reversed: {c1}")
            if c1["fail"]:
                run.stop("C1 FAIL (reversed)")
        if not flags["nulls"] and j2 <= finished:
            flags["nulls"] = True
            t = time.process_time()
            res = null_check(run, plan)
            run.log(f"J6 nulls (parent, {time.process_time() - t:.1f} CPU-s): N1 {'FAIL' if res['N1']['fail'] else 'pass'}, "
                    f"N2 {'FAIL' if res['N2']['fail'] else 'pass'} (shares {res['N2']['shares']})")
            if res["N1"]["fail"] or res["N2"]["fail"]:
                run.stop("scorer null FAIL")
        run.save()

    run.state["times"]["queue_start"] = run.elapsed()
    reason = Pool(run).go(jobs, on_done)
    run.state["times"]["queue_end"] = run.elapsed()
    run.state["queue_end_reason"] = reason
    if not flags["nulls"] and not run.stop_reason:
        res = null_check(run, plan)
        if res["N1"]["fail"] or res["N2"]["fail"]:
            run.stop("scorer null FAIL")
    rows, bad = module_scope(read_pins() if not run.dry else None, require_new=not run.dry)
    run.state["checks"]["scope_end"] = {"rows": rows, "fail": bad}
    if bad:
        run.stop("module scope FAIL after the last job")
    run.save()


# ---- P, ladder, whole run --------------------------------------------------------------------------------

def pilot_jobs(run: Run, dry: bool) -> list[Job]:
    """§10.4 P: M ours n = 2 (two starts, three drawings), M reversed (one start, three drawings), R one
    world per (dynamic, n), on '{prefix}-pilot' keys never used for any result. BUILD READING: pilot
    keys are the §4.1 stream under prefix '{prefix}-pilot'; a D3 pilot world is the first interacting
    pilot key."""
    pp = f"{run.prefix}-pilot"
    jobs = []
    for k in range(1 if dry else 2):
        for X in RV.DRAWINGS:
            jobs.append(Job(f"P-ours-k{k}-{X}", "m", {"dynamic": "ours", "k": k, "drawing": X, "prefix": pp},
                            CPU_LIMIT["ours"], "P", out=False))
    for X in RV.DRAWINGS:
        jobs.append(Job(f"P-reversed-k0-{X}", "m", {"dynamic": "reversed", "k": 0, "drawing": X, "prefix": pp},
                        CPU_LIMIT["reversed"], "P", out=False))
    for dyn in R_DYNAMICS:
        for n in (2, 3, 5, 6):
            k = interacting_list(dyn, "F1", n, 1, pp)[0] if dyn in RV.EPSILONS else 0
            jobs.append(Job(f"P-{dyn}-n{n}", "r", {"dynamic": dyn, "family": "F1", "n": n, "k": k, "prefix": pp},
                            r_limit(n), "P", out=False))
    return jobs


def run_pilot(run: Run, dry: bool) -> dict:
    jobs = pilot_jobs(run, dry)
    Pool(run).go(jobs, run.record)
    cpu: dict = {}
    for j in jobs:
        rec = run.state["jobs"][j.jid]
        if rec["status"] != "DONE":
            continue
        if j.kind == "m":
            key = f"{j.payload['dynamic']}:{j.payload['drawing']}"
        else:
            key = f"R:{j.payload['dynamic']}:{j.payload['n']}"
        cpu.setdefault(key, []).append(rec["cpu"])
    means = {k: sum(v) / len(v) for k, v in cpu.items()}
    os.makedirs(os.path.join(run.rundir, "pilot"), exist_ok=True)
    with open(os.path.join(run.rundir, "pilot", "pilot.json"), "w") as fh:
        json.dump({"tracker": TRACKER, "cpu_s": cpu, "mean_cpu_s": means,
                   "jobs": {j.jid: run.state["jobs"][j.jid] for j in jobs}}, fh, indent=1)
    return means


def gate(dry: bool) -> tuple[dict | None, list[str]]:
    probs = check_package_pins() + check_interpreter()
    if dry:
        return None, probs
    pins = read_pins()
    probs += check_new_pins(pins)
    if not pins["reviewed"]:
        probs.append("pins.txt has no REVIEWED line (starscream's driver review, PROTOCOL §12)")
    if not pins["in_force"]:
        probs.append("pins.txt has no IN-FORCE line (the head's word that the run is in force)")
    return pins, probs


def whole_run(dry: bool, pilot_only: bool = False) -> str:
    rundir = os.path.join(HERE, "dry-run-scratch") if dry else (os.path.join(HERE, "pilot-only") if pilot_only else HERE)
    if not dry and pilot_only:
        # driver review m4: a pilot alone never writes the run folder's state.json.gz, so run is not blocked
        if os.path.exists(os.path.join(rundir, "state.json.gz")):
            print(f"{rundir}/state.json.gz exists: a pilot was already made there; refusing to overwrite (§16).")
            return "REFUSED"
        os.makedirs(rundir, exist_ok=True)
    elif dry:
        if os.path.exists(rundir):
            shutil.rmtree(rundir)
        os.makedirs(rundir)
    else:
        for name in ("state.json.gz", "report.json"):
            if os.path.exists(os.path.join(HERE, name)):
                print(f"{name} exists: a run has already been made here; refusing to overwrite (§16).")
                return "REFUSED"
    pins, probs = gate(dry)
    if probs:
        print("gate: FAIL\n  " + "\n  ".join(probs))
        return "REFUSED"
    prefix = "dry98" if dry else RV.PREFIX
    run = Run(rundir, prefix, dry)
    run.log(f"RUN begin ({VERSION}; dry={dry}; prefix {prefix}; workers {WORKERS})")
    run.state["times"]["start"] = time.strftime("%Y-%m-%d %H:%M:%S")
    run.state["gate"] = {"package": check_package_pins(), "interpreter": check_interpreter(),
                         "new_blobs": {n: blob_id(p)[:12] for n, p in NEW_FILES.items()}}
    means = run_pilot(run, dry)
    run.log(f"P mean CPU s: {json.dumps(means)}")
    counts = DRY_COUNTS if dry else FULL_COUNTS
    try:
        lad = ladder_decision(FULL_COUNTS, means)
    except KeyError as exc:
        lad = {"steps": [], "projected": [], "start": False, "error": f"pilot incomplete: {exc}"}
    run.state["ladder"] = lad
    run.log(f"LADDER {lad}")
    if pilot_only:
        run.state["outcome"] = "PILOT ONLY"
        run.save()
        return "PILOT ONLY"
    if not dry:
        if not lad["start"]:
            run.state["outcome"] = (f"NOT STARTED (ladder: projection over {LADDER_THRESHOLD_MIN:.0f} minutes "
                                    f"after L6; to the head)")
            run.save()
            return run.state["outcome"]
        counts = lad["counts"]
        with open(PINS_TXT, "a") as fh:
            fh.write(f"LADDER {','.join(lad['steps']) or 'none'} projected {lad['projected'][-1][1]:.1f} min"
                     f"  # appended by run_rivals.py after P, {time.strftime('%Y-%m-%d %H:%M:%S')}\n")
    plan = make_plan(counts, prefix)
    run.state["plan"] = plan
    run.state["counts"] = {"ours": counts["ours"], "reversed": counts["reversed"],
                           "R": {str(k): list(v) for k, v in counts["R"].items()}}
    run.save()
    ok = run_j0(run, plan, pins)
    run.state["times"]["J0_end"] = run.elapsed()
    if ok:
        run_queue(run, plan)
    import rivals_report
    run.log("J7 begin")
    t = time.time()
    if run.stop_reason:
        run.state["outcome"] = f"STOPPED ({run.stop_reason})"
    run.save()
    try:
        rep = rivals_report.report(rundir, workers=WORKERS, deadline=run.t0 + run.j7_cap)
        if not run.stop_reason and rep.get("stopped"):
            run.state["outcome"] = f"STOPPED ({rep.get('stopped_reason')})"
    except Exception:  # noqa: BLE001
        run.log("J7 error: " + traceback.format_exc())
        run.state["j7_error"] = traceback.format_exc()
    if run.state["outcome"] is None:
        cut = [jid for jid, j in run.state["jobs"].items() if j["status"] == "INCOMPLETE"]
        run.state["outcome"] = "INCOMPLETE" if cut else "COMPLETE"
    run.state["times"]["J7_wall"] = time.time() - t
    run.state["times"]["end"] = run.elapsed()
    overrun = run.elapsed() - run.j7_cap
    if overrun > 0:
        run.state["times"]["overrun_min"] = overrun / 60.0
    run.log(f"RUN end {run.state['outcome']} at {run.elapsed() / 60:.1f} min")
    run.save()
    if not os.path.exists(os.path.join(rundir, "report.json")):
        # §10.3: the stored outputs are scored afterwards by the same report script
        pass
    return run.state["outcome"]


# ---- selftest ---------------------------------------------------------------------------------------------

def selftest() -> int:
    """Driver selftests on bad inputs, in a scratch folder; writes nothing into the run folder."""
    probs = []
    tmp = tempfile.mkdtemp(prefix="rival98-selftest-")
    try:
        pkg = os.path.join(tmp, "pkg")
        shutil.copytree(PKG, pkg, ignore=shutil.ignore_patterns("__pycache__"))
        if check_package_pins(pkg=pkg):
            probs.append("clean copy fails the pins")
        with open(os.path.join(pkg, "flow.py"), "a") as fh:
            fh.write("\n# tamper\n")
        if not any(b.startswith("flow.py") for b in check_package_pins(pkg=pkg)):
            probs.append("a tampered flow.py passes the pins")
        fake = os.path.join(tmp, "pins.txt")
        with open(fake, "w") as fh:
            fh.write("NEW worlds/rivals.py 000000000000\n")
        if not check_new_pins(read_pins(fake)):
            probs.append("a wrong NEW pin passes")
        with open(fake, "w") as fh:
            fh.write("".join(f"NEW {n} {blob_id(p_)[:1]}\n" for n, p_ in NEW_FILES.items()))
        if len(check_new_pins(read_pins(fake))) != len(NEW_FILES):
            probs.append("a one-character NEW pin passes")
        with open(fake, "w") as fh:
            fh.write("".join(f"NEW {n} {blob_id(p_)[:12]}\n" for n, p_ in NEW_FILES.items()))
        if check_new_pins(read_pins(fake)):
            probs.append("correct 12-character NEW pins fail")
        run = Run(tmp, "selftest98", True, caps=(6.0, 9.0, 12.0))
        Pool(run, workers=2).go([Job("burn", "selftest", {"what": "burn"}, 1, "S", out=False),
                                 Job("ok", "selftest", {"what": "sleep", "seconds": 0.1}, 5, "S", out=False)], run.record)
        if run.state["jobs"]["burn"]["status"] != "INCOMPLETE" or "CPU" not in (run.state["jobs"]["burn"]["error"] or ""):
            probs.append(f"CPU limit not enforced: {run.state['jobs']['burn']}")
        if run.state["jobs"]["ok"]["status"] != "DONE":
            probs.append("a short job did not finish")
        run2 = Run(tmp, "selftest98", True, caps=(1.0, 3.0, 4.0))
        Pool(run2, workers=1).go([Job("long", "selftest", {"what": "sleep", "seconds": 20}, 60, "S", out=False),
                                  Job("late", "selftest", {"what": "sleep", "seconds": 0.1}, 60, "S", out=False)], run2.record)
        if run2.state["jobs"]["long"]["status"] != "INCOMPLETE" or not run2.state["jobs"]["late"]["not_started"]:
            probs.append(f"wall caps not enforced: {run2.state['jobs']}")
        run3 = Run(tmp, "selftest98", True, caps=(600.0, 600.0, 600.0))
        Pool(run3, workers=1).go([Job("bad", "selftest", {"what": "fail"}, 60, "J1", out=False),
                                  Job("next", "selftest", {"what": "sleep", "seconds": 0.1}, 60, "J1", out=False)], run3.record)
        if run3.stop_reason is None or not run3.state["jobs"]["next"]["not_started"]:
            probs.append("a check FAIL did not stop the run")
        k4 = SC.run_adversarial_tables()
        if any(k4.values()):
            probs.append(f"K4: {k4}")
        # V1 evaluation over the pairs actually run (dry-run bug: skipped pairs counted as missing)
        same = {"motion": SC.motion_values([[(1.0, 0.0, 0.5), (0.9, 0.3, 0.4)]] * 6, 0.0)}
        v1 = v1_evaluate({("P3", X, t): same for X in RV.DRAWINGS for t in ("run", "ref")}, ("P3",))
        if v1["by_dynamic"]["D1"]["bearing"] != ["M1", "M2", "M3", "M4", "M5"] or v1["by_dynamic"]["D2"]["bearing"]:
            probs.append(f"v1_evaluate on P3 alone: {v1['by_dynamic']}")
        # v3.1 §18.1: a missing P4 job strips D2's observables only, never D1's
        res = {("P3", X, t): same for X in RV.DRAWINGS for t in ("run", "ref")}
        res.update({("P4", X, t): same for X in RV.DRAWINGS for t in ("run", "ref")})
        res[("P4", "sweep", "ref")] = None
        v1 = v1_evaluate(res, ("P3", "P4"))
        if v1["by_dynamic"]["D1"]["bearing"] != ["M1", "M2", "M3", "M4", "M5"] or v1["by_dynamic"]["D2"]["bearing"]:
            probs.append(f"v1_evaluate with a killed P4 reference: {v1['by_dynamic']}")
        k3 = k3_selftest("selftest98")
        if k3["fail"]:
            probs.append(f"K3: {k3['fail']}")
        # §10.4's ladder as amended by v3.1 §18.3 (J0 at 120 CPU-min, floors at §10.2's per-job figures),
        # fed §10.2's block figures as the pilot means: under v3.2's 105 min threshold no step applies (88.3 min).
        # Floors: a pilot mean below §10.2's figure is raised to it; one above it is kept.
        if floored({"ours:tent": 0.1, "reversed:sweep": 241.0, "R:null:6": 50.0}) != \
                {"ours:tent": 140 * 60 / 72, "reversed:sweep": 241.0, "R:null:6": 50.0}:
            probs.append("pilot floors")
        cpu = {f"ours:{X}": 140 * 60 / 72 for X in RV.DRAWINGS}
        cpu.update({f"reversed:{X}": 42 * 60 / 30 for X in RV.DRAWINGS})
        for dyn in R_DYNAMICS:
            cpu.update({f"R:{dyn}:2": 32 * 60 / 360, f"R:{dyn}:3": 32 * 60 / 360,
                        f"R:{dyn}:5": 31 * 60 / 72, f"R:{dyn}:6": 18 * 60 / 30})
        lad = ladder_decision(FULL_COUNTS, cpu)
        got = [round(w, 1) for _s, w in lad["projected"]]
        want = [88.3]   # v3.2 §18.6: threshold 105 min, so no step applies on §10.2's figures
        if lad["steps"] != [] or got != want or not lad["start"]:
            probs.append(f"ladder arithmetic {lad['steps']} {got} (expected no step and {want})")
    finally:
        shutil.rmtree(tmp, ignore_errors=True)
    print("selftest:", "PASS" if not probs else "FAIL\n  " + "\n  ".join(probs))
    return 0 if not probs else 1


def write_candidate_pins(path: str) -> None:
    os.makedirs(os.path.dirname(path), exist_ok=True)
    plan = make_plan(FULL_COUNTS, RV.PREFIX)
    with open(path, "w") as fh:
        fh.write("# tracker #99: CANDIDATE pins for PROTOCOL v3.2 §3.5/§12, written by run_rivals.py pins.\n"
                 "# Not in force: starscream's driver review copies or corrects this into pins.txt and adds a\n"
                 "# REVIEWED line; the head adds IN-FORCE. The driver appends LADDER (after P) and V1-BEARING (after J0).\n")
        for name, pin in PACKAGE_PINS.items():
            fh.write(f"# PACKAGE {name} {pin} (checked by the driver from §3.5)\n")
        fh.write(f"# LOADER _load.py {LOADER_PIN}\n")
        for name, p in NEW_FILES.items():
            fh.write(f"NEW {name} {blob_id(p)[:12]}  # sha256 {sha256(p)}\n")
        for dyn in RV.EPSILONS:
            for n, row in plan["R"][dyn].items():
                for fam, ks in row.items():
                    fh.write(f"INTERACTING {dyn} {fam} {n} {len(ks)} {ks[-1] + 1 - len(ks)} {','.join(map(str, ks))}\n")
    print(f"wrote {path}")


def main(argv: list[str]) -> int:
    cmd = argv[1] if len(argv) > 1 else "check"
    if cmd == "check":
        probs = check_package_pins() + check_interpreter()
        pins = read_pins()
        new = check_new_pins(pins)
        rows, bad = module_scope(pins, require_new=False)
        print("package pins (§3.5) and loader:", "pass" if not check_package_pins() else check_package_pins())
        print("interpreter:", "pass" if not check_interpreter() else check_interpreter())
        print("NEW files:", "pinned and matching" if not new else new)
        print("pins.txt REVIEWED:", pins["reviewed"] or "absent", "| IN-FORCE:", pins["in_force"] or "absent")
        print("module scope (loaded so far):")
        for r in rows:
            print("  ", r)
        print("check:", "PASS" if not probs and not bad else "FAIL " + str(probs + bad))
        return 0 if not probs and not bad else 1
    if cmd == "pins":
        write_candidate_pins(os.path.join(HERE, "build", "pins-candidate.txt"))
        return 0
    if cmd == "selftest":
        return selftest()
    if cmd == "pilot":
        print(whole_run(dry="--dry" in argv, pilot_only=True))
        return 0
    if cmd == "run":
        print(whole_run(dry="--dry" in argv))
        return 0
    if cmd == "report":
        import rivals_report
        rundir = argv[2] if len(argv) > 2 else HERE
        rivals_report.report(rundir, workers=WORKERS)
        return 0
    print(__doc__)
    return 2


if __name__ == "__main__":
    sys.exit(main(sys.argv))
