# SPDX-License-Identifier: MIT
"""Does the error floor belong to the plug-in rule or to the data? (tracker #49)

Run record: records/runs/20261027-rule-floor/ (brief.md there). Written by ratchet. It reuses the
observer's forward model of the identifiability protocol, records/runs/20261024-ident-protocol/lik.py
(blob c94086e7cf8a), unchanged, and generates the noise-free worlds with the package through
obelisk.worlds.flow_world.generate_flow_world as #29's driver does (records/runs/20261025-ident-test-v4/
run_ident.py, truth_job: the minimal generating path is copied, nothing of its gate logic is imported).

    /usr/bin/python3 rule_floor.py check    # HEAD, predictions.md sha256, pins, cache hash, interpreter; V-checks
    /usr/bin/python3 rule_floor.py plan     # noise-free planning prediction (linear-Gaussian model; no blurred record)
    /usr/bin/python3 rule_floor.py run      # designs A, A-MC, B; writes results.json and work/scores.json.gz
    RF49_SMOKE=1 RF49_OUT=<dir> /usr/bin/python3 rule_floor.py run   # wiring test: tiny counts, no error tables

Three decision rules on one window (R0 noisy start, R1 noisy end, dt = 0.25):
- plug-in (#29's clock arm): s_X = |R1 - P_X(R0)|^2, P_X = lik.predict_end. Lower is better.
- linearised errors-in-variables ("lin"): e = R1 - P_X(R0); J_X = d P_X / d start at R0 by central
  differences in (r, h) with step DELTA (the start's azimuth is conserved by a lone cell); in the frame
  (radial at R0's azimuth, tangential, height) the 3-D Jacobian is blockdiag(J_X on (radial, height),
  r'/r0 on tangential), r' the predicted end radius and r0 R0's radius (exact under azimuth conservation);
  Sigma_X / sigma^2 = I + J3 J3^T; s_X = e^T Sigma_X^-1 e + log det(Sigma_X / sigma^2). The constant
  3 log sigma^2 is common to the hypotheses and dropped. Lower is better. The perturbed starts go through
  lik.onto_domain like the centre, so J is the derivative of the composed map the plug-in rule uses.
- Monte-Carlo marginal ("mc"): log p(R0, R1 | X) ~ log (1/M) sum_m N(R1; P_X(s_m), sigma^2 I),
  s_m = R0 + sigma z_m (flat prior on the true start), M = 200, the same z_m for every hypothesis and
  truth (common random numbers), samples projected by lik.onto_domain inside predict_end. Higher is better.
For k looks the brief's rules sum the per-look scores (log marginals for mc), as #29 did for plug-in.

Additions to the brief (design A only; flagged in predictions.md for the head to keep or strike before the run).
Summing per-look scores treats every look as having its own unknown start; in design A the k looks share one
start. The planning model (plan.json) shows that per-look summing keeps the pull toward the more contracting
flow for lin as for plug-in. So three pooled-start rules, which use one start estimate per group of k looks:
- pplug: start estimate = mean of the k noisy starts; s_X = k |mean noisy end - P_X(start estimate)|^2.
- plin: the linearised joint likelihood of k looks sharing one start (flat prior), J at the start estimate:
  s_X = k e^T (I + J3 J3^T)^-1 e / sigma^2 + log det(I + J3 J3^T), e = mean noisy end - P_X(start estimate).
- mcj: joint MC marginal of the k looks, s_m = start estimate + sigma / sqrt(k) z_m, M = 200 (MC subset only).
At k = 1 they coincide with plug, lin and mc. Terms common to the hypotheses are dropped.

Driver choices the brief leaves open, stated where they are made:
- seeds and keys: prefix "rf49". Design A look noise: random.Random("rf49-look|G|{g}|{sigma!r}|{j}"),
  record 0 (x, y, h) then record 1, as #29's look keys (which were "ident27-look|..."); the key has no truth,
  so the three truths share record 0 bit for bit (asserted). MC samples: random.Random("rf49-mc|G|{g}|{sigma!r}|{j}"),
  M x 3 gauss. Design B stand starts: generate_flow_world(seed=B_SEED0 + i) with B_SEED0 = 4_900_000, the
  package's own start sampler (_start, the D distribution of PROTOCOL §3.1; the brief's "§6" is §3.1);
  stand noise: random.Random("rf49-stand|{i}|{sigma!r}"), record 0 then record 1.
- predictions and Jacobians depend on R0 only, and R0 is shared by the three truths, so they are computed
  once per draw and scored against the three truths' R1 (equal to recomputing per truth; lik is deterministic).
- lik._MEMO is cleared per draw / per stand, as #29's look job did per look.
- ties (exact equality of the summed scores): broken by random.Random(sha256(first key + "|rule|k")).choice,
  counted, as lik.decide does with #29's tie seeds.
- k-groups (A): consecutive draws, floor(400 / k) groups per (start, truth, sigma), as #29.
- B trials: trial t at N uses stands t*N .. t*N + N - 1 of one pool of B_POOL stands, so the cells for
  different N share stands (nested); within a cell, trials use disjoint stands and are independent.
- MC starts (A-MC): G 0, 5, 9, 12, chosen before the run from #29's published per-start look errors
  (report.json k_look per_start): 0 (h 0.1, departure 0.05), 5 (h 0.3, 0.05) and 9 (h 0.3, 2.0) carry the
  sigma = 0.03 floor at k = 100 (0.667, 0.667, 0.292); 12 (h 0.5, 0.5) has none at 0.03 (0.0) and some at
  0.1 (0.125). MC decisions are formed at every k, not only k = 1 (summing per-look log marginals is the
  likelihood of independent looks, so the larger k cost nothing more); k = 1 is the brief's, the rest are
  reported as an addition.

Standard library only (/usr/bin/python3 3.9.6, as #29).
"""
from __future__ import annotations

import gzip
import hashlib
import json
import math
import multiprocessing as mp
import os
import random
import resource
import subprocess
import sys
import time

T_PROCESS_START = time.time()
sys.dont_write_bytecode = True
HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, "..", "..", ".."))
PROTO = os.path.join(ROOT, "records", "runs", "20261024-ident-protocol")
PKG = os.path.join(ROOT, "package", "src", "obelisk")
LOADER = os.path.join(ROOT, "records", "runs", "20261023-flow-tent-default", "_load.py")
V4 = os.path.join(ROOT, "records", "runs", "20261025-ident-test-v4")
V5 = os.path.join(ROOT, "records", "runs", "20261027-ident-test-v5")
CACHE = os.path.join(V5, "work", "sector_cache.json")
CACHE_BLOB = "5ec09901ab5199ccddd8946c2c515a40c839dfb9"
PREDICTIONS = os.path.join(HERE, "predictions.md")
sys.path.insert(0, PROTO)

# v5 pins (records/runs/20261027-ident-test-v5/pins-verified.txt), full blob ids; the run stops on any difference.
PINS = {"regions.py": "6fff659ebe704bba39d8c3894413a87f3fdc4867", "flow.py": "e95d53385ea6eb571e0125c9be2942e166bf2432",
        "polar.py": "d218bc27c52077b4583e5d2f60982eb0e2dce29e", "worlds/flow_world.py": "f2e499c779e52bb0fc5468ef9b4da5a608c118cf",
        "cells.py": "d38ca69ad3b97061ff13a48ad431b359b4fdc794", "geometry.py": "bfa15e79a74705b54721d3e7c8393cfcbe3d05da"}
SIDE_PINS = {os.path.join(PROTO, "lik.py"): "c94086e7cf8a2196a26cf44cfcc3c88862ce0fd0",
             LOADER: "c7c55fb3b956792e51e3cbd7e2a3cfd1c32e5fab"}
INTERPRETER, PY_VERSION = "/usr/bin/python3", (3, 9, 6)

# ---- design -------------------------------------------------------------------------------------
SMOKE = os.environ.get("RF49_SMOKE") == "1"
OUT = os.environ.get("RF49_OUT", HERE) if SMOKE else HERE
DRW = ("tent", "sector", "sweep")
DT = 0.25
DELTA = 1e-3          # central-difference step in (r, h) for J (stable to ~1e-4 relative over 3e-5..3e-3, measured)
SIGMAS = (0.01, 0.03, 0.05, 0.1)
G_ALL = [((1.0 - h) + dep, h) for h in (0.1, 0.3, 0.5, 0.7, 0.9) for dep in (0.05, 0.2, 0.5, 1.0, 2.0)]
# #29's informative G starts, read from records/runs/20261025-ident-test-v4/report.json, k_look[*].per_start[g].informative
# (also checked at run time against that file):
G_INF = [0, 1, 2, 5, 6, 7, 8, 9, 11, 12, 13, 14, 16, 17, 18, 19, 22, 23, 24]
A_DRAWS = 400
KS = (1, 2, 4, 8, 16, 32, 64, 100)
MC_STARTS, MC_SIGMAS, MC_M = (0, 5, 9, 12), (0.03, 0.1), 200
B_SEED0, B_POOL = 4_900_000, 30_000
B_NS, B_TRIALS = (1, 3, 10, 30, 100), 300
WORKERS = 5
WALL_CAP = 90 * 60.0 - 120.0   # brief: at most 90 min of compute; 2 min kept for the parent's tables and files
CHUNK_A_DRAWS, CHUNK_MC_DRAWS, CHUNK_B = 100, 25, 250
if SMOKE:
    G_INF, A_DRAWS, KS = [0, 9], 8, (1, 2, 4)
    SIGMAS = (0.03, 0.1)
    MC_STARTS, MC_SIGMAS, MC_M = (9,), (0.03,), 20
    B_POOL, B_NS, B_TRIALS = 24, (1, 3), 4
    CHUNK_A_DRAWS, CHUNK_MC_DRAWS, CHUNK_B = 4, 4, 8
PREFIX = "rf49" if not SMOKE else "smoke49"


def blob_id(path: str) -> str:
    with open(path, "rb") as fh:
        data = fh.read()
    return hashlib.sha1(b"blob %d\0" % len(data) + data).hexdigest()


def sha256_file(path: str) -> str:
    with open(path, "rb") as fh:
        return hashlib.sha256(fh.read()).hexdigest()


def sha(s: str) -> str:
    return hashlib.sha256(s.encode()).hexdigest()


def log(msg: str) -> None:
    print(f"[{time.strftime('%H:%M:%S')} +{time.time() - T_PROCESS_START:7.1f}s] {msg}", flush=True)


# ---- exact Clopper-Pearson (copied from #29's run_ident.py) ----------------------------------------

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


def clopper_pearson(k: int, n: int, level: float = 0.95):
    if n == 0:
        return (0.0, 1.0)
    alpha = 1.0 - level
    lo = 0.0 if k == 0 else beta_ppf(alpha / 2.0, k, n - k + 1)
    hi = 1.0 if k == n else beta_ppf(1.0 - alpha / 2.0, k + 1, n - k)
    return lo, hi


# ---- checks -------------------------------------------------------------------------------------

def git(*args) -> str:
    return subprocess.run(["git", "-C", ROOT, *args], capture_output=True, text=True).stdout.strip()


def preamble() -> list[str]:
    """Print HEAD, predictions.md sha256, pins and the cache hash; return the list of failures."""
    bad = []
    log(f"tracker #49 rule_floor.py blob {blob_id(os.path.abspath(__file__))}; SMOKE={int(SMOKE)} out {OUT}")
    log(f"git rev-parse HEAD: {git('rev-parse', 'HEAD')}")
    if os.path.exists(PREDICTIONS):
        log(f"predictions.md sha256: {sha256_file(PREDICTIONS)}")
    else:
        log("predictions.md: MISSING")
        bad.append("predictions.md missing")
    for name, pin in PINS.items():
        got = blob_id(os.path.join(PKG, name))
        log(f"pin package/src/obelisk/{name} {got}{'' if got == pin else '  != v5 ' + pin}")
        if got != pin:
            bad.append(f"pin {name}")
    for path, pin in SIDE_PINS.items():
        got = blob_id(path)
        log(f"pin {os.path.relpath(path, ROOT)} {got}{'' if got == pin else '  != ' + pin}")
        if got != pin:
            bad.append(f"pin {os.path.relpath(path, ROOT)}")
    got = git("hash-object", CACHE) if os.path.exists(CACHE) else "MISSING"
    log(f"sector cache {os.path.relpath(CACHE, ROOT)} git hash-object {got}{'' if got == CACHE_BLOB else '  != ' + CACHE_BLOB}")
    if got != CACHE_BLOB:
        bad.append("sector cache hash")
    if os.path.realpath(sys.executable) != os.path.realpath(INTERPRETER) and tuple(sys.version_info[:3]) != PY_VERSION:
        bad.append(f"interpreter {sys.executable} {sys.version_info[:3]}")
    log(f"interpreter {sys.executable} {'.'.join(map(str, sys.version_info[:3]))}")
    import lik  # noqa: F401
    import obelisk.flow
    where = os.path.realpath(obelisk.flow.__file__)
    log(f"obelisk.flow resolves to {where}")
    if where != os.path.realpath(os.path.join(PKG, "flow.py")):
        bad.append("obelisk.flow resolution")
    with open(os.path.join(V4, "report.json")) as f:
        rep = json.load(f)
    inf = sorted(int(g) for g, v in rep["k_look"]["0.03"]["per_start"].items() if v["informative"])
    if not SMOKE and inf != G_INF:
        bad.append(f"informative G starts differ from #29 report.json: {inf}")
    log(f"#29 informative G starts (report.json k_look per_start): {inf} ({len(inf)})")
    return bad


# ---- the model side ------------------------------------------------------------------------------

_MODEL = None


def model():
    global _MODEL
    if _MODEL is None:
        import lik
        _MODEL = lik.Model(lik.SectorCache.load(CACHE))
    return _MODEL


def end_rh(m, r, h, d):
    """The composed map the plug-in rule uses, in (r, h): lik.onto_domain, then lik.flow over DT."""
    import lik
    r, h, landed = lik.onto_domain(r, h)
    if landed:
        return r, h
    path, _, _ = lik.flow(m, r, h, d, "gradient", max_time=DT)
    return path[-1][1], path[-1][2]


def pred_jac(m, R0, d):
    """Plug-in prediction P_X(R0) (3-D, = lik.predict_end) and the lin rule's ingredients:
    J (2x2 on (radial, height), row-major a, b, c, e), the tangential factor r'/r0, and R0's azimuth."""
    import lik
    r0, th, h0 = lik.to_rh(R0)
    er, eh = end_rh(m, r0, h0, d)
    P = lik.to_xyz(er, th, eh)
    a1, b1 = end_rh(m, r0 + DELTA, h0, d)
    a0, b0 = end_rh(m, r0 - DELTA, h0, d)
    c1, e1 = end_rh(m, r0, h0 + DELTA, d)
    c0, e0 = end_rh(m, r0, h0 - DELTA, d)
    J = ((a1 - a0) / (2 * DELTA), (c1 - c0) / (2 * DELTA), (b1 - b0) / (2 * DELTA), (e1 - e0) / (2 * DELTA))
    return P, J, er / r0, th


def score_plug(R1, P):
    return math.dist(R1, P) ** 2


def score_lin(R1, P, J, jvv, th, sigma):
    ex, ey, eh = R1[0] - P[0], R1[1] - P[1], R1[2] - P[2]
    c, s = math.cos(th), math.sin(th)
    eu, ev = ex * c + ey * s, -ex * s + ey * c
    a, b, cc, e = J
    # A = I + J J^T on (u, h)
    A11 = 1.0 + a * a + b * b
    A12 = a * cc + b * e
    A22 = 1.0 + cc * cc + e * e
    det = A11 * A22 - A12 * A12
    q = (A22 * eu * eu - 2.0 * A12 * eu * eh + A11 * eh * eh) / det
    tv = 1.0 + jvv * jvv
    q += ev * ev / tv
    return q / (sigma * sigma) + math.log(det) + math.log(tv)


def logmeanexp(xs):
    mx = max(xs)
    return mx + math.log(sum(math.exp(x - mx) for x in xs) / len(xs))


# ---- generation (package side; copied minimal path of #29's truth_job) --------------------------------

def _pkg():
    import lik  # noqa: F401  (loads _load: obelisk without its __init__)
    from obelisk.cells import Configuration
    from obelisk.flow import FlowCell, FlowSetting
    from obelisk.worlds import flow_world
    return Configuration, FlowCell, FlowSetting, flow_world


def gen_G(g):
    """Records 0 and 1 of G start g under the three drawings (#29 truth_job, stratum G, n_records 2)."""
    Configuration, FlowCell, FlowSetting, flow_world = _pkg()
    r, h = G_ALL[g]
    out = {}
    for d in DRW:
        w = flow_world.generate_flow_world(seed=g, n_cells=1, n_records=2, interval=DT, setting=FlowSetting(drawing=d),
                                           start=Configuration([FlowCell("c1", r, 0.0, h).to_cell()]))
        out[d] = [[p.x, p.y, p.height] for p in (c.cells()[0].place() for c in w.configurations)]
    return out


def gen_D(seed):
    """Records 0 and 1 of a D-distribution start (#29 truth_job, stratum D, n_records 2) under the three
    drawings, and the window-0 informative label (PROTOCOL §3.2; parent-side, never passed to a decision)."""
    _, _, FlowSetting, flow_world = _pkg()
    out, uninformative = {}, False
    for d in DRW:
        w = flow_world.generate_flow_world(seed=seed, n_cells=1, n_records=2, interval=DT, setting=FlowSetting(drawing=d))
        recs = [[p.x, p.y, p.height] for p in (c.cells()[0].place() for c in w.configurations)]
        lab = w.configurations[0].labels[0]
        lt = w.landed[lab]
        if (lt is not None and lt <= DT + 1e-12) or any(0.0 < row[0] <= DT + 1e-12 and row[3] == 0.0 for row in w.trajectory[lab]):
            uninformative = True
        out[d] = recs
    return out, not uninformative


# ---- worker tasks ------------------------------------------------------------------------------------

def _cpu():
    return time.process_time()


def task_A(args):
    """Design A, one (G start, sigma, draw range): per draw, plug and lin scores [truth][hypothesis]."""
    import lik
    g, sigma, j0, j1, recs = args
    m, c0, t0 = model(), _cpu(), time.time()
    rows, nproj, chk = [], 0, 0
    for j in range(j0, j1):
        key = f"{PREFIX}-look|G|{g}|{sigma!r}|{j}"
        R0s, R1s = [], []
        for d in DRW:
            rng = random.Random(key)
            R0s.append(tuple(v + rng.gauss(0.0, sigma) for v in recs[d][0]))
            R1s.append(tuple(v + rng.gauss(0.0, sigma) for v in recs[d][1]))
        assert R0s[0] == R0s[1] == R0s[2], "record 0 must be identical across truths"
        R0 = R0s[0]
        lik._MEMO.clear()
        pj = [pred_jac(m, R0, d) for d in DRW]
        if j == j0:   # V2: the plug-in prediction equals lik.predict_end bit for bit
            lik._MEMO.clear()
            for x, d in enumerate(DRW):
                assert lik.predict_end(m, R0, d, DT) == pj[x][0], "V2 predict_end mismatch"
            chk += 1
        r, _, h = lik.to_rh(R0)
        nproj += lik.onto_domain(r, h)[2]
        plug = [[score_plug(R1s[t], pj[x][0]) for x in range(3)] for t in range(3)]
        lin = [[score_lin(R1s[t], *pj[x], sigma) for x in range(3)] for t in range(3)]
        rows.append({"j": j, "plug": plug, "lin": lin, "trJJ": [a * a + b * b + c * c + e * e for (_, (a, b, c, e), _, _) in pj]})
    lik._MEMO.clear()
    return {"kind": "A", "g": g, "sigma": sigma, "rows": rows, "projected": nproj, "v2": chk,
            "cpu": _cpu() - c0, "wall": time.time() - t0, "outside_cache": m.outside_cache}


def task_MC(args):
    """MC reference, one (G start, sigma, draw range): per draw, log marginal [truth][hypothesis] and ESS."""
    import lik
    g, sigma, j0, j1, recs = args
    m, c0, t0 = model(), _cpu(), time.time()
    rows = []
    norm = -1.5 * math.log(2.0 * math.pi * sigma * sigma)
    for j in range(j0, j1):
        key = f"{PREFIX}-look|G|{g}|{sigma!r}|{j}"
        R0s, R1s = [], []
        for d in DRW:
            rng = random.Random(key)
            R0s.append(tuple(v + rng.gauss(0.0, sigma) for v in recs[d][0]))
            R1s.append(tuple(v + rng.gauss(0.0, sigma) for v in recs[d][1]))
        assert R0s[0] == R0s[1] == R0s[2]
        R0 = R0s[0]
        zr = random.Random(f"{PREFIX}-mc|G|{g}|{sigma!r}|{j}")
        S = [tuple(R0[i] + sigma * zr.gauss(0.0, 1.0) for i in range(3)) for _ in range(MC_M)]
        preds = []
        for d in DRW:
            ps = []
            for s in S:
                lik._MEMO.clear()
                ps.append(lik.predict_end(m, s, d, DT))
            preds.append(ps)
        lm, ess = [], []
        for t in range(3):
            row, erow = [], []
            for x in range(3):
                ll = [-math.dist(R1s[t], p) ** 2 / (2.0 * sigma * sigma) for p in preds[x]]
                row.append(logmeanexp(ll) + norm)
                mx = max(ll)
                w = [math.exp(v - mx) for v in ll]
                erow.append(sum(w) ** 2 / sum(v * v for v in w))
            lm.append(row)
            ess.append(erow)
        rows.append({"j": j, "mc": lm, "ess": ess})
    lik._MEMO.clear()
    return {"kind": "MC", "g": g, "sigma": sigma, "rows": rows, "cpu": _cpu() - c0, "wall": time.time() - t0}


def look_records(recs, g, sigma, j):
    """Noisy record 0 (shared by the three truths, asserted) and record 1 per truth of look j at G start g."""
    key = f"{PREFIX}-look|G|{g}|{sigma!r}|{j}"
    R0s, R1s = [], []
    for d in DRW:
        rng = random.Random(key)
        R0s.append(tuple(v + rng.gauss(0.0, sigma) for v in recs[d][0]))
        R1s.append(tuple(v + rng.gauss(0.0, sigma) for v in recs[d][1]))
    assert R0s[0] == R0s[1] == R0s[2], "record 0 must be identical across truths"
    return R0s[0], R1s


def group_means(recs, g, sigma, k, gi):
    """Pooled start (mean of the k noisy starts) and mean noisy end per truth, of group gi (draws gi*k .. gi*k+k-1)."""
    looks = [look_records(recs, g, sigma, j) for j in range(gi * k, gi * k + k)]
    S = tuple(sum(L[0][i] for L in looks) / k for i in range(3))
    E = [tuple(sum(L[1][t][i] for L in looks) / k for i in range(3)) for t in range(3)]
    return S, E


def task_Apool(args):
    """Pooled-start rules (an addition to the brief, see predictions.md), one (G start, sigma), every k >= 2:
    pplug = k |mean end - P_X(pooled start)|^2 (= the sum over the group's looks of |R1 - P_X(pooled start)|^2
    less a term common to the hypotheses); plin = the linearised joint likelihood of k looks sharing one start,
    k e^T (I + J J^T)^-1 e / sigma^2 + log det(I + J J^T), e = mean end - P_X(pooled start), J at the pooled start
    (score_lin at sigma / sqrt(k)). At k = 1 they are the plug-in and lin rules."""
    import lik
    g, sigma, recs = args
    m, c0, t0 = model(), _cpu(), time.time()
    rows = []
    for k in KS:
        if k == 1:
            continue
        for gi in range(A_DRAWS // k):
            S, E = group_means(recs, g, sigma, k, gi)
            lik._MEMO.clear()
            pj = [pred_jac(m, S, d) for d in DRW]
            rows.append({"k": k, "gi": gi, "j": gi * k,
                         "pplug": [[k * score_plug(E[t], pj[x][0]) for x in range(3)] for t in range(3)],
                         "plin": [[score_lin(E[t], *pj[x], sigma / math.sqrt(k)) for x in range(3)] for t in range(3)]})
    lik._MEMO.clear()
    return {"kind": "Apool", "g": g, "sigma": sigma, "rows": rows, "cpu": _cpu() - c0, "wall": time.time() - t0}


def task_MCJ(args):
    """Joint Monte-Carlo marginal of a group of k looks sharing one start (an addition to the brief): flat prior
    on the start, so the start's posterior from the k noisy starts is N(pooled start, sigma^2/k I);
    log p ~ log mean_m exp(-k |mean end - P_X(s_m)|^2 / (2 sigma^2)) + terms common to the hypotheses,
    s_m = pooled start + sigma/sqrt(k) z_m, z_m from "rf49-mcj|G|{g}|{sigma!r}|{k}|{first draw}", the same for
    every hypothesis and truth. At k = 1 the brief's per-look MC is used."""
    import lik
    g, sigma, k, recs = args
    m, c0, t0 = model(), _cpu(), time.time()
    rows = []
    for gi in range(A_DRAWS // k):
        S, E = group_means(recs, g, sigma, k, gi)
        zr = random.Random(f"{PREFIX}-mcj|G|{g}|{sigma!r}|{k}|{gi * k}")
        sk = sigma / math.sqrt(k)
        samples = [tuple(S[i] + sk * zr.gauss(0.0, 1.0) for i in range(3)) for _ in range(MC_M)]
        preds = []
        for d in DRW:
            ps = []
            for smp in samples:
                lik._MEMO.clear()
                ps.append(lik.predict_end(m, smp, d, DT))
            preds.append(ps)
        lm, ess = [], []
        for t in range(3):
            row, erow = [], []
            for x in range(3):
                ll = [-k * math.dist(E[t], p) ** 2 / (2.0 * sigma * sigma) for p in preds[x]]
                row.append(logmeanexp(ll))
                mx = max(ll)
                w = [math.exp(v - mx) for v in ll]
                erow.append(sum(w) ** 2 / sum(v * v for v in w))
            lm.append(row)
            ess.append(erow)
        rows.append({"k": k, "gi": gi, "j": gi * k, "mcj": lm, "ess": ess})
    lik._MEMO.clear()
    return {"kind": "MCJ", "g": g, "sigma": sigma, "k": k, "rows": rows, "cpu": _cpu() - c0, "wall": time.time() - t0}


def task_Bgen(args):
    i0, i1 = args
    c0, t0 = _cpu(), time.time()
    out = []
    for i in range(i0, i1):
        recs, inf = gen_D(B_SEED0 + i)
        assert recs["tent"][0] == recs["sector"][0] == recs["sweep"][0], "B start differs across drawings"
        out.append({"i": i, "recs": recs, "informative": inf})
    return {"kind": "Bgen", "stands": out, "cpu": _cpu() - c0, "wall": time.time() - t0}


def task_Bscore(args):
    import lik
    sigma, stands = args
    m, c0, t0 = model(), _cpu(), time.time()
    rows, nproj = [], 0
    for st in stands:
        key = f"{PREFIX}-stand|{st['i']}|{sigma!r}"
        R0s, R1s = [], []
        for d in DRW:
            rng = random.Random(key)
            R0s.append(tuple(v + rng.gauss(0.0, sigma) for v in st["recs"][d][0]))
            R1s.append(tuple(v + rng.gauss(0.0, sigma) for v in st["recs"][d][1]))
        assert R0s[0] == R0s[1] == R0s[2]
        R0 = R0s[0]
        lik._MEMO.clear()
        pj = [pred_jac(m, R0, d) for d in DRW]
        r, _, h = lik.to_rh(R0)
        nproj += lik.onto_domain(r, h)[2]
        rows.append({"i": st["i"], "plug": [[score_plug(R1s[t], pj[x][0]) for x in range(3)] for t in range(3)],
                     "lin": [[score_lin(R1s[t], *pj[x], sigma) for x in range(3)] for t in range(3)]})
    lik._MEMO.clear()
    return {"kind": "Bscore", "sigma": sigma, "rows": rows, "projected": nproj, "cpu": _cpu() - c0,
            "wall": time.time() - t0, "outside_cache": m.outside_cache}


def _init():
    model()


def dispatch(task):
    fn, args = task
    return {"task_A": task_A, "task_MC": task_MC, "task_Apool": task_Apool, "task_MCJ": task_MCJ,
            "task_Bgen": task_Bgen, "task_Bscore": task_Bscore}[fn](args)


# ---- decisions -----------------------------------------------------------------------------------------

def decide(vec, higher_better, tie_key):
    best = max(vec) if higher_better else min(vec)
    tied = [k for k in range(3) if vec[k] == best]
    if len(tied) == 1:
        return tied[0], False
    return random.Random(tie_key).choice(tied), True


def cell(errors, n, ties):
    lo, hi = clopper_pearson(errors, n)
    return {"decisions": n, "errors": errors, "rate": errors / n if n else None, "ci95": [lo, hi], "ties": ties}


def group_decisions(rows, rule, t, k, key_fn, higher_better=False):
    """Decisions for truth t over consecutive groups of k draws: list of (decided index, tied)."""
    out = []
    for gi in range(len(rows) // k):
        grp = rows[gi * k:(gi + 1) * k]
        vec = [sum(r[rule][t][x] for r in grp) for x in range(3)]
        out.append(decide(vec, higher_better, sha(key_fn(grp[0]["j"]) + f"|{rule}|{k}")))
    return out


LOWER = {"plug": True, "lin": True, "pplug": True, "plin": True, "mc": False, "mcj": False}
BASE_K1 = {"pplug": "plug", "plin": "lin", "mcj": "mc"}   # at k = 1 the pooled rules are these rules


def look_key(g, s, j):
    return f"{PREFIX}-look|G|{g}|{s!r}|{j}"


def decisions_for(sc, rule, g, s, t, k):
    """(decided index, tied) for truth t, rule, start g, sigma s, groups of k looks.
    Per-look rules sum per-draw scores over consecutive groups (#29's grouping); pooled rules read the group rows."""
    if rule in BASE_K1 and k == 1:
        rule = BASE_K1[rule]
    if rule in ("plug", "lin", "mc"):
        src = sc["MC"] if rule == "mc" else sc["A"]
        rows = sorted(src[(g, s)], key=lambda r: r["j"])
        return group_decisions(rows, rule, t, k, lambda j: look_key(g, s, j), higher_better=not LOWER[rule])
    src = sc["MCJ"] if rule == "mcj" else sc["Apool"]
    rows = sorted((r for r in src[(g, s)] if r["k"] == k), key=lambda r: r["gi"])
    assert len(rows) == A_DRAWS // k, (rule, g, s, k, len(rows))
    return [decide(r[rule][t], not LOWER[rule], sha(look_key(g, s, r["j"]) + f"|{rule}|{k}")) for r in rows]


# ---- the run -------------------------------------------------------------------------------------------

class Budget:
    def __init__(self):
        self.cut = []

    def left(self):
        return WALL_CAP - (time.time() - T_PROCESS_START)


def run_pool(pool, tasks, label, budget, on_result):
    log(f"{label}: {len(tasks)} tasks")
    done, cpu, t0 = 0, 0.0, time.time()
    it = pool.imap_unordered(dispatch, tasks)
    for _ in range(len(tasks)):
        rem = budget.left()
        if rem <= 0:
            budget.cut.append(f"{label}: wall cap reached after {done}/{len(tasks)} tasks")
            log(f"WALL CAP reached in {label}: {done}/{len(tasks)} tasks done")
            return False
        try:
            res = it.next(timeout=rem)
        except mp.TimeoutError:
            budget.cut.append(f"{label}: wall cap reached after {done}/{len(tasks)} tasks")
            log(f"WALL CAP reached in {label}: {done}/{len(tasks)} tasks done")
            return False
        on_result(res)
        done += 1
        cpu += res["cpu"]
        if done % max(1, len(tasks) // 10) == 0 or done == len(tasks):
            log(f"{label}: {done}/{len(tasks)} tasks, task CPU {cpu:.0f} s, wall {time.time() - t0:.0f} s")
    return True


def run() -> int:
    bad = preamble()
    if bad:
        log(f"STOP: {bad}")
        return 2
    os.makedirs(os.path.join(OUT, "work"), exist_ok=True)
    budget = Budget()
    res = {"tracker": 49, "smoke": SMOKE, "head": git("rev-parse", "HEAD"),
           "predictions_sha256": sha256_file(PREDICTIONS), "script_blob": blob_id(os.path.abspath(__file__)),
           "design": {"sigmas": SIGMAS, "G_inf": G_INF, "A_draws": A_DRAWS, "ks": KS, "mc_starts": MC_STARTS,
                      "mc_sigmas": MC_SIGMAS, "mc_M": MC_M, "B_seed0": B_SEED0, "B_pool": B_POOL, "B_Ns": B_NS,
                      "B_trials": B_TRIALS, "delta": DELTA, "dt": DT, "workers": WORKERS, "wall_cap": WALL_CAP,
                      "prefix": PREFIX}}
    # ---- truths for A, and V1: generated records equal #29 v5 truths bit for bit
    t0 = time.time()
    G_recs = {g: gen_G(g) for g in G_INF}
    log(f"A truths generated: {len(G_recs)} G starts x 3 drawings in {time.time() - t0:.1f} s")
    with gzip.open(os.path.join(V5, "state.json.gz"), "rt") as f:
        v5 = json.load(f)["truths"]
    v1 = {"G_equal": 0, "G_checked": 0, "D_equal": 0, "D_checked": 0}
    for g in G_INF:
        for d in DRW:
            v1["G_checked"] += 1
            v1["G_equal"] += G_recs[g][d] == v5[f"G-{g}"]["worlds"][d]["records"][:2]
    import obelisk.worlds.flow_world as fw  # noqa: F401
    for i in range(10 if not SMOKE else 2):
        _, _, FlowSetting, flow_world = _pkg()
        for d in DRW:
            w = flow_world.generate_flow_world(seed=i, n_cells=1, n_records=2, interval=DT, setting=FlowSetting(drawing=d))
            recs = [[p.x, p.y, p.height] for p in (c.cells()[0].place() for c in w.configurations)]
            v1["D_checked"] += 1
            v1["D_equal"] += recs == v5[f"D-{i}"]["worlds"][d]["records"][:2]
    log(f"V1 generation path vs v5 truths (records 0, 1, bit for bit): G {v1['G_equal']}/{v1['G_checked']}, "
        f"D seeds 0-{9 if not SMOKE else 1} {v1['D_equal']}/{v1['D_checked']}")
    res["V1"] = v1
    if v1["G_equal"] != v1["G_checked"] or v1["D_equal"] != v1["D_checked"]:
        log("STOP: V1 failed")
        res["outcome"] = "STOPPED: V1"
        _write(res, {})
        return 2

    scores = {"A": {}, "Apool": {}, "MC": {}, "MCJ": {}, "B": {}, "Bstands": {}}
    diag = {"A_projected": {}, "B_projected": {}, "v2_checks": 0, "outside_cache_max": 0, "cpu": {}}
    with mp.get_context("fork").Pool(WORKERS, initializer=_init) as pool:
        # ---- design A
        tasks = [("task_A", (g, s, j, min(j + CHUNK_A_DRAWS, A_DRAWS), G_recs[g]))
                 for s in SIGMAS for g in G_INF for j in range(0, A_DRAWS, CHUNK_A_DRAWS)]

        def on_A(r):
            scores["A"].setdefault((r["g"], r["sigma"]), []).extend(r["rows"])
            diag["A_projected"][f"{r['g']}|{r['sigma']!r}"] = diag["A_projected"].get(f"{r['g']}|{r['sigma']!r}", 0) + r["projected"]
            diag["v2_checks"] += r["v2"]
            diag["outside_cache_max"] = max(diag["outside_cache_max"], r["outside_cache"])
            diag["cpu"]["A"] = diag["cpu"].get("A", 0.0) + r["cpu"]
        okA = run_pool(pool, tasks, "design A (plug, lin)", budget, on_A)
        tasks = [("task_Apool", (g, s, G_recs[g])) for s in SIGMAS for g in G_INF]

        def on_Ap(r):
            scores["Apool"].setdefault((r["g"], r["sigma"]), []).extend(r["rows"])
            diag["cpu"]["Apool"] = diag["cpu"].get("Apool", 0.0) + r["cpu"]
        okAp = run_pool(pool, tasks, "design A, pooled-start rules (pplug, plin)", budget, on_Ap) if okA else False
        # ---- MC subset
        tasks = [("task_MC", (g, s, j, min(j + CHUNK_MC_DRAWS, A_DRAWS), G_recs[g]))
                 for s in MC_SIGMAS for g in MC_STARTS for j in range(0, A_DRAWS, CHUNK_MC_DRAWS)]

        def on_MC(r):
            scores["MC"].setdefault((r["g"], r["sigma"]), []).extend(r["rows"])
            diag["cpu"]["MC"] = diag["cpu"].get("MC", 0.0) + r["cpu"]
        okMC = run_pool(pool, tasks, "design A, MC reference", budget, on_MC) if okAp else False
        tasks = [("task_MCJ", (g, s, k, G_recs[g])) for k in KS if k > 1 for s in MC_SIGMAS for g in MC_STARTS]

        def on_MCJ(r):
            scores["MCJ"].setdefault((r["g"], r["sigma"]), []).extend(r["rows"])
            diag["cpu"]["MCJ"] = diag["cpu"].get("MCJ", 0.0) + r["cpu"]
        okMCJ = run_pool(pool, tasks, "design A, joint MC (mcj)", budget, on_MCJ) if okMC else False
        # ---- design B: generation, then scoring
        tasks = [("task_Bgen", (i, min(i + CHUNK_B, B_POOL))) for i in range(0, B_POOL, CHUNK_B)]

        def on_Bgen(r):
            for st in r["stands"]:
                scores["Bstands"][st["i"]] = st
            diag["cpu"]["Bgen"] = diag["cpu"].get("Bgen", 0.0) + r["cpu"]
        okBg = run_pool(pool, tasks, "design B generation", budget, on_Bgen) if okMCJ else False
        okB = False
        if okBg:
            stands = [scores["Bstands"][i] for i in range(B_POOL)]
            tasks = [("task_Bscore", (s, stands[i:i + CHUNK_B])) for s in SIGMAS for i in range(0, B_POOL, CHUNK_B)]

            def on_Bs(r):
                for row in r["rows"]:
                    scores["B"][(row["i"], r["sigma"])] = row
                diag["B_projected"][repr(r["sigma"])] = diag["B_projected"].get(repr(r["sigma"]), 0) + r["projected"]
                diag["outside_cache_max"] = max(diag["outside_cache_max"], r["outside_cache"])
                diag["cpu"]["Bscore"] = diag["cpu"].get("Bscore", 0.0) + r["cpu"]
            okB = run_pool(pool, tasks, "design B scoring", budget, on_Bs)
    res["completed"] = {"A": okA, "Apool": okAp, "MC": okMC, "MCJ": okMCJ, "Bgen": okBg, "B": okB}
    res["cuts"] = budget.cut
    res["diag"] = diag
    log(f"V2 (plug-in prediction = lik.predict_end bit for bit) checked on {diag['v2_checks']} draws; "
        f"calls outside the sector cache's cover (max per worker): {diag['outside_cache_max']}")

    # ---- tables
    tabs = {}
    if okAp:
        tabs["A"] = tables_A(scores)
    if okMCJ:
        tabs["MC"] = tables_MC(scores)
    if okB:
        tabs["B"] = tables_B(scores["B"], scores["Bstands"])
    ru = resource.getrusage(resource.RUSAGE_SELF)
    rc = resource.getrusage(resource.RUSAGE_CHILDREN)
    res["runtime"] = {"wall_from_process_start": time.time() - T_PROCESS_START,
                      "cpu_parent": ru.ru_utime + ru.ru_stime, "cpu_children_reaped": rc.ru_utime + rc.ru_stime,
                      "cpu_in_tasks": diag["cpu"]}
    res["outcome"] = "COMPLETE" if all(res["completed"].values()) else "INCOMPLETE"
    _write(res, tabs, scores)
    if not SMOKE:
        print_tables(tabs)
    log(f"END {res['outcome']}; wall {res['runtime']['wall_from_process_start']:.0f} s; "
        f"CPU parent {res['runtime']['cpu_parent']:.0f} s + children {res['runtime']['cpu_children_reaped']:.0f} s")
    return 0


A_RULES = ("plug", "lin", "pplug", "plin")
MC_RULES = ("mc", "mcj", "plug", "lin", "pplug", "plin")


def tables_A(sc):
    out = {"pooled": {}, "per_start_k100": {}, "per_start_k1": {}, "confusion": {}, "agreement_k1_plug_lin": {}}
    for rule in A_RULES:
        for s in SIGMAS:
            for k in KS:
                err = n = ties = 0
                conf = [[0] * 3 for _ in range(3)]
                for g in G_INF:
                    ge = gn = 0
                    for t in range(3):
                        for dec, tied in decisions_for(sc, rule, g, s, t, k):
                            n += 1
                            gn += 1
                            ties += tied
                            err += dec != t
                            ge += dec != t
                            conf[t][dec] += 1
                    if k == KS[-1]:
                        out["per_start_k100"][f"{rule}|{s!r}|{g}"] = [ge, gn]
                    if k == 1:
                        out["per_start_k1"][f"{rule}|{s!r}|{g}"] = [ge, gn]
                out["pooled"][f"{rule}|{s!r}|{k}"] = cell(err, n, ties)
                if k in (1, KS[-1]):
                    out["confusion"][f"{rule}|{s!r}|{k}"] = conf
    for s in SIGMAS:
        a = n = 0
        for g in G_INF:
            for t in range(3):
                dp = decisions_for(sc, "plug", g, s, t, 1)
                dl = decisions_for(sc, "lin", g, s, t, 1)
                a += sum(x[0] == y[0] for x, y in zip(dp, dl))
                n += len(dp)
        out["agreement_k1_plug_lin"][repr(s)] = [a, n]
    return out


def tables_MC(sc):
    out = {"pooled": {}, "per_start": {}, "agreement_k1": {}, "ess": {}, "ess_joint": {}}
    for s in MC_SIGMAS:
        for k in KS:
            for rule in MC_RULES:
                err = n = ties = 0
                for g in MC_STARTS:
                    ge = gn = 0
                    for t in range(3):
                        for dec, tied in decisions_for(sc, rule, g, s, t, k):
                            n += 1
                            gn += 1
                            ties += tied
                            err += dec != t
                            ge += dec != t
                    out["per_start"][f"{rule}|{s!r}|{k}|{g}"] = [ge, gn]
                out["pooled"][f"{rule}|{s!r}|{k}"] = cell(err, n, ties)
        for other in ("plug", "lin"):
            a = n = 0
            for g in MC_STARTS:
                for t in range(3):
                    d1 = decisions_for(sc, "mc", g, s, t, 1)
                    d2 = decisions_for(sc, other, g, s, t, 1)
                    a += sum(x[0] == y[0] for x, y in zip(d1, d2))
                    n += len(d1)
            out["agreement_k1"][f"mc~{other}|{s!r}"] = [a, n]
        es = sorted(e for g in MC_STARTS for r in sc["MC"][(g, s)] for t in range(3) for e in r["ess"][t])
        out["ess"][repr(s)] = {"min": es[0], "p05": es[len(es) // 20], "median": es[len(es) // 2]}
        es = sorted(e for g in MC_STARTS for r in sc["MCJ"][(g, s)] for t in range(3) for e in r["ess"][t])
        out["ess_joint"][repr(s)] = {"min": es[0], "p05": es[len(es) // 20], "median": es[len(es) // 2]}
    return out


def tables_B(B, stands):
    out = {"pooled": {}, "per_truth": {}, "informative_stands": sum(stands[i]["informative"] for i in range(B_POOL)),
           "pool": B_POOL}
    for rule in ("plug", "lin"):
        for s in SIGMAS:
            for N in B_NS:
                err = n = ties = 0
                per_t = [0, 0, 0]
                trials = min(B_TRIALS, B_POOL // N)
                for t in range(3):
                    for tr in range(trials):
                        idx = range(tr * N, tr * N + N)
                        vec = [sum(B[(i, s)][rule][t][x] for i in idx) for x in range(3)]
                        dec, tied = decide(vec, False, sha(f"{PREFIX}-stand|{tr * N}|{s!r}|{N}|{rule}|{t}"))
                        n += 1
                        ties += tied
                        err += dec != t
                        per_t[t] += dec != t
                out["pooled"][f"{rule}|{s!r}|{N}"] = cell(err, n, ties)
                out["per_truth"][f"{rule}|{s!r}|{N}"] = [per_t, trials]
    return out


def _write(res, tabs, scores=None):
    res["tables"] = tabs
    path = os.path.join(OUT, "results.json")
    with open(path, "w") as f:
        json.dump(res, f, indent=1, sort_keys=True, default=str)
    log(f"wrote {path}")
    if scores is not None:
        flat = {name: {f"{g}|{s!r}": v for (g, s), v in scores[name].items()} for name in ("A", "Apool", "MC", "MCJ")}
        flat.update({
                "B": {f"{i}|{s!r}": v for (i, s), v in scores["B"].items()},
                "Bstands": scores["Bstands"]})
        p2 = os.path.join(OUT, "work", "scores.json.gz")
        with gzip.open(p2, "wt") as f:
            json.dump(flat, f)
        log(f"wrote {p2} (per-draw scores and noise-free stand records; not for commit unless the head says so)")


def pct(c):
    return f"{100 * c['rate']:.1f}% [{100 * c['ci95'][0]:.1f}, {100 * c['ci95'][1]:.1f}]" + (f" t{c['ties']}" if c["ties"] else "")


def print_tables(tabs):
    if "A" in tabs:
        print("\nDesign A, pooled over the informative G starts: error % [95% CI] (tN = exact ties)")
        for rule in A_RULES:
            for s in SIGMAS:
                print(f"  {rule:5s} sigma {s:<5}: " + " | ".join(f"k={k}: {pct(tabs['A']['pooled'][f'{rule}|{s!r}|{k}'])}" for k in KS))
        print("  per start, errors/decisions at k =", KS[-1])
        for s in SIGMAS:
            for rule in A_RULES:
                print(f"   {rule:4s} {s:<5}: " + " ".join(f"{g}:{'/'.join(map(str, tabs['A']['per_start_k100'][f'{rule}|{s!r}|{g}']))}" for g in G_INF))
        print("  k=1 agreement plug~lin:", tabs["A"]["agreement_k1_plug_lin"])
    if "MC" in tabs:
        print("\nDesign A, MC subset (starts %s): error %% [95%% CI]" % (MC_STARTS,))
        for s in MC_SIGMAS:
            for rule in MC_RULES:
                print(f"  {rule:5s} sigma {s:<5}: " + " | ".join(f"k={k}: {pct(tabs['MC']['pooled'][f'{rule}|{s!r}|{k}'])}" for k in KS))
            for rule in MC_RULES:
                print(f"   per start k=1 / k={KS[-1]} {rule}: " + " ".join(
                    f"{g}:{tabs['MC']['per_start'][f'{rule}|{s!r}|1|{g}'][0]}/{tabs['MC']['per_start'][f'{rule}|{s!r}|{KS[-1]}|{g}'][0]}" for g in MC_STARTS))
        print("  agreement k=1:", tabs["MC"]["agreement_k1"])
        print("  ESS per-look MC:", tabs["MC"]["ess"], " joint MC:", tabs["MC"]["ess_joint"])
    if "B" in tabs:
        print(f"\nDesign B (stands pooled; informative window-0 stands {tabs['B']['informative_stands']}/{tabs['B']['pool']}): error % [95% CI]")
        for rule in ("plug", "lin"):
            for s in SIGMAS:
                print(f"  {rule:4s} sigma {s:<5}: " + " | ".join(f"N={N}: {pct(tabs['B']['pooled'][f'{rule}|{s!r}|{N}'])}" for N in B_NS))
        print("  errors per truth (tent, sector, sweep) of trials:")
        for rule in ("plug", "lin"):
            for s in SIGMAS:
                print(f"   {rule:4s} {s:<5}: " + " | ".join(f"N={N}: {tabs['B']['per_truth'][f'{rule}|{s!r}|{N}']}" for N in B_NS))


# ---- planning prediction (noise-free quantities only; a linear-Gaussian model of each rule) ------------

def plan() -> int:
    """For predictions.md. At the noise-free true starts: P_X, J_X (and r'/r) for each drawing. Then the
    linear-Gaussian model of a look: R0 = s + e0, R1 = P_T(s) + e1, P_X(R0) ~ P_X(s) + J3_X e0, with J3 at the
    true start; each rule scored on simulated (e0, e1) only (no package call, no blurred record). It ignores
    the projection near the surface and the floor, and the maps' curvature. Seeds 'rf49-plan|...'."""
    import lik
    for line in preamble():
        log(f"(check) {line}")
    m = model()
    with gzip.open(os.path.join(V5, "state.json.gz"), "rt") as f:
        v5 = json.load(f)["truths"]

    def start_info(s3):
        info = []
        for d in DRW:
            lik._MEMO.clear()
            P, J, jvv, th = pred_jac(m, tuple(s3), d)
            info.append((P, J, jvv, th))
        return info

    def pred_lin(info_x, u0, v0, h0, c, sn):
        P, J, jvv, _ = info_x
        a, b, cc, e = J
        du, dh, dv = a * u0 + b * h0, cc * u0 + e * h0, jvv * v0
        return (P[0] + du * c - dv * sn, P[1] + du * sn + dv * c, P[2] + dh)

    def sim_raw(info, t, sigma, rng):
        th = info[0][3]
        c, sn = math.cos(th), math.sin(th)
        e0 = [rng.gauss(0.0, sigma) for _ in range(3)]
        e1 = [rng.gauss(0.0, sigma) for _ in range(3)]
        u0, v0, h0 = e0[0] * c + e0[1] * sn, -e0[0] * sn + e0[1] * c, e0[2]
        R1 = [info[t][0][i] + e1[i] for i in range(3)]
        return (u0, v0, h0), R1

    def per_look(info, raw, sigma):
        (u0, v0, h0), R1 = raw
        th = info[0][3]
        c, sn = math.cos(th), math.sin(th)
        plug, lin = [], []
        for x in range(3):
            PX = pred_lin(info[x], u0, v0, h0, c, sn)
            plug.append(score_plug(R1, PX))
            lin.append(score_lin(R1, PX, info[x][1], info[x][2], th, sigma))
        return plug, lin

    def sim_look(info, s3, t, sigma, rng):
        return per_look(info, sim_raw(info, t, sigma, rng), sigma)

    def pooled(info, grp_raw, sigma):
        """The pooled-start rules on a group of k looks at one start (linear model): start estimate = mean of
        the noisy starts; pplug = k |mean end - P_X(start estimate)|^2; plin = score_lin at sigma / sqrt(k)."""
        k = len(grp_raw)
        th = info[0][3]
        c, sn = math.cos(th), math.sin(th)
        u0 = sum(r[0][0] for r in grp_raw) / k
        v0 = sum(r[0][1] for r in grp_raw) / k
        h0 = sum(r[0][2] for r in grp_raw) / k
        R1 = [sum(r[1][i] for r in grp_raw) / k for i in range(3)]
        pp, pl = [], []
        for x in range(3):
            PX = pred_lin(info[x], u0, v0, h0, c, sn)
            pp.append(k * score_plug(R1, PX))
            pl.append(score_lin(R1, PX, info[x][1], info[x][2], th, sigma / math.sqrt(k)))
        return pp, pl

    RULES = ("plug", "lin", "pplug", "plin")
    out = {"A": {}, "A_per_start_k100": {}, "A_per_start_k1": {}, "A_split_k100": {}, "B": {}}
    LOOKS = 2000
    for s in SIGMAS:
        tot = {(r, k): [0, 0] for r in RULES for k in KS}
        for g in G_INF:
            r0, h0 = G_ALL[g]
            s3 = (r0, 0.0, h0)
            info = start_info(s3)
            for t in range(3):
                rng = random.Random(f"rf49-plan|A|{g}|{s!r}|{t}")
                raws = [sim_raw(info, t, s, rng) for _ in range(LOOKS)]
                looks = [per_look(info, r, s) for r in raws]
                for k in KS:
                    for gi in range(LOOKS // k):
                        grp = looks[gi * k:(gi + 1) * k]
                        vecs = {"plug": [sum(L[0][x] for L in grp) for x in range(3)],
                                "lin": [sum(L[1][x] for L in grp) for x in range(3)]}
                        vecs["pplug"], vecs["plin"] = pooled(info, raws[gi * k:(gi + 1) * k], s)
                        for rule in RULES:
                            vec = vecs[rule]
                            dec = min(range(3), key=lambda x: vec[x])
                            tot[(rule, k)][0] += dec != t
                            tot[(rule, k)][1] += 1
                            if k in (1, KS[-1]):
                                key = f"{rule}|{s!r}|{g}"
                                e = out["A_per_start_k%d" % k].setdefault(key, [0, 0])
                                e[0] += dec != t
                                e[1] += 1
                            if k == KS[-1]:
                                sp = out["A_split_k100"].setdefault(f"{rule}|{s!r}|{g}", [[0] * 3 for _ in range(3)])
                                sp[t][dec] += 1
        for (rule, k), (e, n) in tot.items():
            out["A"][f"{rule}|{s!r}|{k}"] = e / n
        log("plan A sigma %s: " % s + " ; ".join(
            f"{rule} " + " ".join(f"k{k}={100 * out['A'][f'{rule}|{s!r}|{k}']:.1f}" for k in KS) for rule in RULES))
    for s in SIGMAS:
        log(f"plan A per start k=1 sigma {s}: " + " ; ".join(
            f"{rule} " + " ".join(f"{g}:{100 * out['A_per_start_k1'][f'{rule}|{s!r}|{g}'][0] / out['A_per_start_k1'][f'{rule}|{s!r}|{g}'][1]:.0f}%"
                                  for g in G_INF) for rule in ("plug", "lin")))
        log(f"plan A k={KS[-1]} decision split (rows truth tent/sector/sweep, cols decided) at starts 0 1 2 5 9, sigma {s}: " + " ; ".join(
            f"{rule} " + " ".join(f"{g}:{out['A_split_k100'][f'{rule}|{s!r}|{g}']}" for g in (0, 1, 2, 5, 9)) for rule in RULES))
    for s in SIGMAS:
        log(f"plan A per start k={KS[-1]} sigma {s}: " + " ; ".join(
            f"{rule} " + " ".join(f"{g}:{out['A_per_start_k100'][f'{rule}|{s!r}|{g}'][0]}/{out['A_per_start_k100'][f'{rule}|{s!r}|{g}'][1]}"
                                  for g in G_INF) for rule in RULES))
    # B: the 200 D starts of #29 (noise-free record 0 from the v5 truths), stands resampled uniformly
    D_info = []
    for i in range(200):
        s3 = v5[f"D-{i}"]["worlds"]["tent"]["records"][0]
        D_info.append((s3, start_info(s3)))
    for s in SIGMAS:
        for N in B_NS:
            for rule in ("plug", "lin"):
                out["B"][f"{rule}|{s!r}|{N}"] = [0, 0]
            for t in range(3):
                rng = random.Random(f"rf49-plan|B|{s!r}|{N}|{t}")
                for _ in range(1000):
                    vp, vl = [0.0] * 3, [0.0] * 3
                    for _ in range(N):
                        s3, info = D_info[rng.randrange(200)]
                        p, l = sim_look(info, s3, t, s, rng)
                        for x in range(3):
                            vp[x] += p[x]
                            vl[x] += l[x]
                    for rule, vec in (("plug", vp), ("lin", vl)):
                        dec = min(range(3), key=lambda x: vec[x])
                        out["B"][f"{rule}|{s!r}|{N}"][0] += dec != t
                        out["B"][f"{rule}|{s!r}|{N}"][1] += 1
        log("plan B sigma %s: " % s + " ; ".join(
            f"{rule} " + " ".join(f"N{N}={100 * out['B'][f'{rule}|{s!r}|{N}'][0] / out['B'][f'{rule}|{s!r}|{N}'][1]:.1f}" for N in B_NS)
            for rule in ("plug", "lin")))
    with open(os.path.join(HERE, "plan.json"), "w") as f:
        json.dump(out, f, indent=1, sort_keys=True)
    log("wrote plan.json")
    return 0


def check() -> int:
    bad = preamble()
    log("CHECK " + ("OK" if not bad else f"FAIL {bad}"))
    return 1 if bad else 0


if __name__ == "__main__":
    cmd = sys.argv[1] if len(sys.argv) > 1 else "check"
    sys.exit({"check": check, "plan": plan, "run": run}[cmd]())
