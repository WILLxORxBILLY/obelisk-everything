# SPDX-License-Identifier: MIT
"""Driver for the frozen protocol records/runs/20261024-ident-protocol/PROTOCOL.md (v5, tracker #27).

v5 run record: records/runs/20261027-ident-test-v5/ (tracker #45). A copy of the v4 run's driver
(records/runs/20261025-ident-test-v4/run_ident.py) with only what PROTOCOL §17 requires: the v5 pins
(§17.1); check_gate's blob comparison implementing rule G5 (§17.3: the three-file table, nothing else);
after J0 the cache's git hash-object logged and the run stopped if it is not CACHE_BLOB (§17.3, G5
lapsed); the §17.3 selftests; this version label. v5 is PREPARED, NOT IN FORCE; v4 governs until
Will's word (§17). After the run (which used this file at blob 1eb9fc602783, commit dc4e889), review F1
(review.md here) bound G5 to the v5 pins in code: V5_PINS and G5_TABLE, G5 off unless PINS == V5_PINS,
`check` prints "gate: FAIL" on a gate failure, and a selftest for a re-pinned driver.

v4 run record: records/runs/20261025-ident-test-v4/ (tracker #29, second attempt). A copy of the v3 run's
driver (records/runs/20261025-ident-test/run_ident.py, which STOPPED at F1) with only v4's pin of lik.py
(the route arm's new stopping rule, PROTOCOL §16) and the wall cap reduced by the v3 attempt's 157 s
(the lead: "the v3 attempt's 157 s count against Will's two hours"). Written by ratchet against the protocol;
it never modifies the package or lik.py. Section references (§) are to that PROTOCOL.md.

    /usr/bin/python3 run_ident.py check     # pins (§2.5, §13), interpreter, where obelisk.flow resolves, gate (§10)
    /usr/bin/python3 run_ident.py run       # the whole run (§9.3), 5 workers, 2 h wall cap, per-job timeouts
    /usr/bin/python3 run_ident.py report    # tables (§6) from out/, without rerunning
    /usr/bin/python3 run_ident.py selftest  # bad inputs: wrong pin, gate, payload whitelist, timeout, wall cap, CP counts

Structure. The parent alone builds the noise-free worlds (package side, J1), adds the declared
noise (§3.3) and keeps the map from job and trial ids to (stratum, start, sigma, draw, truth).
Scoring jobs receive only the fields of §4 (asserted on every job, F3) and decide one trial at a
time, in opaque-id order, with lik.score_windows / lik.score_landing / lik.decide (two-way: the same
sums restricted to the pair, ties as lik.decide). Workers are persistent processes; a job that
exceeds its timeout has its worker killed and replaced, and is INCOMPLETE (§9.4).

Driver choices the protocol leaves open, each stated where it is made:
- a truth job is one (stratum, start) with its three drawings; a scoring job one (stratum, start,
  sigma) with all its draws and three truths (§9.3); a look job one (G start, sigma);
- V1(a)'s 200 nodes: random.Random("ident27-V1").sample over the grid's node_points() order;
- V1(c): the noisy start is put on the domain by lik's §5.1 projection before the package's run
  (the package refuses heights outside [0, h_max]); a projected landed start predicts no motion;
- F1(ii) on a prefix of n windows: it qualifies when every pair of hypotheses is separated by more
  than the bound in at least one of its windows (then the true sum cannot exceed a wrong one);
- k-look groups: tie seed = SHA-256 of the group's first look key, n = k in the tie key;
- the landed-cell null control (§6) runs after J6 (J7), azimuth uniform on [0, 2 pi);
- E2's n_world is reported over all trials and over informative-prefix trials;
- job ids sent to workers are opaque (SHA-256 of the salt and a counter), the readable name stays
  in the parent; ids and tie seeds are checked to be 64-hex strings in every job (F3);
- a job that raises an F3 assertion ends the run (STOPPED); any other job error is FAIL, recorded,
  and its cells are reported FAIL (job error), not as rates; a timeout is INCOMPLETE (§9.4);
- the barrier phases (J1 before V1, J2 before F1, J3 before S1) need every job DONE: otherwise the
  run ends INCOMPLETE (V1, F1 or S1 could not be evaluated as frozen);
- results of J4-J7 are written to out/ and not kept in the parent's memory.
"""
from __future__ import annotations

import gzip
import hashlib
import json
import math
import multiprocessing as mp
import os
import queue
import random
import resource
import secrets
import subprocess
import sys
import time
import traceback

sys.dont_write_bytecode = True
HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, "..", "..", ".."))
PROTO = os.path.join(ROOT, "records", "runs", "20261024-ident-protocol")
PKG = os.path.join(ROOT, "package", "src", "obelisk")
LOADER = os.path.join(ROOT, "records", "runs", "20261023-flow-tent-default", "_load.py")
GATE_DIR = os.path.join(ROOT, "records", "runs", "20261025-flow-test-rerun")
sys.path.insert(0, PROTO)

# ---- §2.5, §13 pins -----------------------------------------------------------------------
PINS = {"regions.py": "6fff659ebe70", "flow.py": "e95d53385ea6", "polar.py": "d218bc27c520",
        "window.py": "7b034de22895", "normalize.py": "df955819509d", "cells.py": "d38ca69ad3b9",
        "geometry.py": "bfa15e79a747", "worlds/flow_world.py": "f2e499c779e5", "worlds/reading.py": "47b0e0d817c6"}
# §17.1 the v5 pin set, frozen. G5 is bound to it (§17.3, "Bound to v5, no chaining"): if PINS is not
# exactly this set (for example a copied, re-pinned driver), G5 is off and the gate requires every
# recorded blob to equal PINS. Do not edit these constants when re-pinning; review F1, tracker #45.
V5_PINS = {"regions.py": "6fff659ebe70", "flow.py": "e95d53385ea6", "polar.py": "d218bc27c520",
           "window.py": "7b034de22895", "normalize.py": "df955819509d", "cells.py": "d38ca69ad3b9",
           "geometry.py": "bfa15e79a747", "worlds/flow_world.py": "f2e499c779e5", "worlds/reading.py": "47b0e0d817c6"}
# §17.3 rule G5, the table as frozen: file -> (v5 pin, accepted recorded v4 blob). For exactly these three
# files, and only while the driver's pins are V5_PINS, the gate run's recorded blob may be the v4 blob.
# No other file, and no other id (polar.py 2cfb7bebe382 included), is accepted.
G5_TABLE = {"flow.py": ("e95d53385ea6", "694ee7f4f492"), "polar.py": ("d218bc27c520", "18dc8c661cb8"),
            "worlds/flow_world.py": ("f2e499c779e5", "cb0d33e1a421")}
# §17.2, §17.3: the sector cache's git hash-object after J0; any other value means G5 has lapsed.
CACHE_BLOB = "5ec09901ab5199ccddd8946c2c515a40c839dfb9"
SIDE_PINS = {os.path.join(PROTO, "lik.py"): "c94086e7cf8a", os.path.join(PROTO, "build_cache.py"): "9f6ead3aa121",
             LOADER: "c7c55fb3b956"}
INTERPRETER, PY_VERSION = "/usr/bin/python3", (3, 9, 6)

# ---- §3 declared design -------------------------------------------------------------------------
MINI = os.environ.get("OBELISK_IDENT_MINI") == "1"   # wiring test: development seeds and keys, never the run
DRW = ("tent", "sector", "sweep")
PAIRS = (("tent", "sector"), ("tent", "sweep"), ("sector", "sweep"))
DT, N_REC = 0.25, 6
SIGMAS = (0.001, 0.003, 0.01, 0.03, 0.05, 0.1)
D_SEEDS = list(range(200))
G_STARTS = [((1.0 - h) + dep, h) for h in (0.1, 0.3, 0.5, 0.7, 0.9) for dep in (0.05, 0.2, 0.5, 1.0, 2.0)]
D_DRAWS, G_DRAWS, LOOKS = 24, 48, 800
KS = (1, 2, 4, 8, 16, 32, 64, 100)
NULL_N = 1200
PREFIX = "ident27"
J3_SIGMAS, J4_SIGMAS = (0.003, 0.01), (0.001, 0.03, 0.05, 0.1)
S1_P = {0.003: 0.0005, 0.01: 0.02598}   # §7.1 / §7.3 (p = 0.050%, 2.598%)
GRID_ARGS = (0.005, 0.005, 1.9)
WORKERS = 5
V3_ATTEMPT_WALL = 157.0   # records/runs/20261025-ident-test/run.log: RUN end STOPPED at 157 s
WALL_CAP = 2 * 3600.0 - V3_ATTEMPT_WALL   # Will's two hours over both attempts (PROTOCOL §9.4 caps one run at 2 h)
TIMEOUT = {"grid": 900.0, "truth": 300.0, "score": 120.0, "look": 120.0, "null": 120.0}
if MINI:
    D_SEEDS = [7000, 7001, 7002]
    G_STARTS = [((1.0 - h) + dep, h) for h in (0.2, 0.6) for dep in (0.1, 0.8)]
    D_DRAWS, G_DRAWS, LOOKS, NULL_N = 2, 2, 8, 6
    KS = (1, 2, 4)
    PREFIX = "mini27"
    pass   # MINI keeps the frozen grid (0.005), so V1 is a real check
    if os.environ.get("OBELISK_IDENT_TEST_TRUTH_TIMEOUT"):   # MINI only: exercise a barrier-phase timeout
        TIMEOUT = dict(TIMEOUT, truth=float(os.environ["OBELISK_IDENT_TEST_TRUTH_TIMEOUT"]))
RUNDIR = os.environ.get("OBELISK_IDENT_DIR", HERE) if MINI else HERE
WINDOW_ARMS = ("clock", "route", "clock_dep", "route_dep")
ARMS = WINDOW_ARMS + ("landing", "start_only")
JOB_KEYS = {"job_id", "sigma", "dt", "trials"}
TRIAL_KEYS = {"trial_id", "records", "landing", "tie_seed"}
LOOK_KEYS = {"trial_id", "records", "tie_seed"}


def blob_id(path: str) -> str:
    with open(path, "rb") as fh:
        data = fh.read()
    return hashlib.sha1(b"blob %d\0" % len(data) + data).hexdigest()


def check_pins(pins=None, side=None) -> list[str]:
    bad = []
    for name, pin in (pins or PINS).items():
        got = blob_id(os.path.join(PKG, name))
        if not got.startswith(pin):
            bad.append(f"{name}: {got[:12]} != {pin}")
    for path, pin in (side or SIDE_PINS).items():
        got = blob_id(path)
        if not got.startswith(pin):
            bad.append(f"{os.path.relpath(path, ROOT)}: {got[:12]} != {pin}")
    return bad


def check_interpreter() -> list[str]:
    bad = []
    if tuple(sys.version_info[:3]) != PY_VERSION:
        bad.append(f"python {sys.version.split()[0]}")
    ref = subprocess.run([INTERPRETER, "-c", "import sys; print(sys.executable)"], capture_output=True, text=True).stdout.strip()
    if os.path.realpath(sys.executable) != os.path.realpath(ref):
        bad.append(f"interpreter {sys.executable} is not {INTERPRETER}")
    return bad


def check_resolution() -> list[str]:
    import obelisk.flow
    f = os.path.realpath(obelisk.flow.__file__)
    return [] if f.startswith(os.path.realpath(PKG)) else [f"obelisk.flow resolves to {f}, not {PKG}"]


GATE_ROWS = [("C0", d) for d in DRW] + [("C1", f"{d}/lone-only") for d in DRW] + \
    [(c, d) for c in ("C2", "C3", "C4", "C5", "C6", "C7(b)", "C7(c)", "C7(d)", "C8", "C9") for d in DRW] + \
    [("C7(a)", "sector >= tent"), ("C7(a)", "tent >= sweep")]


def g5_accepted(pins: dict) -> dict:
    """§17.3: the extra recorded blob G5 accepts per file; empty (G5 off) unless pins are exactly V5_PINS."""
    if pins != V5_PINS:
        return {}
    return {name: v4 for name, (v5, v4) in G5_TABLE.items() if pins.get(name) == v5}


def check_gate(gate_dir: str = GATE_DIR, pins: dict | None = None) -> tuple[list[str], list]:
    """§10: every listed flow-protocol row PASS in the flow rerun's criteria.json, and its pinned blobs = §2.5,
    read under rule G5 (§17.3): each recorded blob equals the pin, or, only while the pins are exactly
    V5_PINS and only for the three files of G5_TABLE, that table's v4 blob."""
    pins = PINS if pins is None else pins
    accept = g5_accepted(pins)
    bad, rows = [], []
    path = os.path.join(gate_dir, "criteria.json")
    if not os.path.exists(path):
        return [f"no {path}"], rows
    ev = json.load(open(path))
    table = {(r["criterion"], r["stratum"]): r["verdict"] for r in ev["criteria"]}
    for key in GATE_ROWS:
        v = table.get(key)
        rows.append([key[0], key[1], v])
        if v != "PASS":
            bad.append(f"gate row {key}: {v}")
    log = open(os.path.join(gate_dir, "run.log")).read()
    line = next((l for l in log.splitlines() if "CHECK pinned blobs" in l), "")
    try:
        recorded = json.loads(line[line.index("{"):line.index("}") + 1])
    except ValueError:
        recorded = {}
    for name, pin in pins.items():
        accepted = {pin} | ({accept[name]} if name in accept else set())
        if recorded.get(name) not in accepted:
            bad.append(f"gate run's pinned {name} is {recorded.get(name)}, not {' or '.join(sorted(accepted))} "
                       + ("(G5)" if accept else "(G5 off: the driver's pins are not the v5 set)"))
    return bad, rows


def check_cache(cache_path: str, expected: str = CACHE_BLOB) -> str | None:
    """§17.3: None if the cache's git hash-object is `expected`; otherwise the reason G5 has lapsed."""
    got = blob_id(cache_path)
    return None if got == expected else f"G5 lapsed: cache blob {got} != {expected}"


# ---- statistics: exact Clopper-Pearson via the regularized incomplete beta --------------------

def _betacf(a, b, x):
    qab, qap, qam = a + b, a + 1.0, a - 1.0
    c, d = 1.0, 1.0 - qab * x / qap
    d = 1.0 / (d if abs(d) > 1e-300 else 1e-300)
    h = d
    for m in range(1, 400):
        m2 = 2 * m
        aa = m * (b - m) * x / ((qam + m2) * (a + m2))
        d = 1.0 + aa * d
        d = 1.0 / (d if abs(d) > 1e-300 else 1e-300)
        c = 1.0 + aa / c if abs(1.0 + aa / c) > 1e-300 else 1e-300
        h *= d * c
        aa = -(a + m) * (qab + m) * x / ((a + m2) * (qap + m2))
        d = 1.0 + aa * d
        d = 1.0 / (d if abs(d) > 1e-300 else 1e-300)
        c = 1.0 + aa / c if abs(1.0 + aa / c) > 1e-300 else 1e-300
        de = d * c
        h *= de
        if abs(de - 1.0) < 1e-15:
            break
    return h


def betainc(a, b, x):
    if x <= 0.0:
        return 0.0
    if x >= 1.0:
        return 1.0
    lbt = math.lgamma(a + b) - math.lgamma(a) - math.lgamma(b) + a * math.log(x) + b * math.log(1.0 - x)
    if x < (a + 1.0) / (a + b + 2.0):
        return math.exp(lbt) * _betacf(a, b, x) / a
    return 1.0 - math.exp(lbt) * _betacf(b, a, 1.0 - x) / b


def beta_ppf(q, a, b):
    lo, hi = 0.0, 1.0
    for _ in range(200):
        mid = 0.5 * (lo + hi)
        if betainc(a, b, mid) < q:
            lo = mid
        else:
            hi = mid
    return 0.5 * (lo + hi)


def clopper_pearson(k: int, n: int, level: float = 0.95) -> tuple[float, float]:
    if n == 0:
        return (0.0, 1.0)
    alpha = 1.0 - level
    lo = 0.0 if k == 0 else beta_ppf(alpha / 2.0, k, n - k + 1)
    hi = 1.0 if k == n else beta_ppf(1.0 - alpha / 2.0, k + 1, n - k)
    return lo, hi


def s1_stops(k: int, n: int, p: float) -> bool:
    lo, hi = clopper_pearson(k, n, 0.99)
    return hi < p / 2.0 or lo > 2.0 * p


# ---- package side (J1): noise-free paired worlds, landing records, informative labels -------------

def _pkg():
    import _load  # noqa: F401  (lik already loaded it; obelisk without its __init__)
    from obelisk.cells import Configuration
    from obelisk.flow import FlowCell, FlowSetting, run
    from obelisk.worlds import flow_world
    return Configuration, FlowCell, FlowSetting, run, flow_world


def truth_job(stratum: str, i: int) -> dict:
    """One start under the three drawings: records 0..5 (configurations only), the landing record,
    and the informative labels (from the trajectory; parent only, never passed to a job)."""
    Configuration, FlowCell, FlowSetting, run, flow_world = _pkg()
    out = {"stratum": stratum, "i": i, "worlds": {}}
    for d in DRW:
        if stratum == "D":
            w = flow_world.generate_flow_world(seed=D_SEEDS[i], n_cells=1, n_records=N_REC, interval=DT,
                                               setting=FlowSetting(drawing=d))
        else:
            r, h = G_STARTS[i]
            w = flow_world.generate_flow_world(seed=i, n_cells=1, n_records=N_REC, interval=DT, setting=FlowSetting(drawing=d),
                                               start=Configuration([FlowCell("c1", r, 0.0, h).to_cell()]))
        recs = []
        for c in w.configurations:
            p = c.cells()[0].place()
            recs.append([p.x, p.y, p.height])
        lab = w.configurations[0].labels[0]
        rows = w.trajectory[lab]
        lt = w.landed[lab]
        win_bad, win_loose = [], []
        for k in range(N_REC - 1):
            t0, t1 = k * DT, (k + 1) * DT
            landed_by = lt is not None and lt <= t1 + 1e-12
            floor = any(t0 < row[0] <= t1 + 1e-12 and row[3] == 0.0 for row in rows)
            win_bad.append(landed_by or floor)
            win_loose.append(landed_by or recs[k + 1][2] == 0.0)   # predict.py's looser definition (reported only)
        x0, y0, h0 = recs[0]
        lr = run([FlowCell("x", x0, y0, h0)], FlowSetting(drawing=d), max_time=50.0, max_steps=200000)
        _, lx, ly, lh, _ = lr.trajectory["x"][-1]
        out["worlds"][d] = {"records": recs, "landing": [lx, ly, lh], "landing_status": lr.status,
                            "landed_gen": lr.landed["x"] is not None, "window_uninformative": win_bad,
                            "window_uninformative_loose": win_loose,
                            "bound_exhausted_landing": lr.bound_exhausted}
    return out


# ---- worker side ----------------------------------------------------------------------------------

_MODEL = None


def _model(cache_path):
    global _MODEL
    if _MODEL is None:
        import lik
        _MODEL = lik.Model(lik.SectorCache.load(cache_path))
    return _MODEL


def decide_pair(rows, pair, tie_key):
    """lik.decide restricted to two hypotheses (§5.4): same sums, same tie rule."""
    import lik
    idx = [lik.DRAWINGS.index(p) for p in pair]
    tot = {k: sum(r[k] for r in rows) for k in idx}
    best = min(tot.values())
    tied = [k for k in idx if tot[k] == best]
    return lik.DRAWINGS[tied[0] if len(tied) == 1 else random.Random(tie_key).choice(tied)], len(tied) > 1


def _decisions(rows, tie, arm, n):
    import lik
    d3, t3 = lik.decide(rows, f"{tie}|{arm}|{n}|")
    out = {"3": d3, "t3": t3}
    for pair in PAIRS:
        name = "-".join(pair)
        dp, tp = decide_pair(rows, pair, f"{tie}|{arm}|{n}|{name}")
        out[name], out["t" + name] = dp, tp
    return out


def _hex64(v) -> bool:
    return isinstance(v, str) and len(v) == 64 and all(c in "0123456789abcdef" for c in v)


def _check_payload(job: dict, keys: set) -> None:
    """F3 (§4): only the whitelisted fields, opaque ids and tie seeds, trials in id order."""
    assert set(job) == JOB_KEYS, f"F3: job keys {sorted(job)}"
    assert _hex64(job["job_id"]), "F3: job id not opaque"
    assert isinstance(job["sigma"], float) and isinstance(job["dt"], float), "F3: sigma/dt types"
    for t in job["trials"]:
        assert set(t) == keys, f"F3: trial keys {sorted(t)}"
        assert _hex64(t["trial_id"]) and _hex64(t["tie_seed"]), "F3: trial id or tie seed not opaque"
    ids = [t["trial_id"] for t in job["trials"]]
    assert ids == sorted(ids), "F3: trials not in id order"


def score_job(job: dict, cache_path: str, extra: bool) -> dict:
    """§4: one (stratum, start, sigma) job; trials in id order, one decision per trial from its payload.
    ``extra`` (J2, sigma = 0 only): also return the scores and the three predictions' separations F1 needs."""
    import lik
    _check_payload(job, TRIAL_KEYS)   # the whole payload is checked before anything is computed
    model = _model(cache_path)
    sigma, dt = job["sigma"], job["dt"]
    out = []
    oc0, ex0 = model.outside_cache, lik.bound_exhausted[0]
    for t in job["trials"]:
        assert set(t) == TRIAL_KEYS, f"F3: trial keys {sorted(t)}"
        recs = [tuple(p) for p in t["records"]]
        sc = lik.score_windows(model, recs, sigma, dt)
        lsc, lst = lik.score_landing(model, recs[0], tuple(t["landing"]))
        dec = {}
        for arm in WINDOW_ARMS:
            dec[arm] = {n: _decisions(sc[arm][:n], t["tie_seed"], arm, n) for n in range(1, len(recs))}
        dec["landing"] = {1: _decisions([lsc], t["tie_seed"], "landing", 1)}
        dec["start_only"] = {1: _decisions([sc["start_only"]], t["tie_seed"], "start_only", 1)}
        rec = {"trial_id": t["trial_id"], "dec": dec, "landing_not_landed": sum(s != "landed" for s in lst)}
        if extra:
            sep = []
            for w in range(len(recs) - 1):
                ends = [lik.predict_end(model, recs[w], d, dt) for d in lik.DRAWINGS]
                sep.append([math.dist(ends[a], ends[b]) for a, b in ((0, 1), (0, 2), (1, 2))])
            lands = [lik.predict_landing(model, recs[0], d)[0] for d in lik.DRAWINGS]
            rec["scores"] = {a: sc[a] for a in WINDOW_ARMS}
            rec["landing_scores"] = lsc
            rec["clock_sep"] = sep
            rec["landing_sep"] = [math.dist(lands[a], lands[b]) for a, b in ((0, 1), (0, 2), (1, 2))]
        out.append(rec)
    return {"trials": out, "outside_cache": model.outside_cache - oc0, "bound_exhausted": lik.bound_exhausted[0] - ex0}


def look_job(job: dict, cache_path: str) -> dict:
    """§6 k_look: window-0 clock scores of each look (one look at a time; the k-groups are summed by the parent)."""
    import lik
    _check_payload(job, LOOK_KEYS)
    model = _model(cache_path)
    oc0, ex0 = model.outside_cache, lik.bound_exhausted[0]
    out = []
    for t in job["trials"]:
        lik._MEMO.clear()   # per look, as score_windows does per world (driver review R1: memory, no sharing)
        r0, r1 = tuple(t["records"][0]), tuple(t["records"][1])
        out.append({"trial_id": t["trial_id"], "s": [math.dist(r1, lik.predict_end(model, r0, d, job["dt"])) ** 2 for d in lik.DRAWINGS]})
    lik._MEMO.clear()
    return {"trials": out, "outside_cache": model.outside_cache - oc0, "bound_exhausted": lik.bound_exhausted[0] - ex0}


def null_job(job: dict, cache_path: str) -> dict:
    """§6 landed-cell null control: one window per trial, every window arm, n = 1."""
    import lik
    _check_payload(job, LOOK_KEYS)
    model = _model(cache_path)
    oc0, ex0 = model.outside_cache, lik.bound_exhausted[0]
    out = []
    for t in job["trials"]:
        recs = [tuple(p) for p in t["records"]]
        sc = lik.score_windows(model, recs, job["sigma"], job["dt"])
        out.append({"trial_id": t["trial_id"], "dec": {a: _decisions(sc[a][:1], t["tie_seed"], a, 1) for a in WINDOW_ARMS}})
    lik._MEMO.clear()
    return {"trials": out, "outside_cache": model.outside_cache - oc0, "bound_exhausted": lik.bound_exhausted[0] - ex0}


def worker_loop(wid, inq, outq, cache_path):
    c0 = time.process_time()
    while True:
        item = inq.get()
        if item is None:
            break
        jid, kind, payload = item
        t0, p0 = time.time(), time.process_time()
        try:
            if kind == "truth":
                res = truth_job(*payload)
            elif kind == "score":
                res = score_job(payload, cache_path, payload["sigma"] == 0.0)
            elif kind == "look":
                res = look_job(payload, cache_path)
            elif kind == "null":
                res = null_job(payload, cache_path)
            elif kind == "selftest-sleep":
                time.sleep(payload)
                res = {}
            else:
                raise ValueError(kind)
            outq.put((wid, jid, "DONE", res, time.time() - t0, time.process_time() - p0, None))
        except Exception:  # noqa: BLE001
            outq.put((wid, jid, "FAIL", None, time.time() - t0, time.process_time() - p0, traceback.format_exc()))
    ru = resource.getrusage(resource.RUSAGE_SELF)
    outq.put((wid, None, "EXIT", {"cpu_whole": ru.ru_utime + ru.ru_stime, "cpu_jobs_and_idle": time.process_time() - c0}, 0, 0, None))


# ---- parent: worker pool with per-job timeouts and the wall cap -----------------------------------

class Pool:
    def __init__(self, n, cache_path, log, t_start, wall_cap):
        self.ctx = mp.get_context("fork")
        self.n, self.cache_path, self.log, self.t_start, self.wall_cap = n, cache_path, log, t_start, wall_cap
        self.outq = self.ctx.Queue()
        self.workers = {}
        self.worker_cpu = []
        self.next_wid = 0
        for _ in range(n):
            self._spawn()

    def _spawn(self):
        wid = self.next_wid
        self.next_wid += 1
        inq = self.ctx.Queue()
        p = self.ctx.Process(target=worker_loop, args=(wid, inq, self.outq, self.cache_path), daemon=True)
        p.start()
        self.workers[wid] = {"p": p, "inq": inq, "job": None, "t0": None}

    def run(self, jobs, on_result):
        """jobs: list of (jid, kind, payload, timeout) in queue order. on_result(jid, status, res, wall, cpu, err)
        returns False to stop the run. Returns 'done', 'stopped' or 'wall cap'."""
        pending = list(jobs)
        stop = None
        while True:
            for wid, w in list(self.workers.items()):
                if w["job"] is None and pending and stop is None:
                    jid, kind, payload, tmo = pending.pop(0)
                    w["job"], w["t0"], w["tmo"], w["kind"] = jid, time.time(), tmo, kind
                    w["inq"].put((jid, kind, payload))
            busy = [w for w in self.workers.values() if w["job"] is not None]
            if not busy and (not pending or stop):
                for jid, kind, payload, tmo in pending:
                    on_result(jid, "INCOMPLETE", None, 0.0, 0.0, f"not started ({stop})")
                return stop or "done"
            try:
                wid, jid, status, res, wall, cpu, err = self.outq.get(timeout=1.0)
                if status == "EXIT":
                    self.worker_cpu.append(res)
                    continue
                if wid in self.workers and self.workers[wid]["job"] == jid:
                    self.workers[wid]["job"] = None
                    if not on_result(jid, status, res, wall, cpu, err) and stop is None:
                        stop = "stopped"
            except queue.Empty:
                pass
            now = time.time()
            if now - self.t_start >= self.wall_cap and stop != "wall cap":
                stop = "wall cap"
                self.log(f"CAP wall reached at {now - self.t_start:.0f} s: killing running jobs, starting none")
                for wid, w in list(self.workers.items()):
                    if w["job"] is not None:
                        self._kill(wid, on_result, "wall cap")
            for wid, w in list(self.workers.items()):
                if w["job"] is not None and now - w["t0"] > w["tmo"]:
                    self.log(f"TIMEOUT {w['job']} after {now - w['t0']:.0f} s")
                    self._kill(wid, on_result, "timeout")
                    if stop is None:
                        self._spawn()

    def _kill(self, wid, on_result, why):
        w = self.workers.pop(wid)
        w["p"].kill()
        w["p"].join()
        on_result(w["job"], "INCOMPLETE", None, time.time() - w["t0"], 0.0, why)

    def close(self):
        for w in self.workers.values():
            w["inq"].put(None)
        deadline = time.time() + 30
        alive = list(self.workers.values())
        while alive and time.time() < deadline:
            try:
                wid, jid, status, res, *_ = self.outq.get(timeout=1.0)
                if status == "EXIT":
                    self.worker_cpu.append(res)
            except queue.Empty:
                pass
            alive = [w for w in alive if w["p"].is_alive()]
        for w in self.workers.values():
            w["p"].join(timeout=5)
            if w["p"].is_alive():
                w["p"].kill()
                w["p"].join()


# ---- the run ------------------------------------------------------------------------------------

def noise_key(stratum, i, sigma, j):
    return f"{PREFIX}|{stratum}|{i}|{sigma!r}|{j}"


def look_key(g, sigma, j):
    return f"{PREFIX}-look|G|{g}|{sigma!r}|{j}"


def sha(s: str) -> str:
    return hashlib.sha256(s.encode()).hexdigest()


def noisy_world(recs, land, sigma, key):
    rng = random.Random(key)
    nz = [[v + rng.gauss(0.0, sigma) for v in p] for p in recs]
    nl = [v + rng.gauss(0.0, sigma) for v in land]
    return nz, nl


class Run:
    def __init__(self, rundir):
        self.rundir = rundir
        self.out = os.path.join(rundir, "out")
        os.makedirs(self.out, exist_ok=True)
        self.logfh = open(os.path.join(rundir, "run.log"), "a")
        self.salt = secrets.token_hex(16)
        self.counter = 0
        self.maps = {}          # job name -> {"stratum", "i", "sigma", "trials": {trial_id: (truth, draw)}}
        self.names = {}         # opaque job id (what a worker sees) -> readable job name (parent only)
        self.keep = lambda name: True   # which results stay in memory (barrier phases)
        self.results = {}       # job id -> result
        self.status = {}        # job id -> {status, wall, cpu, err}
        self.checks = {}
        self.outcome = None
        self.t_start = time.time()

    def log(self, msg):
        self.logfh.write(f"{time.strftime('%Y-%m-%dT%H:%M:%S%z')} {msg}\n")
        self.logfh.flush()

    def tid(self):
        self.counter += 1
        return sha(f"{self.salt}|{self.counter}")

    def save(self, name, obj):
        with gzip.open(os.path.join(self.out, name + ".json.gz"), "wt") as fh:
            json.dump(obj, fh)

    def on_result(self, oid, status, res, wall, cpu, err):
        jid = self.names.get(oid, oid)
        self.status[jid] = {"status": status, "wall": wall, "cpu": cpu, "error": err}
        self.log(f"END {jid} {status} wall {wall:.2f} s cpu {cpu:.2f} s" + (f" ({err.strip().splitlines()[-1] if err else ''})" if status != "DONE" else ""))
        if status == "DONE":
            self.save(jid, {"job": jid, "result": res, "map": self.maps.get(jid)})
            if jid.startswith("score") and not self.check_f2(jid, res):
                return False
            if self.keep(jid):
                self.results[jid] = res
        elif status == "FAIL":
            self.log(f"FAIL {jid}: {err}")
            if err and "AssertionError: F3" in err:
                self.checks.setdefault("F3", []).append({"job": jid, "error": err.strip().splitlines()[-1]})
                return False     # F3 ends the run (§9.4); other job errors are recorded and the run goes on
        return True

    def check_f2(self, jid, res):
        """F2: noisy record 0 bit-identical across truths (checked when built) and the canary's
        decision identical across the three truths of every draw."""
        if not jid.startswith("score"):
            return True
        m = self.maps[jid]
        by_draw = {}
        for t in res["trials"]:
            truth, j = m["trials"][t["trial_id"]]
            by_draw.setdefault(j, set()).add(t["dec"]["start_only"][1]["3"])
        bad = [j for j, s in by_draw.items() if len(s) != 1]
        if bad:
            self.checks.setdefault("F2", []).append({"job": jid, "draws": bad})
            self.log(f"F2 FAIL in {jid}: canary differs across truths at draws {bad[:5]}")
            return False
        return True

    # -- payloads --
    def score_payload(self, stratum, i, sigma, truths, draws):
        jid = f"score-{stratum}-{i}-{sigma!r}"
        trials, tmap = [], {}
        for j in range(draws):
            key = noise_key(stratum, i, sigma, j)
            r0 = None
            for d in DRW:
                w = truths[(stratum, i)]["worlds"][d]
                nz, nl = noisy_world(w["records"], w["landing"], sigma, key)
                if r0 is None:
                    r0 = nz[0]
                elif nz[0] != r0:
                    self.checks.setdefault("F2", []).append({"job": jid, "record0": key})
                tid = self.tid()
                trials.append({"trial_id": tid, "records": nz, "landing": nl, "tie_seed": sha(key)})
                tmap[tid] = (d, j)
        trials.sort(key=lambda t: t["trial_id"])
        self.maps[jid] = {"stratum": stratum, "i": i, "sigma": sigma, "trials": tmap}
        oid = self.tid()
        self.names[oid] = jid
        return (oid, "score", {"job_id": oid, "sigma": float(sigma), "dt": DT, "trials": trials}, TIMEOUT["score"])

    def look_payload(self, g, sigma, truths):
        jid = f"look-G-{g}-{sigma!r}"
        trials, tmap = [], {}
        for j in range(LOOKS):
            key = look_key(g, sigma, j)
            for d in DRW:
                w = truths[("G", g)]["worlds"][d]
                rng = random.Random(key)
                r0 = [v + rng.gauss(0.0, sigma) for v in w["records"][0]]
                r1 = [v + rng.gauss(0.0, sigma) for v in w["records"][1]]
                if d == DRW[0]:
                    r0_first = r0
                elif r0 != r0_first:
                    self.checks.setdefault("F2", []).append({"job": jid, "record0": key})
                tid = self.tid()
                trials.append({"trial_id": tid, "records": [r0, r1], "tie_seed": sha(key)})
                tmap[tid] = (d, j)
        trials.sort(key=lambda t: t["trial_id"])
        self.maps[jid] = {"stratum": "G", "i": g, "sigma": sigma, "trials": tmap}
        oid = self.tid()
        self.names[oid] = jid
        return (oid, "look", {"job_id": oid, "sigma": float(sigma), "dt": DT, "trials": trials}, TIMEOUT["look"])

    def null_payload(self, sigma):
        jid = f"null-{sigma!r}"
        trials, tmap = [], {}
        for j in range(NULL_N):
            key = f"{PREFIX}-null|{sigma!r}|{j}"
            rng = random.Random(key)
            h = rng.uniform(0.0, 0.9)
            az = rng.uniform(0.0, 2.0 * math.pi)
            p = [(1.0 - h) * math.cos(az), (1.0 - h) * math.sin(az), h]
            s = [v + rng.gauss(0.0, sigma) for v in p]
            e = [v + rng.gauss(0.0, sigma) for v in p]
            tid = self.tid()
            trials.append({"trial_id": tid, "records": [s, e], "tie_seed": sha(key)})
            tmap[tid] = (None, j)
        trials.sort(key=lambda t: t["trial_id"])
        self.maps[jid] = {"stratum": "null", "i": None, "sigma": sigma, "trials": tmap}
        oid = self.tid()
        self.names[oid] = jid
        return (oid, "null", {"job_id": oid, "sigma": float(sigma), "dt": DT, "trials": trials}, TIMEOUT["null"])

    def cpu_now(self):
        a = resource.getrusage(resource.RUSAGE_SELF)
        b = resource.getrusage(resource.RUSAGE_CHILDREN)
        return a.ru_utime + a.ru_stime, b.ru_utime + b.ru_stime

    def all_done(self, jobs) -> list:
        """Names of jobs of a barrier phase that did not end DONE."""
        return [self.names.get(j[0], j[0]) for j in jobs if self.status.get(self.names.get(j[0], j[0]), {}).get("status") != "DONE"]

    def phase(self, pool, jobs, name):
        self.log(f"PHASE {name}: {len(jobs)} jobs")
        r = pool.run(jobs, self.on_result)
        p, c = self.cpu_now()
        jobs_cpu = sum(v.get("cpu") or 0.0 for v in self.status.values())
        self.log(f"PHASE {name} {r}; wall {time.time() - self.t_start:.0f} s; cpu parent {p:.0f} s, reaped children {c:.0f} s, "
                 f"in-job CPU so far {jobs_cpu:.0f} s (live workers' whole-process CPU is reaped at the end)")
        return r

    def go(self) -> str:
        import lik
        import build_cache
        self.log(f"RUN start: MINI={int(MINI)} prefix {PREFIX}; salt {self.salt}; pins {json.dumps({k: blob_id(os.path.join(PKG, k))[:12] for k in PINS})}; "
                 f"side {json.dumps({os.path.relpath(k, ROOT): blob_id(k)[:12] for k in SIDE_PINS})}; driver {blob_id(os.path.abspath(__file__))[:12]}; "
                 f"ident_report.py {blob_id(os.path.join(HERE, 'ident_report.py'))[:12]}")
        # J0: grid build (child process, 15 min timeout), V1(a)
        cache_path = os.path.join(self.rundir, "work", "sector_cache.json")
        os.makedirs(os.path.dirname(cache_path), exist_ok=True)
        t0 = time.time()
        ctx = mp.get_context("fork")

        def _build():
            cache, n, nq, wall = build_cache.build(*GRID_ARGS, WORKERS)
            cache.dump(cache_path)
            print(f"grid {n} nodes, {nq} need quadrature, wall {wall:.1f} s", flush=True)

        pb = ctx.Process(target=_build)
        pb.start()
        pb.join(TIMEOUT["grid"])
        if pb.is_alive():
            pb.kill()
            pb.join()
            self.log("TIMEOUT grid build")
            return self.finish("INCOMPLETE", "grid build timed out")
        if pb.exitcode != 0:
            return self.finish("STOPPED", "grid build failed")
        self.log(f"J0 grid built in {time.time() - t0:.1f} s wall; cache blob {blob_id(cache_path)[:12]}")
        lapsed = check_cache(cache_path)   # §17.3: the detector; on a mismatch no scoring job starts
        self.log(f"J0 cache git hash-object {blob_id(cache_path)}; required {CACHE_BLOB}: {'MISMATCH' if lapsed else 'equal'}")
        if lapsed:
            return self.finish("STOPPED", lapsed)
        cache = lik.SectorCache.load(cache_path)
        nodes = list(cache.node_points())
        pick = random.Random("ident27-V1").sample(range(len(nodes)), min(200, len(nodes)))
        v1a = []
        for k in pick:
            i, j, r, h = nodes[k]
            v1a.append(lik.exact_grad(r, h, "sector") == (cache.gr[i][j], cache.gh[i][j]))
        self.checks["V1a"] = {"nodes": len(v1a), "equal": sum(v1a)}
        self.log(f"V1(a): {sum(v1a)}/{len(v1a)} nodes equal")
        if not all(v1a):
            return self.finish("STOPPED", "V1(a) failed")
        pool = Pool(WORKERS, cache_path, self.log, self.t_start, WALL_CAP)
        try:
            return self._phases(pool, cache_path)
        finally:
            pool.close()
            self.worker_cpu = pool.worker_cpu

    def _phases(self, pool, cache_path):
        import lik
        # J1 truth
        jobs = [(f"truth-D-{i}", "truth", ("D", i), TIMEOUT["truth"]) for i in range(len(D_SEEDS))] + \
               [(f"truth-G-{g}", "truth", ("G", g), TIMEOUT["truth"]) for g in range(len(G_STARTS))]
        r = self.phase(pool, jobs, "J1 truth")
        if r != "done":
            return self.finish("INCOMPLETE" if r == "wall cap" else "STOPPED", f"J1 {r}")
        miss = self.all_done(jobs)
        if miss:
            return self.finish("INCOMPLETE", f"J1 jobs not DONE, V1 cannot be evaluated: {miss[:10]}")
        self.truths = {(self.results[j]["stratum"], self.results[j]["i"]): self.results[j] for j, *_ in jobs}
        # V1(b), (c), (d) in the parent, with the cached model
        model = lik.Model(lik.SectorCache.load(cache_path))
        exact = lik.Model(None)
        Configuration, FlowCell, FlowSetting, run, flow_world = _pkg()
        worst = {d: 0.0 for d in DRW}
        for (st, i), tr in self.truths.items():
            for d in DRW:
                recs = tr["worlds"][d]["records"]
                for w in range(N_REC - 1):
                    worst[d] = max(worst[d], math.dist(lik.predict_end(model, tuple(recs[w]), d, DT), tuple(recs[w + 1])))
        v1b = worst["tent"] <= 1e-9 and worst["sweep"] <= 1e-9 and worst["sector"] <= 1e-4
        rng = random.Random("ident27-V1c")
        starts = [self.truths[("D", i)]["worlds"]["tent"]["records"][0] for i in range(len(D_SEEDS))] + \
                 [self.truths[("G", g)]["worlds"]["tent"]["records"][0] for g in range(len(G_STARTS))] + \
                 [self.truths[("D", i)]["worlds"]["tent"]["records"][0] for i in range(min(75, len(D_SEEDS)))]
        v1c = 0.0
        for p in starts:
            s = tuple(v + rng.gauss(0.0, 0.1) for v in p)
            rr, th, hh = lik.to_rh(s)
            rr, hh, landed = lik.onto_domain(rr, hh)
            s0 = lik.to_xyz(rr, th, hh)
            if landed:
                ref = s0
            else:
                o = run([FlowCell("x", *s0)], FlowSetting(drawing="sector"), max_time=DT)
                ref = tuple(o.trajectory["x"][-1][1:4])
            v1c = max(v1c, math.dist(lik.predict_end(model, s, "sector", DT), ref))
        v1d = 0.0
        for (st, i), tr in self.truths.items():
            for d in DRW:
                w = tr["worlds"][d]
                v1d = max(v1d, math.dist(lik.predict_landing(model, tuple(w["records"][0]), d)[0], tuple(w["landing"])))
        self.checks["V1"] = {"b_worst": worst, "c_worst": v1c, "c_starts": len(starts), "d_worst": v1d,
                             "pass": v1b and v1c <= 1e-4 and v1d <= 1e-4}
        self.log(f"V1(b) worst {worst}; V1(c) worst {v1c:.3e} over {len(starts)}; V1(d) worst {v1d:.3e}")
        if not self.checks["V1"]["pass"]:
            return self.finish("STOPPED", "V1 failed")
        # J2: sigma = 0, F1
        jobs = [self.score_payload(st, i, 0.0, self.truths, 1) for st, n in (("D", len(D_SEEDS)), ("G", len(G_STARTS))) for i in range(n)]
        r = self.phase(pool, jobs, "J2 sigma=0")
        if r != "done":
            return self.finish("INCOMPLETE" if r == "wall cap" else "STOPPED", f"J2 {r}")
        miss = self.all_done(jobs)
        if miss:
            return self.finish("INCOMPLETE", f"J2 jobs not DONE, F1 cannot be evaluated: {miss[:10]}")
        f1 = self.check_f1([self.names[j[0]] for j in jobs])
        self.checks["F1"] = f1
        self.log(f"F1: {json.dumps({k: v for k, v in f1.items() if k != 'violations'})}; violations {f1['violations'][:5]}")
        if not f1["pass"]:
            return self.finish("STOPPED", "F1 failed")
        # J3, S1
        jobs = [self.score_payload("D", i, s, self.truths, D_DRAWS) for s in J3_SIGMAS for i in range(len(D_SEEDS))]
        r = self.phase(pool, jobs, "J3")
        if r != "done":
            return self.finish("INCOMPLETE" if r == "wall cap" else "STOPPED", f"J3 {r}")
        miss = self.all_done(jobs)
        if miss:
            return self.finish("INCOMPLETE", f"J3 jobs not DONE, S1 cannot be evaluated on its frozen counts: {miss[:10]}")
        self.keep = lambda name: name.startswith("truth")   # J4-J7 results are on disk only (memory)
        s1 = {}
        for s in J3_SIGMAS:
            k, n = self.errors("D", s, "clock", 1)
            lo, hi = clopper_pearson(k, n, 0.99)
            s1[repr(s)] = {"errors": k, "trials": n, "ci99": [lo, hi], "p": S1_P[s], "stop": s1_stops(k, n, S1_P[s])}
        self.checks["S1"] = s1
        self.log(f"S1: {json.dumps(s1)}")
        if any(v["stop"] for v in s1.values()) and not MINI:
            return self.finish("STOPPED", "S1 stop")
        if self.checks.get("F2"):
            return self.finish("STOPPED", "F2 failed")
        # J4, J5, J6, J7
        for name, jobs in (
                ("J4", [self.score_payload("D", i, s, self.truths, D_DRAWS) for s in J4_SIGMAS for i in range(len(D_SEEDS))]),
                ("J5", [self.score_payload("G", g, s, self.truths, G_DRAWS) for s in SIGMAS for g in range(len(G_STARTS))]),
                ("J6", [self.look_payload(g, s, self.truths) for s in SIGMAS for g in range(len(G_STARTS))]),
                ("J7 null", [self.null_payload(s) for s in SIGMAS])):
            r = self.phase(pool, jobs, name)
            if self.checks.get("F2"):
                return self.finish("STOPPED", f"{name}: F2 failed")
            if r == "stopped":
                return self.finish("STOPPED", f"{name}: a check failed")
            if r == "wall cap":
                return self.finish("INCOMPLETE", f"wall cap during {name}")
        bad = [k for k, v in self.status.items() if v["status"] != "DONE"]
        if bad:
            return self.finish("INCOMPLETE", f"jobs not DONE (their cells are INCOMPLETE or FAIL): {bad[:10]}")
        return self.finish("COMPLETE", "")

    def errors(self, stratum, sigma, arm, n, informative=False):
        k = m = 0
        for jid, mp_ in self.maps.items():
            if not jid.startswith("score") or mp_["stratum"] != stratum or mp_["sigma"] != sigma or jid not in self.results:
                continue
            for t in self.results[jid]["trials"]:
                truth, _ = mp_["trials"][t["trial_id"]]
                if informative and not self.prefix_informative(stratum, mp_["i"], n):
                    continue
                m += 1
                k += t["dec"][arm][n]["3"] != truth
        return k, m

    def prefix_informative(self, stratum, i, n):
        ws = self.truths[(stratum, i)]["worlds"]
        return not any(ws[d]["window_uninformative"][w] for d in DRW for w in range(n))

    def check_f1(self, jids):
        viol, checked = [], {"bound": 0, "separated": 0}
        bounds = {"clock": {"tent": 1e-8 ** 2, "sweep": 1e-8 ** 2, "sector": 1e-4 ** 2}, "route": 2e-3 ** 2, "route_dep": 2e-3 ** 2}
        pairs = ((0, 1), (0, 2), (1, 2))
        for jid in jids:
            res, mp_ = self.results[jid], self.maps[jid]
            for t in res["trials"]:
                truth, _ = mp_["trials"][t["trial_id"]]
                xi = DRW.index(truth)
                nwin = len(t["scores"]["clock"])
                for arm in ("clock", "route", "route_dep"):
                    for n in range(1, nwin + 1):
                        s_true = sum(row[xi] for row in t["scores"][arm][:n])
                        lim = n * (bounds[arm][truth] if arm == "clock" else bounds[arm])
                        checked["bound"] += 1
                        if not s_true <= lim:
                            viol.append({"job": jid, "truth": truth, "arm": arm, "n": n, "what": "bound", "S": s_true, "limit": lim})
                        if arm == "clock":
                            sep_ok = all(any(t["clock_sep"][w][p] > 1e-3 for w in range(n)) for p in range(3))
                        else:
                            if not self.prefix_informative(mp_["stratum"], mp_["i"], n):
                                continue
                            sep_ok = all(any(math.sqrt(t["scores"][arm][w][y]) > 1e-2 for w in range(n)) for y in range(3) if y != xi)
                        if sep_ok:
                            checked["separated"] += 1
                            if t["dec"][arm][n]["3"] != truth:
                                viol.append({"job": jid, "truth": truth, "arm": arm, "n": n, "what": "error"})
                s_l = t["landing_scores"][xi]
                checked["bound"] += 1
                if not s_l <= 1e-4 ** 2:
                    viol.append({"job": jid, "truth": truth, "arm": "landing", "what": "bound", "S": s_l})
                if min(t["landing_sep"]) > 1e-3:
                    checked["separated"] += 1
                    if t["dec"]["landing"][1]["3"] != truth:
                        viol.append({"job": jid, "truth": truth, "arm": "landing", "what": "error"})
        return {"pass": not viol, "checked": checked, "violations": viol}

    def finish(self, outcome, why):
        self.outcome = {"outcome": outcome, "reason": why, "wall": time.time() - self.t_start}
        self.log(f"RUN end: {outcome} {why}; wall {self.outcome['wall']:.0f} s")
        return outcome


def main(argv):
    cmd = argv[0] if argv else ""
    if cmd == "check":
        import lik  # noqa: F401
        bad = check_pins() + check_interpreter() + check_resolution()
        gbad, rows = check_gate()
        print("check:", "OK" if not bad else "; ".join(bad))
        print("gate:", "OK" if not gbad else "FAIL: " + "; ".join(gbad))
        return 0 if not (bad or gbad) else 1
    if cmd == "run":
        import lik  # noqa: F401
        bad = check_pins() + check_interpreter() + check_resolution()
        gbad, rows = check_gate()
        if bad or gbad:
            print("REFUSED: " + "; ".join(bad + gbad))
            return 2
        if MINI and os.path.realpath(RUNDIR).startswith(os.path.realpath(HERE)):
            print("REFUSED: MINI needs OBELISK_IDENT_DIR outside the run folder.")
            return 2
        if os.path.exists(os.path.join(RUNDIR, "out")) and os.listdir(os.path.join(RUNDIR, "out")):
            print("REFUSED: out/ is not empty.")
            return 2
        R = Run(RUNDIR)
        R.log(f"CHECK pins, interpreter, resolution OK; gate rows {json.dumps(rows)}")
        R.gate_rows = rows
        try:
            R.go()
        except Exception:  # noqa: BLE001  (a driver error is a STOPPED run, recorded)
            R.log("DRIVER ERROR " + traceback.format_exc())
            R.finish("STOPPED", "driver error (see run.log)")
        finally:
            p, c = R.cpu_now()
            state = {"outcome": R.outcome, "checks": R.checks, "status": R.status, "cpu_parent": p, "cpu_children_reaped": c,
                     "worker_cpu": getattr(R, "worker_cpu", []), "salt": R.salt, "gate_rows": rows,
                     "truths": {f"{k[0]}-{k[1]}": v for k, v in getattr(R, "truths", {}).items()}}
            with gzip.open(os.path.join(RUNDIR, "state.json.gz"), "wt") as fh:
                json.dump(state, fh)
            R.log(f"CPU: parent {p:.0f} s, children {c:.0f} s, total {(p + c) / 3600:.2f} core-h")
        import ident_report as report
        report.write(RUNDIR)
        print("outcome:", R.outcome)
        return 0
    if cmd == "report":
        import ident_report as report
        report.write(RUNDIR)
        return 0
    if cmd == "selftest":
        return selftest()
    print(__doc__)
    return 2


def selftest() -> int:
    ok = True
    bad = check_pins(dict(PINS, **{"flow.py": "000000000000"}))
    print("wrong package pin ->", bad); ok &= any(b.startswith("flow.py") for b in bad)
    bad = check_pins(side={os.path.join(PROTO, "lik.py"): "000000000000"})
    print("wrong lik.py pin ->", bad); ok &= any("lik.py" in b for b in bad)
    import tempfile
    tmp = tempfile.mkdtemp(prefix="ident-selftest-")
    ev = json.load(open(os.path.join(GATE_DIR, "criteria.json")))
    for r in ev["criteria"]:
        if r["criterion"] == "C3" and r["stratum"] == "sector":
            r["verdict"] = "FAIL"
    json.dump(ev, open(os.path.join(tmp, "criteria.json"), "w"))
    open(os.path.join(tmp, "run.log"), "w").write(open(os.path.join(GATE_DIR, "run.log")).read())
    gbad, _ = check_gate(tmp)
    print("gate with C3 sector FAIL ->", gbad); ok &= gbad == ["gate row ('C3', 'sector'): FAIL"]
    gbad, _ = check_gate()
    print("real gate ->", gbad or "OK"); ok &= not gbad
    # §17.3 G5: the gate's blob check, on copies of the real gate run's run.log with one recorded id changed
    real_log = open(os.path.join(GATE_DIR, "run.log")).read()

    def _gate_with(name, old, new):
        d = tempfile.mkdtemp(prefix="ident-selftest-g5-")
        json.dump(json.load(open(os.path.join(GATE_DIR, "criteria.json"))), open(os.path.join(d, "criteria.json"), "w"))
        assert f'"{name}": "{old}"' in real_log
        open(os.path.join(d, "run.log"), "w").write(real_log.replace(f'"{name}": "{old}"', f'"{name}": "{new}"'))
        return check_gate(d)[0]
    for name, old, new, want_fail in (("polar.py", "18dc8c661cb8", "2cfb7bebe382", True),
                                      ("flow.py", "694ee7f4f492", "000000000000", True),
                                      ("flow.py", "694ee7f4f492", "2cfb7bebe382", True),
                                      ("worlds/flow_world.py", "cb0d33e1a421", "000000000000", True),
                                      ("regions.py", "6fff659ebe70", "000000000000", True),
                                      ("flow.py", "694ee7f4f492", "e95d53385ea6", False),
                                      ("polar.py", "18dc8c661cb8", "d218bc27c520", False),
                                      ("worlds/flow_world.py", "cb0d33e1a421", "f2e499c779e5", False)):
        gbad = _gate_with(name, old, new)
        print(f"G5: gate run recorded {name} {new} ->", gbad or "OK")
        acc = g5_accepted(PINS)
        ok &= (gbad == [f"gate run's pinned {name} is {new}, not {' or '.join(sorted({PINS[name]} | ({acc[name]} if name in acc else set())))} (G5)"]) if want_fail else not gbad
    # review F1: G5 is bound to the v5 pins. A driver whose pins are not exactly V5_PINS (one v5 pin changed,
    # as a copied, re-pinned driver would be) gets no G5 exception: the real gate record then fails on the
    # three G5 files, and `check` prints "gate: FAIL".
    print("G5 with the v5 pins ->", g5_accepted(V5_PINS)); ok &= g5_accepted(V5_PINS) == {n: v4 for n, (v5, v4) in G5_TABLE.items()}
    for name, new in (("worlds/flow_world.py", "f2e499c779e6"), ("flow.py", "0123456789ab"), ("regions.py", "6fff659ebe71")):
        repinned = dict(V5_PINS, **{name: new})
        gbad, _ = check_gate(GATE_DIR, repinned)
        print(f"G5 with {name} re-pinned to {new}: G5 {g5_accepted(repinned) or 'off'} -> gate", gbad)
        ok &= g5_accepted(repinned) == {} and len(gbad) >= 3 and all("G5 off" in b for b in gbad) \
            and {b.split()[3] for b in gbad} >= set(G5_TABLE)
    import contextlib
    import io
    saved = dict(PINS)
    PINS["worlds/flow_world.py"] = "f2e499c779e6"   # the reviewer's adversarial case, in-process
    try:
        buf = io.StringIO()
        with contextlib.redirect_stdout(buf):
            rc = main(["check"])
    finally:
        PINS.clear()
        PINS.update(saved)
    text = buf.getvalue()
    print("check with worlds/flow_world.py re-pinned ->", rc, text.strip().replace("\n", " | ")[:300])
    ok &= rc == 1 and "\ngate: FAIL" in "\n" + text and PINS == V5_PINS
    # §17.3 the cache-hash stop: check_cache on a file of another hash, and a run whose J0 builds one
    other = os.path.join(tmp, "other_cache.json")
    open(other, "w").write("not the sector grid")
    msg = check_cache(other)
    print("cache of another hash ->", msg); ok &= bool(msg) and msg.startswith("G5 lapsed")
    print("cache of the required hash ->", check_cache(other, blob_id(other)) or "OK"); ok &= check_cache(other, blob_id(other)) is None
    import build_cache
    orig_build = build_cache.build

    class _Other:
        def dump(self, path):
            open(path, "w").write("not the sector grid")
    build_cache.build = lambda *a: (_Other(), 0, 0, 0.0)
    try:
        rdir = tempfile.mkdtemp(prefix="ident-selftest-cache-")
        R = Run(rdir)
        got = R.go()
    finally:
        build_cache.build = orig_build
    rlog = open(os.path.join(rdir, "run.log")).read()
    print("run whose J0 cache has another hash ->", got, R.outcome["reason"], "; out/ files:", os.listdir(R.out),
          "; PHASE lines:", rlog.count("PHASE"))
    ok &= got == "STOPPED" and R.outcome["reason"].startswith("G5 lapsed") and not os.listdir(R.out) \
        and "PHASE" not in rlog and "MISMATCH" in rlog
    # S1 counts (§7.3): sigma 0.003 stop iff >= 26; sigma 0.01 stop iff <= 152 or >= 819 (n = 14,400)
    c1 = [k for k in range(0, 60) if s1_stops(k, 14400, 0.0005)]
    c2lo = max(k for k in range(0, 400) if s1_stops(k, 14400, 0.02598))
    c2hi = min(k for k in range(400, 1200) if s1_stops(k, 14400, 0.02598))
    print(f"S1 counts: sigma 0.003 first stop {c1[0]}; sigma 0.01 stops <= {c2lo} or >= {c2hi}")
    ok &= c1[0] == 26 and c2lo == 152 and c2hi == 819
    lo, hi = clopper_pearson(0, 14400, 0.99)
    print(f"CP99 at 0/14400: upper {hi:.6f} (protocol: 0.0368%)"); ok &= abs(hi - 0.000368) < 2e-6
    # F3: a payload with an extra key raises in the job
    try:
        score_job({"job_id": "0" * 64, "sigma": 0.01, "dt": DT, "trials": [], "truth": "tent"}, "", False)
        ok = False
        print("F3: extra job key NOT caught")
    except AssertionError as e:
        print("F3: extra job key caught:", e)
    try:
        score_job({"job_id": "0" * 64, "sigma": 0.01, "dt": DT,
                   "trials": [{"trial_id": "a" * 64, "records": [], "landing": [], "tie_seed": "b" * 64, "drawing": "tent"}]}, "", False)
        ok = False
        print("F3: extra trial key NOT caught")
    except AssertionError as e:
        print("F3: extra trial key caught:", e)
    try:
        score_job({"job_id": "score-D-12-truth=tent", "sigma": 0.01, "dt": DT, "trials": []}, "", False)
        ok = False
        print("F3: readable job id NOT caught")
    except AssertionError as e:
        print("F3: readable job id caught:", e)
    # a timeout and the wall cap
    logs = []
    pool = Pool(2, "", logs.append, time.time(), 6.0)
    seen = {}
    r = pool.run([("s1", "selftest-sleep", 0.2, 5.0), ("s2", "selftest-sleep", 30, 2.0), ("s3", "selftest-sleep", 30, 60.0),
                  ("s4", "selftest-sleep", 0.1, 60.0)],
                 lambda jid, st, res, w, c, err: seen.__setitem__(jid, (st, err)) or True)
    pool.close()
    print("pool:", r, seen)
    ok &= seen["s1"][0] == "DONE" and seen["s2"] == ("INCOMPLETE", "timeout") and seen["s3"] == ("INCOMPLETE", "wall cap") and r == "wall cap"
    print("SELFTEST", "PASS" if ok else "FAIL", tmp)
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
