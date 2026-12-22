# SPDX-License-Identifier: MIT
"""Neighbour map (tracker #56): how far one neighbour moves a cell's one-window end, against the
angle between them, both cells' heights and departures, under the tent, the sector and the sweep.

Run record: records/runs/20261027-neighbour-map/ (tracker #56; owner ratchet). Read-only use of the
package (obelisk.flow.run, obelisk.flow.gradient, obelisk.regions); nothing in package/ is changed.
Everything here is the declared synthetic law (W-030: "a declared synthetic law for test worlds
only", obelisk.flow.LAW_STATUS), speed law "gradient", activation ignored. Nothing computed here is
evidence about real writers.

    /usr/bin/python3 nbmap.py run [--cap-min 25]   # prints HEAD, pins, predictions hash; then stages
    /usr/bin/python3 nbmap.py report               # tables from out/ without recomputing
    /usr/bin/python3 nbmap.py selftest             # wiring on a handful of points (writes nothing to out/)

Quantities.
- One window: T = 0.25 law time units (#29's record spacing), from the start, under FlowSetting(drawing,
  speed_law="gradient", max_step=0.01). Cell A at azimuth 0, neighbour B at azimuth = angle.
- Displacement (the brief's quantity): |end of A with B present - end of A alone| in (x, y, height),
  both from obelisk.flow.run over T. Called FULL below.
- Screen (P0): T * |g_A(A,B) - g_A(A alone)| from obelisk.flow.gradient at the start: the neighbour's
  change to A's pull, held for the whole window. One gradient call per point, so the whole grid can be
  screened; FULL runs measure the displacement where it decides a threshold, a worst case or a drawing
  contrast, and on a random sample. P0's vector is -T * (g_pair - g_lone) (velocity = -gradient).
- Pairs whose wedges do not overlap (obelisk.regions.components) have displacement exactly 0 by the
  package's decomposition (the groups' gaps add; a lone group takes the closed form); they are counted
  as 0 without computing, and control C1 checks this with FULL runs.

Grid (the reader's grid). Heights h = s/10, s = 1..9 (reader protocol's declared h = s/10; s = 0 not
in the brief's 0.1-0.9). Departure levels 1..4 for A; 1..4 for B (level 0, a landed neighbour, only as
control C2; a landed A does not move and is not mapped). The scope declares no conversion from
departure levels to cone units (real-motion SCOPE section 2.2: "no distance per step is stated
anywhere"). This map therefore uses, as two named alternatives and selecting neither, the two
conversions the assumption audit's wedge_table.py used: 0.10 and 0.25 cone-height units per level.
Every table is printed per conversion. Angles 15, 30, 45, 60, 75, 90, 120, 180 degrees.

Declared numerical choices (package parameters, not theory):
- max_step 0.01 (probe C's two-cell setting; #29 used 0.005; at one development point the two agreed
  to 1e-5: dev/timing.py, dev/dev_output.txt).
- Tent and sweep pair volumes with section_settings z_sub=2, z_order=6, probes=12 (package defaults
  6, 8, 32): on probe C's eight tent/sweep points the displacement and P0 agreed with the defaults to
  4 decimals (dev/dev_quadrature.py, dev/dev_output.txt), at 3-7 times less cost. Stage S2e repeats the comparison at
  grid points. The sector uses its package defaults.

Stages, in this order (the wall cap cuts later stages first; a cut stage is reported INCOMPLETE):
  S0  controls C1 (no wedge overlap: FULL must be exactly 0), C2 (landed neighbour inside A's wedge),
      C3 (wedges overlap, regions apart: probe C's h 0.6 r 1.2 equal pair at 135 deg, 0.0000 at
      default quadrature there)
  S1a P0 screen, angles 120, 90, 75, 60, 45, all drawings, both conversions
  S2a FULL on the top 5 points by P0 for each (drawing, conversion, angle in 120..45)
  S2c drawing contrast: at 45, 75, 90 per conversion, the point with the largest P0 vector difference
      between two drawings, and each drawing's top-P0 point, FULL under all three drawings
  S1b P0 screen, angles 30, 15
  S2b FULL on the top 3 points by P0 for each (drawing, conversion, angle in 30, 15)
  S2d FULL on 5 random screened points per (drawing, conversion), angles 45..120 (seeded)
  S2e FULL at default quadrature, tent and sweep, the top-P0 point at 75 deg per conversion
"""
from __future__ import annotations

import gzip
import hashlib
import json
import math
import multiprocessing as mp
import os
import random
import subprocess
import sys
import time

sys.dont_write_bytecode = True
HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, "..", "..", ".."))
PKG = os.path.join(ROOT, "package", "src", "obelisk")
LOADER_DIR = os.path.join(ROOT, "records", "runs", "20261023-flow-tent-default")
OUT = os.path.join(HERE, "out")
PRED = os.path.join(HERE, "predictions.md")
sys.path.insert(0, LOADER_DIR)
import _load  # noqa: F401,E402
from obelisk.flow import LAW_STATUS, FlowCell, FlowSetting, gradient, run  # noqa: E402
from obelisk.geometry import Place  # noqa: E402
from obelisk.regions import components, covered  # noqa: E402

TRACKER = "tracker #56"
DRAWINGS = ("tent", "sector", "sweep")
T = 0.25
MAX_STEP = 0.01
LOW = {"z_sub": 2, "z_order": 6, "probes": 12}
HEIGHTS = tuple(s / 10 for s in range(1, 10))
LEVELS = (1, 2, 3, 4)
CONVERSIONS = (0.10, 0.25)          # cone units per departure level; two named alternatives, neither declared
ANGLES = (15, 30, 45, 60, 75, 90, 120, 180)
ANG_A = (120, 90, 75, 60, 45)
ANG_B = (30, 15)
THRESH = (0.01, 0.003)
MAX_WORKERS = 3
PIN_FILES = ("regions.py", "flow.py", "polar.py", "cells.py", "geometry.py")


def blob_id(path: str) -> str:
    with open(path, "rb") as f:
        data = f.read()
    return hashlib.sha1(b"blob %d\0" % len(data) + data).hexdigest()


def git(*args: str) -> str:
    try:
        return subprocess.run(["git", "-C", ROOT, *args], capture_output=True, text=True, timeout=30).stdout.strip()
    except Exception as exc:  # noqa: BLE001
        return f"(git failed: {exc})"


# ---- geometry of a grid point ------------------------------------------------------------

def setting(drawing: str, quad: str = "low") -> FlowSetting:
    extra = LOW if (quad == "low" and drawing != "sector") else {}
    return FlowSetting(drawing=drawing, speed_law="gradient", max_step=MAX_STEP, section_settings=extra)


def cell_xyz(h: float, d: float, az_deg: float) -> tuple[float, float, float]:
    r = (1.0 - h) + d
    th = math.radians(az_deg)
    return (r * math.cos(th), r * math.sin(th), h)


def pair(pt: dict) -> tuple[FlowCell, FlowCell]:
    c = pt["conv"]
    xa, ya, ha = cell_xyz(pt["hA"], pt["lA"] * c, 0.0)
    xb, yb, hb = cell_xyz(pt["hB"], pt["lB"] * c, pt["ang"])
    return FlowCell("a", xa, ya, ha), FlowCell("b", xb, yb, hb)


def overlaps(pt: dict) -> bool:
    a, b = pair(pt)
    return len(components([a.place(), b.place()])) == 1


def key(pt: dict) -> str:
    return "c%.2f|A%.1f,%g|B%.1f,%g|%d" % (pt["conv"], pt["hA"], pt["lA"], pt["hB"], pt["lB"], pt["ang"])


def grid(angles) -> list[dict]:
    pts = []
    for conv in CONVERSIONS:
        for ang in angles:
            for hA in HEIGHTS:
                for lA in LEVELS:
                    for hB in HEIGHTS:
                        for lB in LEVELS:
                            pts.append({"conv": conv, "hA": hA, "lA": lA, "hB": hB, "lB": lB, "ang": ang})
    return pts


# ---- worker jobs ---------------------------------------------------------------------------

def job_p0(args):
    pt, drawing = args[0], args[1]
    tag = args[2] if len(args) > 2 else "screen"
    t0 = time.time()
    s = setting(drawing)
    a, b = pair(pt)
    gp = gradient([a, b], s, [0])[0]
    gl = gradient([a], s, [0])[0]
    v = [-T * (gp[k] - gl[k]) for k in range(3)]
    cov = covered([a.place(), b.place()], drawing)
    return {"stage": tag, "key": key(pt), "pt": pt, "drawing": drawing, "p0": math.sqrt(sum(x * x for x in v)),
            "p0_vec": v, "lone_pull": math.sqrt(sum(x * x for x in gl)), "A_covered": cov[0], "B_covered": cov[1],
            "sec": time.time() - t0}


def job_full(args):
    pt, drawing, quad, tag = args
    t0 = time.time()
    s = setting(drawing, quad)
    a, b = pair(pt)
    lone = run([a], s, max_time=T)
    both = run([a, b], s, max_time=T)
    e1 = lone.trajectory["a"][-1]
    e2 = both.trajectory["a"][-1]
    vec = [e2[k] - e1[k] for k in (1, 2, 3)]
    start = (a.x, a.y, a.height)
    cov = covered([a.place(), b.place()], drawing)
    return {"stage": tag, "key": key(pt), "pt": pt, "drawing": drawing, "quad": quad,
            "full": math.sqrt(sum(x * x for x in vec)), "full_vec": vec,
            "lone_travel": math.dist(start, e1[1:4]), "lone_end": list(e1[1:4]), "pair_end": list(e2[1:4]),
            "A_covered": cov[0], "B_covered": cov[1], "A_landed_lone": lone.landed["a"] is not None,
            "A_landed_pair": both.landed["a"] is not None, "B_landed_pair": both.landed["b"] is not None,
            "status": both.status, "steps": both.steps, "bound_exhausted": both.bound_exhausted + lone.bound_exhausted,
            "sec": time.time() - t0}


# ---- running with a wall cap ----------------------------------------------------------------

class Runner:
    def __init__(self, cap_s: float, workers: int):
        self.t_start = time.time()
        self.cap_s = cap_s
        self.pool = mp.Pool(workers)
        self.stage_log: list[dict] = []
        self.cut = False

    def left(self) -> float:
        return self.cap_s - (time.time() - self.t_start)

    def stage(self, name: str, fn, tasks: list, sink) -> list[dict]:
        t0 = time.time()
        out: list[dict] = []
        if self.cut or self.left() <= 0:
            self.cut = True
            self.stage_log.append({"stage": name, "tasks": len(tasks), "done": 0, "status": "INCOMPLETE (not started: wall cap)",
                                   "wall_s": 0.0})
            print(f"STAGE {name}: INCOMPLETE, not started (wall cap)", flush=True)
            return out
        status = "DONE"
        try:
            for res in self.pool.imap_unordered(fn, tasks, chunksize=4 if fn is job_p0 else 1):
                out.append(res)
                sink.write(json.dumps(res) + "\n")
                if self.left() <= 0:
                    status = "INCOMPLETE (wall cap reached inside the stage)"
                    self.cut = True
                    break
        finally:
            sink.flush()
        if self.cut and status != "DONE":
            self.pool.terminate()
            self.pool = None
        rec = {"stage": name, "tasks": len(tasks), "done": len(out), "status": status, "wall_s": round(time.time() - t0, 1),
               "cpu_s_in_jobs": round(sum(r["sec"] for r in out), 1)}
        self.stage_log.append(rec)
        print(f"STAGE {name}: {status}; {len(out)} of {len(tasks)} jobs; wall {rec['wall_s']} s; job time {rec['cpu_s_in_jobs']} s",
              flush=True)
        return out

    def close(self):
        if self.pool is not None:
            self.pool.close()
            self.pool.join()


# ---- selections between stages --------------------------------------------------------------

def top_by_p0(screen: list[dict], drawing: str, conv: float, ang: int, k: int) -> list[dict]:
    rows = [r for r in screen if r["drawing"] == drawing and r["pt"]["conv"] == conv and r["pt"]["ang"] == ang and r["p0"] > 0]
    rows.sort(key=lambda r: (-r["p0"], r["key"]))
    return [r["pt"] for r in rows[:k]]


def contrast_rows(screen: list[dict]) -> dict:
    """Per point screened under all three drawings: the largest |v_d1 - v_d2| over drawing pairs."""
    by = {}
    for r in screen:
        by.setdefault(r["key"], {})[r["drawing"]] = r
    out = {}
    for k, dd in by.items():
        if len(dd) < 3:
            continue
        best, which = 0.0, None
        for i, d1 in enumerate(DRAWINGS):
            for d2 in DRAWINGS[i + 1:]:
                c = math.dist(dd[d1]["p0_vec"], dd[d2]["p0_vec"])
                if c > best:
                    best, which = c, (d1, d2)
        out[k] = {"pt": dd["tent"]["pt"], "contrast": best, "pair": which, "p0": {d: dd[d]["p0"] for d in DRAWINGS}}
    return out


def controls() -> list[tuple]:
    tasks = []
    for d in DRAWINGS:
        for conv in CONVERSIONS:   # C1: no wedge overlap
            tasks.append(({"conv": conv, "hA": 0.5, "lA": 2, "hB": 0.5, "lB": 2, "ang": 180}, d, "low", "C1"))
        # C2: a landed neighbour (level 0) inside A's wedge
        tasks.append(({"conv": 0.25, "hA": 0.5, "lA": 2, "hB": 0.5, "lB": 0, "ang": 15}, d, "low", "C2"))
        # C3: probe C's equal pair h 0.6 r 1.2 (departure 0.8 = level 3.2 at conversion 0.25) at 135 deg
        tasks.append(({"conv": 0.25, "hA": 0.6, "lA": 3.2, "hB": 0.6, "lB": 3.2, "ang": 135}, d, "low", "C3"))
    return tasks


# ---- the run ---------------------------------------------------------------------------------

def header() -> dict:
    head = git("rev-parse", "HEAD")
    pred_blob = blob_id(PRED) if os.path.exists(PRED) else "(missing)"
    pred_committed = git("ls-tree", "HEAD", os.path.relpath(PRED, ROOT))
    me_committed = git("ls-tree", "HEAD", os.path.relpath(os.path.abspath(__file__), ROOT))
    info = {
        "tracker": TRACKER,
        "HEAD": head,
        "predictions_blob": pred_blob,
        "predictions_sha256": hashlib.sha256(open(PRED, "rb").read()).hexdigest() if os.path.exists(PRED) else None,
        "predictions_at_HEAD": pred_committed,
        "script_blob": blob_id(os.path.abspath(__file__)),
        "script_at_HEAD": me_committed,
        "package_blobs": {f: blob_id(os.path.join(PKG, f)) for f in PIN_FILES},
        "loader_blob": blob_id(os.path.join(LOADER_DIR, "_load.py")),
        "flow_resolves_to": sys.modules["obelisk.flow"].__file__,
        "interpreter": sys.executable,
        "python": sys.version.split()[0],
        "law_status": LAW_STATUS,
        "settings": {"T": T, "max_step": MAX_STEP, "speed_law": "gradient", "activation": "ignored",
                     "tent_sweep_section_settings": LOW, "sector_settings": "package defaults",
                     "conversions_cone_units_per_level": CONVERSIONS, "heights": HEIGHTS, "levels": LEVELS,
                     "angles": ANGLES},
        "started": time.strftime("%Y-%m-%d %H:%M:%S %Z"),
    }
    for k, v in info.items():
        print(f"{k}: {json.dumps(v)}", flush=True)
    return info


def do_run(cap_min: float) -> None:
    info = header()
    os.makedirs(OUT, exist_ok=True)
    json.dump(info, open(os.path.join(OUT, "meta.json"), "w"), indent=1)
    runner = Runner(cap_min * 60.0, MAX_WORKERS)
    fs = gzip.open(os.path.join(OUT, "screen.jsonl.gz"), "wt")
    ff = gzip.open(os.path.join(OUT, "full.jsonl.gz"), "wt")
    zero_counts = {}
    full_done: set = set()

    def full_tasks(pts, drawings, quad, tag):
        tasks = []
        for pt in pts:
            for d in drawings:
                k = (key(pt), d, quad)
                if k in full_done:
                    continue
                full_done.add(k)
                tasks.append((pt, d, quad, tag))
        return tasks

    try:
        runner.stage("S0 controls", job_full, controls(), ff)
        p0_c2 = [({"conv": 0.25, "hA": 0.5, "lA": 2, "hB": 0.5, "lB": 0, "ang": 15}, d, "C2") for d in DRAWINGS]
        p0_c3 = [({"conv": 0.25, "hA": 0.6, "lA": 3.2, "hB": 0.6, "lB": 3.2, "ang": 135}, d, "C3") for d in DRAWINGS]
        runner.stage("S0 controls P0", job_p0, p0_c2 + p0_c3, fs)

        def screen(angles, name):
            pts = grid(angles)
            live = [p for p in pts if overlaps(p)]
            for p in pts:
                if not overlaps(p):
                    zero_counts[(p["conv"], p["ang"])] = zero_counts.get((p["conv"], p["ang"]), 0) + 1
            print(f"{name}: {len(pts)} grid points, {len(live)} with overlapping wedges (x3 drawings)", flush=True)
            return runner.stage(name, job_p0, [(p, d) for p in live for d in DRAWINGS], fs)

        scr_a = screen(ANG_A, "S1a screen 120..45")
        tasks = []
        for d in DRAWINGS:
            for conv in CONVERSIONS:
                for ang in ANG_A:
                    tasks += full_tasks(top_by_p0(scr_a, d, conv, ang, 5), [d], "low", "S2a")
        runner.stage("S2a full, top 5 by P0, 120..45", job_full, tasks, ff)

        cr = contrast_rows(scr_a)
        tasks = []
        for conv in CONVERSIONS:
            for ang in (45, 75, 90):
                cands = [v for v in cr.values() if v["pt"]["conv"] == conv and v["pt"]["ang"] == ang]
                pts = []
                if cands:
                    pts.append(max(cands, key=lambda v: (v["contrast"], key(v["pt"])))["pt"])
                for d in DRAWINGS:
                    pts += top_by_p0(scr_a, d, conv, ang, 1)
                tasks += full_tasks(pts, DRAWINGS, "low", "S2c")
        runner.stage("S2c drawing contrast", job_full, tasks, ff)

        scr_b = screen(ANG_B, "S1b screen 30, 15")
        tasks = []
        for d in DRAWINGS:
            for conv in CONVERSIONS:
                for ang in ANG_B:
                    tasks += full_tasks(top_by_p0(scr_b, d, conv, ang, 3), [d], "low", "S2b")
        runner.stage("S2b full, top 3 by P0, 30 and 15", job_full, tasks, ff)

        rng = random.Random("nbmap56-sample")
        tasks = []
        for d in DRAWINGS:
            for conv in CONVERSIONS:
                pool = sorted([r for r in scr_a if r["drawing"] == d and r["pt"]["conv"] == conv
                               and (r["key"], d, "low") not in full_done], key=lambda r: r["key"])
                if pool:
                    tasks += full_tasks([r["pt"] for r in rng.sample(pool, min(5, len(pool)))], [d], "low", "S2d")
        runner.stage("S2d full, random sample", job_full, tasks, ff)

        tasks = []
        for d in ("tent", "sweep"):
            for conv in CONVERSIONS:
                tasks += full_tasks(top_by_p0(scr_a, d, conv, 75, 1), [d], "default", "S2e")
        runner.stage("S2e full at default quadrature", job_full, tasks, ff)
    finally:
        fs.close()
        ff.close()
        runner.close()
        zc = {f"{c:.2f}|{a}": n for (c, a), n in sorted(zero_counts.items())}
        for a in ANGLES:   # 180 is never screened: count its points as no-overlap (checked here)
            if a not in ANG_A and a not in ANG_B:
                pts = grid((a,))
                assert not any(overlaps(p) for p in pts), "an angle outside the screened set has overlapping wedges"
                for conv in CONVERSIONS:
                    zc[f"{conv:.2f}|{a}"] = sum(1 for p in pts if p["conv"] == conv)
        json.dump({"stages": runner.stage_log, "no_overlap_counts": zc, "wall_s": round(time.time() - runner.t_start, 1),
                   "cut": runner.cut, "finished": time.strftime("%Y-%m-%d %H:%M:%S %Z")},
                  open(os.path.join(OUT, "stages.json"), "w"), indent=1)
    print(f"RUN END: wall {time.time() - runner.t_start:.1f} s; cut by wall cap: {runner.cut}", flush=True)
    do_report()


# ---- report ----------------------------------------------------------------------------------

def load(name: str) -> list[dict]:
    p = os.path.join(OUT, name)
    if not os.path.exists(p):
        return []
    with gzip.open(p, "rt") as f:
        return [json.loads(l) for l in f if l.strip()]


def fmt(x) -> str:
    return "   -   " if x is None else "%7.4f" % x


def do_report() -> None:
    screen = [r for r in load("screen.jsonl.gz") if r["stage"] == "screen"]
    full = load("full.jsonl.gz")
    st = json.load(open(os.path.join(OUT, "stages.json"))) if os.path.exists(os.path.join(OUT, "stages.json")) else {}
    print(f"\n==== REPORT ({TRACKER}); declared synthetic law only (W-030); displacement in cone-height units ====")
    for s in st.get("stages", []):
        print("  stage %-38s %-45s %5d of %5d  wall %7.1f s" % (s["stage"], s["status"], s["done"], s["tasks"], s["wall_s"]))
    zc = st.get("no_overlap_counts", {})
    if any(s["status"] != "DONE" for s in st.get("stages", [])) or not st:
        print("  WARNING: a stage is INCOMPLETE or the stage log is missing; every table below is on incomplete data,")
        print("  and a threshold read from a partly screened angle can be too small.")

    print("\n-- Controls (FULL; C1 must be exactly 0) --")
    for r in sorted([r for r in full if r["stage"] in ("C1", "C2", "C3")], key=lambda r: (r["stage"], r["drawing"], r["key"])):
        print("  %s %-6s %-36s FULL %.3g  lone travel %.4f  A covered %s B covered %s" % (
            r["stage"], r["drawing"], r["key"], r["full"], r["lone_travel"], r["A_covered"], r["B_covered"]))
    for r in [r for r in load("screen.jsonl.gz") if r["stage"] in ("C2", "C3")]:
        print("  P0 control %s %-6s %-36s P0 %.3g" % (r["stage"], r["drawing"], r["key"], r["p0"]))

    gl = [r for r in full if r["stage"].startswith("S2") and r["quad"] == "low"]
    fmap = {(r["key"], r["drawing"]): r for r in gl}
    smap = {(r["key"], r["drawing"]): r for r in screen}

    for conv in CONVERSIONS:
        print(f"\n-- Per angle, conversion {conv:.2f} cone units per departure level (one of two named alternatives) --")
        print("  angle | drawing | grid pts  no-overlap | max P0   n P0>=.01 n P0>=.003 | FULL run: n  max      max FULL/P0")
        for ang in ANGLES:
            for d in DRAWINGS:
                rows = [r for r in screen if r["drawing"] == d and r["pt"]["conv"] == conv and r["pt"]["ang"] == ang]
                fr = [r for r in gl if r["drawing"] == d and r["pt"]["conv"] == conv and r["pt"]["ang"] == ang]
                ratios = [r["full"] / smap[(r["key"], d)]["p0"] for r in fr if (r["key"], d) in smap and smap[(r["key"], d)]["p0"] > 1e-12]
                print("  %5d | %-6s  | %5d   %5s      | %s  %5d    %5d     | %4d  %s  %s" % (
                    ang, d, 36 * 36, zc.get(f"{conv:.2f}|{ang}", 0), fmt(max((r["p0"] for r in rows), default=None)),
                    sum(r["p0"] >= 0.01 for r in rows), sum(r["p0"] >= 0.003 for r in rows), len(fr),
                    fmt(max((r["full"] for r in fr), default=None)), fmt(max(ratios, default=None))))

    print("\n-- Threshold angles: smallest ladder angle from which every grid point is below the threshold --")
    print("   screen = by P0 on every overlapping grid point; FULL = by the FULL runs made; 'unrun' = points at")
    print("   angles >= the FULL threshold whose P0 is >= the threshold but which were not run in FULL")
    for d in DRAWINGS:
        for conv in CONVERSIONS + (None,):
            for th in THRESH:
                def thr(vals_by_angle):
                    a_star = None
                    for ang in sorted(ANGLES, reverse=True):
                        if vals_by_angle.get(ang, 0.0) >= th:
                            break
                        a_star = ang
                    return a_star
                sel = lambda r: conv is None or r["pt"]["conv"] == conv  # noqa: E731
                sv = {}
                for r in screen:
                    if r["drawing"] == d and sel(r):
                        sv[r["pt"]["ang"]] = max(sv.get(r["pt"]["ang"], 0.0), r["p0"])
                fv = {}
                for r in gl:
                    if r["drawing"] == d and sel(r):
                        fv[r["pt"]["ang"]] = max(fv.get(r["pt"]["ang"], 0.0), r["full"])
                a_s, a_f = thr(sv), thr(fv)
                unrun = 0
                if a_f is not None:
                    unrun = sum(1 for r in screen if r["drawing"] == d and sel(r) and r["pt"]["ang"] >= a_f and r["p0"] >= th
                                and (r["key"], d) not in fmap)
                print("  %-6s conv %-4s  < %.3f : screen %s deg; FULL %s deg (unrun above it with P0 >= %.3f: %d)" % (
                    d, "both" if conv is None else "%.2f" % conv, th, a_s, a_f, th, unrun))

    print("\n-- P0 against FULL on every FULL run (is the one-gradient screen conservative?) --")
    for d in DRAWINGS:
        pr = [(r["full"], smap[(r["key"], d)]["p0"], r["key"]) for r in gl if r["drawing"] == d and (r["key"], d) in smap]
        if not pr:
            continue
        rat = sorted(f / p for f, p, _ in pr if p > 1e-12)
        under = [(f, p, k) for f, p, k in pr if f > p]
        print("  %-6s n %3d  FULL/P0 min %.2f median %.2f max %.2f; runs with FULL > P0: %d %s" % (
            d, len(pr), rat[0], rat[len(rat) // 2], rat[-1], len(under),
            "; ".join("%s FULL %.4f P0 %.4f" % (k, f, p) for f, p, k in sorted(under, reverse=True)[:5])))

    print("\n-- Worst cases (FULL), top 8 per drawing --")
    for d in DRAWINGS:
        rows = sorted([r for r in gl if r["drawing"] == d], key=lambda r: -r["full"])[:8]
        for r in rows:
            print("  %-6s %-36s FULL %.4f  lone travel %.4f  A covered %s  A landed (pair) %s  P0 %s" % (
                d, r["key"], r["full"], r["lone_travel"], r["A_covered"], r["A_landed_pair"],
                fmt(smap.get((r["key"], d), {}).get("p0"))))

    print("\n-- Drawing contrast (FULL under all three drawings at the same point) --")
    keys = sorted({r["key"] for r in gl})
    rows = []
    for k in keys:
        if all((k, d) in fmap for d in DRAWINGS):
            v = {d: fmap[(k, d)] for d in DRAWINGS}
            vd = max(math.dist(v[d1]["full_vec"], v[d2]["full_vec"]) for i, d1 in enumerate(DRAWINGS) for d2 in DRAWINGS[i + 1:])
            rows.append((vd, k, v))
    for vd, k, v in sorted(rows, reverse=True):
        print("  %-36s FULL tent %.4f sector %.4f sweep %.4f | largest vector difference between drawings %.4f" % (
            k, v["tent"]["full"], v["sector"]["full"], v["sweep"]["full"], vd))
    print("\n-- Drawing contrast on the screen (P0), per conversion and angle: largest |v_d1 - v_d2| --")
    cr = contrast_rows(screen)
    for conv in CONVERSIONS:
        for ang in ANGLES:
            c = [v for v in cr.values() if v["pt"]["conv"] == conv and v["pt"]["ang"] == ang]
            if not c:
                continue
            b = max(c, key=lambda v: v["contrast"])
            big = sum(1 for v in c if v["contrast"] >= 0.003)
            print("  conv %.2f %3d deg: max %.4f at %s (%s vs %s; P0 tent %.4f sector %.4f sweep %.4f); points >= 0.003: %d of %d" % (
                conv, ang, b["contrast"], key(b["pt"]), b["pair"][0], b["pair"][1], b["p0"]["tent"], b["p0"]["sector"],
                b["p0"]["sweep"], big, len(c)))
    print("\n-- Which drawing has the largest P0, per conversion and angle (points with some P0 >= 0.003) --")
    for conv in CONVERSIONS:
        for ang in ANGLES:
            c = [v for v in cr.values() if v["pt"]["conv"] == conv and v["pt"]["ang"] == ang and max(v["p0"].values()) >= 0.003]
            if not c:
                continue
            wins = {d: sum(1 for v in c if max(v["p0"], key=v["p0"].get) == d) for d in DRAWINGS}
            print("  conv %.2f %3d deg: n %4d  largest under tent %4d sector %4d sweep %4d" % (conv, ang, len(c), wins["tent"],
                                                                                            wins["sector"], wins["sweep"]))

    print("\n-- Dependence on heights at 75 and 90 deg: max P0 over departures, rows A's height, columns B's height --")
    for conv in CONVERSIONS:
        for ang in (75, 90):
            for d in DRAWINGS:
                print(f"  conv {conv:.2f} {ang} deg {d}:   B h " + " ".join("%5.1f" % h for h in HEIGHTS))
                for hA in HEIGHTS:
                    vals = []
                    for hB in HEIGHTS:
                        m = max((r["p0"] for r in screen if r["drawing"] == d and r["pt"]["conv"] == conv and r["pt"]["ang"] == ang
                                 and r["pt"]["hA"] == hA and r["pt"]["hB"] == hB), default=0.0)
                        vals.append(m)
                    print("      A h %.1f            " % hA + " ".join("%5.1f" % (1000 * v) for v in vals) + "   (x 1e-3)")

    s2e = [r for r in full if r["stage"] == "S2e"]
    if s2e:
        print("\n-- Quadrature check (default against z_sub 2, z_order 6, probes 12) --")
        for r in s2e:
            lo = fmap.get((r["key"], r["drawing"]))
            print("  %-6s %-36s default %.5f  low %s" % (r["drawing"], r["key"], r["full"], "%.5f" % lo["full"] if lo else "-"))
    ex = [r for r in full if r["bound_exhausted"]]
    print("\nFULL runs with exhausted step bounds: %d; statuses: %s" % (len(ex), sorted({r["status"] for r in full})))


def selftest() -> None:
    pt = {"conv": 0.25, "hA": 0.6, "lA": 2, "hB": 0.6, "lB": 2, "ang": 60}
    print("selftest point", key(pt), "overlap", overlaps(pt))
    for d in DRAWINGS:
        p = job_p0((pt, d))
        print("  P0", d, "%.5f" % p["p0"], "%.2fs" % p["sec"])
    far = dict(pt, ang=180)
    r = job_full((far, "tent", "low", "selftest"))
    print("  no-overlap FULL (must be 0):", r["full"])
    assert r["full"] == 0.0
    print("  grid sizes:", len(grid(ANG_A)), len(grid(ANG_B)), "overlapping:", sum(map(overlaps, grid(ANG_A))),
          sum(map(overlaps, grid(ANG_B))))


if __name__ == "__main__":
    cmd = sys.argv[1] if len(sys.argv) > 1 else "report"
    if cmd == "run":
        cap = 25.0
        if "--cap-min" in sys.argv:
            cap = float(sys.argv[sys.argv.index("--cap-min") + 1])
        do_run(cap)
    elif cmd == "report":
        do_report()
    elif cmd == "selftest":
        selftest()
    else:
        raise SystemExit(__doc__)
