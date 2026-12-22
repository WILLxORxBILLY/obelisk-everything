# SPDX-License-Identifier: MIT
"""A settler test per stand (tracker #76): does a writer's four dated looks fit a settle better than our rule?
Measured on #74's populations, regenerated with #74's committed functions on the same keys.

Run record: records/runs/20261027-settler-test/ (brief.md, predictions.md). Owner quintus-prime.
Synthetic system only (W-030's declared law). Nothing here is adopted; the drawing rule stays unselected (#8).

Machinery reused UNCHANGED by import (blob ids printed): records/runs/20261027-mixed-populations/mixed74.py
(stand_job, stats_for, ps_pass, slots, tally, dstar, rdraw; and through it pilot64.py, own_target_pilot.py,
#43's timescale_check*.py and #29's lik.py). One function is COPIED with one change and marked as a copy:
  places_path   timescale_check.places_at; CHANGE: it also returns the integrated path (time, axis distance,
                height) and the azimuth, so the stopped rule (c) can be read off the same integration.
The copy's rule fit (a) is asserted equal to pilot64.stand_stats' "best" on every stand and world.

THE THREE FITS (predictions.md §1). All three use v2.1's form: every window starts at the observed look (taken as
exact, projected onto the domain as v2.1 does), predicts the next look, and the misfit is the summed squared
3-D distance between each next look and its prediction over the stand's KEPT windows (v2.1's keep_window at
check blur sc = 1.25 x 0.01), in units of sc^2. Looks share one azimuth exactly, so the 3-D distance is the
distance in the (axis distance, height) half-plane.
  (a) rule      S_a = min over drawings X and paces k (v2.1's grid 2^(i/4), i = -24..20) of the summed
                squared distance between look w+1 and the rule's place from look w after k x 0.25 law units.
                Free: k (1 continuous, on a grid) and X (a choice of 3). This is pilot64's "best", unchanged.
  (b) settle    the next look = H + q (this look - H): a straight settle toward a fixed target H that keeps a
                share q of the remaining way each look. Free: H (2: axis distance and height; the azimuth is the
                look's own), q in [0, 1] (1); 3 continuous. q = 1 is the constant-speed straight drift (H at
                infinity); q = 0 is a jump to H. Fitted exactly by least squares: for fixed q the best
                a = (1 - q) H is the mean of (next - q this); q* = <dv, du> / |du|^2 over the kept windows
                (du, dv: looks and next looks minus their means), clipped to [0, 1]. One kept window fits
                exactly (S_b = 0).
  (c) stopped   the rule's place from look w after k x 0.25 law units, except that the writer stops for good
                where his departure first reaches d_s: if look w's departure is already at or below d_s, the
                prediction is look w itself; if the path reaches d_s before the time k x 0.25, the prediction is
                the point where it does. Free: k (grid as (a)), d_s (grid, below), X (choice of 3); 2 continuous.
                d_s runs from the largest departure of a kept window's start look, rounded up to 0.005, down in
                steps of 0.005 to max(0, the smallest departure among the four looks - 0.05); "never stops" is
                included, so S_c <= S_a on every stand (an equations-alone fact, asserted).
THE TEST. Delta_b = (S_a - S_b) / sc^2 and Delta_c = (S_a - S_c) / sc^2 (how much the settle beats the rule). A
stand is SETTLER-LIKE iff Delta_b > TAU_B or Delta_c > TAU_C. The correction for the settles' extra degrees of
freedom is a null calibration on honest movers: on calibration stands (keys cal76, never used by the run),
TAU_B is the smallest value exceeded by at most 2.5% of the honest movers that pass v2.1's checks on their own,
under the drawing where that value is largest; TAU_C the same. So on calibration stands the false-settler rate
is at most 5% under every drawing (2.5% + 2.5%, union bound). Both numbers are frozen in this file before the
run (mode calib prints them; they are copied below by hand and the run refuses to start without them).
The test is computed on every stand that passes v2.1's checks on its own; the stands with fewer than three
kept windows are counted and shown apart (with one kept window S_b = 0).

POPULATIONS (#74's frozen design, same keys "rm64", stands 0..3999, blocks A then B; mixed74.stand_job builds
every world). Kinds, the rest of each batch being true movers under the truth:
  chord_to_Y   straight settle (0.6 per look) toward the point of drawing Y's path at the writer's own d*
               (#74 chord_truth|Y). Under truth X: Y = X is #74's chord_truth; Y != X is "on another
               drawing's path" (new as a kind here; built from the same worlds, no new generation).
  route_to_Y   the rule's motion under Y at the writer's pace, held at that point (#74 route_truth|Y; a writer
               not held within the four looks is a mover under Y). Y = X is #74's route_truth.
  chord_random, route_random, decel   as #74.
Fractions 0, 25, 50, 75, 100%, N 20 and 40, slots as #74 (mixed74.slots). Decision: pilot64.decide_batch
unchanged (PS, stand by stand, check blur 1.25 x 0.01, at least 3 stands).
GROUP FLAG R_set (declared): a named batch is flagged iff P(Binomial(K, 0.05) >= s) <= 0.01, K = its decided
stands, s = the settler-like ones among them. Separation per (N, kind, fraction) as #74: under EACH truth,
pure movers flagged in at most 5% of named batches, and the mixed population in at least 80% with at least 10
named. A kind counts as "separated at N" iff it separates at 50%, 75% and 100%; the count "separates mixed
groups from honest ones" only if EVERY kind is separated at both N (adversarial self-test below).
DROP (reported, not adopted): in each named batch, the settler-like stands are removed from the decided ones; if
fewer than 3 remain there is no answer, else the pooled timed answer of the rest (same tie key).
GATES before anything is interpreted: (1) block A at fraction 0 reproduces #64's rows (as #74); (2) with both
blocks, all 150 of #74's population cells (results74.json "main") reproduce exactly through mixed74.tally, and
this file's own tally agrees with mixed74.tally on every #74 cell. (3) on every stand and world, the copy's
rule fit equals pilot64's "best" and S_c <= S_a.

Order, budget and stops: block A (stands 0..1999), then block B (2000..3999). One job per stand builds every
world (mixed74.stand_job) and fits (a), (b), (c) on all of them, so no kind or fit can survive a cut that
another does not. Wall cap 40 minutes from process start stops dispatch. A cut in block A: INCOMPLETE, no rate
is computed. A cut in block B: block B is dropped whole, gate (2) is not available, every table uses block A
(declared before the run; the choice depends on the clock only). The thresholds are never re-fitted in the run.
A failed self-test or gate assertion stops the run with no tables. At most 4 workers.

Usage (from an EMPTY working directory; spawned workers put the cwd first on their import path):
  /usr/bin/python3 -u settler76.py calib [CACHE] [WORKERS]   # null calibration, keys cal76 (pre-predictions)
  /usr/bin/python3 -u settler76.py plan  [CACHE] [WORKERS]   # planning, keys plan76 (pre-predictions)
  /usr/bin/python3 -u settler76.py run   [CACHE] [WORKERS]   # the pilot; results76.json beside this file
CACHE defaults to records/runs/20261027-ident-test-v5/work/sector_cache.json (git hash-object 5ec09901ab51...).
Standard library only (/usr/bin/python3 3.9).
"""
from __future__ import annotations

import bisect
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
MIX = os.path.join(ROOT, "records", "runs", "20261027-mixed-populations")
sys.path.insert(0, MIX)
import mixed74 as M  # noqa: E402

P, O, T, lik, D = M.P, M.O, M.T, M.lik, M.D
V = P.V
KS, NK, DT = T.KS, len(T.KS), T.DT
KF = [2.0 ** (i / 32.0) for i in range(-192, 161)]   # v2.1's pace grid refined 8-fold (same range 1/64..32)
NF = len(KF)
TIMES_F = [k * DT for k in KF]
DEFAULT_CACHE = P.DEFAULT_CACHE
CACHE_BLOB = P.CACHE_BLOB
PREDICTIONS = os.path.join(HERE, "predictions.md")
RESULTS74 = os.path.join(MIX, "results74.json")

PREFIX = "rm64"
SIGMA = M.SIGMA
SC = M.SC
NW = M.NW
NS = M.NS
FRACS = M.FRACS
BLOCKS = M.BLOCKS
LABEL64 = M.LABEL64
WALL_CAP = 40 * 60.0
DS_STEP = 0.005
DS_BELOW = 0.05
CAL_SHARE = 0.025          # each threshold: at most 2.5% of passing honest movers above it, worst drawing
P0_SET = 0.05              # R_set: the false-settler rate the calibration is designed to bound
ALPHA_SET = 0.01
MIN_NAMED = M.MIN_NAMED
SEP_FRACS = (0.5, 0.75, 1.0)
CAL_PREFIX, CAL_RANGE = "cal76", (200000, 202000)
PLAN_PREFIX, PLAN_RANGE = "plan76", (100000, 100600)

# ---- FROZEN THRESHOLDS (from mode calib, keys cal76; copied here by hand before predictions.md) ----------------
TAU_B = 16.769278727174427   # calib-output.txt: the sector's 2.5% point (tent 11.51, sweep 15.19)
TAU_C = 3.820551696331936    # calib-output.txt: the sector's 2.5% point (tent 2.39, sweep 2.13)

WORLDS = tuple(f"mover|{x}" for x in D) + tuple(f"chord_truth|{x}" for x in D) + \
    tuple(f"route_truth|{x}" for x in D) + ("chord_random", "decel")
KINDS = tuple(f"chord_to_{y}" for y in D) + tuple(f"route_to_{y}" for y in D) + \
    ("chord_random", "route_random", "decel")
KINDS74 = M.KINDS


# ---- copied function (one change, marked) -------------------------------------------------------------------

def places_path(start_xyz, drawing):
    """COPY of timescale_check.places_at; CHANGE: also returns the path rows (time, r, h) and the azimuth."""
    r, th, h = lik.to_rh(start_xyz)
    r, h, landed = lik.onto_domain(r, h)
    if landed:
        p = lik.to_xyz(r, th, h)
        return [p] * NK, [(0.0, r, h)], th
    path, _, status = lik.flow(T._M, r, h, drawing, "gradient", max_time=KS[-1] * DT)
    ts = [row[0] for row in path]
    out = []
    for k in KS:
        t = k * DT
        if t >= ts[-1]:
            _, er, eh = path[-1]
        else:
            i = bisect.bisect_right(ts, t)
            t0, r0, h0 = path[i - 1]
            t1, r1, h1 = path[i]
            f = 0.0 if t1 == t0 else (t - t0) / (t1 - t0)
            er, eh = r0 + f * (r1 - r0), h0 + f * (h1 - h0)
        out.append(lik.to_xyz(er, th, eh))
    return out, path, th


# ---- the three fits on one world's looks ---------------------------------------------------------------------

def dep_of(p):
    r, _, h = lik.to_rh(p)
    return r - (1.0 - h)


def settle_fit(looks, wins):
    """(b): least squares of next = a + q * this over the kept windows, q in [0, 1]; in the (r, h) half-plane."""
    if not wins:
        return None, None
    u = [(lik.to_rh(looks[w])[0], looks[w][2]) for w in wins]
    v = [(lik.to_rh(looks[w + 1])[0], looks[w + 1][2]) for w in wins]
    n = len(wins)
    ub = [sum(p[c] for p in u) / n for c in range(2)]
    vb = [sum(p[c] for p in v) / n for c in range(2)]
    du = [(p[0] - ub[0], p[1] - ub[1]) for p in u]
    dv = [(p[0] - vb[0], p[1] - vb[1]) for p in v]
    suu = sum(a * a + b * b for a, b in du)
    suv = sum(a[0] * b[0] + a[1] * b[1] for a, b in zip(du, dv))
    q = 1.0 if suu <= 0.0 else min(1.0, max(0.0, suv / suu))
    sse = sum((b[0] - q * a[0]) ** 2 + (b[1] - q * a[1]) ** 2 for a, b in zip(du, dv))
    return sse, q


def settle_stats(looks, sc=SC):
    """S_a, S_b, S_c (in units of sc^2) and diagnostics for one world's four looks (blurred)."""
    wins = [w for w in range(NW) if V.keep_window(looks[w], sc)]
    out = {"nw": len(wins)}
    if not wins:
        return out
    g, stops = {}, {}
    deps = [dep_of(p) for p in looks]
    d_hi = max(dep_of(lik.to_xyz(*_proj(looks[w]))) for w in wins)
    d_hi = math.ceil(d_hi / DS_STEP) * DS_STEP
    d_lo = max(0.0, min(deps) - DS_BELOW)
    grid = []
    j = 0
    while d_hi - j * DS_STEP >= d_lo - 1e-12:
        grid.append(d_hi - j * DS_STEP)
        j += 1
    sa_x, sa_grid_x, sc_x = [], [], []
    best_c = (math.inf, None, None, None)
    for xi, x in enumerate(D):
        gx, st, gg = [], [], []
        for w in wins:
            pl, path, th = places_path(looks[w], x)
            e = looks[w + 1]
            gg.append([math.dist(e, p) ** 2 for p in pl])
            gx.append([math.dist(e, p) ** 2 for p in positions(path, th, TIMES_F)])
            st.append(_stop_table(path, th, e, grid))
        lik._MEMO.clear()
        nwin = len(wins)
        sa_grid_x.append(min(sum(gg[wi][k] for wi in range(nwin)) for k in range(NK)))
        # sumg[mask][k]: summed rule misfit at fine rate k over the windows in mask (those not yet stopped at k)
        sumg = [[sum(gx[wi][k] for wi in range(nwin) if mask >> wi & 1) for k in range(NF)]
                for mask in range(1 << nwin)]
        sa = min(sumg[(1 << nwin) - 1])
        sa_x.append(sa)
        bc = sa
        for di, d in enumerate(grid):
            ks = [st[wi][di][0] for wi in range(nwin)]
            es = [st[wi][di][1] for wi in range(nwin)]
            cuts = sorted(set([0, NF] + [min(NF, kk) for kk in ks]))
            for a, b in zip(cuts, cuts[1:]):
                if a >= b:
                    continue
                mask = sum(1 << wi for wi in range(nwin) if a < ks[wi])   # windows still moving on [a, b)
                s = min(sumg[mask][a:b]) + sum(es[wi] for wi in range(nwin) if not mask >> wi & 1)
                if s < bc:
                    bc = s
                    if s < best_c[0]:
                        best_c = (s, x, d, None)
        sc_x.append(bc)
    s_a, s_c = min(sa_x), min(sc_x)
    s_b, q = settle_fit(looks, wins)
    u = sc * sc
    out.update({"S_a_grid": min(sa_grid_x), "S_a": s_a, "S_b": s_b, "S_c": s_c, "q": q, "db": (s_a - s_b) / u, "dc": (s_a - s_c) / u,
                "c_x": best_c[1], "c_ds": best_c[2], "c_k": best_c[3], "grid": len(grid)})
    return out


def _proj(p):
    r, th, h = lik.to_rh(p)
    r, h, _ = lik.onto_domain(r, h)
    return r, th, h


def positions(path, th, times):
    """Places on an integrated path at the given increasing times, interpolated as places_at does (held at the
    path's end after it)."""
    ts = [row[0] for row in path]
    out = []
    for t in times:
        if t >= ts[-1]:
            _, er, eh = path[-1]
        else:
            i = bisect.bisect_right(ts, t)
            t0, r0, h0 = path[i - 1]
            t1, r1, h1 = path[i]
            f = 0.0 if t1 == t0 else (t - t0) / (t1 - t0)
            er, eh = r0 + f * (r1 - r0), h0 + f * (h1 - h0)
        out.append(lik.to_xyz(er, th, eh))
    return out


def _stop_table(path, th, e, grid):
    """For each d_s in grid (descending): (number of rate-grid times before the stop, squared distance from the
    next look to the stop point). Times are the fine pace grid's. Not reached within the path: (NF, 0.0)."""
    deps = [r - (1.0 - h) for _, r, h in path]
    out = []
    i = 0
    n = len(path)
    for d in grid:
        if d >= deps[0]:
            t0, r0, h0 = path[0]
            out.append((0, math.dist(e, lik.to_xyz(r0, th, h0)) ** 2))
            continue
        while i + 1 < n and deps[i + 1] > d:
            i += 1
        if i + 1 >= n:
            out.append((NF, 0.0))
            continue
        t0, r0, h0 = path[i]
        t1, r1, h1 = path[i + 1]
        f = (deps[i] - d) / (deps[i] - deps[i + 1])
        ts = t0 + f * (t1 - t0)
        pt = lik.to_xyz(r0 + f * (r1 - r0), th, h0 + f * (h1 - h0))
        out.append((bisect.bisect_left(TIMES_F, ts), math.dist(e, pt) ** 2))
    return out


def settler_like(ss):
    return ss.get("nw", 0) > 0 and (ss["db"] > TAU_B or ss["dc"] > TAU_C)


# ---- jobs -------------------------------------------------------------------------------------------------------

def run_job(args):
    """mixed74.stand_job unchanged, then the three fits on every world's blurred looks."""
    prefix, i, sigma = args
    i, mv, adv, info = M.stand_job((prefix, i, sigma))
    sett = {}
    for x in D:
        sett["mover|" + x] = settle_stats(mv[x]["looks"])
        sett["chord_truth|" + x] = settle_stats(adv["chord_truth|" + x]["looks"])
        rk = "route_truth|" + x
        sett[rk] = sett["mover|" + x] if adv[rk] is mv[x] else settle_stats(adv[rk]["looks"])
    sett["chord_random"] = settle_stats(adv["chord_random"]["looks"])
    sett["decel"] = settle_stats(adv["decel"]["looks"])
    return i, mv, adv, info, sett


def cal_job(args):
    prefix, i, sigma = args
    _, _, g = P.gen_job((prefix, "D", i))
    mv = P.score_job(("main", prefix, "D", i, sigma, "gauss", g["recs"], NW))[5]
    sett = {x: settle_stats(mv[x]["looks"]) for x in D}
    stt = {x: P.stand_stats(mv[x], NW, SC, "gauss") for x in D}
    return i, {x: {"pass": M.ps_pass(stt[x]), "best": stt[x]["best"], **sett[x]} for x in D}


# ---- per-stand table, population tallies ---------------------------------------------------------------------------

def world_of(kind, truth, info):
    if kind.startswith("chord_to_"):
        return "chord_truth|" + kind[9:]
    if kind.startswith("route_to_"):
        return "route_truth|" + kind[9:]
    if kind == "route_random":
        return "route_truth|" + info["rdraw"]
    if kind == "mover":
        return "mover|" + truth
    return kind


def build_st(data):
    """st[i][world] = pilot64.stand_stats of that world plus the settler test ('sl', 'nw3', 'db', 'dc')."""
    st = {}
    for i, (mv, adv, info, sett) in data.items():
        row = {}
        for w in WORLDS:
            if w.startswith("mover|"):
                rec = mv[w[6:]]
            elif w.startswith("route_truth|") and w not in adv:
                rec = mv[w[12:]]
            else:
                rec = adv[w]
            s = dict(P.stand_stats(rec, NW, SC, "gauss"))
            ss = sett[w]
            if s["nw"] != ss["nw"]:
                raise AssertionError(f"kept windows differ, stand {i} {w}")
            if s["nw"]:
                if abs(s["best"] - ss["S_a_grid"]) > 1e-12 * max(1.0, s["best"]):
                    raise AssertionError(f"copied rule fit differs from pilot64's best, stand {i} {w}")
                if ss["S_a"] > ss["S_a_grid"] + 1e-15 or ss["S_c"] > ss["S_a"] + 1e-15:
                    raise AssertionError(f"S_c <= S_a <= S_a(v2.1 grid) fails, stand {i} {w}")
            s.update({"sl": settler_like(ss), "nw3": ss["nw"] == NW, "db": ss.get("db"), "dc": ss.get("dc"),
                      "slb": ss.get("nw", 0) > 0 and ss["db"] > TAU_B, "slc": ss.get("nw", 0) > 0 and ss["dc"] > TAU_C})
            row[w] = s
        st[i] = row
    return st


def flag_set(K, s):
    return K > 0 and P.binom_upper(K, s, P0_SET) <= ALPHA_SET


def tally(st, infos, stands, N, kind, frac, truth):
    """#74's batch tally (same slots, tie keys and decision), plus the settler count, R_set and the drop."""
    nb = len(stands) // N
    m = round(frac * N)
    ti = D.index(truth)
    r = {"batches": nb, "named": 0, "conf_t": [0, 0, 0], "conf_r": [0, 0, 0], "wrong_t": 0, "wrong_r": 0,
         "used_mover": 0, "used_kind": 0, "sl_mover": 0, "sl_kind": 0, "flag_set": 0, "flag_rp": 0,
         "flag_set_wrong": 0, "flag_rp_wrong": 0, "flag_either_wrong": 0, "drop_named": 0, "drop_wrong": 0,
         "drop_conf": [0, 0, 0], "drop_none": 0, "drop_none_wrong": 0, "drop_fixed": 0, "drop_broke": 0,
         "used_kind_nw3": 0, "sl_kind_nw3": 0}
    kmin = V.kmin(N)
    for t in range(nb):
        idx = stands[t * N:(t + 1) * N]
        sl = M.slots(N, t, m)
        lab = ["kind" if j in sl else "mover" for j in range(N)]
        sts = [st[i][world_of(kind if lab[j] == "kind" else "mover", truth, infos[i])] for j, i in enumerate(idx)]
        key = f"{PREFIX}|tie|{LABEL64}|{N}|{t}"
        oc, it, ir, inf = P.decide_batch(sts, NW, SC, "gauss", "PS", "all", N, key)
        if oc != "named":
            continue
        use = [(s, lb) for s, lb in zip(sts, lab) if M.ps_pass(s)]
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
            r["used_" + lb] += 1
            r["sl_" + lb] += s["sl"]
            s_cnt += s["sl"]
            if lb == "kind" and s["nw3"]:
                r["used_kind_nw3"] += 1
                r["sl_kind_nw3"] += s["sl"]
        fs, fp = flag_set(len(use), s_cnt), it != ir
        r["flag_set"] += fs
        r["flag_rp"] += fp
        r["flag_set_wrong"] += fs and wt
        r["flag_rp_wrong"] += fp and wt
        r["flag_either_wrong"] += (fs or fp) and wt
        rest = [s for s, _ in use if not s["sl"]]
        if len(rest) < kmin:
            r["drop_none"] += 1
            r["drop_none_wrong"] += wt
            continue
        i2 = P.argmin3([sum(s["fits"][x] for s in rest) for x in range(3)], key + "|timed")
        r["drop_named"] += 1
        r["drop_conf"][i2] += 1
        r["drop_wrong"] += i2 != ti
        r["drop_fixed"] += wt and i2 == ti
        r["drop_broke"] += (not wt) and i2 != ti
    return r


def stand_table(st, data, stands):
    """Per world: stands, passing on their own (PS), among them: three kept windows, settler-like (either, by
    (b), by (c)); and for route worlds the split by the look at which the writer is first held."""
    out = {}
    for w in WORLDS:
        row = {"stands": 0, "pass": 0, "pass_nw3": 0, "sl": 0, "sl_nw3": 0, "slb": 0, "slc": 0, "db": [], "dc": []}
        held = {}
        for i in stands:
            s = st[i][w]
            row["stands"] += 1
            if not M.ps_pass(s):
                continue
            row["pass"] += 1
            row["pass_nw3"] += s["nw3"]
            row["sl"] += s["sl"]
            row["sl_nw3"] += s["sl"] and s["nw3"]
            row["slb"] += s["slb"]
            row["slc"] += s["slc"]
            row["db"].append(s["db"])
            row["dc"].append(s["dc"])
            if w.startswith("route_truth|"):
                k = data[i][2]["held_at"][w[12:]]
                kk = "none" if k is None else str(k)
                h = held.setdefault(kk, [0, 0])
                h[0] += 1
                h[1] += s["sl"]
        for c in ("db", "dc"):
            v = sorted(row[c])
            row[c] = [v[int(p * (len(v) - 1))] for p in (0.1, 0.5, 0.9)] if v else []
        if held:
            row["held"] = held
        out[w] = row
    return out


# ---- verdicts and self-tests ---------------------------------------------------------------------------------------

def kind_separated(sep_by_frac):
    """A kind is separated at N iff R_set separates it at 50%, 75% and 100%."""
    return all(sep_by_frac.get(f) == "yes" for f in SEP_FRACS)


def overall(kind_verdicts):
    """The count separates mixed groups from honest ones only if EVERY kind is separated at both N."""
    return all(kind_verdicts.values()) and len(kind_verdicts) == len(KINDS) * len(NS)


def selftests():
    lines, ok = M.sep_selftest()
    out = list(lines)
    # (i) an exact straight settle and (ii) a constant-speed straight line fit (b) exactly; (iii) a curve does not
    th = 0.7
    chord = [lik.to_xyz(1.2 + (0.9 - 1.2) * (1 - 0.6 ** k), th, 0.7 + (0.5 - 0.7) * (1 - 0.6 ** k)) for k in range(4)]
    line = [lik.to_xyz(1.2 - 0.05 * k, th, 0.7 - 0.03 * k) for k in range(4)]
    curve = [lik.to_xyz(1.2 - 0.05 * k * k, th, 0.7 - 0.06 * k + 0.01 * k * k) for k in range(4)]
    sb1, q1 = settle_fit(chord, [0, 1, 2])
    sb2, q2 = settle_fit(line, [0, 1, 2])
    sb3, _ = settle_fit(curve, [0, 1, 2])
    sb4, _ = settle_fit(curve, [1])
    for name, good in (("exact settle fits (b) with q 0.6", sb1 < 1e-20 and abs(q1 - 0.6) < 1e-9),
                       ("constant-speed line fits (b) with q 1", sb2 < 1e-20 and abs(q2 - 1.0) < 1e-9),
                       ("an accelerating curve does not fit (b)", sb3 > 1e-6),
                       ("one kept window fits (b) exactly", sb4 < 1e-20)):
        ok = ok and good
        out.append(f"  fit self-test: {name}: {'ok' if good else 'FAILED'}")
    # (iv) adversarial kind tables for the overall claim
    allk = {(k, n): True for k in KINDS for n in NS}
    chord_only = {(k, n): k.startswith("chord") for k in KINDS for n in NS}
    one_n = {(k, n): n == 40 for k in KINDS for n in NS}
    for name, tab, want in (("every kind separated at both N", allk, True),
                            ("chord settlers all separated, every route settler and drifter missed", chord_only, False),
                            ("every kind separated at N 40 only", one_n, False)):
        got = overall(tab)
        ok = ok and got == want
        out.append(f"  overall-claim self-test: {name}: {got} (required {want}){'' if got == want else '  FAILED'}")
    fr = {0.25: "no", 0.5: "yes", 0.75: "yes", 1.0: "yes"}
    for name, tab, want in (("yes at 50-100%, no at 25%", fr, True),
                            ("yes at 75-100% only", {**fr, 0.5: "no"}, False),
                            ("too few named at 100%", {**fr, 1.0: "too few named"}, False)):
        got = kind_separated(tab)
        ok = ok and got == want
        out.append(f"  kind-verdict self-test: {name}: {got} (required {want}){'' if got == want else '  FAILED'}")
    return out, ok


# ---- provenance ------------------------------------------------------------------------------------------------------

def git(*args):
    return subprocess.run(["git", "-C", ROOT, *args], capture_output=True, text=True).stdout.strip()


def preamble(cache, mode):
    ph = hashlib.sha256(open(PREDICTIONS, "rb").read()).hexdigest() if os.path.exists(PREDICTIONS) else "MISSING"
    pc = git("log", "-1", "--format=%H %cI", "--", os.path.relpath(PREDICTIONS, ROOT))
    lines = [f"settler76 (tracker #76) mode {mode}; HEAD {git('rev-parse', 'HEAD')}; predictions.md sha256 {ph}; "
             f"predictions last committed: {pc or 'NOT COMMITTED'}; cwd {os.getcwd()}",
             f"interpreter {sys.executable} {'.'.join(map(str, sys.version_info[:3]))}; this file blob "
             f"{P.blob_id(os.path.abspath(__file__))}; TAU_B {TAU_B} TAU_C {TAU_C}"]
    for p in (os.path.join(MIX, "mixed74.py"), RESULTS74, os.path.join(M.V2, "pilot64.py"),
              os.path.join(M.OWN, "own_target_pilot.py"), M.RESULTS64,
              os.path.join(P.SCOPE1, "timescale_check.py"), os.path.join(P.SCOPE1, "timescale_check_v2.py"),
              os.path.join(P.SCOPE1, "timescale_check_v4.py"),
              os.path.join(ROOT, "records", "runs", "20261024-ident-protocol", "lik.py")):
        lines.append(f"  input {os.path.relpath(p, ROOT)} blob {P.blob_id(p)}")
    for name in ("flow.py", "regions.py", "polar.py", "cells.py", "geometry.py", "worlds/flow_world.py"):
        p = os.path.join(ROOT, "package", "src", "obelisk", name)
        lines.append(f"  package/src/obelisk/{name} blob {P.blob_id(p)}")
    import obelisk.flow
    lines.append(f"  obelisk.flow resolves to {os.path.realpath(obelisk.flow.__file__)}")
    got = git("hash-object", cache) if os.path.exists(cache) else "MISSING"
    lines.append(f"  sector cache {cache} git hash-object {got}{'' if got == CACHE_BLOB else '  != ' + CACHE_BLOB}")
    dirty = git("status", "--porcelain", "--", os.path.relpath(HERE, ROOT), os.path.relpath(MIX, ROOT),
                os.path.relpath(M.V2, ROOT), os.path.relpath(M.OWN, ROOT), os.path.relpath(P.SCOPE1, ROOT),
                "package/src")
    lines.append("  uncommitted in the inputs and the run folder: " + (dirty.replace("\n", "; ") if dirty else "none"))
    return lines, got == CACHE_BLOB


def pct(a, b):
    return f"{100.0 * a / b:.1f}" if b else "-"


# ---- calibration (keys cal76) ------------------------------------------------------------------------------------------

def quant_threshold(vals, share):
    """The smallest observed value v such that at most `share` of vals exceed v."""
    v = sorted(vals)
    n = len(v)
    allowed = math.floor(share * n)
    return v[n - 1 - allowed] if n else math.inf


def main_calib(cache, workers):
    pre, ok = preamble(cache, "calib")
    for line in pre:
        print(line, flush=True)
    if not ok:
        return 2
    with mp.Pool(workers, initializer=T._init, initargs=(cache,)) as pool:
        got = dict(pool.imap(cal_job, [(CAL_PREFIX, i, SIGMA) for i in range(*CAL_RANGE)], chunksize=4))
    print(f"calibration stands {len(got)} (keys {CAL_PREFIX}, {CAL_RANGE}), wall {time.time() - T_START:.0f} s")
    res = {"tracker": "#76", "preamble": pre}
    taus = {}
    for c in ("db", "dc"):
        per = {}
        for x in D:
            vals = [got[i][x][c] for i in got if got[i][x]["pass"]]
            per[x] = quant_threshold(vals, CAL_SHARE)
            print(f"  {c} {x}: passing {len(vals)}; 2.5% threshold {per[x]:.4f}; quantiles 10/50/90/97.5/99% "
                  + " ".join(f"{sorted(vals)[int(p * (len(vals) - 1))]:.3f}" for p in (0.1, 0.5, 0.9, 0.975, 0.99)))
        taus[c] = max(per.values())
        res[c] = per
    print(f"FROZEN CANDIDATES: TAU_B = {taus['db']!r}  TAU_C = {taus['dc']!r}")
    for x in D:
        ps = [got[i][x] for i in got if got[i][x]["pass"]]
        fb = sum(1 for s in ps if s["db"] > taus["db"])
        fc = sum(1 for s in ps if s["dc"] > taus["dc"])
        fe = sum(1 for s in ps if s["db"] > taus["db"] or s["dc"] > taus["dc"])
        n3 = sum(1 for s in ps if s["nw"] == NW)
        print(f"  {x}: passing {len(ps)} (three kept windows {n3}); above TAU_B {fb}, above TAU_C {fc}, either {fe} "
              f"({pct(fe, len(ps))}%)")
    res["taus"] = taus
    res["stands"] = {str(i): got[i] for i in got}
    with open(os.path.join(HERE, "calib76.json"), "w") as fh:
        json.dump(res, fh, indent=0, sort_keys=True)
    return 0


# ---- planning (keys plan76; resampled batches) ---------------------------------------------------------------------------

def main_plan(cache, workers, resample=200):
    if TAU_B is None or TAU_C is None:
        raise SystemExit("thresholds not frozen: run calib and copy TAU_B, TAU_C into this file")
    pre, ok = preamble(cache, "plan")
    for line in pre:
        print(line, flush=True)
    with mp.Pool(workers, initializer=T._init, initargs=(cache,)) as pool:
        got = {r[0]: r[1:] for r in pool.imap(run_job, [(PLAN_PREFIX, i, SIGMA) for i in range(*PLAN_RANGE)],
                                              chunksize=2)}
    print(f"planning stands {len(got)} (keys {PLAN_PREFIX}), wall {time.time() - T_START:.0f} s "
          f"({(time.time() - T_START) * workers / len(got):.2f} s per stand per worker)", flush=True)
    st = build_st(got)
    stands = sorted(got)
    tab = stand_table(st, got, stands)
    print_stand_table(tab)
    infos = {i: got[i][2] for i in got}
    rng = random.Random("plan76|resample")
    out = {"tracker": "#76", "stand": tab, "pop": {}}
    print("\nPlanning populations (stands resampled with replacement from the planning stands; per truth: "
          "named, timed error %, R_set flagged %, error after drop %, no answer after drop %):")
    for N in NS:
        seq = [stands[rng.randrange(len(stands))] for _ in range(resample * N)]
        for kind in KINDS:
            for f in FRACS:
                parts = []
                for x in D:
                    r = tally(st, infos, seq, N, kind, f, x)
                    out["pop"][f"N{N}|{kind}|{f}|{x}"] = r
                    nm = r["named"]
                    parts.append(f"{x}: {nm} et {pct(r['wrong_t'], nm)} set {pct(r['flag_set'], nm)} "
                                 f"drop-et {pct(r['drop_wrong'], r['drop_named'])} none {pct(r['drop_none'], nm)}")
                print(f"  N{N} {kind:15s} {f:4.2f}  " + " | ".join(parts), flush=True)
    with open(os.path.join(HERE, "plan76.json"), "w") as fh:
        json.dump(out, fh, indent=0, sort_keys=True)
    print(f"plan wall {time.time() - T_START:.1f} s")
    return 0


def print_stand_table(tab):
    print("\nPer world, on its own: passing PS; among passing: three kept windows; settler-like (either / by b / "
          "by c); Delta_b and Delta_c at 10/50/90%; route worlds by first-held look (passing, settler-like):")
    for w, r in tab.items():
        p = r["pass"]
        print(f"  {w:20s} pass {p}/{r['stands']} ({pct(p, r['stands'])}%)  nw3 {r['pass_nw3']}  settler-like "
              f"{r['sl']} ({pct(r['sl'], p)}%) b {r['slb']} c {r['slc']}  nw3-only {r['sl_nw3']}/{r['pass_nw3']} "
              f"({pct(r['sl_nw3'], r['pass_nw3'])}%)  db {['%.1f' % v for v in r['db']]} dc "
              f"{['%.1f' % v for v in r['dc']]}" + (f"  held {json.dumps(r['held'], sort_keys=True)}" if "held" in r
                                                   else ""))


# ---- the run ----------------------------------------------------------------------------------------------------------------

def main_run(cache, workers):
    if workers > 4:
        raise SystemExit("budget: at most 4 workers (tracker #76)")
    if TAU_B is None or TAU_C is None:
        raise SystemExit("thresholds not frozen")
    pre, cache_ok = preamble(cache, "run")
    for line in pre:
        print(line, flush=True)
    if not cache_ok:
        print("STOP: sector cache hash differs")
        return 2
    sl, s_ok = selftests()
    for line in sl:
        print(line, flush=True)
    if not s_ok:
        print("STOP: a self-test failed")
        return 3
    data, blocks_done, cut = {}, [], None
    with mp.Pool(workers, initializer=T._init, initargs=(cache,)) as pool:
        for bi, (a, b) in enumerate(BLOCKS):
            t0 = time.time()
            got = {}
            for res in pool.imap(run_job, [(PREFIX, i, SIGMA) for i in range(a, b)], chunksize=2):
                got[res[0]] = res[1:]
                if WALL_CAP - (time.time() - T_START) <= 0:
                    cut = f"block {'AB'[bi]} after {len(got)}/{b - a} stands"
                    break
            if cut:
                print(f"[cap] wall cap reached in {cut}; this block is dropped whole", flush=True)
                break
            data.update(got)
            blocks_done.append((a, b))
            print(f"[stage] block {'AB'[bi]}: stands {a}..{b - 1}, {time.time() - t0:.1f} s wall "
                  f"(process +{time.time() - T_START:.0f} s)", flush=True)
            if WALL_CAP - (time.time() - T_START) <= 0 and bi == 0:
                cut = "after block A"
                print("[cap] wall cap reached after block A; block B not started", flush=True)
                break
    results = {"tracker": "#76", "preamble": pre, "selftests": sl, "blocks_done": blocks_done, "cut": cut,
               "taus": [TAU_B, TAU_C]}
    if not blocks_done:
        results["status"] = "INCOMPLETE: block A was cut; no rate is computed"
        print(results["status"])
        json.dump(results, open(os.path.join(HERE, "results76.json"), "w"), indent=1)
        return 4
    stands = sorted(data)
    st = build_st(data)
    infos = {i: data[i][2] for i in stands}
    print(f"stats done (+{time.time() - T_START:.0f} s); stands {len(stands)}; gate 3 (copied rule fit = pilot64's best; "
          f"S_c <= S_a) held on every stand and world", flush=True)

    # ---- gates 1 and 2: mixed74's own tallies on mixed74's own per-stand stats ----
    mst = {i: M.stats_for(i, data[i][0], data[i][1], data[i][2]) for i in stands}
    r64 = json.load(open(M.RESULTS64))
    gate_lines, g1 = [], True
    blockA = list(range(*BLOCKS[0]))
    for N in NS:
        ref = r64["main"][f"{LABEL64}|N{N}"]["tally"]
        for x in D:
            got = M.tally(mst, blockA, N, "decel", 0.0, x)
            mine = (got["named"], got["conf_t"], got["conf_r"], got["used_mover"], got["sym_mover"], got["pooled_dis"])
            theirs = (ref[x]["named"], ref[x]["conf_t"], ref[x]["conf_r"], ref[x]["used"], ref[x]["disagree"],
                      ref[x]["pooled_disagree"])
            g1 = g1 and mine == theirs
            gate_lines.append(f"  gate 1 N{N} {x}: mine {mine} #64 {theirs} {'same' if mine == theirs else 'DIFFERENT'}")
    g2 = None
    if len(blocks_done) == 2:
        r74 = json.load(open(RESULTS74))["main"]
        diff = 0
        for key, ref in r74.items():
            n, kind, f, x = key.split("|")
            got = M.tally(mst, stands, int(n[1:]), kind, float(f), x)
            diff += got != ref
        g2 = diff == 0
        gate_lines.append(f"  gate 2: #74's {len(r74)} population cells reproduced through mixed74.tally: "
                          f"{len(r74) - diff} same, {diff} different")
    # this file's tally against mixed74.tally on #74's kinds (both blocks or block A)
    agree = 0
    total = 0
    map74 = {"chord_truth": None, "route_truth": None, "chord_random": "chord_random", "route_random": "route_random",
             "decel": "decel"}
    for N in NS:
        for k74 in KINDS74:
            for f in FRACS:
                for x in D:
                    mine_kind = map74[k74] or (("chord_to_" if k74.startswith("chord") else "route_to_") + x)
                    a = M.tally(mst, stands, N, k74, f, x)
                    b = tally(st, infos, stands, N, mine_kind, f, x)
                    same = all(a[k] == b[k] for k in ("named", "conf_t", "conf_r", "wrong_t", "wrong_r",
                                                       "used_mover", "used_kind"))
                    same = same and a["flag_rp"] == b["flag_rp"]
                    agree += same
                    total += 1
    g4 = agree == total
    gate_lines.append(f"  gate 2b: this file's tally agrees with mixed74.tally on {agree} of {total} cells")
    for line in gate_lines:
        print(line, flush=True)
    gate_ok = g1 and g4 and (g2 is None or g2)
    print("GATE " + ("PASS" if gate_ok else "FAILED: nothing below is interpreted"), flush=True)
    results["gate"] = {"pass": gate_ok, "g1": g1, "g2": g2, "g2b": g4, "lines": gate_lines}

    # ---- per-stand table ----
    results["stand"] = stand_table(st, data, stands)
    print_stand_table(results["stand"])

    # ---- populations ----
    main = {}
    for N in NS:
        for kind in KINDS:
            for f in FRACS:
                for x in D:
                    main[f"N{N}|{kind}|{f}|{x}"] = tally(st, infos, stands, N, kind, f, x)
    results["main"] = main
    sep, kv = {}, {}
    for N in NS:
        pure = {x: (main[f"N{N}|decel|0.0|{x}"]["named"], main[f"N{N}|decel|0.0|{x}"]["flag_set"]) for x in D}
        for kind in KINDS:
            byf = {}
            for f in FRACS[1:]:
                mix = {x: (main[f"N{N}|{kind}|{f}|{x}"]["named"], main[f"N{N}|{kind}|{f}|{x}"]["flag_set"]) for x in D}
                byf[f] = M.separates(pure, mix)
                sep[f"N{N}|{kind}|{f}"] = byf[f]
            kv[(kind, N)] = kind_separated(byf)
    results["separation"] = sep
    results["kind_separated"] = {f"{k}|N{n}": v for (k, n), v in kv.items()}
    results["overall"] = overall(kv)
    results["wall_s"] = time.time() - T_START
    with open(os.path.join(HERE, "results76.json"), "w") as fh:
        json.dump(results, fh, indent=1, sort_keys=True)
    print_run(results)
    return 0


def print_run(res):
    print("\nPopulations (per truth: named/batches; timed error %; settler-like movers/decided movers, kind/decided "
          "kind; R_set flagged %; wrong flagged by R_set, R_p, either; after the drop: error % among answered, "
          "no answer %, fixed, broke):")
    for k, r in res["main"].items():
        nm = r["named"]
        print(f"  {k:32s} {nm}/{r['batches']} et {pct(r['wrong_t'], nm)}  sl {r['sl_mover']}/{r['used_mover']} "
              f"{r['sl_kind']}/{r['used_kind']}  set {pct(r['flag_set'], nm)}  wrong-flagged {r['flag_set_wrong']}/"
              f"{r['flag_rp_wrong']}/{r['flag_either_wrong']} of {r['wrong_t']}  drop: et {pct(r['drop_wrong'], r['drop_named'])}"
              f" none {pct(r['drop_none'], nm)} fixed {r['drop_fixed']} broke {r['drop_broke']}")
    print("\nSeparation by R_set (N, kind, fraction):")
    for k, v in res["separation"].items():
        print(f"  {k:30s} {v}")
    print("\nKind separated at N (50, 75 and 100% all 'yes'):")
    for k, v in res["kind_separated"].items():
        print(f"  {k:24s} {v}")
    print(f"\nOVERALL (every kind separated at both N): {res['overall']}")
    print(f"wall {res['wall_s']:.1f} s (process)")


if __name__ == "__main__":
    mode = sys.argv[1]
    cache = sys.argv[2] if len(sys.argv) > 2 else DEFAULT_CACHE
    workers = int(sys.argv[3]) if len(sys.argv) > 3 else 4
    if workers > 4:
        raise SystemExit("budget: at most 4 workers (tracker #76)")
    fn = {"calib": main_calib, "plan": main_plan, "run": main_run}[mode]
    sys.exit(fn(cache, workers))
