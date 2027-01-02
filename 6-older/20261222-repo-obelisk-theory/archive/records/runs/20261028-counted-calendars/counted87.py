# SPDX-License-Identifier: MIT
"""Counted calendars (tracker #87): #78's settler test on the calendars the look-counting rule would actually
produce. The five-look burst (Madison's apportionment run with its lone first essay set aside), four real shapes
whose longest window is half to two thirds of the span, and even spacing at the matching look counts as controls.
One job per stand builds every calendar on the same writer (start, pace, target depth, random draws and look-by-look
noise), so no arm survives a cut another does not.

Run record: records/runs/20261028-counted-calendars/ (brief.md, predictions.md). Owner quintus-prime. tracker #87.
Synthetic system only (W-030's declared law). Nothing here is adopted; the drawing rule stays unselected (#8); the
look-counting rule (#86's AMENDMENT-DRAFT.md) is NOT IN FORCE and is used here only to say which calendars to try.

MACHINERY REUSED UNCHANGED BY IMPORT (blob ids printed): records/runs/20261027-uneven-spacing/uneven82.py (genU,
chord_worldU, decelU, score_worldsU, mergedU, settle_fit_t, shared_targets, spacing_claim, selftests, RS, TAUS),
and through it six78.py (stand_job, cal_job, decel6, tally, stand_table, sl_of, selftests, TAU4_*, TAU6_*),
settler76.py, mixed74.py, pilot64.py, own_target_pilot.py, #43's timescale_check*.py, #29's lik.py and the package.
The even four- and six-look controls E4 and E6 are six78.stand_job itself, unchanged (#78's pipeline, read at three
and five windows), exactly as #82's E arm.
Run-time settings (declared; no file is edited):
  pilot64.MASKS[4] = every non-empty subset of four windows (1..15), so pilot64's masks exist at four windows
                     (six78 sets MASKS[5] the same way; MASKS[3] is pilot64's own);
  six78.arms       replaced by a function returning this run's arms (below), so six78.tally / stand_table read them;
  six78.PREFIX     set to this run's prefix, so six78.tally's tie-break keys are this run's.
  (uneven82, on import, sets the same two six78 names to its own values first; they are overwritten here.)

FUNCTIONS COPIED WITH DECLARED CHANGES (marked COPY; gates C1 and 4 check them BIT FOR BIT against six78 at even
gaps at three and five windows, and against #82's committed per-stand file at #82's two calendars):
  worlds87  uneven82.worldsU; CHANGES: (1) the first-held look of a route settler is searched over the calendar's
            own L looks (range(L)) instead of range(6); (2) the window lengths and dated times are arguments
            instead of uneven82's RS[p] / TAUS[p]; (3) the slowing drifter is decel87.
  decel87   uneven82.decelU; CHANGE: at even gaps of ANY length it is six78.decel6's first L looks (decelU
            dispatches to decel6 only at six even looks); otherwise decelU itself (dated time).
  arm87     uneven82.arm_job; CHANGE: worlds87 in place of worldsU, window lengths passed in.

CALENDARS (predictions.md §1.2). Gap ratios from #81's count (corpus-metadata.json, count-output.txt), as the head's
lean for the look-counting rule (#86 Option E, k 3: the first essay set aside iff its gap is at least three times
the longest later gap) counts them. THE SPAN CONVENTION (declared; #82's, extended to other look counts): a calendar
with n windows spans #78's even span at that look count, n even intervals (DT x pace each); r_w = n g_w / sum(g).
Only the ratios of the gaps carry over; the days do not. Longest-window share = max(g) / sum(g).
  E4   1:1:1             4 looks  even (control for T50, T57, T66; = #78's A4 spacing)
  T50  1:2:1             4 looks  share 0.50  Hamilton on armies (const-p036): Fed 23 Dec 18, 24 Dec 19, 25 Dec 21,
                                  26 Dec 22 1787 (Fed 8, Nov 20, set aside: 28 >= 3 x 2); the same ratios as Brutus on
                                  Article III section 2 (Brutus XI Jan 31, XII Feb 7, XIII Feb 21, XIV Feb 28 1788)
  T57  107:1:81          4 looks  share 0.566 Hamilton on Article I section 3: Fed 9 Nov 21 1787, 65 Mar 7, 66 Mar 8,
                                  84 May 28 1788 (kept whole: 107 < 3 x 81)
  T66  3:8:21            4 looks  share 0.656 Hamilton on necessary and proper (const-p042) = supremacy (const-p082) =
                                  Article VI: Fed 15 Dec 1, 16 Dec 4, 21 Dec 12 1787, 33 Jan 2 1788
  E5   1:1:1:1           5 looks  even (control for B5); #78's six-look records read at four windows
  B5   1:3:3:1           5 looks  share 0.375 Madison on apportionment (const-p004) as the rule counts it: Fed 54
                                  Feb 12, 55 Feb 13, 56 Feb 16, 57 Feb 19, 58 Feb 20 1788 (Fed 10, Nov 22 1787, set
                                  aside: 82 >= 3 x 3)
  E6   1:1:1:1:1         6 looks  even (control for S50; = #78's A6 and #82's E6 spacing)
  S50  3:11:1:6:1        6 looks  share 0.50  Hamilton on Article II section 2: Fed 67 Mar 11, 69 Mar 14, 74 Mar 25,
                                  75 Mar 26, 76 Apr 1, 77 Apr 2 1788
The reader knows the dates: every fit uses each window's own r_w, G1's line is fitted in dated time and the settle
(b) is in dated time (uneven82's declarations, unchanged). Every settler world settles in dated time.

FOUR WINDOWS (five looks): HOW #78's CHECKS AND FITS RUN (this run's declaration; pilot64's and uneven82's code
with n = 4, which is how it is written for any n): zone unchanged; W on each window's start look; M from look 0 to
look 4 against chi2_99(2); G1 the straight constant-speed line in dated time through the five looks rejected at
SSE / sc^2 > chi2_99(2 x 5 - 4) = chi2_99(6); G2 best / (6 nw) / sc^2 < SSE / 6; the sign test over the batch's
windows, four per stand; k_min(N) unchanged; the rule's fit (a) over the kept windows' non-empty masks (MASKS[4]);
(b) and (c) as uneven82 at four windows. At three windows every check is v2.1's (n = 3); at five, #78's / #82's.

ARMS AND THRESHOLDS. Each calendar is an arm read at its own look count, with thresholds recalibrated per calendar on
the SAME calibration stands (keys ca87, honest movers only; each threshold at the worst drawing's 2.5% point, as #76,
#78 and #82). Link arms: A4 (E4's stands, #78's frozen four-look thresholds) and A6 (E6's stands, #78's six-look).
Group warning R_set, separation, kind verdicts and the counting rule: #76's and #78's, unchanged.

THE CLAIMS (declared; predictions.md §1.6), each stratum on its own, no average:
  per calendar P in (T50, T57, T66, B5, S50), against the even control C of its OWN look count (E4, E4, E4, E5, E6):
  "P costs nothing at this operating point" = uneven82.spacing_claim(C, P), unchanged: (i) P's false-settler rate
  at most 7.5% under EACH drawing; (ii) every (kind, N) of the twelve kinds x {20, 40} that C separates, P separates;
  (iii) for EACH of the eleven settler worlds, P's catch among passing stands is at least C's minus 10 points;
  (iv) the counting rule counts under P at N 20 and at N 40.
  "The band costs nothing" holds iff T50, T57, T66 and S50 EACH cost nothing.
Adversarial self-tests (gate 1): uneven82's own (perfect straight-settler detection with every stopper missed gives
"costs", and the rest); here: a band with three calendars costing nothing and one costing gives "costs"; a calendar
can only be paired with the control of its own look count.

GATES. (1) uneven82.selftests() unchanged (which runs six78's and settler76's) and this file's self-tests, before
anything is dispatched. (C1) the control against #82: on 60 of #82's own run stands (keys su82, 500010 + 20 j), for
every world, six78.stand_job's four- and six-look (pass, Delta_b, Delta_c) and first-held looks equal #82's committed
stands82.json (git blob b48c5388...) E4 and E6 BIT FOR BIT; arm87 at #82's Hamilton and Madison calendars equals its
H6 and M6 BIT FOR BIT ("the five-window reading equals #82's where look counts coincide"); and arm87 at even gaps at
three and five windows equals six78.stand_job's E4 and E6 (whole stand statistics) BIT FOR BIT. C1 runs first, capped
at 6 minutes from process start; if it fails or is cut, nothing else runs (it is the shared baseline of every arm).
(3) asserted on every stand, world and arm: the copied rule fit equals the scored best and S_c <= S_a <= S_a(v2.1
grid) (inside uneven82.mergedU and six78.merged). (4) six78's own identity check on every 20th stand (inside
six78.stand_job), and on the same stands arm87 at even gaps at three and five windows reproduces E4 and E6 bit for
bit. A failed assertion or identity stops the run before any table.

ORDER, BUDGET, STOPS: calibration (ca87) and planning (pc87) ran before predictions.md; the run never re-fits a
threshold. In the run: gate 1, gate C1, block A, then block B (keys cc87; block A 600000-600479, block B
600480-600959: 960 stands, N 20: 48 batches, N 40: 24, N 10: 96), every job building every calendar and the identity
checks. The counting rule (claim stratum iv) needs at least 23 named groups at N 40, so the claims are DECIDABLE only
with both blocks; with block A alone every table is reported and no claim is interpreted. One process with at most 4 workers owns the budget: dispatch stops at 34 minutes
from process start and the process at 40. A cut in C1: STOP, nothing runs. A cut in block A: INCOMPLETE, no rate is
computed. A cut in block B: block B is dropped whole, every table on block A, and no claim is interpreted (above). The cap
reached in the tallies:
INCOMPLETE, nothing interpreted. Timing cannot select an arm: every stand's job builds all of them, and a block is
kept or dropped whole.

Usage (from an EMPTY working directory, with -I):
  /usr/bin/python3 -I -u counted87.py calib [CACHE] [WORKERS]   # keys ca87; calib87.json in the working directory
  /usr/bin/python3 -I -u counted87.py plan  [CACHE] [WORKERS]   # keys pc87; plan87.json in the working directory
  /usr/bin/python3 -I -u counted87.py smoke [CACHE] [WORKERS]   # keys sk87; self-tests, wiring, C1 on 8, timing
  /usr/bin/python3 -I -u counted87.py run   [CACHE] [WORKERS]   # keys cc87; results87.json beside this file
  COUNTED87_WIRING=1 ... run   # wiring test of the run path only: keys sw87; output in the working directory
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
UNEV = os.path.join(ROOT, "records", "runs", "20261027-uneven-spacing")
sys.path.insert(0, UNEV)
import uneven82 as U  # noqa: E402

S6, S, M, P, O, T, lik, D, V = U.S6, U.S, U.M, U.P, U.O, U.T, U.lik, U.D, U.V
P.MASKS.setdefault(4, tuple(range(1, 16)))          # declared run-time setting (docstring)
assert P.MASKS[3] == (1, 2, 3, 4, 5, 6, 7) and P.MASKS[4] == tuple(range(1, 16)) and P.MASKS[5] == tuple(range(1, 32))

DEFAULT_CACHE, CACHE_BLOB = P.DEFAULT_CACHE, P.CACHE_BLOB
PREDICTIONS = os.path.join(HERE, "predictions.md")
STANDS82 = os.path.join(UNEV, "stands82.json")
STANDS82_BLOB = "b48c5388c3f73326399f969d5c875f9d32f7c00e"
SIGMA, SC = S6.SIGMA, S6.SC
FRACS = M.FRACS
NS_BIG = (20, 40)
NS_SIX = (10,)                                       # also read at N 10, six-look arms only (the brief)
WORLDS, KINDS9, KINDS_G, KINDS = S6.WORLDS, S6.KINDS9, S6.KINDS_G, S6.KINDS
SETTLER_WORLDS = U.SETTLER_WORLDS

WIRING = os.environ.get("COUNTED87_WIRING") == "1"
PREFIX = "sw87" if WIRING else "cc87"
BLOCKS = ((640000, 640040), (640040, 640080)) if WIRING else ((600000, 600480), (600480, 600960))
CAL_PREFIX, CAL_RANGE = "ca87", (610000, 614000)
PLAN_PREFIX, PLAN_RANGE = "pc87", (620000, 620600)
SMOKE_PREFIX, SMOKE_RANGE = "sk87", (630000, 630024)
C1_PREFIX = "su82"
C1_STANDS = tuple(500010 + 20 * j for j in range(60))     # 60 of #82's own run stands, both of its blocks
C1_CAP = 6 * 60.0
DISPATCH_CAP = 34 * 60.0
WALL_CAP = 40 * 60.0
CHECK_EVERY = 20
MIN_NAMED_COUNT = 23      # the counting rule's Clopper-Pearson bound needs >= 23 named groups even with none wrong

S6.PREFIX = PREFIX                           # declared run-time setting: this run's tie-break keys in six78.tally

# ---- calendars (declared; predictions.md §1.2) ---------------------------------------------------------------------
GAPS = {"E4": (1, 1, 1), "T50": (1, 2, 1), "T57": (107, 1, 81), "T66": (3, 8, 21),
        "E5": (1, 1, 1, 1), "B5": (1, 3, 3, 1),
        "E6": (1, 1, 1, 1, 1), "S50": (3, 11, 1, 6, 1)}
CALS = ("E4", "T50", "T57", "T66", "E5", "B5", "E6", "S50")
FROM_SIX78 = ("E4", "E6")                    # six78.stand_job, unchanged
COPY_CALS = ("E5", "B5", "T50", "T57", "T66", "S50")   # arm87
UNEVEN = ("T50", "T57", "T66", "B5", "S50")
BAND = ("T50", "T57", "T66", "S50")
CONTROL = {"T50": "E4", "T57": "E4", "T66": "E4", "B5": "E5", "S50": "E6"}
NWIN = {c: len(GAPS[c]) for c in CALS}
SHARE = {c: max(GAPS[c]) / float(sum(GAPS[c])) for c in CALS}
LABEL = {"E4": "even, four looks", "T50": "Hamilton on armies after set-aside (= Brutus on Article III section 2)",
         "T57": "Hamilton on Article I section 3", "T66": "Hamilton on necessary and proper (= supremacy = Article VI)",
         "E5": "even, five looks", "B5": "Madison on apportionment, the five-look burst",
         "E6": "even, six looks", "S50": "Hamilton on Article II section 2"}


def rs_of(c):
    g = GAPS[c]
    n = float(len(g))
    tot = float(sum(g))
    return tuple(n * x / tot for x in g)


RS = {c: rs_of(c) for c in CALS}
TAUS = {c: U.taus_of(RS[c]) for c in CALS}
for _c in ("E4", "E5", "E6"):
    assert RS[_c] == (1.0,) * NWIN[_c] and TAUS[_c] == tuple(float(k) for k in range(NWIN[_c] + 1))
assert RS["E6"] == U.RS["E"] and TAUS["E6"] == U.TAUS["E"]

# ---- FROZEN THRESHOLDS (from mode calib, keys ca87; copied here by hand before predictions.md) ------------------
TAU_CAL = {"E4": (16.16572346620717, 3.902155940304602),     # calib-output.txt: sector's b, sector's c (2.5% points)
           "T50": (17.036326925698727, 4.384944805596854),    # sector's b, sector's c
           "T57": (19.238972832155127, 4.021879157202914),    # sector's b, sector's c
           "T66": (16.736180330489738, 3.809728756842117),    # sector's b, sector's c
           "E5": (15.561347676094385, 4.039044071876853),     # sweep's b, sector's c
           "B5": (15.941533791260614, 4.388139328710643),     # sweep's b, sector's c
           "E6": (15.839547086969333, 3.0654435844107146),    # sweep's b, sector's c
           "S50": (17.943681827552286, 3.223303340266492)}    # sweep's b, sector's c

_ARMS = {c: (NWIN[c],) + tuple(TAU_CAL[c]) for c in CALS}
_ARMS["A4"] = (3, S6.TAU4_B, S6.TAU4_C)
_ARMS["A6"] = (5, S6.TAU6_B, S6.TAU6_C)
ARM_CAL = {**{c: c for c in CALS}, "A4": "E4", "A6": "E6"}
ARMS = CALS + ("A4", "A6")


def _arms():
    return _ARMS


S6.arms = _arms                              # declared run-time setting: six78.tally / stand_table read these arms


def ns_of(arm):
    return NS_BIG + NS_SIX if _ARMS[arm][0] == 5 else NS_BIG


# ---- copied functions (declared changes, marked) ------------------------------------------------------------------

def decel87(rec0, taus):
    """COPY of uneven82.decelU; CHANGE: at even gaps of any length, six78.decel6's first L looks."""
    L = len(taus)
    if tuple(taus) == tuple(float(k) for k in range(L)):
        return S6.decel6(rec0)[:L]
    return U.decelU(rec0, taus)


def worlds87(prefix, i, rs, taus, ds, tgt):
    """COPY of uneven82.worldsU; CHANGES: held look over range(L); rs, taus passed in; decel87."""
    L = len(rs) + 1
    g = U.genU(prefix, i, rs)
    recs = g["recs"]
    info = {"dstar": ds, "dep0": g["dep0"], "h0": g["h0"], "pace": g["pace"], "held_at": {}, "rdraw": M.rdraw(i)}
    worlds = {f"mover|{x}": recs[x] for x in D}
    for y in D:
        worlds["chord|" + y] = U.chord_worldU(recs[y][0], tgt[y], M.Q_CHORD, taus)
        worlds["gentle|" + y] = U.chord_worldU(recs[y][0], tgt[y], S6.Q_GENTLE, taus)
        rw = O.route_world(recs[y], tgt[y], ds)
        held = [k for k in range(L) if rw[k] != recs[y][k]]
        info["held_at"][y] = held[0] if held else None
        worlds["route|" + y] = rw
    rec0 = recs["tent"][0]
    tq, phi = M.off_quad(rec0, f"mx74|offquad|{i}")
    info["offquad_phi"] = phi
    worlds["chord_random"] = U.chord_worldU(rec0, tq if tq else rec0, M.Q_CHORD, taus)
    worlds["decel"] = decel87(rec0, taus)
    for w in worlds.values():
        if len(w) != L:
            raise AssertionError(f"a world does not have {L} looks")
    return g, worlds, info


def arm87(prefix, i, rs, taus, ds, tgt):
    """COPY of uneven82.arm_job; CHANGE: worlds87, window lengths passed in."""
    g, worlds, info = worlds87(prefix, i, rs, taus, ds, tgt)
    to_score = {w: v for w, v in worlds.items() if not (w.startswith("route|") and info["held_at"][w[6:]] is None)}
    sc = U.score_worldsU(prefix, i, to_score, rs)
    out = {w: U.mergedU(sc[w], rs, taus) for w in to_score}
    for y in D:
        if info["held_at"][y] is None:
            out["route|" + y] = out["mover|" + y]
    lik._MEMO.clear()
    return out, info, worlds, g


KEEP = ("h0", "nw", "m", "sse", "signs", "fits", "routes", "best", "pass", "db", "dc")


def slim(out):
    """Only what six78.tally, pilot64.decide_batch, mixed74.ps_pass and six78.stand_table read."""
    return {w: {k: s[k] for k in KEEP} for w, s in out.items()}


def compare_even(prefix, i, outE, infoE, ds, tgt):
    """Gates C1 and 4: arm87 at even gaps at three and five windows against six78.stand_job's E4 and E6."""
    res = {}
    for c, n in (("E4", 3), ("E6", 5)):
        out, info, _, _ = arm87(prefix, i, RS[c], TAUS[c], ds, tgt)
        held_ref = {y: (k if k is not None and k <= n else None) for y, k in infoE["held_at"].items()}
        res[c] = all(out[w] == outE[n][w] for w in WORLDS) and info["held_at"] == held_ref
    return res


def stand_job87(args):
    """One stand: E4 and E6 (six78.stand_job, unchanged), then E5, B5, T50, T57, T66 and S50 (arm87)."""
    prefix, i = args
    _, outE, infoE, ident6 = S6.stand_job((prefix, i))
    ds, tgt = U.shared_targets(prefix, i)
    res = {"E4": {3: slim(outE[3])}, "E6": {5: slim(outE[5])}}
    infos = {"E4": infoE, "E6": infoE}
    for c in COPY_CALS:
        out, info, _, _ = arm87(prefix, i, RS[c], TAUS[c], ds, tgt)
        res[c] = {NWIN[c]: slim(out)}
        infos[c] = info
    ident = None
    if i % CHECK_EVERY == 0:
        ident = {"six78": ident6, "copy_even": compare_even(prefix, i, outE, infoE, ds, tgt)}
    lik._MEMO.clear()
    return i, res, infos, ident


def c1_job(args):
    """Gate C1 on #82's own keys: six78.stand_job and arm87 at #82's H and M calendars, against stands82.json."""
    prefix, i = args
    _, outE, infoE, ident6 = S6.stand_job((prefix, i))
    ds, tgt = U.shared_targets(prefix, i)
    got = {"E4": outE[3], "E6": outE[5]}
    held = {"E|held": infoE["held_at"]}
    for p in ("H", "M"):
        out, info, _, _ = arm87(prefix, i, U.RS[p], U.TAUS[p], ds, tgt)
        got[p + "6"] = out
        held[p + "|held"] = info["held_at"]
    ev = compare_even(prefix, i, outE, infoE, ds, tgt)
    rows = {k: {w: [v[w]["pass"], v[w]["db"], v[w]["dc"]] for w in WORLDS} for k, v in got.items()}
    lik._MEMO.clear()
    return i, rows, held, ev, ident6


def cal_job87(args):
    """Honest movers only (calibration), every calendar: pass, Delta_b, Delta_c (E4, E6 via six78.cal_job)."""
    prefix, i = args
    _, resE, _ = S6.cal_job((prefix, i))
    res = {"E4": {x: resE[3][x] for x in D}, "E6": {x: resE[5][x] for x in D}}
    for c in COPY_CALS:
        g = U.genU(prefix, i, RS[c])
        sc = U.score_worldsU(prefix, i, {x: g["recs"][x] for x in D}, RS[c])
        res[c] = {}
        for x in D:
            s = U.mergedU(sc[x], RS[c], TAUS[c])
            res[c][x] = {"pass": s["pass"], "nw": s["nw"], "db": s["db"], "dc": s["dc"]}
    lik._MEMO.clear()
    return i, res


# ---- claims and self-tests (gate 1) ----------------------------------------------------------------------------------

def claim_for(p, tables):
    """uneven82.spacing_claim of calendar p against the control of its own look count. tables[c]: the claim inputs."""
    c = CONTROL[p]
    if NWIN[c] != NWIN[p]:
        raise AssertionError(f"{p} paired with a control of another look count")
    return U.spacing_claim(tables[c], tables[p])


def band_claim(verdicts):
    """'The band costs nothing' iff every band calendar costs nothing (no average)."""
    failed = [p for p in BAND if verdicts.get(p) != "costs nothing"]
    return ("costs nothing" if not failed else "costs"), failed


def selftests():
    out, ok = U.selftests()
    out = ["  [uneven82.selftests, unchanged: six78's, settler76's and uneven82's own]"] + list(out) + \
          ["  [counted87 self-tests]"]
    th = 0.7
    # (1) calendars: spans, ratios, shares, even arms exact
    good = all(abs(sum(RS[c]) - NWIN[c]) < 1e-12 for c in CALS) and \
        all(abs(RS[c][w] / RS[c][0] - GAPS[c][w] / GAPS[c][0]) < 1e-12 for c in CALS for w in range(NWIN[c])) and \
        all(RS[c] == (1.0,) * NWIN[c] for c in ("E4", "E5", "E6"))
    want = {"T50": 0.5, "T57": 107 / 189, "T66": 21 / 32, "B5": 3 / 8, "S50": 0.5}
    good = good and all(abs(SHARE[c] - v) < 1e-12 for c, v in want.items())
    ok = ok and good
    out.append("  calendar self-test: spans " + ", ".join(f"{c} {sum(RS[c]):.4f}" for c in CALS) +
               "; ratios and shares as declared: " + ("ok" if good else "FAILED"))
    # (2) the settle in dated time at three, four and five windows fits exact settles and constant-speed lines
    for c in UNEVEN:
        wins = list(range(NWIN[c]))
        for q in (0.6, 0.8):
            ch = [lik.to_xyz(1.2 + (0.9 - 1.2) * (1 - q ** t), th, 0.7 + (0.5 - 0.7) * (1 - q ** t)) for t in TAUS[c]]
            sb, qq = U.settle_fit_t(ch, wins, RS[c])
            g2 = sb < 1e-16 and abs(qq - q) < 1e-6
            ok = ok and g2
            out.append(f"  fit self-test: exact settle at {q} in dated time, calendar {c}, fits (b) with q {qq:.9f}: "
                       f"{'ok' if g2 else 'FAILED'}")
        line = [lik.to_xyz(1.2 - 0.02 * t, th, 0.7 - 0.01 * t) for t in TAUS[c]]
        sb, qq = U.settle_fit_t(line, wins, RS[c])
        g2 = sb < 1e-16 and abs(qq - 1.0) < 1e-6
        lp = [(0.7 - 0.01 * t, 0.4 - 0.02 * t) for t in TAUS[c]]
        g2 = g2 and U.line_sse_t(lp, TAUS[c]) < 1e-24
        ok = ok and g2
        out.append(f"  line self-test: constant-speed line in dated time, calendar {c}: (b) q 1 and G1 SSE 0: "
                   f"{'ok' if g2 else 'FAILED'}")
    # (3) at even gaps: the dated line equals pilot64.line_sse_hd, decel87 is decel6's first looks, chord_worldU is
    #     chord_world's first looks, at four, five and six looks
    rng = random.Random("counted87|selftest")
    rec0 = lik.to_xyz(1.3, th, 0.6)
    hx = lik.to_xyz(1.0, th, 0.45)
    good = True
    for c in ("E4", "E5", "E6"):
        L = NWIN[c] + 1
        pts = [(rng.uniform(0, 1), rng.uniform(0, 1)) for _ in range(L)]
        good = good and U.line_sse_t(pts, TAUS[c]) == P.line_sse_hd(pts)
        good = good and decel87(rec0, TAUS[c]) == S6.decel6(rec0)[:L]
        good = good and U.chord_worldU(rec0, hx, 0.6, TAUS[c]) == O.chord_world(rec0, hx, 0.6)[:L]
    ok = ok and good
    out.append(f"  even self-test: at four, five and six even looks the dated line is pilot64's, decel87 is decel6's "
               f"first looks and chord_worldU is chord_world's first looks: {'ok' if good else 'FAILED'}")
    # (4) the checks at four windows use chi2_99(6): a stand whose SSE lies between chi2_99(6) and chi2_99(8) passes
    #     G1 at four windows and fails it at five
    sse = 0.5 * (P.chi2_99(6) + P.chi2_99(8))
    s = {"h0": 0.6, "nw": 4, "m": 100.0, "sse": sse, "best": 0.0}
    good = M.ps_pass(s, 4) and not M.ps_pass(s, 5) and abs(P.chi2_99(6) - 16.8119) < 1e-3
    ok = ok and good
    out.append(f"  four-window check self-test: G1 at four windows against chi2_99(6) = {P.chi2_99(6):.4f}: "
               f"{'ok' if good else 'FAILED'}")
    # (5) pairing: a calendar is compared only with the control of its own look count
    good = all(NWIN[CONTROL[p]] == NWIN[p] for p in UNEVEN)
    try:
        saved = CONTROL["B5"]
        CONTROL["B5"] = "E6"
        claim_for("B5", {})
        good = False
    except AssertionError:
        pass
    finally:
        CONTROL["B5"] = saved
    ok = ok and good
    out.append(f"  pairing self-test: every calendar against the even control of its own look count; a mismatched "
               f"pairing raises: {'ok' if good else 'FAILED'}")
    # (6) the band claim on adversarial tables
    for name, tab, want2 in (("all four band calendars cost nothing", {p: "costs nothing" for p in BAND},
                              "costs nothing"),
                             ("three cost nothing, Article VI's shape costs", {**{p: "costs nothing" for p in BAND},
                                                                              "T66": "costs"}, "costs"),
                             ("one band calendar missing", {p: "costs nothing" for p in BAND if p != "S50"}, "costs"),
                             ("the burst costs nothing but every band calendar costs",
                              {**{p: "costs" for p in BAND}, "B5": "costs nothing"}, "costs")):
        got, _ = band_claim(tab)
        ok = ok and got == want2
        out.append(f"  band-claim self-test: {name}: {got} (required {want2}){'' if got == want2 else '  FAILED'}")
    # (7) the per-calendar claim through claim_for on an adversarial table: perfect straight-settler detection, every
    #     stopper missed, against a control that separates the stoppers
    allk = {(k, n): True for k in KINDS9 for n in NS_BIG}
    allk.update({(k, n): False for k in KINDS_G for n in NS_BIG})
    base = {"false": {x: 0.04 for x in D}, "kv": allk, "catch": {w: 90.0 for w in SETTLER_WORLDS},
            "counts": {20: True, 40: True}}
    adv = {"false": base["false"], "catch": {w: (100.0 if not w.startswith("route") else 0.0) for w in SETTLER_WORLDS},
           "kv": {**allk, **{(f"route_to_{y}", n): False for y in D for n in NS_BIG}}, "counts": base["counts"]}
    for p in UNEVEN:
        got, _ = claim_for(p, {CONTROL[p]: base, p: adv})
        g2 = got == "costs"
        got2, _ = claim_for(p, {CONTROL[p]: base, p: base})
        g2 = g2 and got2 == "costs nothing"
        ok = ok and g2
        out.append(f"  claim self-test, {p} against {CONTROL[p]}: every stopper missed -> {got}; identical -> {got2}: "
                   f"{'ok' if g2 else 'FAILED'}")
    return out, ok


# ---- provenance -------------------------------------------------------------------------------------------------------

def git(*args):
    return subprocess.run(["git", "-C", ROOT, *args], capture_output=True, text=True).stdout.strip()


def preamble(cache, mode):
    ph = hashlib.sha256(open(PREDICTIONS, "rb").read()).hexdigest() if os.path.exists(PREDICTIONS) else "MISSING"
    pc = git("log", "-1", "--format=%H %cI", "--", os.path.relpath(PREDICTIONS, ROOT))
    lines = [f"counted87 (tracker #87) mode {mode}; HEAD {git('rev-parse', 'HEAD')}; predictions.md sha256 {ph}; "
             f"predictions last committed: {pc or 'NOT COMMITTED'}; cwd {os.getcwd()}",
             f"interpreter {sys.executable} {'.'.join(map(str, sys.version_info[:3]))} flags isolated={sys.flags.isolated}; "
             f"this file blob {P.blob_id(os.path.abspath(__file__))}",
             "frozen thresholds: " + "; ".join(f"{a} ({v[0]} windows) TAU_B {v[1]!r} TAU_C {v[2]!r}" for a, v in _ARMS.items()),
             "calendars (r_w; span; longest-window share): " + "; ".join(
                 f"{c} {tuple(round(r, 6) for r in RS[c])} {sum(RS[c]):.4f} {SHARE[c]:.3f}" for c in CALS)]
    inputs = [os.path.join(UNEV, "uneven82.py"), os.path.join(U.SIX, "six78.py"), os.path.join(S6.SET76, "settler76.py"),
              os.path.join(M.HERE, "mixed74.py"), os.path.join(M.V2, "pilot64.py"), os.path.join(M.OWN, "own_target_pilot.py"),
              os.path.join(P.SCOPE1, "timescale_check.py"), os.path.join(P.SCOPE1, "timescale_check_v2.py"),
              os.path.join(P.SCOPE1, "timescale_check_v3.py"), os.path.join(P.SCOPE1, "timescale_check_v4.py"),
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
        ("uneven82", "six78", "settler76", "mixed74", "pilot64", "own_target_pilot", "timescale_check",
         "timescale_check_v2", "timescale_check_v3", "timescale_check_v4", "lik", "_load")))
    got = git("hash-object", cache) if os.path.exists(cache) else "MISSING"
    lines.append(f"  sector grid {cache} git hash-object {got}{'' if got == CACHE_BLOB else '  != ' + CACHE_BLOB}")
    s82 = git("hash-object", STANDS82) if os.path.exists(STANDS82) else "MISSING"
    lines.append(f"  C1 reference {os.path.relpath(STANDS82, ROOT)} git hash-object {s82}"
                 f"{'' if s82 == STANDS82_BLOB else '  != ' + STANDS82_BLOB}")
    dirty = git("status", "--porcelain", "--", os.path.relpath(HERE, ROOT), os.path.relpath(UNEV, ROOT),
                os.path.relpath(U.SIX, ROOT), os.path.relpath(S6.SET76, ROOT), os.path.relpath(M.HERE, ROOT),
                os.path.relpath(M.V2, ROOT), os.path.relpath(M.OWN, ROOT), os.path.relpath(P.SCOPE1, ROOT),
                "records/runs/20261024-ident-protocol", "records/runs/20261023-flow-tent-default", "package/src")
    lines.append("  uncommitted in the inputs and the run folder: " + (dirty.replace("\n", "; ") if dirty else "none"))
    return lines, got == CACHE_BLOB, s82 == STANDS82_BLOB


def check_budget(workers, cache):
    if workers > 4:
        raise SystemExit("budget: at most 4 workers (tracker #87)")
    got = git("hash-object", cache) if os.path.exists(cache) else "MISSING"
    assert got == CACHE_BLOB, f"sector grid blob {got} != {CACHE_BLOB}"


def pct(a, b):
    return f"{100.0 * a / b:.1f}" if b else "-"


# ---- reading the stands -------------------------------------------------------------------------------------------------

def arm_data(data, arm):
    c = ARM_CAL[arm]
    return {i: data[i][0][c] for i in data}, {i: data[i][1][c] for i in data}


def false_rates(tab):
    return {x: (tab[f"mover|{x}"]["sl"] / tab[f"mover|{x}"]["pass"]) if tab[f"mover|{x}"]["pass"] else None for x in D}


def catches(tab):
    return {w: (100.0 * tab[w]["sl"] / tab[w]["pass"]) if tab[w]["pass"] else None for w in WORLDS}


def paired(data, stands):
    """Per uneven calendar and world: stands passing under it AND its control; settler-like under each."""
    out = {}
    for p in UNEVEN:
        c = CONTROL[p]
        _, tbc, tcc = _ARMS[c]
        _, tbp, tcp = _ARMS[p]
        for w in WORLDS:
            k = a = b = 0
            for i in stands:
                sc_, sp = data[i][0][c][NWIN[c]][w], data[i][0][p][NWIN[p]][w]
                if not (sc_["pass"] and sp["pass"]):
                    continue
                k += 1
                a += S6.sl_of(sc_, tbc, tcc)
                b += S6.sl_of(sp, tbp, tcp)
            out[f"{p}|{w}"] = {"both": k, "control": a, "calendar": b}
    return out


def populations(data, seqs, deadline=None):
    main = {}
    per_arm = {arm: arm_data(data, arm) for arm in ARMS}
    plan = [(N, arm) for arm in ARMS for N in ns_of(arm)]
    for N, arm in plan:
        st, infos = per_arm[arm]
        for kind in ("pure",) + KINDS:
            for f in ((0.0,) if kind == "pure" else FRACS[1:]):
                for x in D:
                    if deadline is not None and time.time() - T_START >= deadline:
                        return main, True
                    main[f"{arm}|N{N}|{kind}|{f}|{x}"] = S6.tally(st, infos, seqs[N], N,
                                                                  "chord_to_tent" if kind == "pure" else kind, f, x, arm)
    return main, False


def counting(main):
    out = {}
    for arm in ARMS:
        for N in ns_of(arm):
            tal = {x: main[f"{arm}|N{N}|pure|0.0|{x}"] for x in D}
            out[f"{arm}|N{N}"] = {"counts": P.counts(tal),
                                  "per_truth": {x: {"named": tal[x]["named"], "batches": tal[x]["batches"],
                                                    "wrong_t": tal[x]["wrong_t"], "wrong_r": tal[x]["wrong_r"],
                                                    "decided_per_named": (tal[x]["used_mover"] / tal[x]["named"])
                                                    if tal[x]["named"] else None,
                                                    "rp": tal[x]["flag_rp"], "reasons": tal[x]["reasons"]} for x in D}}
    return out


def verdicts(main, tabs):
    out, kvs = {}, {}
    for arm in ARMS:
        Ns = ns_of(arm)
        sep, kv = {}, {}
        for N in Ns:
            pure = {x: (main[f"{arm}|N{N}|pure|0.0|{x}"]["named"], main[f"{arm}|N{N}|pure|0.0|{x}"]["flag_set"]) for x in D}
            for kind in KINDS:
                byf = {}
                for f in FRACS[1:]:
                    mix = {x: (main[f"{arm}|N{N}|{kind}|{f}|{x}"]["named"],
                               main[f"{arm}|N{N}|{kind}|{f}|{x}"]["flag_set"]) for x in D}
                    byf[f] = M.separates(pure, mix)
                    sep[f"N{N}|{kind}|{f}"] = byf[f]
                kv[(kind, N)] = S.kind_separated(byf)
        kvs[arm] = kv
        out[arm] = {"separation": sep, "kind_separated": {f"{k}|N{n}": v for (k, n), v in kv.items()},
                    "nine_at": {N: all(kv[(k, N)] for k in KINDS9) for N in Ns},
                    "count9_at": {N: sum(kv[(k, N)] for k in KINDS9) for N in Ns},
                    "count12_at": {N: sum(kv[(k, N)] for k in KINDS) for N in Ns}}
    cnt = counting(main)
    tables = {}
    for c in CALS:
        tables[c] = {"false": false_rates(tabs[c]), "kv": {k: v for k, v in kvs[c].items() if k[1] in NS_BIG},
                     "catch": catches(tabs[c]), "counts": {N: cnt[f"{c}|N{N}"]["counts"] for N in NS_BIG}}
    claims = {}
    for p in UNEVEN:
        v, failed = claim_for(p, tables)
        claims[p] = {"against": CONTROL[p], "verdict": v, "failed": failed}
    bv, bf = band_claim({p: claims[p]["verdict"] for p in BAND})
    out["claims"] = claims
    out["band"] = {"verdict": bv, "failed": bf}
    return out, cnt


def unflagged(main):
    out = {}
    for key, r in main.items():
        arm, Nk, kind, f, x = key.split("|")
        o = out.setdefault(f"{arm}|{Nk}|{kind}|{f}", {"batches": 0, "named": 0, "wrong": 0, "unflagged_wrong": 0})
        o["batches"] += r["batches"]
        o["named"] += r["named"]
        o["wrong"] += r["wrong_t"]
        o["unflagged_wrong"] += r["wrong_t"] - r["flag_either_wrong"]
    return out


def all_tabs(data, stands):
    tabs = {}
    for arm in ARMS:
        st, infos = arm_data(data, arm)
        tabs[arm] = S6.stand_table(st, infos, stands, arm)
    return tabs


def held_counts(data, stands):
    out = {}
    for c in CALS:
        out[c] = {y: {} for y in D}
        for i in stands:
            for y in D:
                k = str(data[i][1][c]["held_at"][y])
                out[c][y][k] = out[c][y].get(k, 0) + 1
    return out


def print_tables(tabs, pair, main, ver, cnt, unf):
    for arm in ARMS:
        n, tb, tc = _ARMS[arm]
        print(f"\nPer world, arm {arm} ({n + 1} looks, calendar {ARM_CAL[arm]}; tau_b {tb}, tau_c {tc}): passing; "
              f"settler-like among passing (either / b / c); route worlds by first-held look:")
        for w, r in tabs[arm].items():
            p = r["pass"]
            extra = ""
            if w.startswith("route|"):
                extra = (f"  held 1-3 {r['held13'][1]}/{r['held13'][0]} ({pct(r['held13'][1], r['held13'][0])}%), "
                         f"held 4-5 {r['held45'][1]}/{r['held45'][0]}, not held {r['held_none'][1]}/{r['held_none'][0]}")
            print(f"  {w:14s} pass {p}/{r['stands']} ({pct(p, r['stands'])}%)  settler-like {r['sl']} ({pct(r['sl'], p)}%)"
                  f"  b {r['slb']} c {r['slc']}" + extra)
    print("\nPaired over calendar (stands passing under the calendar AND its control; settler-like under each):")
    for k, r in pair.items():
        p = k.split("|")[0]
        print(f"  {k:22s} both {r['both']}: {CONTROL[p]} {pct(r['control'], r['both'])}%  {p} {pct(r['calendar'], r['both'])}%")
    print("\nPopulations (arm|N|kind|fraction|truth: named/batches; timed error %; R_set %; R_p %; wrong flagged "
          "by R_set / R_p / either of wrong):")
    for k, r in main.items():
        nm = r["named"]
        print(f"  {k:40s} {nm}/{r['batches']} et {pct(r['wrong_t'], nm)}  sl {r['sl_mover']}/{r['used_mover']} "
              f"{r['sl_kind']}/{r['used_kind']}  set {pct(r['flag_set'], nm)}  rp {pct(r['flag_rp'], nm)}  wrong-flagged "
              f"{r['flag_set_wrong']}/{r['flag_rp_wrong']}/{r['flag_either_wrong']} of {r['wrong_t']}")
    for arm in ARMS:
        v = ver[arm]
        print(f"\nArm {arm}: kind separated (50, 75, 100% all 'yes'); per fraction 25/50/75/100:")
        for kind in KINDS:
            for N in ns_of(arm):
                fr = " / ".join(v["separation"][f"N{N}|{kind}|{f}"] for f in FRACS[1:])
                print(f"  {kind:18s} N{N}: {fr}  -> {v['kind_separated'][f'{kind}|N{N}']}")
        print(f"  nine kinds separated at N: {v['nine_at']}; counts of nine {v['count9_at']}; of twelve {v['count12_at']}")
    print("\nCLAIMS (calendar costs nothing against the even control of its own look count):")
    for p, c in ver["claims"].items():
        print(f"  {p} against {c['against']}: {c['verdict']}" + (f"; failed strata: {', '.join(c['failed'])}" if c["failed"] else ""))
    print(f"  BAND (T50, T57, T66, S50 each): {ver['band']['verdict']}" +
          (f"; failing: {', '.join(ver['band']['failed'])}" if ver["band"]["failed"] else ""))
    print("\nCounting rule on pure movers (pilot64.counts), per arm and N; per truth named/batches, wrong timed, "
          "decided per named group, R_p:")
    for k, v in cnt.items():
        print(f"  {k:10s} counts={v['counts']}  " + " | ".join(
            f"{x}: {d['named']}/{d['batches']} wrong {d['wrong_t']} dec/named {(d['decided_per_named'] or 0):.1f} "
            f"rp {d['rp']}" for x, d in v["per_truth"].items()))
    print("\nUnflagged wrong answers, pooled over the truths (arm|N|kind|fraction: named/batches, wrong, unflagged wrong):")
    for k, o in unf.items():
        if o["wrong"]:
            print(f"  {k:36s} {o['named']}/{o['batches']} wrong {o['wrong']} unflagged {o['unflagged_wrong']} "
                  f"({pct(o['unflagged_wrong'], o['batches'])}% of groups)")


def analyse(data, stands, seqs, deadline=None):
    tabs = all_tabs(data, stands)
    pair = paired(data, stands)
    main, cut = populations(data, seqs, deadline)
    if cut:
        return tabs, pair, main, None, None, None, True
    ver, cnt = verdicts(main, tabs)
    unf = unflagged(main)
    return tabs, pair, main, ver, cnt, unf, False


def compact(data):
    out = {}
    for i, (res, infos) in data.items():
        o = {}
        for c in CALS:
            o[c] = {w: [res[c][NWIN[c]][w]["pass"], res[c][NWIN[c]][w]["db"], res[c][NWIN[c]][w]["dc"]] for w in WORLDS}
            o[c + "|held"] = infos[c]["held_at"]
        out[str(i)] = o
    return out


# ---- modes --------------------------------------------------------------------------------------------------------------

def frozen():
    return all(v is not None for c in CALS for v in TAU_CAL[c])


def collect(pool, prefix, rng_, cap=None):
    data, idents, cut = {}, [], None
    jobs = [(prefix, i) for i in range(*rng_)]
    for i, res, infos, ident in pool.imap(stand_job87, jobs, chunksize=1):
        data[i] = (res, infos)
        if ident is not None:
            idents.append((i, ident))
        if cap is not None and time.time() - T_START >= cap:
            cut = f"after {len(data)}/{len(jobs)} stands"
            break
    return data, idents, cut


def ident_ok(idents):
    return all(d["six78"]["gen"] and d["six78"]["score"] and all(d["copy_even"].values()) for _, d in idents)


def run_c1(pool, stands, ref, cap):
    """Gate C1. Returns (rows, cut, ok, failures)."""
    rows, cut = [], False
    for row in pool.imap(c1_job, [(C1_PREFIX, i) for i in stands], chunksize=1):
        rows.append(row)
        if cap is not None and time.time() - T_START >= cap:
            cut = True
            break
    fails = []
    for i, got, held, ev, i6 in rows:
        r = ref[str(i)]
        bad = [k for k in ("E4", "E6", "H6", "M6") if got[k] != r[k]]
        bad += [k for k in ("E|held", "H|held", "M|held") if held[k] != r[k]]
        bad += [f"copy at even gaps {c}" for c, v in ev.items() if not v]
        if i6 is not None and not (i6["gen"] and i6["score"]):
            bad.append("six78 identity")
        if bad:
            fails.append((i, bad))
    ok = (not cut) and len(rows) == len(stands) and not fails
    return rows, cut, ok, fails


def main_calib(cache, workers):
    check_budget(workers, cache)
    pre, _, _ = preamble(cache, "calib")
    for line in pre:
        print(line, flush=True)
    with mp.Pool(workers, initializer=T._init, initargs=(cache,)) as pool:
        got = dict(pool.imap(cal_job87, [(CAL_PREFIX, i) for i in range(*CAL_RANGE)], chunksize=2))
    wall = time.time() - T_START
    print(f"calibration stands {len(got)} (keys {CAL_PREFIX}, {CAL_RANGE}), wall {wall:.0f} s", flush=True)
    res = {"tracker": "#87", "preamble": pre, "wall_s": wall}
    for c in CALS:
        taus = {}
        print(f"\ncalendar {c} ({NWIN[c] + 1} looks, gaps {GAPS[c]}):")
        for q in ("db", "dc"):
            per = {}
            for x in D:
                vals = [got[i][c][x][q] for i in got if got[i][c][x]["pass"]]
                per[x] = S.quant_threshold(vals, S.CAL_SHARE)
                sv = sorted(vals)
                print(f"  {q} {x}: passing {len(vals)}; 2.5% threshold {per[x]:.4f}; quantiles 10/50/90/97.5/99% "
                      + (" ".join(f"{sv[int(f * (len(sv) - 1))]:.3f}" for f in (0.1, 0.5, 0.9, 0.975, 0.99)) if sv else "-"))
            taus[q] = max(per.values())
            res[f"{c}|{q}"] = per
        print(f"  FROZEN CANDIDATES ({c}): TAU_B = {taus['db']!r}  TAU_C = {taus['dc']!r}")
        res[f"{c}|taus"] = taus
        sets = [("recalibrated", taus["db"], taus["dc"])]
        if c == "E4":
            sets.append(("#78's A4", S6.TAU4_B, S6.TAU4_C))
        if c == "E6":
            sets.append(("#78's A6", S6.TAU6_B, S6.TAU6_C))
            sets.append(("#82's E6", U.TAU_SP["E"][0], U.TAU_SP["E"][1]))
        for lab, tb, tc in sets:
            for x in D:
                ps = [got[i][c][x] for i in got if got[i][c][x]["pass"]]
                fe = sum(1 for s in ps if s["db"] > tb or s["dc"] > tc)
                print(f"  [{lab}] {x}: passing {len(ps)}; above TAU_B {sum(1 for s in ps if s['db'] > tb)}, above TAU_C "
                      f"{sum(1 for s in ps if s['dc'] > tc)}, either {fe} ({pct(fe, len(ps))}%)")
                res[f"{c}|{lab}|{x}"] = {"pass": len(ps), "either": fe}
    res["stands"] = {str(i): got[i] for i in got}
    with open(os.path.join(os.getcwd(), "calib87.json"), "w") as fh:
        json.dump(res, fh, indent=0, sort_keys=True)
    print(f"calib wall {time.time() - T_START:.1f} s")
    return 0


def main_plan(cache, workers, resample=200):
    check_budget(workers, cache)
    if not frozen():
        raise SystemExit("thresholds not frozen: run calib and copy them into this file")
    pre, _, _ = preamble(cache, "plan")
    for line in pre:
        print(line, flush=True)
    with mp.Pool(workers, initializer=T._init, initargs=(cache,)) as pool:
        data, idents, _ = collect(pool, PLAN_PREFIX, PLAN_RANGE)
    wall = time.time() - T_START
    print(f"planning stands {len(data)} (keys {PLAN_PREFIX}), wall {wall:.0f} s ({wall * workers / len(data):.2f} s per "
          f"stand per worker); identity {sum(1 for _, d in idents if ident_ok([(0, d)]))}/{len(idents)}", flush=True)
    stands = sorted(data)
    rng = random.Random("pc87|resample")
    Ns = sorted(set(NS_BIG + NS_SIX))
    seqs = {N: [stands[rng.randrange(len(stands))] for _ in range(resample * N)] for N in Ns}
    tabs, pair, main, ver, cnt, unf, _ = analyse(data, stands, seqs)
    print_tables(tabs, pair, main, ver, cnt, unf)
    held = held_counts(data, stands)
    print(f"\nroute settlers first held at look k per calendar: {json.dumps(held, sort_keys=True)}")
    out = {"tracker": "#87", "preamble": pre, "stand": tabs, "paired": pair, "pop": main, "verdicts": ver,
           "counting": cnt, "unflagged": unf, "held": held, "wall_s": time.time() - T_START,
           "resample": resample}
    with open(os.path.join(os.getcwd(), "plan87.json"), "w") as fh:
        json.dump(out, fh, indent=0, sort_keys=True, default=str)
    print(f"plan wall {time.time() - T_START:.1f} s")
    return 0


def main_smoke(cache, workers):
    check_budget(workers, cache)
    pre, _, s82_ok = preamble(cache, "smoke")
    for line in pre:
        print(line, flush=True)
    T._init(cache)
    sl, ok = selftests()
    for line in sl:
        print(line, flush=True)
    print("self-tests " + ("PASS" if ok else "FAILED"), flush=True)
    ref = json.load(open(STANDS82))
    t0 = time.time()
    with mp.Pool(workers, initializer=T._init, initargs=(cache,)) as pool:
        data, idents, _ = collect(pool, SMOKE_PREFIX, SMOKE_RANGE)
        t1 = time.time()
        rows, cut, c1ok, fails = run_c1(pool, C1_STANDS[:8], ref, None)
    w = t1 - t0
    print(f"smoke stands {len(data)}, {w:.1f} s wall ({w / len(data):.3f} s per stand with {workers} workers); identity "
          f"{json.dumps(idents)}")
    print(f"C1 on 8 of #82's stands, {time.time() - t1:.1f} s: {'PASS' if c1ok else 'FAILED'} {json.dumps(fails)}; "
          f"stands82.json blob {'ok' if s82_ok else 'DIFFERS'}")
    return 0


def main_run(cache, workers):
    check_budget(workers, cache)
    if not frozen():
        raise SystemExit("thresholds not frozen")
    pre, cache_ok, s82_ok = preamble(cache, "run (WIRING TEST, keys sw87)" if WIRING else "run")
    for line in pre:
        print(line, flush=True)
    if not cache_ok:
        print("STOP: sector grid blob differs")
        return 2
    if not s82_ok:
        print("STOP: #82's stands82.json (the C1 reference) differs from its committed blob")
        return 2
    T._init(cache)
    sl, s_ok = selftests()
    for line in sl:
        print(line, flush=True)
    if not s_ok:
        print("STOP: a self-test failed (gate 1)")
        return 3
    print("gate 1 (self-tests): PASS", flush=True)
    out_dir = os.getcwd() if WIRING else HERE
    out_path = os.path.join(out_dir, "results87-wiring.json" if WIRING else "results87.json")
    results = {"tracker": "#87", "preamble": pre, "selftests": sl, "taus": {a: list(v[1:]) for a, v in _ARMS.items()},
               "calendars": {c: {"gaps": GAPS[c], "rs": RS[c], "share": SHARE[c]} for c in CALS}}
    ref = json.load(open(STANDS82))
    data, idents, blocks_done, cut = {}, [], [], None
    with mp.Pool(workers, initializer=T._init, initargs=(cache,)) as pool:
        t0 = time.time()
        c1_stands = C1_STANDS[:8] if WIRING else C1_STANDS
        rows, c1_cut, c1_ok, fails = run_c1(pool, c1_stands, ref, C1_CAP)
        results["gate_c1"] = {"stands": len(rows), "of": len(c1_stands), "cut": c1_cut, "pass": c1_ok, "failures": fails}
        print(f"gate C1 (#82's keys {C1_PREFIX}, {len(rows)} of {len(c1_stands)} stands, {time.time() - t0:.1f} s): E4, E6 "
              f"(six78) and H6, M6 (arm87) equal stands82.json, and arm87 at even gaps equals six78, bit for bit: "
              f"{'PASS' if c1_ok else 'FAILED'}" + (f"; failures {json.dumps(fails[:10])}" if fails else ""), flush=True)
        if not c1_ok:
            results["status"] = "STOPPED: gate C1 " + ("cut by its cap" if c1_cut else "failed")
            json.dump(results, open(out_path, "w"), indent=1, sort_keys=True)
            print(results["status"])
            return 4
        for bi, (a, b) in enumerate(BLOCKS):
            t1 = time.time()
            got, idb, c = collect(pool, PREFIX, (a, b), cap=DISPATCH_CAP)
            if c:
                cut = f"block {'AB'[bi]} {c}"
                print(f"[cap] dispatch cap reached in {cut}; this block is dropped whole", flush=True)
                break
            data.update(got)
            idents.extend(idb)
            blocks_done.append((a, b))
            print(f"[stage] block {'AB'[bi]}: stands {a}..{b - 1}, {time.time() - t1:.1f} s wall "
                  f"(process +{time.time() - T_START:.0f} s)", flush=True)
            if time.time() - T_START >= DISPATCH_CAP and bi == 0:
                cut = "after block A"
                print("[cap] dispatch cap reached after block A; block B not started", flush=True)
                break
    results.update({"blocks_done": blocks_done, "cut": cut})
    if not blocks_done:
        results["status"] = "INCOMPLETE: block A was cut; no rate is computed"
        print(results["status"])
        json.dump(results, open(out_path, "w"), indent=1, sort_keys=True)
        return 5
    g4 = ident_ok(idents)
    print(f"gate 3 held on every stand, world and arm; gate 4 (six78's identity and arm87 at even gaps against E4, E6) "
          f"on {sum(1 for _, d in idents if ident_ok([(0, d)]))} of {len(idents)} checked stands -> "
          f"{'PASS' if g4 else 'FAILED'}", flush=True)
    results["gate4"] = {"pass": g4, "checked": len(idents)}
    if not g4:
        results["status"] = "STOPPED: gate 4 (identity) failed"
        json.dump(results, open(out_path, "w"), indent=1, sort_keys=True)
        print(results["status"])
        return 6
    stands = sorted(data)
    seqs = {N: stands for N in sorted(set(NS_BIG + NS_SIX))}
    tabs, pair, main, ver, cnt, unf, tcut = analyse(data, stands, seqs, deadline=WALL_CAP)
    results.update({"stand": tabs, "paired": pair, "main": main})
    if tcut:
        results["status"] = "INCOMPLETE: the 40-minute cap was reached during the tallies; nothing is interpreted"
        results["wall_s"] = time.time() - T_START
        json.dump(results, open(out_path, "w"), indent=1, sort_keys=True)
        print(results["status"])
        return 7
    held = held_counts(data, stands)
    decidable = len(stands) // 40 >= MIN_NAMED_COUNT
    print(f"claims decidable (at least {MIN_NAMED_COUNT} groups at N 40 possible): {decidable}", flush=True)
    results.update({"verdicts": ver, "counting": cnt, "unflagged": unf, "held": held, "claims_decidable": decidable,
                    "status": "complete" if decidable else "complete on block A only; no claim is interpreted",
                    "wall_s": time.time() - T_START})
    with open(out_path, "w") as fh:
        json.dump(results, fh, indent=1, sort_keys=True, default=str)
    with open(os.path.join(out_dir, "stands87-wiring.json" if WIRING else "stands87.json"), "w") as fh:
        json.dump(compact(data), fh, sort_keys=True)
    print_tables(tabs, pair, main, ver, cnt, unf)
    print(f"\nroute settlers first held at look k per calendar: {json.dumps(held, sort_keys=True)}")
    print(f"wall {results['wall_s']:.1f} s (process)")
    return 0


if __name__ == "__main__":
    mode = sys.argv[1]
    cache = sys.argv[2] if len(sys.argv) > 2 else DEFAULT_CACHE
    workers = int(sys.argv[3]) if len(sys.argv) > 3 else 4
    if workers > 4:
        raise SystemExit("budget: at most 4 workers (tracker #87)")
    fn = {"calib": main_calib, "plan": main_plan, "run": main_run, "smoke": main_smoke}[mode]
    sys.exit(fn(cache, workers))
