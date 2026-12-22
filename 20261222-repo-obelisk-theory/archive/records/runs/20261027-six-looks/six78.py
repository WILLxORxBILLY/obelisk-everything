# SPDX-License-Identifier: MIT
"""Six dated looks per writer against four (tracker #78): #76's per-writer settler test at five windows, on the
same records and noise truncated to four looks, so every comparison is on the same writers.

Run record: records/runs/20261027-six-looks/ (brief.md, predictions.md). Owner quintus-prime.
Synthetic system only (W-030's declared law). Nothing here is adopted; the drawing rule stays unselected (#8).

Machinery reused UNCHANGED by import (blob ids printed): records/runs/20261027-settler-test/settler76.py
(settle_stats, settle_fit, flag_set, kind_separated, overall, selftests, quant_threshold, run_job [gate 4 only],
TAU_B, TAU_C), and
through it mixed74.py (target_point, off_quad, dstar, rdraw, slots, separates, ps_pass, Q_CHORD), pilot64.py
(stand_start, gen_job, score_job, stand_stats, decide_batch, adversary_world, counts, blob_id), own_target_pilot.py
(chord_world, route_world), #43's timescale_check*.py and #29's lik.py. Two functions are COPIED with one change
each and marked as copies:
  gen6     pilot64.gen_job; CHANGE: n_records 6 (six looks) instead of 4. Its first four records are asserted
           equal to pilot64.gen_job's on every 20th stand.
  decel6   pilot64.adversary_world, kind decel_dd; CHANGE: five steps (six looks) instead of three. Its first
           four looks are asserted equal to adversary_world's on every stand.
Two module settings are made at run time and declared here (no file is edited):
  pilot64.MASKS[5] = every non-empty subset of five windows (1..31), so pilot64.score scores five windows;
  settler76.NW is set to the window count around each settle_stats call (3 or 5) and restored after it.
The tally is a COPY of settler76.tally with three changes: the window count n is a parameter (and so is
mixed74.ps_pass's n); the thresholds come from the arm; the drop is not computed (it is not re-run, #76).

FIVE WINDOWS: HOW v2.1'S PASS CHECKS EXTEND (this run's declaration, not v2.1's; predictions.md §1.3). Every
check is pilot64's own code with n = 5, which is how that code is already written for any n:
  zone   the first look's height >= 0.35 (unchanged; one look).
  W      v2.1's keep_window on each of the five windows' start looks at check blur sc = 1.25 x 0.01 (unchanged per
         window); at least one window kept.
  M      the first-to-last displacement in (height, departure), now look 0 to look 5: m = |d|^2 / (2 sc^2) >
         chi2_99(2) (2 degrees of freedom, unchanged: it is one 2-D displacement).
  G1     the straight constant-speed line in (height, departure) through the six looks is rejected:
         SSE / sc^2 > chi2_99(2 x 6 - 4) = chi2_99(8) (two coordinates x six looks, less intercept and slope in
         each).
  G2     the rule fits better than that line: best / (6 nw) / sc^2 < SSE / 8 (the per-window constant 6 unchanged,
         nw up to 5).
  sign   pilot64's sign test on all the batch's windows, now five per stand (thresholds unchanged: at least 8
         moved, share with the rule >= 0.75, binomial 5%).
  k_min  the stand count k_min(N) unchanged (3 at N 20 and 40).
  arms   timed (pace fitted per stand over its kept windows, v2.1's grid) and route-only, both over kept windows.
At four looks every check is v2.1's exactly (n = 3).

THE TEST (settler76's, unchanged): Delta_b = (S_a - S_b) / sc^2, Delta_c = (S_a - S_c) / sc^2; a stand is
settler-like iff Delta_b > tau_b or Delta_c > tau_c. Three arms, each read on the same stands:
  A4  four looks, thresholds recalibrated on keys cx78 (this file's calib mode): the primary four-look arm;
  A6  six looks, thresholds recalibrated on the same keys cx78 the same way: the primary six-look arm;
  R4  four looks, #76's frozen thresholds (16.769..., 3.8206...): the reference arm, used for gate 2.
Calibration (as #76): on honest movers that pass the checks on their own at that look count, each threshold is
the smallest value exceeded by at most 2.5% of them, under the drawing where that value is largest.
Group warning R_set (settler76.flag_set, unchanged): P(Binomial(K, 0.05) >= s) <= 0.01. R_p: pooled timed answer
differs from pooled route-only answer.

WORLDS per stand (one job builds all of them, at six looks; four looks are the first four):
  mover|X    the stand's own records under drawing X (pilot64's D pool start and pace, keys sx78).
  chord|Y    straight settle 0.6 per look toward H_Y, the point of drawing Y's path at the writer's own d* (#76).
  gentle|Y   the same straight settle at 0.8 per look toward the same H_Y (own_target_pilot.chord_world(rec0, H_Y,
             0.8), #55's own_chord_08): the tenth kind.
  route|Y    the rule's motion under Y at the writer's pace, held at H_Y (own_target_pilot.route_world); a writer
             not held within the looks is the mover under Y.
  chord_random, decel   as #74 and #76 (decel extended to five steps, decel6).
Kinds as #76 (chord_to_Y, route_to_Y, chord_random, route_random, decel) plus gentle_to_Y. Fractions 0, 25, 50,
75, 100% of N slots (mixed74.slots), N 20 and 40. Kind verdicts and the overall verdict as #76 (settler76's
kind_separated and overall on #76's nine kinds); the extended verdict adds the three gentle kinds.

THE CLOSING CLAIM (declared; predictions.md §1.5): "six looks close the four-look blind spot along the sector's
path" holds iff, on the run's stands, (i) at four looks (arm A4) chord_to_sector or route_to_sector fails to
separate at N 20 or N 40, and (ii) at six looks (arm A6) both separate at both N, and (iii) A6's false-settler
rate on honest movers passing on their own is at most 7.5% under each drawing. If (i) fails the verdict is "no gap
at four looks". Each settle shape and each N is its own stratum; an adversarial self-test checks that perfect
straight-settler detection with every stopper missed does not pass.

GATES: (1) settler76.selftests() pass unchanged, and this file's self-tests pass (before dispatch); (2) arm R4 on
the new keys lands within #76's P2 and P3 ranges (13 hard ranges; chord_random's range is soft by the head's
decision before the run, 2026-10-27: a miss there is recorded with the fresh 95% interval and does not void
interpretation provided gate 4 holds in full); (3) on every stand, world and look count the copied
rule fit equals pilot64's best and S_c <= S_a <= S_a(v2.1 grid) (asserted); (4) identity (asserted): decel6's
first four looks equal adversary_world's on every stand; on every 20th stand gen6's first four records equal
pilot64.gen_job's, the five-window scoring read at three windows equals a fresh three-window scoring
(stand_stats and settle_stats), and settler76.run_job on the same keys (#76's whole pipeline) gives the same
three-window stand stats, Deltas, pass and first-held look for each of #76's eleven worlds. A failed assertion
stops the run; a failed identity check stops the run before any table. If a hard gate-2 range misses, nothing is
interpreted.

ORDER, BUDGET AND STOPS: calibration (keys cx78) and planning (keys px78) ran before predictions.md; the run never
re-fits a threshold. Run keys sx78: block A = stands 400000..401499, then block B = 401500..402999 (N 20: 150
batches, N 40: 75; disjoint from every other key range used, so d*, the random draws and the noise are all fresh;
mixed74.slots keeps #74's slot layout by batch index). One job per stand builds every world, scores it at six looks and
reads both look counts, so no arm, kind or look count can survive a cut that another does not. This process owns
the budget: dispatch stops at 34 minutes from process start; the whole process stops at 40. A cut in block A:
INCOMPLETE, no rate is computed. A cut in block B: block B is dropped whole and every table uses block A. The
tallies run cell by cell with the three arms of a cell together; if the 40-minute cap is reached during them the
run writes what it has, marks it INCOMPLETE and nothing is interpreted. At most 4 workers.

Usage (from an EMPTY working directory, with -I):
  /usr/bin/python3 -I -u six78.py calib [CACHE] [WORKERS]   # keys cx78; calib78.json in the working directory
  /usr/bin/python3 -I -u six78.py plan  [CACHE] [WORKERS]   # keys px78; plan78.json in the working directory
  /usr/bin/python3 -I -u six78.py smoke [CACHE] [WORKERS]   # keys sm78; wiring and timing only
  /usr/bin/python3 -I -u six78.py run   [CACHE] [WORKERS]   # keys sx78; results78.json beside this file
  SIX78_WIRING=1 ... run   # wiring test of the run path only: keys sw78, 160 stands; output in the working directory
CACHE defaults to records/runs/20261027-ident-test-v5/work/sector_cache.json (git hash-object 5ec09901ab51...).
Standard library only (/usr/bin/python3 3.9).
"""
from __future__ import annotations

import hashlib
import json
import math
import multiprocessing as mp
import os
import random
import subprocess
import sys
import time

T_START = time.time()
sys.dont_write_bytecode = True
HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, "..", "..", ".."))
SET76 = os.path.join(ROOT, "records", "runs", "20261027-settler-test")
sys.path.insert(0, SET76)
import settler76 as S  # noqa: E402

M, P, O, T, lik, D, V = S.M, S.P, S.O, S.T, S.lik, S.D, S.V
P.MASKS.setdefault(5, tuple(range(1, 32)))       # declared run-time setting (docstring)
assert P.MASKS[5] == tuple(range(1, 32)) and P.MASKS[3] == (1, 2, 3, 4, 5, 6, 7)

DEFAULT_CACHE = P.DEFAULT_CACHE
CACHE_BLOB = P.CACHE_BLOB
PREDICTIONS = os.path.join(HERE, "predictions.md")
SIGMA = S.SIGMA
SC = S.SC
NS = (20, 40)
FRACS = M.FRACS
NLOOK = {3: 4, 5: 6}                  # windows -> looks
Q_GENTLE = 0.8
MIN_NAMED = M.MIN_NAMED

WIRING = os.environ.get("SIX78_WIRING") == "1"   # wiring test of the run path only: keys sw78, 160 stands, output in cwd
PREFIX = "sw78" if WIRING else "sx78"
BLOCKS = ((440000, 440080), (440080, 440160)) if WIRING else ((400000, 401500), (401500, 403000))
CAL_PREFIX, CAL_RANGE = "cx78", (410000, 414000)
PLAN_PREFIX, PLAN_RANGE = "px78", (420000, 420600)
SMOKE_PREFIX, SMOKE_RANGE = "sm78", (430000, 430040)
DISPATCH_CAP = 34 * 60.0
WALL_CAP = 40 * 60.0
CHECK_EVERY = 20
NF_STANDS = 200                      # planning's noise-free design probe: the first 200 planning stands
FALSE_MAX = 0.075                    # the closing claim's bound on A6's false-settler rate, per drawing

TAU76_B, TAU76_C = S.TAU_B, S.TAU_C
assert (TAU76_B, TAU76_C) == (16.769278727174427, 3.820551696331936)

# ---- FROZEN THRESHOLDS (from mode calib, keys cx78; copied here by hand before predictions.md) ---------------
TAU4_B = 16.73308162056434    # calib-output.txt, 4 looks: the sector's 2.5% point (tent 11.88, sweep 15.66)
TAU4_C = 4.207209857690824    # calib-output.txt, 4 looks: the sector's 2.5% point (tent 2.09, sweep 1.98)
TAU6_B = 15.786445244806352   # calib-output.txt, 6 looks: the sweep's 2.5% point (tent 10.39, sector 15.00)
TAU6_C = 3.01280408190544     # calib-output.txt, 6 looks: the sector's 2.5% point (tent 1.55, sweep 1.72)


def arms():
    return {"A4": (3, TAU4_B, TAU4_C), "R4": (3, TAU76_B, TAU76_C), "A6": (5, TAU6_B, TAU6_C)}


ARM_ORDER = ("A4", "R4", "A6")

WORLDS = tuple(f"mover|{x}" for x in D) + tuple(f"chord|{y}" for y in D) + tuple(f"gentle|{y}" for y in D) + \
    tuple(f"route|{y}" for y in D) + ("chord_random", "decel")
KINDS9 = tuple(f"chord_to_{y}" for y in D) + tuple(f"route_to_{y}" for y in D) + \
    ("chord_random", "route_random", "decel")
KINDS_G = tuple(f"gentle_to_{y}" for y in D)
KINDS = KINDS9 + KINDS_G
assert KINDS9 == S.KINDS

# #76's prediction ranges P2 (false rate) and P3 (catch), percent among passing stands; gate 2 on arm R4.
# Head's decision before the run (2026-10-27): chord_random's range is SOFT. A value outside it is recorded as a
# gate-2 miss with the fresh stands' 95% (Clopper-Pearson) interval and does not void interpretation, provided gate
# 4 (whole-scope identity) holds in full. The other 13 ranges are hard: a miss means nothing is interpreted.
GATE2_SOFT = ("chord_random",)
RANGES76 = {"mover|tent": (0.5, 3.0), "mover|sector": (3.5, 7.5), "mover|sweep": (1.5, 4.0),
            "chord|tent": (78, 90), "chord|sector": (40, 56), "chord|sweep": (50, 65),
            "route|tent": (80, 93), "route|sector": (38, 54), "route|sweep": (68, 80),
            "chord_random": (68, 82), "decel": (78, 95),
            "route|tent|held13": (88, 100), "route|sector|held13": (78, 92), "route|sweep|held13": (88, 97)}


# ---- copied functions (one change each, marked) ------------------------------------------------------------

def gen6(prefix, i):
    """COPY of pilot64.gen_job; CHANGE: n_records 6 (six looks) instead of 4."""
    from obelisk.cells import Configuration
    from obelisk.flow import FlowCell, FlowSetting
    from obelisk.worlds.flow_world import generate_flow_world
    r, th, h, pace, special = P.stand_start(prefix, "D", i)
    out = {}
    for d in D:
        w = generate_flow_world(seed=i, n_cells=1, n_records=6, interval=P.DT * pace, setting=FlowSetting(drawing=d),
                                start=Configuration([FlowCell("c1", r * math.cos(th), r * math.sin(th), h).to_cell()]))
        out[d] = [(p.x, p.y, p.height) for p in (c.cells()[0].place() for c in w.configurations)]
    return {"pace": pace, "special": special, "h0": h, "dep0": r - (1.0 - h), "recs": out, "start": (r, th, h)}


def decel6(rec0):
    """COPY of pilot64.adversary_world, kind decel_dd; CHANGE: five steps (six looks) instead of three."""
    r0, th, h0 = lik.to_rh(rec0)
    u = 1.0 / math.sqrt(2.0)
    steps = [(0.06 * 0.6 ** w * u, 0.06 * 0.6 ** w * u) for w in range(5)]
    out, r, h = [lik.to_xyz(r0, th, h0)], r0, h0
    for dr, dh in steps:
        r, h = r - dr, h - dh
        out.append(lik.to_xyz(r, th, h))
    return out


# ---- one stand ----------------------------------------------------------------------------------------------------

def settle_n(looks, n):
    """settler76.settle_stats on the first n + 1 looks, with settler76.NW set to n for the call (declared)."""
    old = S.NW
    S.NW = n
    try:
        return S.settle_stats(list(looks[: n + 1]))
    finally:
        S.NW = old


def merged(rec, n):
    """pilot64.stand_stats at n windows plus the settle statistics; gate 3 asserted."""
    s = dict(P.stand_stats(rec, n, SC, "gauss"))
    ss = settle_n(rec["looks"], n)
    if s["nw"] != ss["nw"]:
        raise AssertionError(f"kept windows differ (n {n})")
    if s["nw"]:
        if abs(s["best"] - ss["S_a_grid"]) > 1e-12 * max(1.0, s["best"]):
            raise AssertionError(f"copied rule fit differs from pilot64's best (n {n})")
        if ss["S_a"] > ss["S_a_grid"] + 1e-15 or ss["S_c"] > ss["S_a"] + 1e-15:
            raise AssertionError(f"S_c <= S_a <= S_a(v2.1 grid) fails (n {n})")
    s.update({k: ss.get(k) for k in ("db", "dc", "S_a", "S_b", "S_c", "q")})
    s["pass"] = M.ps_pass(s, n)
    return s


def build_worlds(prefix, i):
    g = gen6(prefix, i)
    recs, start = g["recs"], g["start"]
    ds = M.dstar(i)
    rec0 = recs["tent"][0]
    info = {"dstar": ds, "dep0": g["dep0"], "h0": g["h0"], "pace": g["pace"], "held_at": {}, "nrec": {},
            "rdraw": M.rdraw(i)}
    worlds = {f"mover|{x}": recs[x] for x in D}
    for y in D:
        hy, _, nrec = M.target_point(i, y, start, ds)
        info["nrec"][y] = nrec
        worlds["chord|" + y] = O.chord_world(recs[y][0], hy, M.Q_CHORD)
        worlds["gentle|" + y] = O.chord_world(recs[y][0], hy, Q_GENTLE)
        rw = O.route_world(recs[y], hy, ds)
        held = [k for k in range(6) if rw[k] != recs[y][k]]
        info["held_at"][y] = held[0] if held else None
        worlds["route|" + y] = rw
    tq, phi = M.off_quad(rec0, f"mx74|offquad|{i}")
    info["offquad_phi"] = phi
    worlds["chord_random"] = O.chord_world(rec0, tq if tq else rec0, M.Q_CHORD)
    worlds["decel"] = decel6(rec0)
    if worlds["decel"][:4] != P.adversary_world("decel_dd", rec0):
        raise AssertionError(f"gate 4: decel6's first four looks differ from adversary_world, stand {i}")
    for w in worlds.values():
        if len(w) != 6:
            raise AssertionError("a world does not have six looks")
    return g, worlds, info


def stand_job(args):
    """Every world of stand i at six looks (scored once at five windows), read at three and five windows."""
    prefix, i = args
    g, worlds, info = build_worlds(prefix, i)
    to_score = {w: v for w, v in worlds.items() if not (w.startswith("route|") and info["held_at"][w[6:]] is None)}
    sc6 = P.score_job(("six", prefix, "D", i, SIGMA, "gauss", to_score, 5))[5]
    out = {3: {}, 5: {}}
    for w in WORLDS:
        if w.startswith("route|") and info["held_at"][w[6:]] is None:
            continue
        for n in (3, 5):
            if n == 3 and w.startswith("route|") and info["held_at"][w[6:]] >= 4:
                continue            # the first four looks are the mover's: filled from the mover below
            out[n][w] = merged(sc6[w], n)
    for y in D:
        k = info["held_at"][y]
        if k is None:
            out[3]["route|" + y] = out[3]["mover|" + y]
            out[5]["route|" + y] = out[5]["mover|" + y]
        elif k >= 4:
            if sc6["route|" + y]["looks"][:4] != sc6["mover|" + y]["looks"][:4]:
                raise AssertionError(f"gate 4: route|{y} held at look {k} differs from the mover in looks 0-3")
            out[3]["route|" + y] = out[3]["mover|" + y]
    ident = None
    if i % CHECK_EVERY == 0:
        ident = identity_check(prefix, i, g, worlds, sc6, out, info)
    lik._MEMO.clear()
    return i, out, info, ident


MAP76 = {**{f"mover|{x}": f"mover|{x}" for x in D}, **{f"chord_truth|{x}": f"chord|{x}" for x in D},
         **{f"route_truth|{x}": f"route|{x}" for x in D}, "chord_random": "chord_random", "decel": "decel"}


def identity_check(prefix, i, g, worlds, sc6, out, info):
    """Gate 4 on this stand: gen6's first four records equal pilot64.gen_job's; a fresh three-window scoring of
    the first four looks gives the same stand_stats and settle statistics as the five-window scoring read at 3."""
    _, _, g4 = P.gen_job((prefix, "D", i))
    gen_ok = all(g4["recs"][x] == g["recs"][x][:4] for x in D)
    names = ("mover|tent", "mover|sector", "chord|sector", "gentle|sweep", "decel")
    sc3 = P.score_job(("chk", prefix, "D", i, SIGMA, "gauss", {w: worlds[w][:4] for w in names}, 3))[5]
    score_ok = True
    for w in names:
        a = merged(sc3[w], 3)
        b = out[3][w]
        score_ok = score_ok and a == b and sc3[w]["looks"] == sc6[w]["looks"][:4]
    # whole-scope identity with #76's own pipeline: settler76.run_job (mixed74.stand_job + settle_stats) on the same
    # keys gives, for each of #76's eleven worlds, the same three-window stand stats, settle Deltas and pass
    _, mv, adv, info76, sett = S.run_job((prefix, i, SIGMA))
    for w76, w in MAP76.items():
        rec = mv[w76[6:]] if w76.startswith("mover|") else adv[w76]
        s = dict(P.stand_stats(rec, 3, SC, "gauss"))
        a = out[3][w]
        ss = sett[w76]
        score_ok = score_ok and all(s[k] == a[k] for k in s) and ss.get("db") == a["db"] and \
            ss.get("dc") == a["dc"] and M.ps_pass(s) == a["pass"]
    for x in D:
        k = info["held_at"][x]
        score_ok = score_ok and info76["held_at"][x] == (k if k is not None and k <= 3 else None)
    return {"gen": gen_ok, "score": score_ok}


NF_WORLDS = tuple(f"chord|{y}" for y in D) + tuple(f"gentle|{y}" for y in D) + ("chord_random", "decel") + \
    tuple(f"mover|{x}" for x in D)


def nf_job(args):
    """Planning only (design probe): the noise-free rule misfit S_a / sc^2 and settle misfit S_b / sc^2 of each
    world's exact looks, at three and five windows (settler76.settle_stats on the records themselves)."""
    prefix, i = args
    _, worlds, _ = build_worlds(prefix, i)
    out = {}
    for w in NF_WORLDS:
        for n in (3, 5):
            ss = settle_n(worlds[w], n)
            u = SC * SC
            out[(w, n)] = (ss["S_a"] / u, ss["S_b"] / u) if ss.get("nw") else None
    lik._MEMO.clear()
    return i, out


def cal_job(args):
    """Honest movers only (calibration): pass, Delta_b, Delta_c at three and five windows."""
    prefix, i = args
    g = gen6(prefix, i)
    sc6 = P.score_job(("cal", prefix, "D", i, SIGMA, "gauss", {x: g["recs"][x] for x in D}, 5))[5]
    res = {}
    for n in (3, 5):
        res[n] = {}
        for x in D:
            s = merged(sc6[x], n)
            res[n][x] = {"pass": s["pass"], "nw": s["nw"], "db": s["db"], "dc": s["dc"]}
    ident = None
    if i % CHECK_EVERY == 0:
        _, _, g4 = P.gen_job((prefix, "D", i))
        ident = {"gen": all(g4["recs"][x] == g["recs"][x][:4] for x in D)}
    lik._MEMO.clear()
    return i, res, ident


# ---- reading the stands ---------------------------------------------------------------------------------------------

def cp_lower(k, n):
    """Clopper-Pearson 95% lower bound, from pilot64.cp_upper by symmetry."""
    return 0.0 if k == 0 else 1.0 - P.cp_upper(n - k, n)


def sl_of(s, tb, tc):
    return s["nw"] > 0 and (s["db"] > tb or s["dc"] > tc)


def world_of(kind, truth, info):
    if kind.startswith("chord_to_"):
        return "chord|" + kind[9:]
    if kind.startswith("gentle_to_"):
        return "gentle|" + kind[10:]
    if kind.startswith("route_to_"):
        return "route|" + kind[9:]
    if kind == "route_random":
        return "route|" + info["rdraw"]
    if kind == "mover":
        return "mover|" + truth
    return kind


def stand_table(st, infos, stands, arm):
    """Per world at the arm's look count: passing on their own; among them settler-like (either / by the straight
    settle (b) / by the stopped rule (c)); Delta quantiles; route worlds by first-held look."""
    n, tb, tc = arms()[arm]
    out = {}
    for w in WORLDS:
        row = {"stands": 0, "pass": 0, "pass_full": 0, "sl": 0, "slb": 0, "slc": 0, "db": [], "dc": [],
               "held13": [0, 0], "held45": [0, 0], "held_in": [0, 0], "held_none": [0, 0]}
        for i in stands:
            s = st[i][n][w]
            row["stands"] += 1
            if not s["pass"]:
                continue
            row["pass"] += 1
            row["pass_full"] += s["nw"] == n
            sl = sl_of(s, tb, tc)
            row["sl"] += sl
            row["slb"] += s["db"] > tb
            row["slc"] += s["dc"] > tc
            row["db"].append(s["db"])
            row["dc"].append(s["dc"])
            if w.startswith("route|"):
                k = infos[i]["held_at"][w[6:]]
                if k is not None and 1 <= k <= 3:
                    grp = "held13"
                elif k is not None and 4 <= k <= 5:
                    grp = "held45"
                else:
                    grp = "held_none"
                row[grp][0] += 1
                row[grp][1] += sl
                if k is not None and 1 <= k <= n:
                    row["held_in"][0] += 1
                    row["held_in"][1] += sl
        for c in ("db", "dc"):
            v = sorted(row[c])
            row[c] = [v[int(p * (len(v) - 1))] for p in (0.1, 0.5, 0.9)] if v else []
        out[w] = row
    return out


def paired_table(st, stands):
    """Per world: stands passing at BOTH look counts; among them settler-like under A4, under A6 and under R4."""
    a = arms()
    out = {}
    for w in WORLDS:
        k = n4 = n6 = r4 = 0
        for i in stands:
            s3, s5 = st[i][3][w], st[i][5][w]
            if not (s3["pass"] and s5["pass"]):
                continue
            k += 1
            n4 += sl_of(s3, a["A4"][1], a["A4"][2])
            r4 += sl_of(s3, a["R4"][1], a["R4"][2])
            n6 += sl_of(s5, a["A6"][1], a["A6"][2])
        out[w] = {"both": k, "A4": n4, "R4": r4, "A6": n6}
    return out


def tally(st, infos, stands, N, kind, frac, truth, arm):
    """COPY of settler76.tally; CHANGES: window count n and thresholds from the arm; the drop is not computed."""
    n, tb, tc = arms()[arm]
    nb = len(stands) // N
    m = round(frac * N)
    ti = D.index(truth)
    r = {"batches": nb, "named": 0, "conf_t": [0, 0, 0], "conf_r": [0, 0, 0], "wrong_t": 0, "wrong_r": 0,
         "used_mover": 0, "used_kind": 0, "sl_mover": 0, "sl_kind": 0, "flag_set": 0, "flag_rp": 0,
         "flag_set_wrong": 0, "flag_rp_wrong": 0, "flag_either_wrong": 0, "reasons": {}}
    for t in range(nb):
        idx = stands[t * N:(t + 1) * N]
        sl = M.slots(N, t, m)
        lab = ["kind" if j in sl else "mover" for j in range(N)]
        sts = [st[i][n][world_of(kind if lab[j] == "kind" else "mover", truth, infos[i])] for j, i in enumerate(idx)]
        key = f"{PREFIX}|tie|n{n}|{N}|{t}"
        oc, it, ir, inf = P.decide_batch(sts, n, SC, "gauss", "PS", "all", N, key)
        r["reasons"][oc] = r["reasons"].get(oc, 0) + 1
        if oc != "named":
            continue
        use = [(s, lb) for s, lb in zip(sts, lab) if M.ps_pass(s, n)]
        if len(use) != inf["used"]:
            raise AssertionError("PS restatement disagrees with decide_batch")
        r["named"] += 1
        r["conf_t"][it] += 1
        r["conf_r"][ir] += 1
        wt = it != ti
        r["wrong_t"] += wt
        r["wrong_r"] += ir != ti
        s_cnt = 0
        for s, lb in use:
            x = sl_of(s, tb, tc)
            r["used_" + lb] += 1
            r["sl_" + lb] += x
            s_cnt += x
        fs, fp = S.flag_set(len(use), s_cnt), it != ir
        r["flag_set"] += fs
        r["flag_rp"] += fp
        r["flag_set_wrong"] += fs and wt
        r["flag_rp_wrong"] += fp and wt
        r["flag_either_wrong"] += (fs or fp) and wt
    return r


# ---- verdicts and self-tests -------------------------------------------------------------------------------------

def overall_ext(kv):
    """The extended verdict: every one of the twelve kinds separated at both N."""
    return all(kv.values()) and len(kv) == len(KINDS) * len(NS) and set(k for k, _ in kv) == set(KINDS)


def closing(kv4, kv6, false6):
    """The closing claim (docstring). kv4, kv6: {(kind, N): separated}; false6: {drawing: false rate}."""
    tg = ("chord_to_sector", "route_to_sector")
    if all(kv4.get((k, N), False) for k in tg for N in NS):
        return "no gap at four looks"
    ok = all(kv6.get((k, N), False) for k in tg for N in NS) and len(false6) == 3 and \
        all(v is not None and v <= FALSE_MAX for v in false6.values())
    return "closed" if ok else "not closed"


def selftests():
    out, ok = S.selftests()
    out = ["  [settler76.selftests, unchanged]"] + list(out) + ["  [six78 self-tests]"]
    th = 0.7
    for q in (0.6, 0.8):
        ch = [lik.to_xyz(1.2 + (0.9 - 1.2) * (1 - q ** k), th, 0.7 + (0.5 - 0.7) * (1 - q ** k)) for k in range(6)]
        sb, qq = S.settle_fit(ch, [0, 1, 2, 3, 4])
        good = sb < 1e-20 and abs(qq - q) < 1e-9
        ok = ok and good
        out.append(f"  fit self-test: exact settle at {q} over five windows fits (b) with q {q}: {'ok' if good else 'FAILED'}")
    recs = [lik.to_xyz(1.1 - 0.03 * k, 0.4, 0.6 - 0.02 * k) for k in range(6)]
    b6 = P.blurred(recs, "selftest78", "D", 1, SIGMA, "gauss")
    b4 = P.blurred(recs[:4], "selftest78", "D", 1, SIGMA, "gauss")
    good = b6[:4] == b4
    ok = ok and good
    out.append(f"  truncation self-test: the six-look blur's first four looks equal the four-look blur: {'ok' if good else 'FAILED'}")
    allk = {(k, n): True for k in KINDS for n in NS}
    for name, tab, want in (("all twelve kinds separated at both N", allk, True),
                            ("nine separated, the gentle settles missed", {**allk, **{(k, n): False for k in KINDS_G for n in NS}}, False),
                            ("every straight and gentle settler separated, every stopper and drifter missed",
                             {(k, n): k.startswith(("chord", "gentle")) for k in KINDS for n in NS}, False),
                            ("every kind at N 40 only", {(k, n): n == 40 for k in KINDS for n in NS}, False)):
        got = overall_ext(tab)
        ok = ok and got == want
        out.append(f"  extended-verdict self-test: {name}: {got} (required {want}){'' if got == want else '  FAILED'}")
    gap4 = {(k, n): k != "chord_to_sector" for k in KINDS for n in NS}
    fr_ok = {x: 0.05 for x in D}
    cases = (("six looks perfect on straight settlers along the sector's path, every stopper there missed",
              gap4, {(k, n): k != "route_to_sector" for k in KINDS for n in NS}, fr_ok, "not closed"),
             ("both separated at six looks but the sector's false rate is 9%", gap4, allk, {**fr_ok, "sector": 0.09},
              "not closed"),
             ("both separated at six looks at N 40 only", gap4,
              {(k, n): n == 40 or k not in ("chord_to_sector", "route_to_sector") for k in KINDS for n in NS}, fr_ok,
              "not closed"),
             ("both separated at six looks at both N, false rates at most 7.5%", gap4, allk, fr_ok, "closed"),
             ("four looks already separate both", allk, allk, fr_ok, "no gap at four looks"),
             ("a false rate missing (not computed)", gap4, allk, {"tent": 0.01, "sector": 0.02}, "not closed"))
    for name, k4, k6, fr, want in cases:
        got = closing(k4, k6, fr)
        ok = ok and got == want
        out.append(f"  closing-claim self-test: {name}: {got} (required {want}){'' if got == want else '  FAILED'}")
    return out, ok


# ---- provenance ------------------------------------------------------------------------------------------------------

def git(*args):
    return subprocess.run(["git", "-C", ROOT, *args], capture_output=True, text=True).stdout.strip()


def preamble(cache, mode):
    ph = hashlib.sha256(open(PREDICTIONS, "rb").read()).hexdigest() if os.path.exists(PREDICTIONS) else "MISSING"
    pc = git("log", "-1", "--format=%H %cI", "--", os.path.relpath(PREDICTIONS, ROOT))
    lines = [f"six78 (tracker #78) mode {mode}; HEAD {git('rev-parse', 'HEAD')}; predictions.md sha256 {ph}; "
             f"predictions last committed: {pc or 'NOT COMMITTED'}; cwd {os.getcwd()}",
             f"interpreter {sys.executable} {'.'.join(map(str, sys.version_info[:3]))} flags isolated={sys.flags.isolated}; "
             f"this file blob {P.blob_id(os.path.abspath(__file__))}",
             f"frozen thresholds: A4 TAU_B {TAU4_B!r} TAU_C {TAU4_C!r}; A6 TAU_B {TAU6_B!r} TAU_C {TAU6_C!r}; "
             f"R4 (#76) TAU_B {TAU76_B!r} TAU_C {TAU76_C!r}"]
    inputs = [os.path.join(SET76, "settler76.py"), os.path.join(M.HERE, "mixed74.py"), os.path.join(M.V2, "pilot64.py"),
              os.path.join(M.OWN, "own_target_pilot.py"), os.path.join(P.SCOPE1, "timescale_check.py"),
              os.path.join(P.SCOPE1, "timescale_check_v2.py"), os.path.join(P.SCOPE1, "timescale_check_v3.py"),
              os.path.join(P.SCOPE1, "timescale_check_v4.py"),
              os.path.join(ROOT, "records", "runs", "20261024-ident-protocol", "lik.py"),
              os.path.join(ROOT, "records", "runs", "20261023-flow-tent-default", "_load.py")]
    for p in inputs:
        lines.append(f"  import {os.path.relpath(p, ROOT)} blob {P.blob_id(p)}")
    for name in ("flow.py", "regions.py", "polar.py", "cells.py", "geometry.py", "worlds/flow_world.py"):
        p = os.path.join(ROOT, "package", "src", "obelisk", name)
        lines.append(f"  package/src/obelisk/{name} blob {P.blob_id(p)}")
    import obelisk.flow
    lines.append(f"  obelisk.flow resolves to {os.path.realpath(obelisk.flow.__file__)}")
    lines.append("  modules loaded from: " + "; ".join(
        f"{n} {os.path.relpath(os.path.realpath(sys.modules[n].__file__), ROOT)}" for n in
        ("settler76", "mixed74", "pilot64", "own_target_pilot", "timescale_check", "timescale_check_v2",
         "timescale_check_v3", "timescale_check_v4", "lik", "_load")))
    got = git("hash-object", cache) if os.path.exists(cache) else "MISSING"
    lines.append(f"  sector grid {cache} git hash-object {got}{'' if got == CACHE_BLOB else '  != ' + CACHE_BLOB}")
    dirty = git("status", "--porcelain", "--", os.path.relpath(HERE, ROOT), os.path.relpath(SET76, ROOT),
                os.path.relpath(M.HERE, ROOT), os.path.relpath(M.V2, ROOT), os.path.relpath(M.OWN, ROOT),
                os.path.relpath(P.SCOPE1, ROOT), "records/runs/20261024-ident-protocol",
                "records/runs/20261023-flow-tent-default", "package/src")
    lines.append("  uncommitted in the inputs and the run folder: " + (dirty.replace("\n", "; ") if dirty else "none"))
    return lines, got == CACHE_BLOB


def pct(a, b):
    return f"{100.0 * a / b:.1f}" if b else "-"


def check_budget(workers, cache):
    if workers > 4:
        raise SystemExit("budget: at most 4 workers (tracker #78)")
    got = git("hash-object", cache) if os.path.exists(cache) else "MISSING"
    assert got == CACHE_BLOB, f"sector grid blob {got} != {CACHE_BLOB}"


# ---- calibration (keys cx78) -------------------------------------------------------------------------------------------

def main_calib(cache, workers):
    check_budget(workers, cache)
    pre, _ = preamble(cache, "calib")
    for line in pre:
        print(line, flush=True)
    with mp.Pool(workers, initializer=T._init, initargs=(cache,)) as pool:
        got = {}
        idents = []
        for i, res, ident in pool.imap(cal_job, [(CAL_PREFIX, i) for i in range(*CAL_RANGE)], chunksize=2):
            got[i] = res
            if ident is not None:
                idents.append(ident["gen"])
    wall = time.time() - T_START
    print(f"calibration stands {len(got)} (keys {CAL_PREFIX}, {CAL_RANGE}), wall {wall:.0f} s; gen6 first four records "
          f"equal pilot64.gen_job's on {sum(idents)} of {len(idents)} checked stands", flush=True)
    res = {"tracker": "#78", "preamble": pre, "wall_s": wall, "gen_identity": [sum(idents), len(idents)]}
    for n in (3, 5):
        taus = {}
        print(f"\n{NLOOK[n]} looks ({n} windows):")
        for c in ("db", "dc"):
            per = {}
            for x in D:
                vals = [got[i][n][x][c] for i in got if got[i][n][x]["pass"]]
                per[x] = S.quant_threshold(vals, S.CAL_SHARE)
                sv = sorted(vals)
                print(f"  {c} {x}: passing {len(vals)}; 2.5% threshold {per[x]:.4f}; quantiles 10/50/90/97.5/99% "
                      + " ".join(f"{sv[int(p * (len(sv) - 1))]:.3f}" for p in (0.1, 0.5, 0.9, 0.975, 0.99)))
            taus[c] = max(per.values())
            res[f"n{n}|{c}"] = per
        print(f"  FROZEN CANDIDATES ({NLOOK[n]} looks): TAU_B = {taus['db']!r}  TAU_C = {taus['dc']!r}")
        res[f"n{n}|taus"] = taus
        sets = [("recalibrated", taus["db"], taus["dc"])]
        if n == 3:
            sets.append(("#76's frozen", TAU76_B, TAU76_C))
        for lab, tb, tc in sets:
            for x in D:
                ps = [got[i][n][x] for i in got if got[i][n][x]["pass"]]
                fb = sum(1 for s in ps if s["db"] > tb)
                fc = sum(1 for s in ps if s["dc"] > tc)
                fe = sum(1 for s in ps if s["db"] > tb or s["dc"] > tc)
                nf = sum(1 for s in ps if s["nw"] == n)
                print(f"  [{lab}] {x}: passing {len(ps)} (all windows kept {nf}); above TAU_B {fb}, above TAU_C {fc}, "
                      f"either {fe} ({pct(fe, len(ps))}%)")
                res[f"n{n}|{lab}|{x}"] = {"pass": len(ps), "b": fb, "c": fc, "either": fe}
    both = {x: sum(1 for i in got if got[i][3][x]["pass"] and got[i][5][x]["pass"]) for x in D}
    only4 = {x: sum(1 for i in got if got[i][3][x]["pass"] and not got[i][5][x]["pass"]) for x in D}
    only6 = {x: sum(1 for i in got if got[i][5][x]["pass"] and not got[i][3][x]["pass"]) for x in D}
    print(f"\npassing at both look counts {both}; at four only {only4}; at six only {only6}")
    res["overlap"] = {"both": both, "only4": only4, "only6": only6}
    res["stands"] = {str(i): got[i] for i in got}
    with open(os.path.join(os.getcwd(), "calib78.json"), "w") as fh:
        json.dump(res, fh, indent=0, sort_keys=True)
    print(f"calib wall {time.time() - T_START:.1f} s")
    return 0


# ---- planning (keys px78; populations by resampling) and smoke ------------------------------------------------------------

def collect(pool, prefix, rng_, chunksize=1, cap=None):
    data, idents, cut = {}, [], None
    jobs = [(prefix, i) for i in range(*rng_)]
    for i, out, info, ident in pool.imap(stand_job, jobs, chunksize=chunksize):
        data[i] = (out, info)
        if ident is not None:
            idents.append((i, ident))
        if cap is not None and time.time() - T_START >= cap:
            cut = f"after {len(data)}/{len(jobs)} stands"
            break
    return data, idents, cut


def print_stand_tables(tabs, paired):
    for arm in ARM_ORDER:
        n, tb, tc = arms()[arm]
        print(f"\nPer world, arm {arm} ({NLOOK[n]} looks; tau_b {tb}, tau_c {tc}): passing; settler-like among passing "
              f"(either / by b / by c); Delta_b, Delta_c at 10/50/90%; route worlds by first-held look:")
        for w, r in tabs[arm].items():
            p = r["pass"]
            extra = ""
            if w.startswith("route|"):
                extra = (f"  held 1-3 {r['held13'][1]}/{r['held13'][0]} ({pct(r['held13'][1], r['held13'][0])}%), "
                         f"held 4-5 {r['held45'][1]}/{r['held45'][0]}, held within the looks {r['held_in'][1]}/"
                         f"{r['held_in'][0]} ({pct(r['held_in'][1], r['held_in'][0])}%), not held {r['held_none'][1]}/"
                         f"{r['held_none'][0]}")
            print(f"  {w:14s} pass {p}/{r['stands']} ({pct(p, r['stands'])}%)  settler-like {r['sl']} ({pct(r['sl'], p)}%)"
                  f"  b {r['slb']} c {r['slc']}  db {['%.1f' % v for v in r['db']]} dc {['%.1f' % v for v in r['dc']]}"
                  + extra)
    print("\nPaired: stands passing at BOTH look counts; settler-like among them under A4 / R4 / A6:")
    for w, r in paired.items():
        b = r["both"]
        print(f"  {w:14s} both {b}: A4 {r['A4']} ({pct(r['A4'], b)}%)  R4 {r['R4']} ({pct(r['R4'], b)}%)  "
              f"A6 {r['A6']} ({pct(r['A6'], b)}%)")


def false_rates(tab):
    return {x: (tab[f"mover|{x}"]["sl"] / tab[f"mover|{x}"]["pass"]) if tab[f"mover|{x}"]["pass"] else None for x in D}


def populations(st, infos, seqs, deadline=None):
    """Every cell, the three arms of a cell together. seqs: {N: stand sequence}. Returns (main, cut)."""
    main, cut = {}, False
    for N in NS:
        for kind in ("pure",) + KINDS:
            for f in ((0.0,) if kind == "pure" else FRACS[1:]):
                for x in D:
                    if deadline is not None and time.time() - T_START >= deadline:
                        return main, True
                    for arm in ARM_ORDER:
                        main[f"{arm}|N{N}|{kind}|{f}|{x}"] = tally(st, infos, seqs[N], N,
                                                                   "chord_to_tent" if kind == "pure" else kind, f, x, arm)
    return main, cut


def verdicts(main, tabs):
    out = {}
    for arm in ARM_ORDER:
        sep, kv = {}, {}
        for N in NS:
            pure = {x: (main[f"{arm}|N{N}|pure|0.0|{x}"]["named"], main[f"{arm}|N{N}|pure|0.0|{x}"]["flag_set"]) for x in D}
            for kind in KINDS:
                byf = {}
                for f in FRACS[1:]:
                    mix = {x: (main[f"{arm}|N{N}|{kind}|{f}|{x}"]["named"], main[f"{arm}|N{N}|{kind}|{f}|{x}"]["flag_set"])
                           for x in D}
                    byf[f] = M.separates(pure, mix)
                    sep[f"N{N}|{kind}|{f}"] = byf[f]
                kv[(kind, N)] = S.kind_separated(byf)
        out[arm] = {"separation": sep, "kind_separated": {f"{k}|N{n}": v for (k, n), v in kv.items()},
                    "overall9": S.overall({k: v for k, v in kv.items() if k[0] in KINDS9}),
                    "overall12": overall_ext(kv), "_kv": kv}
    out["closing"] = closing(out["A4"]["_kv"], out["A6"]["_kv"], false_rates(tabs["A6"]))
    for arm in ARM_ORDER:
        del out[arm]["_kv"]
    return out


def counting(main):
    """pilot64.counts on pure movers per arm and N, with pass share and decided stands per named group."""
    out = {}
    for arm in ARM_ORDER:
        for N in NS:
            tal = {x: main[f"{arm}|N{N}|pure|0.0|{x}"] for x in D}
            out[f"{arm}|N{N}"] = {"counts": P.counts(tal),
                                  "per_truth": {x: {"named": tal[x]["named"], "batches": tal[x]["batches"],
                                                    "wrong_t": tal[x]["wrong_t"], "wrong_r": tal[x]["wrong_r"],
                                                    "decided_per_named": (tal[x]["used_mover"] / tal[x]["named"])
                                                    if tal[x]["named"] else None,
                                                    "rp": tal[x]["flag_rp"], "reasons": tal[x]["reasons"]} for x in D}}
    return out


def print_pop(main, ver, cnt):
    print("\nPopulations (per arm, N, kind, fraction, truth: named/batches; timed error %; settler-like movers/decided "
          "movers, kind/decided kind; R_set flagged %; R_p flagged %; wrong flagged by R_set / R_p / either):")
    for k, r in main.items():
        nm = r["named"]
        print(f"  {k:36s} {nm}/{r['batches']} et {pct(r['wrong_t'], nm)}  sl {r['sl_mover']}/{r['used_mover']} "
              f"{r['sl_kind']}/{r['used_kind']}  set {pct(r['flag_set'], nm)}  rp {pct(r['flag_rp'], nm)}  wrong-flagged "
              f"{r['flag_set_wrong']}/{r['flag_rp_wrong']}/{r['flag_either_wrong']} of {r['wrong_t']}")
    for arm in ARM_ORDER:
        v = ver[arm]
        print(f"\nArm {arm}: kind separated at N (50, 75 and 100% all 'yes'); per fraction 25/50/75/100:")
        for kind in KINDS:
            for N in NS:
                fr = " / ".join(v["separation"][f"N{N}|{kind}|{f}"] for f in FRACS[1:])
                print(f"  {kind:18s} N{N}: {fr}  -> {v['kind_separated'][f'{kind}|N{N}']}")
        print(f"  OVERALL, #76's nine kinds: {v['overall9']}; extended (twelve): {v['overall12']}")
    print(f"\nCLOSING CLAIM (six looks close the four-look blind spot along the sector's path): {ver['closing']}")
    print("\nCounting rule on pure movers (pilot64.counts), per arm and N; per truth named/batches, wrong timed, "
          "decided per named group, R_p:")
    for k, v in cnt.items():
        print(f"  {k:8s} counts={v['counts']}  " + " | ".join(
            f"{x}: {d['named']}/{d['batches']} wrong {d['wrong_t']} dec/named "
            f"{(d['decided_per_named'] or 0):.1f} rp {d['rp']}" for x, d in v["per_truth"].items()))


def main_plan(cache, workers, resample=200, prefix=PLAN_PREFIX, rng_=PLAN_RANGE, fname="plan78.json"):
    check_budget(workers, cache)
    if None in (TAU4_B, TAU4_C, TAU6_B, TAU6_C):
        raise SystemExit("thresholds not frozen: run calib and copy them into this file")
    pre, _ = preamble(cache, "plan")
    for line in pre:
        print(line, flush=True)
    with mp.Pool(workers, initializer=T._init, initargs=(cache,)) as pool:
        data, idents, _ = collect(pool, prefix, rng_)
        nf = dict(pool.imap(nf_job, [(prefix, i) for i in range(rng_[0], rng_[0] + NF_STANDS)], chunksize=2))
    wall = time.time() - T_START
    print(f"planning stands {len(data)} (keys {prefix}), wall {wall:.0f} s ({wall * workers / len(data):.2f} s per "
          f"stand per worker); identity checks gen {sum(d['gen'] for _, d in idents)}/{len(idents)} score "
          f"{sum(d['score'] for _, d in idents)}/{len(idents)}", flush=True)
    st = {i: data[i][0] for i in data}
    infos = {i: data[i][1] for i in data}
    stands = sorted(data)
    tabs = {arm: stand_table(st, infos, stands, arm) for arm in ARM_ORDER}
    paired = paired_table(st, stands)
    print_stand_tables(tabs, paired)
    rng = random.Random("px78|resample")
    seqs = {N: [stands[rng.randrange(len(stands))] for _ in range(resample * N)] for N in NS}
    main, _ = populations(st, infos, seqs)
    ver = verdicts(main, tabs)
    cnt = counting(main)
    print_pop(main, ver, cnt)
    held = {y: {} for y in D}
    for i in stands:
        for y in D:
            k = str(infos[i]["held_at"][y])
            held[y][k] = held[y].get(k, 0) + 1
    print(f"\nroute settlers first held at look k (None: not within six looks): {json.dumps(held, sort_keys=True)}")
    print(f"\nDesign probe, noise-free (stands {rng_[0]}..{rng_[0] + NF_STANDS - 1}): rule misfit S_a / sc^2 at 10/50/90% "
          f"among stands whose blurred looks pass at that look count; settle misfit S_b / sc^2 median:")
    nfo = {}
    for w in NF_WORLDS:
        parts = []
        for n in (3, 5):
            rows = sorted(v for i, d in nf.items() if (v := d[(w, n)]) is not None and st[i][n][w]["pass"])
            sa = sorted(r[0] for r in rows)
            sb = sorted(r[1] for r in rows)
            q = [sa[int(p * (len(sa) - 1))] for p in (0.1, 0.5, 0.9)] if sa else []
            nfo[f"{w}|n{n}"] = {"count": len(sa), "S_a": q, "S_b_median": sb[len(sb) // 2] if sb else None}
            parts.append(f"{NLOOK[n]} looks: {len(sa)} passing, S_a " + " ".join(f"{v:.1f}" for v in q) +
                         (f", S_b median {sb[len(sb) // 2]:.2f}" if sb else ""))
        print(f"  {w:14s} " + " | ".join(parts))
    out = {"tracker": "#78", "preamble": pre, "stand": tabs, "paired": paired, "pop": main, "verdicts": ver,
           "counting": cnt, "held": held, "nf": nfo, "wall_s": time.time() - T_START}
    with open(os.path.join(os.getcwd(), fname), "w") as fh:
        json.dump(out, fh, indent=0, sort_keys=True)
    print(f"plan wall {time.time() - T_START:.1f} s")
    return 0


def main_smoke(cache, workers):
    check_budget(workers, cache)
    pre, _ = preamble(cache, "smoke")
    for line in pre:
        print(line, flush=True)
    sl, ok = selftests()
    for line in sl:
        print(line, flush=True)
    print("self-tests " + ("PASS" if ok else "FAILED"))
    t0 = time.time()
    with mp.Pool(workers, initializer=T._init, initargs=(cache,)) as pool:
        data, idents, _ = collect(pool, SMOKE_PREFIX, SMOKE_RANGE)
    w = time.time() - t0
    print(f"smoke stands {len(data)}, {w:.1f} s wall ({w / len(data):.3f} s per stand with {workers} workers); identity "
          f"{json.dumps(idents)}")
    return 0


# ---- the run ------------------------------------------------------------------------------------------------------

def main_run(cache, workers):
    check_budget(workers, cache)
    if None in (TAU4_B, TAU4_C, TAU6_B, TAU6_C):
        raise SystemExit("thresholds not frozen")
    pre, cache_ok = preamble(cache, "run (WIRING TEST, keys sw78)" if WIRING else "run")
    for line in pre:
        print(line, flush=True)
    if not cache_ok:
        print("STOP: sector grid blob differs")
        return 2
    sl, s_ok = selftests()
    for line in sl:
        print(line, flush=True)
    if not s_ok:
        print("STOP: a self-test failed (gate 1)")
        return 3
    print("gate 1 (self-tests): PASS", flush=True)
    data, idents, blocks_done, cut = {}, [], [], None
    with mp.Pool(workers, initializer=T._init, initargs=(cache,)) as pool:
        for bi, (a, b) in enumerate(BLOCKS):
            t0 = time.time()
            got, idb, c = collect(pool, PREFIX, (a, b), chunksize=1, cap=DISPATCH_CAP)
            if c:
                cut = f"block {'AB'[bi]} {c}"
                print(f"[cap] dispatch cap reached in {cut}; this block is dropped whole", flush=True)
                break
            data.update(got)
            idents.extend(idb)
            blocks_done.append((a, b))
            print(f"[stage] block {'AB'[bi]}: stands {a}..{b - 1}, {time.time() - t0:.1f} s wall "
                  f"(process +{time.time() - T_START:.0f} s)", flush=True)
            if time.time() - T_START >= DISPATCH_CAP and bi == 0:
                cut = "after block A"
                print("[cap] dispatch cap reached after block A; block B not started", flush=True)
                break
    results = {"tracker": "#78", "preamble": pre, "selftests": sl, "blocks_done": blocks_done, "cut": cut,
               "taus": {arm: list(v[1:]) for arm, v in arms().items()}}
    out_path = os.path.join(os.getcwd() if WIRING else HERE, "results78-wiring.json" if WIRING else "results78.json")
    if not blocks_done:
        results["status"] = "INCOMPLETE: block A was cut; no rate is computed"
        print(results["status"])
        json.dump(results, open(out_path, "w"), indent=1, sort_keys=True)
        return 4
    g4 = all(d["gen"] and d["score"] for _, d in idents)
    print(f"gate 3 (copied rule fit = pilot64's best; S_c <= S_a <= S_a(v2.1 grid)) held on every stand, world and look "
          f"count; gate 4 (identity): decel6 on every stand; gen, score and #76's run_job on {sum(d['gen'] and d['score'] for _, d in idents)}"
          f" of {len(idents)} checked stands -> {'PASS' if g4 else 'FAILED'}", flush=True)
    if not g4:
        results["status"] = "STOPPED: gate 4 (identity) failed"
        json.dump(results, open(out_path, "w"), indent=1, sort_keys=True)
        print(results["status"])
        return 5
    st = {i: data[i][0] for i in data}
    infos = {i: data[i][1] for i in data}
    stands = sorted(data)
    tabs = {arm: stand_table(st, infos, stands, arm) for arm in ARM_ORDER}
    paired = paired_table(st, stands)
    results["stand"] = tabs
    results["paired"] = paired
    # gate 2: arm R4 within #76's P2/P3 ranges; 13 hard ranges, one soft (head's decision before the run, 2026-10-27)
    glines, g2_hard, soft_miss = [], True, []
    r4 = tabs["R4"]
    for key, (lo, hi) in RANGES76.items():
        if key.endswith("|held13"):
            w = key[: -len("|held13")]
            k, s = r4[w]["held13"]
        else:
            k, s = r4[key]["pass"], r4[key]["sl"]
        v = 100.0 * s / k if k else None
        good = v is not None and lo <= v <= hi
        soft = key in GATE2_SOFT
        ci = ""
        if soft and k:
            ci = f"; fresh stands' 95% interval {100 * cp_lower(s, k):.1f}-{100 * P.cp_upper(s, k):.1f}%"
        if not good and soft:
            soft_miss.append(key)
        elif not good:
            g2_hard = False
        glines.append(f"  gate 2 {key:22s} R4 {pct(s, k)}% ({s}/{k}) in #76's range {lo}-{hi}: {'yes' if good else 'NO'}"
                      f"{' [soft range]' if soft else ''}{ci}")
    for line in glines:
        print(line, flush=True)
    gate_ok = g2_hard and g4      # g4 is True here: a failed identity check has already stopped the run
    if gate_ok and soft_miss:
        print(f"GATE PASS (hard ranges and gate 4 hold); gate-2 MISS recorded on the soft range {', '.join(soft_miss)}: "
              f"interpreted under the head's decision before the run", flush=True)
    else:
        print("GATE " + ("PASS" if gate_ok else "FAILED: a hard gate-2 range missed; nothing below is interpreted"), flush=True)
    results["gate"] = {"pass": gate_ok, "g1": True, "g2_hard": g2_hard, "g2_soft_miss": soft_miss, "g4": g4,
                       "lines": glines, "identity_checked": len(idents)}
    print_stand_tables(tabs, paired)
    seqs = {N: stands for N in NS}
    main, tcut = populations(st, infos, seqs, deadline=WALL_CAP)
    results["main"] = main
    if tcut:
        results["status"] = "INCOMPLETE: the 40-minute cap was reached during the tallies; nothing is interpreted"
        results["wall_s"] = time.time() - T_START
        json.dump(results, open(out_path, "w"), indent=1, sort_keys=True)
        print(results["status"])
        return 6
    ver = verdicts(main, tabs)
    cnt = counting(main)
    held = {y: {} for y in D}
    for i in stands:
        for y in D:
            k = str(infos[i]["held_at"][y])
            held[y][k] = held[y].get(k, 0) + 1
    results.update({"verdicts": ver, "counting": cnt, "held": held, "status": "complete",
                    "wall_s": time.time() - T_START})
    with open(out_path, "w") as fh:
        json.dump(results, fh, indent=1, sort_keys=True)
    print_pop(main, ver, cnt)
    print(f"\nroute settlers first held at look k (None: not within six looks): {json.dumps(held, sort_keys=True)}")
    print(f"wall {results['wall_s']:.1f} s (process)")
    return 0


if __name__ == "__main__":
    mode = sys.argv[1]
    cache = sys.argv[2] if len(sys.argv) > 2 else DEFAULT_CACHE
    workers = int(sys.argv[3]) if len(sys.argv) > 3 else 4
    if workers > 4:
        raise SystemExit("budget: at most 4 workers (tracker #78)")
    fn = {"calib": main_calib, "plan": main_plan, "run": main_run, "smoke": main_smoke}[mode]
    sys.exit(fn(cache, workers))
