# SPDX-License-Identifier: MIT
"""Can the days-to-rule-time mapping be measured from a writer's own dated essays? (tracker #89)

Run record: records/runs/20261028-rate-measurability/ (brief.md, predictions.md). Owner quintus-prime. tracker #89.
Synthetic system only (W-030's declared law). Nothing here is adopted; the drawing rule stays unselected (#8); the
look-counting rule (#86's AMENDMENT-DRAFT.md) is NOT IN FORCE and only chose #87's calendars; neither span framing
is a proposal for the theory.

THE QUESTION. A writer truly moves by the rule at an unknown pace and is looked at on a real calendar. How well is
his pace recovered from his own looks, does the recovered pace depend on the drawing assumed, and what does using
the recovered pace do to the dated answer compared with the true pace? Pooling: does fitting one pace to 20 or 40
writers pin it, and how many writers would pin it to 10% and 25%?

MACHINERY REUSED UNCHANGED BY IMPORT (blob ids printed): records/runs/20261028-counted-calendars/counted87.py (RS),
and through it uneven82.py (genU, places_pathU, scoreU, stand_statsU, mergedU, taus_of, RS), six78.py (cal_job),
settler76.py (KF, TIMES_F, positions), mixed74.py (ps_pass, SC), pilot64.py (stand_start, blurred, sigma_look,
decide_batch, argmin3, MASKS, chi2_99, Z_H, blob_id), own_target_pilot.py, #43's timescale_check*.py (KS, DT, _init),
#29's lik.py (route_distance, _MEMO) and the package (obelisk.flow.run through genU). counted87 on import sets
pilot64.MASKS[4], six78.PREFIX and six78.arms (its own declared run-time settings); nothing here reads the last two.
NO FUNCTION IS COPIED. The per-window misfits are computed with places_pathU (one integration per window and
drawing), from which three tables are read: v2.1's pace grid KS (45 points, 2^(i/4), 1/64..32), settler76's refined
grid KF (353 points, 2^(i/32), same range; KS is a subset of KF, asserted bit for bit on every window), and the
misfit at the TRUE pace. The fit dictionary handed to stand_statsU is built with scoreU's own expression, and gate 4
checks it against scoreU bit for bit.

WRITERS. Honest movers only, from the default pool D (pilot64.stand_start: h ~ U(0.4, 0.85), r = max(U(0.6, 1.6),
1 - h + 0.05), azimuth U(0, 2 pi)), moving under each of the three drawings from the same start (three paired truths).
Two populations on the same starts and the same look-by-look noise:
  spread  each writer's own pace, 2^U(-1, 1), drawn as the pool draws it (pilot64.stand_start's pace key);
  common  every writer in a block of 40 consecutive stands (key i // 40) shares one pace c = 2^U(-1, 1), drawn from
          key "<prefix>|cpace|<i // 40>". Built with uneven82.genU unchanged, by handing it r_w x c / pace in place
          of r_w: window w then lasts DT x pace x (r_w x c / pace) law units, which is DT x c x r_w to rounding.
          The reader is told the calendar's own r_w, not the rescaled ones.
POOLING ASSUMES A SHARED PACE. The records assume none; the common population is a declared what-if, the spread
population is the pool's own law. The spread population is read at both blurs; the common population at 0.01 only
(budget; declared after planning, which read it at both).

DAYS AND RULE TIME (declared stand-in; NOTHING FIXES IT). An even interval is DT x pace = 0.25 x pace law units. For
reporting only, one even interval at pace 1 is called one week, and an even calendar's gaps are 7 days each. The fit
uses only the RATIOS of the gaps: it fits k with window w lasting k x DT x r_w, so multiplying every gap by a constant
c divides the fitted k by c and changes nothing else (equations alone; gate 1 checks it for c = 2 on the KF table).
The recovered pace is therefore reported as ln(k_hat / true pace), which no choice of days-per-rule-time changes.

CALENDARS AND FRAMINGS (declared; predictions.md §1.2). Gap ratios from #81's count as #87 used them. A FRAMING says
how much rule time a calendar covers, in even intervals; it is a statement about the TRUTH (how far the writer
moves), never about the fit:
  look    (#87's per-look span) a calendar with n windows spans n even intervals: r_w = n g_w / sum(g);
  writer  (#82's per-writer span) the writer's whole run, as the dates give it before any look is set aside,
          spans 5 even intervals (#82's frame): r_w = 5 g_w / (days of the whole run).
  arm    calendar                     framing  r_w                                   rule time covered
  E4L    even, 4 looks                look     1, 1, 1                               3
  E4W    even, 4 looks                writer   5/3 x 3                               5
  E5L    even, 5 looks                look     1 x 4                                 4
  E5W    even, 5 looks                writer   5/4 x 4                               5
  E6     even, 6 looks                both     1 x 5                                 5
  H6     Hamilton, taxing 15:16:4:1:3 both     #82's H (5 g / 39)                    5
  B5L    Madison's burst 1:3:3:1      look     #87's B5 (4 g / 8)                    4
  B5W    Madison's burst 1:3:3:1      writer   #82's M without its first window      0.444 (his run: 90 days)
  T50L   1:2:1                        look     #87's T50 (3 g / 4)                   3
  T50W   1:2:1, Brutus Art. III s.2   writer   5 g / 4 (his run is these 4 essays)   5
  T50H   1:2:1, Hamilton on armies    writer   5 g / 32 (his run 28:1:2:1, 32 days)  0.625
  T57L   107:1:81                     look     #87's T57 (3 g / 189)                 3
  T57W   107:1:81                     writer   5 g / 189                             5
E6 and H6 are the same in both framings (n = 5 windows and a whole run of 5 intervals) and are built once.

BLUR. Gaussian in the reader's coordinates (height and departure, independent; azimuth exact), pilot64.blurred, at
sigma 0.01 and 0.03 (spread) and 0.01 (common); check blur sc = 1.25 x sigma (mixed74.SC at 0.01). Noise keys pilot64's: truth-, arm- and
population-free (paired); look k's noise is the same on every calendar.

ESTIMATORS, per stand, truth and hypothesised drawing Y, over the stand's KEPT windows (v2.1's keep_window at sc):
  KS  k_hat = argmin over v2.1's grid KS of sum_w |R_{w+1} - P_Y(R_w, k DT r_w)|^2 (first minimum);
  KF  the same on settler76's refined grid KF;
  KN  the misfit at the true pace (no fit; the clock known), for the dated answer only;
  RT  the route-only answer (lik.route_distance, no pace; W-033), for the dated answer only;
  PL  (groups only) one pace per drawing for the whole group: argmin over KP = KF[::2] (177 points, 2^(i/16)) of
      the group's summed tables over its passing stands. PL's group minimum is the group's timed statistic.
A pace estimate on a PLATEAU (the table equal at the next grid point: the rule's place held at a landing or the
path's end) or at a grid EDGE is counted and shown; it is not removed.

PASSING. A stand passes iff pilot64.decide_batch's own per-stand test (family PS) passes: first look's height
>= 0.35, at least one kept window, M, G1 in dated time (uneven82.stand_statsU), G2; asserted equal to
mixed74.ps_pass at sigma 0.01 on every stand. Pace errors are reported over passing stands (the stands a real test
would use) and, beside, over every stand with at least one kept window.

TALLIES (predictions.md §1.4).
  (1) ln(k_hat / pace) under the RIGHT drawing, KS and KF: median, 10th and 90th percentile (linear interpolation
      between order statistics), share within 10% (|ln| <= ln 1.10) and within 25% (<= ln 1.25), plateau/edge share;
      per arm, population, blur, truth and over the three truths.
  (2) ln(k_hat_Y / k_hat_X) for truth X and each wrong Y (KF): median, median of |.|, shares beyond 10% and 25%;
      and ln(k_hat under the drawing the stand's own fit names / pace).
  (3) the dated answer: wrong share among named, per truth, for KS, KF, KN, RT at N 1 (each passing stand on its
      own, argmin3 of its own statistic) and for KS, KF, KN, RT, PL at N 10, 20, 40 (pilot64.decide_batch unchanged:
      family PS, ablation "all", the sign test included; the same stands are named under every estimator because
      the checks read only v2.1's statistics; asserted). Tie keys hold no truth.
  (4) pooled pace (PL's k_hat) for groups of 10, 20, 40 consecutive stands with at least 3 passing: ln(k_pool /
      target), target = the block's common pace (common) or the geometric mean of the passing stands' true paces
      (spread); under the right drawing and each wrong one; and (spread) each passing writer's ln(k_pool / own pace).
  (5) stand counts: the smallest N in (1, 10, 20, 40) at which the mapping is pinned (verdicts below); otherwise the
      declared extrapolation: b = median and s = 1.4826 MAD of ln(k_pool / target) at N 40, s1 = s sqrt(K40) with K40
      the mean passing count; K* = (1.645 s1 / (ln(1 + T) - |b|))^2 passing stands if |b| < ln(1 + T), else "not by
      pooling: the bias alone exceeds T"; stands drawn = K* / pass share. Extrapolation, labelled as such.

VERDICTS (frozen; each stratum on its own, no average; adversarial self-tests in gate 1).
  V1(arm, pop, blur, T) "pinned from one writer's own essays to within T" (KF, right drawing): under EACH truth, at
      least 90% of passing stands within T, with at least 50 passing stands under each truth; fewer: UNDECIDABLE.
  V1n the same for the pace under the drawing each stand's own fit names (reported; not used by ITEM 39).
  V2(arm, blur) drawing dependence (KF, spread, passing stands): for EACH ordered pair (truth X, wrong Y) the median
      of |ln(k_Y / k_X)|; "drawing-free" iff every pair <= ln 1.10; "drawing-dependent" iff some pair > ln 1.25;
      else "partly".
  V3(arm, blur, N, est) "using the recovered pace costs the dated answer nothing" (spread): under EACH truth, the
      wrong share among named under est (KS or KF) is at most KN's plus 5 points, with at least 10 named under each.
  V4(arm, pop, blur, N, T) "pooling pins the mapping to within T": under EACH truth (right drawing) at least 90% of
      groups with >= 3 passing stands within T, with at least 15 such groups under each truth; fewer: UNDECIDABLE.
  ITEM 39 (predictions.md §4; computed mechanically at sigma 0.01, the governing bar): for each calendar C,
      M1(C) "measurable from a writer's own essays" iff V1(25%) PINNED for every arm of C (both framings) and V2
      DRAWING-FREE for every arm of C; Md(C) "per drawing only" iff V1(25%) pinned for every arm of C and not M1;
      otherwise MP(C) "pooled only" iff V4(common, 25%) pinned at some N <= 40 for every arm of C and V2 drawing-free
      for every arm, MPd(C) "pooled only and per drawing only" iff the same V4 holds and not drawing-free; else "not
      measurable". UNDECIDABLE counts as not pinned (too few writers pass the motion checks to measure anything).
      Over the four real calendars (H6, B5, T50, T57): SUPPORTED iff M1 for all four; PARTLY iff M1 for some;
      otherwise NOT SUPPORTED (with the reasons: per drawing only / pooled only / neither).

GATES. (1) self-tests before anything is dispatched: the verdict functions on adversarial tables (perfect recovery
under one drawing with another missed is not "pinned"; one bad pair makes "drawing-dependent"; one truth costing
makes "costs"; too few stands make "undecidable"; the item-39 rule); KS is a subset of KF bit for bit; only ratios
matter (KF table at 2 r_w equals the table at r_w shifted by 32 grid points, to 1e-12); pilot64's adversarial
counting-rule self-test unchanged. (C) the controls, before the blocks, on samples of earlier runs' own keys, BIT FOR
BIT, honest movers, sigma 0.01, spread population:
  C87  20 of #87's run stands (cc87, 600000 + 48 j): this file's E4L, E5L, E6, B5L, T50L, T57L records and fit tables
       through uneven82.mergedU give #87's committed stands87.json (blob 6cd562c3..., asserted) pass, Delta_b, Delta_c
       for mover|tent, mover|sector, mover|sweep;
  C82  20 of #82's run stands (su82, 500010 + 60 j): E6 and H6 give #82's stands82.json (blob b48c5388...) E6, H6;
  C78  20 of #78's run stands (sx78, 400000 + 150 j): E4L and E6 give six78.cal_job's (#78's own calibration job,
       run live) pass, nw, Delta_b, Delta_c at three and five windows.
  C runs first, capped at 8 minutes from process start; it is the shared baseline of every arm, so a failure or a
  cut STOPS the run before any block. (3) asserted on every stand: KS subset of KF; KF minimum <= KS minimum; the pass
  test equals mixed74.ps_pass at 0.01. (4) on every 20th stand: this file's fit and route tables equal
  uneven82.scoreU's for every arm, population and blur, bit for bit, and mergedU's S_a equals this file's KF minimum
  over drawings at sigma 0.01. A failed assertion or identity stops the run before any table.

ORDER, BUDGET, STOPS. Planning (keys pp89) ran before predictions.md. In the run: gate 1, gate C, block A, block B
(keys rp89; block A 1000000-1000399, block B 1000400-1000799: 800 stands; N 10: 80 groups, N 20: 40, N 40: 20).
ONE JOB PER STAND builds every arm, both populations, every blur and all three truths, so no arm, framing,
population or blur survives a cut another does not. One process with at most 4 workers owns the budget: dispatch
stops at 34 minutes from process start and the process at 40. A cut in C: STOP, nothing runs. A cut in block A:
INCOMPLETE, no rate is computed. A cut in block B: block B is dropped whole, every table is on block A, and V4 at
N 40 is not interpreted (10 groups, below V4's floor of 15; declared). The cap reached in the tallies: INCOMPLETE,
nothing interpreted. Timing cannot select evidence: the shared baseline C blocks every later stage, a job holds every arm,
and a block is kept or dropped whole.

Usage (from an EMPTY working directory, with -I):
  /usr/bin/python3 -I -u rate89.py plan  [CACHE] [WORKERS]   # keys pp89 (400 stands) + noise-free; plan89.json in cwd
                                                              # (planning ran before the post-planning edits listed in
                                                              # predictions.md; its common population had both blurs)
  /usr/bin/python3 -I -u rate89.py smoke [CACHE] [WORKERS]   # keys sk89; self-tests, gate C on 4 stands each, timing
  /usr/bin/python3 -I -u rate89.py run   [CACHE] [WORKERS]   # keys rp89; results89.json, stands89.json beside this file
  RATE89_WIRING=1 ... run   # wiring test of the run path only: keys sw89 (80 stands); outputs in the working directory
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
from array import array

T_START = time.time()
sys.dont_write_bytecode = True
HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, "..", "..", ".."))
COUNTED = os.path.join(ROOT, "records", "runs", "20261028-counted-calendars")
sys.path.insert(0, COUNTED)
import counted87 as C87  # noqa: E402

U = C87.U
S6, S, M, P, O, T, lik, D, V = U.S6, U.S, U.M, U.P, U.O, U.T, U.lik, U.D, U.V
KS, NK, DT = T.KS, len(T.KS), T.DT
KF, NF, TIMES_F = S.KF, S.NF, S.TIMES_F
KS_IN_KF = tuple(KF.index(k) for k in KS)
KP_IDX = tuple(range(0, NF, 2))                      # 2^(i/16), 177 points; KS is inside it
NP = len(KP_IDX)
KP = tuple(KF[m] for m in KP_IDX)
assert KS_IN_KF == tuple(range(0, NF, 8)) and all(m % 2 == 0 for m in KS_IN_KF) and NF == 353 and NP == 177
DEFAULT_CACHE, CACHE_BLOB = P.DEFAULT_CACHE, P.CACHE_BLOB
PREDICTIONS = os.path.join(HERE, "predictions.md")
STANDS87 = os.path.join(COUNTED, "stands87.json")
STANDS82 = C87.STANDS82
STANDS82_BLOB = C87.STANDS82_BLOB
STANDS87_BLOB = "6cd562c366e5ec26726a4b08c4e30b389bce5ec4"

WIRING = os.environ.get("RATE89_WIRING") == "1"
PREFIX = "sw89" if WIRING else "rp89"
BLOCKS = ((1400000, 1400040), (1400040, 1400080)) if WIRING else ((1000000, 1000400), (1000400, 1000800))
PLAN_PREFIX, PLAN_RANGE = "pp89", (1100000, 1100400)
SMOKE_PREFIX, SMOKE_RANGE = "sk89", (1200000, 1200008)
SELFTEST_KEY = ("st89", 1500000)
C87_PREFIX, C87_STANDS = "cc87", tuple(600000 + 48 * j for j in range(20))
C82_PREFIX, C82_STANDS = "su82", tuple(500010 + 60 * j for j in range(20))
C78_PREFIX, C78_STANDS = "sx78", tuple(400000 + 150 * j for j in range(20))
C_CAP = 8 * 60.0
DISPATCH_CAP = 34 * 60.0
WALL_CAP = 40 * 60.0
CHECK_EVERY = 20
COMMON_BLOCK = 40

SIGMAS = (0.01, 0.03)
SCS = {0.01: M.SC, 0.03: 1.25 * 0.03}
assert SCS[0.01] == 1.25 * 0.01
POPS = ("spread", "common")
POP_SIGMAS = {"spread": (0.01, 0.03), "common": (0.01,)}   # the common population at 0.01 only (budget; declared)
EST1 = ("KS", "KF", "KN", "RT")                      # N 1
ESTG = ("KS", "KF", "KN", "RT", "PL")                # groups
NS_G = (10, 20, 40)
LN10, LN25 = math.log(1.10), math.log(1.25)
TOL = {"10%": LN10, "25%": LN25}
SHARE_PIN = 0.90
MIN_STANDS_V1 = 50
MIN_GROUPS_V4 = 15
MIN_NAMED_V3 = 10
V3_SLACK = 0.05
MIN_POOL = 3

# ---- calendars and framings (declared; predictions.md §1.2) ---------------------------------------------------------
EVEN_DAYS = 7          # the stand-in: one even interval at pace 1 is called one week (reporting only)
ARMS = {
    #       calendar  framing   r_w                                         days (reporting)        run days, span
    "E4L": ("E4", "look", (1.0, 1.0, 1.0), (7, 7, 7), (21, 3.0)),
    "E4W": ("E4", "writer", tuple(5.0 * g / 3.0 for g in (1, 1, 1)), (7, 7, 7), (21, 5.0)),
    "E5L": ("E5", "look", (1.0, 1.0, 1.0, 1.0), (7, 7, 7, 7), (28, 4.0)),
    "E5W": ("E5", "writer", tuple(5.0 * g / 4.0 for g in (1, 1, 1, 1)), (7, 7, 7, 7), (28, 5.0)),
    "E6": ("E6", "both", (1.0,) * 5, (7,) * 5, (35, 5.0)),
    "H6": ("H6", "both", U.RS["H"], (15, 16, 4, 1, 3), (39, 5.0)),
    "B5L": ("B5", "look", C87.RS["B5"], (1, 3, 3, 1), (8, 4.0)),
    "B5W": ("B5", "writer", U.RS["M"][1:], (1, 3, 3, 1), (90, 5.0)),
    "T50L": ("T50", "look", C87.RS["T50"], (1, 2, 1), (4, 3.0)),
    "T50W": ("T50", "writer", tuple(5.0 * g / 4.0 for g in (1, 2, 1)), (7, 14, 7), (28, 5.0)),
    "T50H": ("T50", "writer", tuple(5.0 * g / 32.0 for g in (1, 2, 1)), (1, 2, 1), (32, 5.0)),
    "T57L": ("T57", "look", C87.RS["T57"], (107, 1, 81), (189, 3.0)),
    "T57W": ("T57", "writer", tuple(5.0 * g / 189.0 for g in (107, 1, 81)), (107, 1, 81), (189, 5.0)),
}
ARM_ORDER = tuple(ARMS)
CALENDARS = ("E4", "E5", "E6", "H6", "B5", "T50", "T57")
REAL = ("H6", "B5", "T50", "T57")
CAL_ARMS = {c: tuple(a for a in ARM_ORDER if ARMS[a][0] == c) for c in CALENDARS}
LOOK_ARMS = ("E4L", "E5L", "E6", "H6", "B5L", "T50L", "T57L")
WRITER_ARMS = ("E4W", "E5W", "E6", "H6", "B5W", "T50W", "T50H", "T57W")
RS = {a: v[2] for a, v in ARMS.items()}
TAUS = {a: U.taus_of(RS[a]) for a in ARM_ORDER}
NWIN = {a: len(RS[a]) for a in ARM_ORDER}
for _a in ARM_ORDER:
    assert len(ARMS[_a][3]) == NWIN[_a]
assert RS["E6"] == U.RS["E"] and RS["H6"] == U.RS["H"] and RS["B5L"] == C87.RS["B5"] and RS["E4L"] == C87.RS["E4"]
assert RS["E5L"] == C87.RS["E5"] and RS["T50L"] == C87.RS["T50"] and RS["T57L"] == C87.RS["T57"]
C87_ARMS = {"E4L": "E4", "E5L": "E5", "E6": "E6", "B5L": "B5", "T50L": "T50", "T57L": "T57"}


def span_of(a):
    return sum(RS[a])


def per_week(a):
    """Intervals of rule time per week at pace 1 that the framing assumes (reporting; the stand-in week)."""
    days = float(sum(ARMS[a][3]))
    return span_of(a) * 7.0 / days


def common_pace(prefix, i):
    return 2.0 ** random.Random(f"{prefix}|cpace|{i // COMMON_BLOCK}").uniform(-1.0, 1.0)


# ---- one stand: records, tables, compact per-stand records ----------------------------------------------------------
# compact record layout (array of doubles), one per (arm, population, blur, truth):
R_PASS, R_NW, R_H0, R_M, R_SSE, R_SIGNS, R_ROUTES, R_BEST, R_FKS, R_FKF, R_FKN, R_JKS, R_MKF, R_PLAT, R_PACE = \
    0, 1, 2, 3, 4, 5, 10, 13, 14, 17, 20, 23, 26, 29, 32
R_LEN = 33
NAN = float("nan")


def score_one(recs, rs, sr, pace_true):
    """Every hypothesis Y and window w: the KS and KF misfit tables (one integration, places_pathU), the misfit at
    the true pace, the route distance. Returns (rec for stand_statsU, gs, gf, gk)."""
    n = len(rs)
    fit, route, gs_all, gf_all, gk_all = [], [], [], [], []
    for x in D:
        gs, gf, gk, rr = [], [], [], []
        for w in range(n):
            pl, path, th = U.places_pathU(recs[w], x, rs[w])
            e = recs[w + 1]
            gs.append([math.dist(e, p) ** 2 for p in pl])
            gf.append([math.dist(e, p) ** 2 for p in S.positions(path, th, [t * rs[w] for t in TIMES_F])])
            gk.append(math.dist(e, S.positions(path, th, [DT * pace_true * rs[w]])[0]) ** 2)
            rr.append(lik.route_distance(T._M, recs[w], e, x, sr) ** 2)
            if [gf[-1][m] for m in KS_IN_KF] != gs[-1]:
                raise AssertionError("gate 3: v2.1's grid is not a bit-for-bit subset of the refined grid")
        f = {}
        for mask in P.MASKS[n]:                       # uneven82.scoreU's own expression (gate 4 checks it)
            ws = [w for w in range(n) if mask >> w & 1]
            f[mask] = min(sum(gs[w][k] for w in ws) for k in range(NK))
        fit.append(f)
        route.append(rr)
        gs_all.append(gs)
        gf_all.append(gf)
        gk_all.append(gk)
    lik._MEMO.clear()
    return {"looks": recs, "fit": fit, "route": route}, gs_all, gf_all, gk_all


def passes(st, n, sc):
    """pilot64.decide_batch's per-stand PS test (zone, kept windows, M, G1, G2) at check blur sc."""
    if st["h0"] < P.Z_H or st["nw"] == 0:
        return False
    if st["m"] <= P.chi2_99(2):
        return False
    if st["sse"] <= P.chi2_99(2 * (n + 1) - 4):
        return False
    return st["best"] / (6.0 * st["nw"]) / (sc * sc) < st["sse"] / (2 * (n + 1) - 4)


def first_min(v):
    b = min(v)
    return v.index(b), b


def stand_arm(prefix, i, a, pop, extra=False):
    """One arm and population of stand i: both blurs, three truths. Returns {(sigma, truth): (record bytes,
    table bytes or None)}, plus the scoreU-format recs when extra (gates)."""
    rs, taus, n = RS[a], TAUS[a], NWIN[a]
    _, _, _, pace_i, _ = P.stand_start(prefix, "D", i)
    if pop == "spread":
        pace = pace_i
        g = U.genU(prefix, i, rs)
    else:
        pace = common_pace(prefix, i)
        g = U.genU(prefix, i, tuple(r * pace / pace_i for r in rs))
    out, ext = {}, {}
    for sg in POP_SIGMAS[pop]:
        sc = SCS[sg]
        sr = P.sigma_look(sg, "gauss")
        for x in D:
            recs = P.blurred(g["recs"][x][: n + 1], prefix, "D", i, sg, "gauss")
            rec, gs, gf, gk = score_one(recs, rs, sr, pace)
            st = U.stand_statsU(rec, n, sc, "gauss", taus)
            ok = passes(st, n, sc)
            if sg == 0.01 and ok != M.ps_pass(st, n):
                raise AssertionError("gate 3: the pass test differs from mixed74.ps_pass")
            r = array("d", [NAN] * R_LEN)
            r[R_PASS], r[R_NW], r[R_H0], r[R_M], r[R_SSE] = float(ok), float(st["nw"]), st["h0"], st["m"], st["sse"]
            for w in range(5):
                r[R_SIGNS + w] = float(st["signs"][w]) if w < n else -1.0
            for y in range(3):
                r[R_ROUTES + y] = st["routes"][y]
            r[R_PACE] = pace
            tab = None
            if st["nw"]:
                wins = st["wins"]
                r[R_BEST] = st["best"]
                tabs = []
                for y in range(3):
                    sks = [sum(gs[y][w][k] for w in wins) for k in range(NK)]
                    skf = [sum(gf[y][w][m] for w in wins) for m in range(NF)]
                    jk, vk = first_min(sks)
                    mf, vf = first_min(skf)
                    if vk != st["fits"][y] or vf > vk:
                        raise AssertionError("gate 3: KS minimum differs from v2.1's fit, or KF minimum exceeds it")
                    r[R_FKS + y], r[R_FKF + y], r[R_FKN + y] = vk, vf, sum(gk[y][w] for w in wins)
                    r[R_JKS + y], r[R_MKF + y] = float(jk), float(mf)
                    r[R_PLAT + y] = float(mf == 0 or mf == NF - 1 or skf[mf + 1] == vf)
                    tabs.append([skf[m] for m in KP_IDX])
                if ok:
                    tab = array("d", tabs[0] + tabs[1] + tabs[2]).tobytes()
            out[(sg, x)] = (r.tobytes(), tab)
            if extra:
                ext[(sg, x)] = (recs, rec, st, ok, r)
    return out, ext, g


def stand_job(args):
    """ONE JOB PER STAND: every arm, both populations, both blurs, three truths; the identity check on every 20th."""
    prefix, i = args
    res = {}
    ident = None
    want = i % CHECK_EVERY == 0
    exts = {}
    for a in ARM_ORDER:
        for pop in POPS:
            out, ext, _ = stand_arm(prefix, i, a, pop, extra=want)
            for (sg, x), v in out.items():
                res[(a, pop, sg, x)] = v
            if want:
                exts[(a, pop)] = ext
    if want:
        ident = identity_check(exts)
    lik._MEMO.clear()
    return i, res, ident


def identity_check(exts):
    """Gate 4: this file's fit and route tables against uneven82.scoreU, every arm, population and blur, bit for
    bit; and at 0.01 uneven82.mergedU on this file's record (its own gate-3 assertions run inside it): its pass
    equals this file's, and its S_a (the refined-grid rule fit) equals this file's KF minimum over the drawings."""
    bad, n_checked = [], 0
    for (a, pop), ext in sorted(exts.items()):
        for (sg, x), (recs, rec, st, ok, r) in sorted(ext.items()):
            n_checked += 1
            fit, route = U.scoreU(recs, NWIN[a], P.sigma_look(sg, "gauss"), RS[a])
            if fit != rec["fit"] or route != rec["route"]:
                bad.append(f"{a}|{pop}|{sg}|{x}: scoreU")
            if sg == 0.01:
                s = U.mergedU(rec, RS[a], TAUS[a])
                if s["pass"] != ok:
                    bad.append(f"{a}|{pop}|{sg}|{x}: mergedU pass")
                if st["nw"] and s["S_a"] != min(r[R_FKF + y] for y in range(3)):
                    bad.append(f"{a}|{pop}|{sg}|{x}: S_a")
    lik._MEMO.clear()
    return {"bad": bad, "checked": n_checked}


# ---- gate C: the controls on earlier runs' own keys -----------------------------------------------------------------

def c_job(args):
    """One control stand. kind c87 / c82 / c78. Returns (kind, i, failures)."""
    kind, i = args
    bad = []
    if kind == "c78":
        _, res78, ident = S6.cal_job((C78_PREFIX, i))
        for a, n in (("E4L", 3), ("E6", 5)):
            _, ext, _ = stand_arm(C78_PREFIX, i, a, "spread", extra=True)
            for x in D:
                recs, rec, st, ok, r = ext[(0.01, x)]
                s = U.mergedU(rec, RS[a], TAUS[a])
                mine = {"pass": s["pass"], "nw": s["nw"], "db": s["db"], "dc": s["dc"]}
                if mine != res78[n][x] or s["pass"] != ok:
                    bad.append(f"{a} mover|{x}: {mine} != six78.cal_job {res78[n][x]}")
        if ident is not None and not ident["gen"]:
            bad.append("six78.cal_job identity")
    else:
        ref = REF[kind][str(i)]
        arms = C87_ARMS if kind == "c87" else {"E6": "E6", "H6": "H6"}
        prefix = C87_PREFIX if kind == "c87" else C82_PREFIX
        for a, c in arms.items():
            _, ext, _ = stand_arm(prefix, i, a, "spread", extra=True)
            for x in D:
                recs, rec, st, ok, r = ext[(0.01, x)]
                s = U.mergedU(rec, RS[a], TAUS[a])
                mine = [s["pass"], s["db"], s["dc"]]
                if mine != ref[c]["mover|" + x] or s["pass"] != ok:
                    bad.append(f"{a} mover|{x}: {mine} != {kind} {ref[c]['mover|' + x]}")
    lik._MEMO.clear()
    return kind, i, bad


REF = {}


def _load_refs():
    REF["c87"] = json.load(open(STANDS87))
    REF["c82"] = json.load(open(STANDS82))


def run_c(pool, sample, cap):
    jobs = [("c87", i) for i in C87_STANDS[:sample]] + [("c82", i) for i in C82_STANDS[:sample]] + \
           [("c78", i) for i in C78_STANDS[:sample]]
    rows, cut = [], False
    for row in pool.imap(c_job, jobs, chunksize=1):
        rows.append(row)
        if cap is not None and time.time() - T_START >= cap:
            cut = True
            break
    fails = [(k, i, b) for k, i, b in rows if b]
    ok = (not cut) and len(rows) == len(jobs) and not fails
    return {"stands": len(rows), "of": len(jobs), "cut": cut, "pass": ok, "failures": fails[:20],
            "per_kind": {k: sum(1 for r in rows if r[0] == k) for k in ("c87", "c82", "c78")}}


# ---- verdict functions (frozen; self-tested on adversarial tables) --------------------------------------------------

def v1(by_truth, tol, min_n=MIN_STANDS_V1, key=None):
    """by_truth: {truth: {"n": count, "in10": share, "in25": share}}. PINNED iff every truth has >= min_n stands and
    a share within tol of at least 90%."""
    key = key or ("in10" if tol == "10%" else "in25")
    if any(by_truth.get(x, {}).get("n", 0) < min_n for x in D):
        return "UNDECIDABLE"
    return "PINNED" if all(by_truth[x][key] >= SHARE_PIN for x in D) else "NOT PINNED"


def v2(pairs, min_n=MIN_STANDS_V1):
    """pairs: {"X>Y": {"n": count, "med_abs": median |ln(k_Y / k_X)|}} for the six ordered pairs."""
    if len(pairs) != 6 or any(p["n"] < min_n for p in pairs.values()):
        return "UNDECIDABLE"
    vals = [p["med_abs"] for p in pairs.values()]
    if all(v <= LN10 for v in vals):
        return "drawing-free"
    if any(v > LN25 for v in vals):
        return "drawing-dependent"
    return "partly"


def v3(est_by_truth, kn_by_truth, min_named=MIN_NAMED_V3):
    """{truth: (named, wrong)} under the estimator and under the known pace (the same named stands)."""
    if any(est_by_truth[x][0] < min_named for x in D):
        return "UNDECIDABLE"
    for x in D:
        nm, we = est_by_truth[x]
        nk, wk = kn_by_truth[x]
        if nm != nk or we / nm > wk / nk + V3_SLACK + 1e-12:
            return "costs"
    return "costs nothing"


def v4(by_truth, tol):
    return v1(by_truth, tol, min_n=MIN_GROUPS_V4)


def item39(cal_v1, cal_v2, cal_v4):
    """cal_v1[c] / cal_v2[c]: lists of the verdicts of every arm of calendar c (V1 at 25%, V2), at 0.01;
    cal_v4[c]: list per arm of True iff V4(common, 25%) is PINNED at some N <= 40. Returns per-calendar classes and
    the overall reading for queue item 39."""
    cls = {}
    for c in cal_v1:
        pinned = all(v == "PINNED" for v in cal_v1[c])
        free = all(v == "drawing-free" for v in cal_v2[c])
        if pinned and free:
            cls[c] = "M1 measurable from a writer's own essays"
        elif pinned:
            cls[c] = "Md measurable per drawing only"
        elif all(cal_v4[c]) and free:
            cls[c] = "MP pooled only (assumes a shared pace)"
        elif all(cal_v4[c]):
            cls[c] = "MPd pooled only (assumes a shared pace) and per drawing only"
        else:
            cls[c] = "not measurable"
    real = [cls[c] for c in REAL if c in cls]
    m1 = sum(1 for v in real if v.startswith("M1"))
    if real and m1 == len(real):
        overall = "SUPPORTED"
    elif m1:
        overall = "PARTLY"
    else:
        why = sorted(set(v.split(" ")[0] for v in real))
        overall = "NOT SUPPORTED (" + ", ".join(why) + ")"
    return cls, overall


def selftests():
    out, ok = [], True

    def chk(name, got, want):
        nonlocal ok
        good = got == want
        ok = ok and good
        out.append(f"  self-test: {name}: {got} (required {want}){'' if good else '  FAILED'}")

    full = {"n": 400, "in10": 1.0, "in25": 1.0}
    half = {"n": 400, "in10": 0.5, "in25": 0.5}
    chk("V1 perfect under the tent and the sweep, half under the sector", v1({"tent": full, "sector": half,
                                                                            "sweep": full}, "25%"), "NOT PINNED")
    chk("V1 perfect under every drawing", v1({x: full for x in D}, "25%"), "PINNED")
    chk("V1 one drawing with 49 passing stands", v1({"tent": full, "sector": full, "sweep": dict(full, n=49)}, "25%"),
        "UNDECIDABLE")
    chk("V1 within 25% but not 10%", v1({x: {"n": 400, "in10": 0.6, "in25": 0.95} for x in D}, "10%"), "NOT PINNED")
    pr = {f"{x}>{y}": {"n": 400, "med_abs": 0.0} for x in D for y in D if y != x}
    chk("V2 every pair equal", v2(pr), "drawing-free")
    chk("V2 one pair off by a factor 1.65", v2(dict(pr, **{"tent>sweep": {"n": 400, "med_abs": 0.5}})),
        "drawing-dependent")
    chk("V2 one pair at 15%", v2(dict(pr, **{"tent>sweep": {"n": 400, "med_abs": math.log(1.15)}})), "partly")
    kn = {x: (100, 5) for x in D}
    chk("V3 one truth 10 points worse", v3({"tent": (100, 5), "sector": (100, 15), "sweep": (100, 5)}, kn), "costs")
    chk("V3 every truth within 5 points", v3({x: (100, 10) for x in D}, kn), "costs nothing")
    chk("V3 nine named under one truth", v3({"tent": (9, 0), "sector": (100, 5), "sweep": (100, 5)}, kn),
        "UNDECIDABLE")
    g = {"n": 40, "in10": 1.0, "in25": 1.0}
    chk("V4 two truths pinned, one at 80%", v4({"tent": g, "sector": g, "sweep": dict(g, in25=0.8)}, "25%"),
        "NOT PINNED")
    chk("V4 14 groups under one truth", v4({"tent": g, "sector": g, "sweep": dict(g, n=14)}, "25%"), "UNDECIDABLE")
    chk("V4 15 groups under every truth, all within", v4({x: dict(g, n=15) for x in D}, "25%"), "PINNED")
    cal1 = {c: ["PINNED"] for c in REAL}
    cal2 = {c: ["drawing-free"] for c in REAL}
    cal4 = {c: [True] for c in REAL}
    chk("item 39: every real calendar measurable", item39(cal1, cal2, cal4)[1], "SUPPORTED")
    chk("item 39: pinned only under one framing of the burst",
        item39(dict(cal1, B5=["PINNED", "NOT PINNED"]), dict(cal2, B5=["drawing-free"] * 2), cal4)[0]["B5"],
        "MP pooled only (assumes a shared pace)")
    chk("item 39: pooled only, and drawing-dependent",
        item39(dict(cal1, B5=["PINNED", "UNDECIDABLE"]), dict(cal2, B5=["drawing-dependent"] * 2), cal4)[0]["B5"],
        "MPd pooled only (assumes a shared pace) and per drawing only")
    chk("item 39: pinned everywhere but drawing-dependent everywhere",
        item39(cal1, {c: ["drawing-dependent"] for c in REAL}, cal4)[1], "NOT SUPPORTED (Md)")
    chk("item 39: perfect under the sweep only (V1 fails per truth)",
        item39({c: [v1({"tent": half, "sector": half, "sweep": full}, "25%")] for c in REAL}, cal2,
               {c: [False] for c in REAL})[1], "NOT SUPPORTED (not)")
    st, st_ok = P.rule_selftest()
    out.extend(st)
    ok = ok and st_ok
    # equations alone: only ratios matter for the fit (c = 2 shifts the refined table by 32 grid points)
    prefix, i = SELFTEST_KEY
    g0 = U.genU(prefix, i, RS["E4L"])
    recs = P.blurred(g0["recs"]["tent"][:4], prefix, "D", i, 0.01, "gauss")
    worst = 0.0
    for x in D:
        for w in range(3):
            _, path, th = U.places_pathU(recs[w], x, 1.0)
            _, path2, th2 = U.places_pathU(recs[w], x, 2.0)
            e = recs[w + 1]
            t1 = [math.dist(e, p) ** 2 for p in S.positions(path, th, [t * 1.0 for t in TIMES_F])]
            t2 = [math.dist(e, p) ** 2 for p in S.positions(path2, th2, [t * 2.0 for t in TIMES_F])]
            worst = max(worst, max(abs(t2[m] - t1[m + 32]) for m in range(NF - 32)))
    lik._MEMO.clear()
    chk("only ratios matter: the KF table at 2 r_w is the table at r_w shifted 32 points (max diff <= 1e-12)",
        worst <= 1e-12, True)
    out.append(f"    (max difference {worst:.3g})")
    chk("KS is the subset of KF at every 8th point; KP every 2nd", (KS_IN_KF[0], KS_IN_KF[-1], KP[0], KP[-1]),
        (0, NF - 1, KF[0], KF[-1]))
    return out, ok


# ---- tallies --------------------------------------------------------------------------------------------------------

def unpack(b):
    r = array("d")
    r.frombytes(b)
    return r


def qtile(v, p):
    """Linear interpolation between order statistics (v sorted)."""
    n = len(v)
    h = (n - 1) * p
    lo = int(math.floor(h))
    hi = min(lo + 1, n - 1)
    return v[lo] + (h - lo) * (v[hi] - v[lo])


def summ(vals):
    n = len(vals)
    if not n:
        return {"n": 0}
    v = sorted(vals)
    return {"n": n, "med": qtile(v, 0.5), "p10": qtile(v, 0.1), "p90": qtile(v, 0.9),
            "in10": sum(1 for x in v if abs(x) <= LN10 + 1e-12) / n, "in25": sum(1 for x in v if abs(x) <= LN25 + 1e-12) / n,
            "mad": qtile(sorted(abs(x - qtile(v, 0.5)) for x in v), 0.5)}


def stats_of(r, n, est):
    f = {"KS": R_FKS, "KF": R_FKF, "KN": R_FKN}[est]
    return {"h0": r[R_H0], "nw": int(r[R_NW]), "m": r[R_M], "sse": r[R_SSE],
            "signs": [int(r[R_SIGNS + w]) for w in range(n)], "fits": [r[f + y] for y in range(3)],
            "routes": [r[R_ROUTES + y] for y in range(3)], "best": r[R_BEST]}


def answer1(r, est, key):
    if est == "RT":
        return P.argmin3([r[R_ROUTES + y] for y in range(3)], key)
    f = {"KS": R_FKS, "KF": R_FKF, "KN": R_FKN}[est]
    return P.argmin3([r[f + y] for y in range(3)], key)


class Store:
    """Per-stand compact records and the pooled tables (summed over passing stands in groups of 10)."""

    def __init__(self, base):
        self.base = base
        self.rec = {}            # i -> {(arm, pop, sigma, truth): record bytes}
        self.bs = {}             # (arm, pop, sigma, truth) -> {block10: array(3 x NP)}
        self.bn = {}             # (arm, pop, sigma, truth) -> {block10: passing count}

    def add(self, i, res):
        b10 = (i - self.base) // 10
        self.rec[i] = {k: v[0] for k, v in res.items()}
        for k, (_, tab) in res.items():
            if tab is None:
                continue
            t = unpack(tab)
            d = self.bs.setdefault(k, {})
            if b10 not in d:
                d[b10] = array("d", [0.0] * (3 * NP))
                self.bn.setdefault(k, {})[b10] = 0
            acc = d[b10]
            for j in range(3 * NP):
                acc[j] += t[j]
            self.bn[k][b10] += 1

    def drop_from(self, i0):
        for i in [i for i in self.rec if i >= i0]:
            del self.rec[i]
        b0 = (i0 - self.base) // 10
        for k in self.bs:
            for b in [b for b in self.bs[k] if b >= b0]:
                del self.bs[k][b]
                del self.bn[k][b]

    def pooled(self, k, b10s):
        """Summed table (3 x NP) and passing count over the given groups-of-10."""
        tot = [0.0] * (3 * NP)
        cnt = 0
        d, dn = self.bs.get(k, {}), self.bn.get(k, {})
        for b in b10s:
            if b in d:
                acc = d[b]
                for j in range(3 * NP):
                    tot[j] += acc[j]
                cnt += dn[b]
        return tot, cnt


def tally(store, stands, prefix, deadline=None):
    """Every tally of predictions.md §1.4. stands: sorted list of complete stands (whole blocks)."""
    out = {"t1": {}, "t2": {}, "t2named": {}, "t3": {}, "t4": {}, "t4writer": {}, "t4wrong": {}, "plateau_pool": {}}
    lnK = {"KS": [math.log(k) for k in KS], "KF": [math.log(k) for k in KF]}
    lnP = [math.log(k) for k in KP]
    for a in ARM_ORDER:
        n = NWIN[a]
        for pop in POPS:
            for sg in POP_SIGMAS[pop]:
                sc = SCS[sg]
                if deadline is not None and time.time() - T_START >= deadline:
                    return out, True
                t3 = {est: {x: [0, 0] for x in D} for est in EST1}
                for xi, x in enumerate(D):
                    k = (a, pop, sg, x)
                    R = [unpack(store.rec[i][k]) for i in stands]
                    # (1), (2), (3) at N 1
                    v = {("KS", "pass"): [], ("KF", "pass"): [], ("KF", "kept"): [], ("KS", "kept"): []}
                    plat = [0, 0]
                    wrong = {y: [] for y in D if y != x}
                    named = []
                    for i, r in zip(stands, R):
                        if r[R_NW] < 1:
                            continue
                        lp = math.log(r[R_PACE])
                        ek = lnK["KS"][int(r[R_JKS + xi])] - lp
                        ef = lnK["KF"][int(r[R_MKF + xi])] - lp
                        v[("KS", "kept")].append(ek)
                        v[("KF", "kept")].append(ef)
                        if r[R_PASS] != 1.0:
                            continue
                        v[("KS", "pass")].append(ek)
                        v[("KF", "pass")].append(ef)
                        plat[0] += 1
                        plat[1] += int(r[R_PLAT + xi])
                        for yi, y in enumerate(D):
                            if y != x:
                                wrong[y].append(lnK["KF"][int(r[R_MKF + yi])] - lnK["KF"][int(r[R_MKF + xi])])
                        yn = answer1(r, "KF", f"{prefix}|tie1|{a}|{pop}|{sg!r}|KF|{i}")
                        named.append(lnK["KF"][int(r[R_MKF + yn])] - lp)
                        for est in EST1:
                            t3[est][x][0] += 1
                            t3[est][x][1] += answer1(r, est, f"{prefix}|tie1|{a}|{pop}|{sg!r}|{est}|{i}") != xi
                    for (est, sub), vals in v.items():
                        out["t1"][f"{a}|{pop}|{sg}|{est}|{sub}|{x}"] = summ(vals)
                    out["t1"][f"{a}|{pop}|{sg}|KF|pass|{x}"]["plateau"] = plat[1] / plat[0] if plat[0] else None
                    for y, vals in wrong.items():
                        s_ = summ(vals)
                        if vals:
                            s_["med_abs"] = qtile(sorted(abs(z) for z in vals), 0.5)
                            s_["out10"] = sum(1 for z in vals if abs(z) > LN10 + 1e-12) / len(vals)
                            s_["out25"] = sum(1 for z in vals if abs(z) > LN25 + 1e-12) / len(vals)
                        out["t2"][f"{a}|{pop}|{sg}|{x}>{y}"] = s_
                    out["t2named"][f"{a}|{pop}|{sg}|{x}"] = summ(named)
                    # (3) groups, (4) pooled pace
                    sts = {est: [stats_of(r, n, est) for r in R] for est in ("KS", "KF", "KN")}
                    for N in NS_G:
                        nb = len(stands) // N
                        t3g = {est: [0, 0] for est in ESTG}
                        reasons = {}
                        pool_x, pool_writer, pplat, cnts = [], [], [0, 0], []
                        pool_w = {y: [] for y in D if y != x}
                        for t in range(nb):
                            lo, hi = t * N, (t + 1) * N
                            grp = stands[lo:hi]
                            key = f"{prefix}|tie|{a}|{pop}|{sg!r}|{{}}|{N}|{t}"
                            b10s = sorted(set((i - store.base) // 10 for i in grp))
                            tot, cnt = store.pooled(k, b10s)
                            passing = [r for r in R[lo:hi] if r[R_PASS] == 1.0]
                            if cnt != len(passing):
                                raise AssertionError("pooled tables and passing records disagree")
                            cnts.append(cnt)
                            res_g = {est: P.decide_batch(sts[est][lo:hi], n, sc, "gauss", "PS", "all", N,
                                                         key.format(est)) for est in ("KS", "KF", "KN")}
                            oc = res_g["KS"][0]
                            if any(res_g[e][0] != oc for e in ("KF", "KN")):
                                raise AssertionError("estimators named different groups")
                            reasons[oc] = reasons.get(oc, 0) + 1
                            if oc == "named":
                                if res_g["KS"][3]["used"] != cnt:
                                    raise AssertionError("decide_batch's stands are not the passing stands")
                                ans = {e: res_g[e][1] for e in ("KS", "KF", "KN")}
                                ans["RT"] = res_g["KS"][2]
                                mins = [min(tot[y * NP:(y + 1) * NP]) for y in range(3)]
                                ans["PL"] = P.argmin3(mins, key.format("PL") + "|timed")
                                for est in ESTG:
                                    t3g[est][0] += 1
                                    t3g[est][1] += ans[est] != xi
                            if cnt >= MIN_POOL:
                                js = []
                                for y in range(3):
                                    seg = tot[y * NP:(y + 1) * NP]
                                    js.append(seg.index(min(seg)))
                                if pop == "common":
                                    paces = set(r[R_PACE] for r in passing)
                                    if len(paces) != 1:
                                        raise AssertionError("a common-pace group holds two paces")
                                    target = math.log(paces.pop())
                                else:
                                    target = sum(math.log(r[R_PACE]) for r in passing) / cnt
                                pool_x.append(lnP[js[xi]] - target)
                                seg = tot[xi * NP:(xi + 1) * NP]
                                j = js[xi]
                                pplat[0] += 1
                                pplat[1] += int(j == 0 or j == NP - 1 or seg[j + 1] == seg[j])
                                for yi, y in enumerate(D):
                                    if y != x:
                                        pool_w[y].append(lnP[js[yi]] - lnP[js[xi]])
                                if pop == "spread":
                                    pool_writer.extend(lnP[js[xi]] - math.log(r[R_PACE]) for r in passing)
                        for est in ESTG:
                            out["t3"].setdefault(f"{a}|{pop}|{sg}|{est}|{N}", {})[x] = list(t3g[est])
                        out["t3"].setdefault(f"{a}|{pop}|{sg}|reasons|{N}", {})[x] = reasons
                        s_ = summ(pool_x)
                        s_["kbar"] = sum(cnts) / len(cnts) if cnts else None
                        out["t4"][f"{a}|{pop}|{sg}|{N}|{x}"] = s_
                        out["plateau_pool"][f"{a}|{pop}|{sg}|{N}|{x}"] = pplat[1] / pplat[0] if pplat[0] else None
                        for y, vals in pool_w.items():
                            s2 = summ(vals)
                            if vals:
                                s2["med_abs"] = qtile(sorted(abs(z) for z in vals), 0.5)
                            out["t4wrong"][f"{a}|{pop}|{sg}|{N}|{x}>{y}"] = s2
                        if pop == "spread":
                            out["t4writer"][f"{a}|{pop}|{sg}|{N}|{x}"] = summ(pool_writer)
                for est in EST1:
                    out["t3"][f"{a}|{pop}|{sg}|{est}|1"] = {x: list(t3[est][x]) for x in D}
    return out, False


def verdicts(tab, both_blocks):
    ver = {"V1": {}, "V1n": {}, "V2": {}, "V3": {}, "V4": {}, "V5": {}}
    for a in ARM_ORDER:
        for pop in POPS:
            for sg in POP_SIGMAS[pop]:
                t1 = {x: tab["t1"][f"{a}|{pop}|{sg}|KF|pass|{x}"] for x in D}
                t1n = {x: tab["t2named"][f"{a}|{pop}|{sg}|{x}"] for x in D}
                for tol in TOL:
                    ver["V1"][f"{a}|{pop}|{sg}|{tol}"] = v1(t1, tol)
                    ver["V1n"][f"{a}|{pop}|{sg}|{tol}"] = v1(t1n, tol)
                pairs = {f"{x}>{y}": {"n": tab["t2"][f"{a}|{pop}|{sg}|{x}>{y}"]["n"],
                                      "med_abs": tab["t2"][f"{a}|{pop}|{sg}|{x}>{y}"].get("med_abs", 0.0)}
                         for x in D for y in D if y != x}
                ver["V2"][f"{a}|{pop}|{sg}"] = v2(pairs)
                for N in (1,) + NS_G:
                    kn = {x: tuple(tab["t3"][f"{a}|{pop}|{sg}|KN|{N}"][x]) for x in D}
                    for est in ("KS", "KF") + (("PL",) if N > 1 else ()):
                        e = {x: tuple(tab["t3"][f"{a}|{pop}|{sg}|{est}|{N}"][x]) for x in D}
                        ver["V3"][f"{a}|{pop}|{sg}|{est}|{N}"] = v3(e, kn)
                for N in NS_G:
                    t4 = {x: tab["t4"][f"{a}|{pop}|{sg}|{N}|{x}"] for x in D}
                    for tol in TOL:
                        verd = v4(t4, tol)
                        if N == 40 and not both_blocks:
                            verd = "NOT INTERPRETED (block A only)"
                        ver["V4"][f"{a}|{pop}|{sg}|{N}|{tol}"] = verd
                # (5) stand counts
                for tol in TOL:
                    lim = TOL[tol]
                    first = None
                    if ver["V1"][f"{a}|{pop}|{sg}|{tol}"] == "PINNED":
                        first = 1
                    else:
                        for N in NS_G:
                            if ver["V4"][f"{a}|{pop}|{sg}|{N}|{tol}"] == "PINNED":
                                first = N
                                break
                    ext = {}
                    for x in D:
                        s40 = tab["t4"][f"{a}|{pop}|{sg}|40|{x}"]
                        if not s40.get("n"):
                            ext[x] = None
                            continue
                        b, s = s40["med"], 1.4826 * s40["mad"]
                        s1 = s * math.sqrt(s40["kbar"] or 0.0)
                        if abs(b) >= lim:
                            ext[x] = "bias"
                        else:
                            ext[x] = (1.645 * s1 / (lim - abs(b))) ** 2
                    vals = [v for v in ext.values()]
                    if any(v is None for v in vals):
                        worst = None
                    elif any(v == "bias" for v in vals):
                        worst = "not by pooling: the bias alone exceeds the tolerance"
                    else:
                        worst = max(vals)
                    ver["V5"][f"{a}|{pop}|{sg}|{tol}"] = {"first_pinned_N": first, "extrapolated_K": ext,
                                                          "worst": worst}
    cal_v1 = {c: [ver["V1"][f"{a}|spread|0.01|25%"] for a in CAL_ARMS[c]] for c in CALENDARS}
    cal_v2 = {c: [ver["V2"][f"{a}|spread|0.01"] for a in CAL_ARMS[c]] for c in CALENDARS}
    cal_v4 = {c: [any(ver["V4"][f"{a}|common|0.01|{N}|25%"] == "PINNED" for N in NS_G) for a in CAL_ARMS[c]]
              for c in CALENDARS}
    cls, overall = item39(cal_v1, cal_v2, cal_v4)
    ver["item39"] = {"classes": cls, "overall": overall}
    return ver


# ---- noise-free planning quantities (mode plan only; computed before predictions.md) -------------------------------

def nf_job(args):
    """Noise-free looks of stand i, spread population, every arm: displacement per window (height-departure plane),
    landed by the last look, and the refined-grid pace under each drawing over ALL windows (no checks)."""
    prefix, i = args
    out = {}
    for a in ARM_ORDER:
        rs, n = RS[a], NWIN[a]
        g = U.genU(prefix, i, rs)
        pace = g["pace"]
        for xi, x in enumerate(D):
            recs0 = [tuple(p) for p in g["recs"][x][: n + 1]]
            disp = [math.dist(P.hd(recs0[w]), P.hd(recs0[w + 1])) for w in range(n)]
            r_, _, h_ = lik.to_rh(recs0[n])
            landed = lik.onto_domain(r_, h_)[2]
            _, gs, gf, gk = score_one(recs0, rs, 0.01, pace)
            lr = []
            for y in range(3):
                skf = [sum(gf[y][w][m] for w in range(n)) for m in range(NF)]
                mf, _ = first_min(skf)
                lr.append(math.log(KF[mf] / pace))
            out[f"{a}|{x}"] = (disp, landed, lr)
    lik._MEMO.clear()
    return i, out


def nf_summary(nf):
    rows = {}
    for a in ARM_ORDER:
        for xi, x in enumerate(D):
            vals = [nf[i][f"{a}|{x}"] for i in sorted(nf)]
            tot = sorted(sum(v[0]) for v in vals)
            first = sorted(v[0][0] for v in vals)
            heur = []
            for v in vals:          # delta heuristic at blur 0.01: 1 / sqrt(sum_w (disp_w / (0.01 sqrt 2))^2)
                q = sum((d / (0.01 * math.sqrt(2.0))) ** 2 for d in v[0])
                heur.append(1.0 / math.sqrt(q) if q > 0 else float("inf"))
            heur.sort()
            right = sorted(v[2][xi] for v in vals)
            row = {"disp_total_med": qtile(tot, 0.5), "disp_first_med": qtile(first, 0.5),
                   "landed": sum(1 for v in vals if v[1]) / len(vals), "right_med": qtile(right, 0.5),
                   "right_in10": sum(1 for z in right if abs(z) <= LN10) / len(right),
                   "heur_sd_med_0.01": qtile(heur, 0.5)}
            for yi, y in enumerate(D):
                if y != x:
                    d_ = sorted(v[2][yi] - v[2][xi] for v in vals)
                    row[f"wrong_{y}_med"] = qtile(d_, 0.5)
                    row[f"wrong_{y}_medabs"] = qtile(sorted(abs(z) for z in d_), 0.5)
            rows[f"{a}|{x}"] = row
    return rows


# ---- printing -------------------------------------------------------------------------------------------------------

def pc(v):
    return "-" if v is None else f"{100.0 * v:.0f}"


def fl(v, f="{:+.2f}"):
    return "-" if v is None else f.format(v)


def print_tables(tab, ver, prefix_label=""):
    P_ = print
    P_("\n(1) RECOVERED PACE, right drawing, refined grid KF, passing stands (spread population): n / median ln(k/pace) "
       "[10th, 90th] / % within 10% / % within 25% / % on a plateau; KS within 25% and KF within 25% over every kept "
       "stand beside")
    for sg in SIGMAS:
        P_(f"  blur {sg}")
        for a in ARM_ORDER:
            cells = []
            for x in D:
                s = tab["t1"][f"{a}|spread|{sg}|KF|pass|{x}"]
                sk = tab["t1"][f"{a}|spread|{sg}|KS|pass|{x}"]
                sa = tab["t1"][f"{a}|spread|{sg}|KF|kept|{x}"]
                if not s.get("n"):
                    cells.append(f"{x}: none")
                    continue
                cells.append(f"{x}: {s['n']} {fl(s['med'])} [{fl(s['p10'])}, {fl(s['p90'])}] {pc(s['in10'])}/{pc(s['in25'])}"
                             f" pl {pc(s.get('plateau'))} (KS {pc(sk['in25'])}; kept {pc(sa['in25'])})")
            P_(f"    {a:5s} V1 10% {ver['V1'][f'{a}|spread|{sg}|10%']:11s} 25% {ver['V1'][f'{a}|spread|{sg}|25%']:11s} "
               f"(named drawing: 25% {ver['V1n'][f'{a}|spread|{sg}|25%']:11s}) | " + " | ".join(cells))
    P_("\n(2) PACE UNDER A WRONG DRAWING against the right one (KF, passing, spread): median ln(k_Y/k_X), median |.|, "
       "% beyond 25%; then the pace under the drawing each stand's own fit names: median ln(k/pace), % within 25%")
    for sg in SIGMAS:
        P_(f"  blur {sg}")
        for a in ARM_ORDER:
            cells = []
            for x in D:
                for y in D:
                    if y == x:
                        continue
                    s = tab["t2"][f"{a}|spread|{sg}|{x}>{y}"]
                    cells.append(f"{x[:3]}>{y[:3]} {fl(s.get('med'))} {fl(s.get('med_abs'), '{:.2f}')} {pc(s.get('out25'))}")
            nm = [tab["t2named"][f"{a}|spread|{sg}|{x}"] for x in D]
            P_(f"    {a:5s} V2 {ver['V2'][f'{a}|spread|{sg}']:17s} | " + "; ".join(cells) + " || named: "
               + "; ".join(f"{fl(s.get('med'))} {pc(s.get('in25'))}" for s in nm))
    P_("\n(3) THE DATED ANSWER: wrong % among named under tent / sector / sweep (named counts), spread population; "
       "estimators KS (v2.1), KF (refined), KN (true pace), RT (route only), PL (one pace per group)")
    for sg in SIGMAS:
        P_(f"  blur {sg}")
        for a in ARM_ORDER:
            for N in (1,) + NS_G:
                cells = []
                for est in (EST1 if N == 1 else ESTG):
                    t = tab["t3"][f"{a}|spread|{sg}|{est}|{N}"]
                    cells.append(f"{est} " + "/".join(pc(t[x][1] / t[x][0]) if t[x][0] else "-" for x in D))
                nmd = tab["t3"][f"{a}|spread|{sg}|KS|{N}"]
                v3s = " ".join(f"{e}:{ver['V3'][f'{a}|spread|{sg}|{e}|{N}'][:8]}" for e in (("KS", "KF") + (("PL",) if N > 1 else ())))
                P_(f"    {a:5s} N {N:2d} named {'/'.join(str(nmd[x][0]) for x in D):14s} " + " | ".join(cells) + f" || V3 {v3s}")
    P_("\n(4) POOLED PACE (one pace per group, KP grid), right drawing: groups / median ln(k_pool/target) / % within 10% "
       "/ % within 25% / plateau %; wrong drawings' median |ln(k_Y/k_X)|; spread: each writer's % within 25% of the "
       "pooled pace")
    for pop in POPS:
        for sg in POP_SIGMAS[pop]:
            P_(f"  {pop}, blur {sg}")
            for a in ARM_ORDER:
                for N in NS_G:
                    cells = []
                    for x in D:
                        s = tab["t4"][f"{a}|{pop}|{sg}|{N}|{x}"]
                        w = [tab["t4wrong"][f"{a}|{pop}|{sg}|{N}|{x}>{y}"].get("med_abs") for y in D if y != x]
                        wr = tab["t4writer"].get(f"{a}|{pop}|{sg}|{N}|{x}", {})
                        cells.append(f"{x[:3]} {s.get('n', 0)} {fl(s.get('med'))} {pc(s.get('in10'))}/{pc(s.get('in25'))} "
                                     f"pl {pc(tab['plateau_pool'][f'{a}|{pop}|{sg}|{N}|{x}'])} wr "
                                     + ",".join(fl(z, '{:.2f}') for z in w)
                                     + (f" wri {pc(wr.get('in25'))}" if pop == "spread" else ""))
                    P_(f"    {a:5s} N {N:2d} V4 10% {ver['V4'][f'{a}|{pop}|{sg}|{N}|10%'][:11]:11s} 25% "
                       f"{ver['V4'][f'{a}|{pop}|{sg}|{N}|25%'][:11]:11s} | " + " | ".join(cells))
    P_("\n(5) STAND COUNTS: the first N in (1, 10, 20, 40) at which the mapping is pinned; else the extrapolated passing "
       "stands K* (worst truth) from N 40")
    for pop in POPS:
        for sg in POP_SIGMAS[pop]:
            P_(f"  {pop}, blur {sg}: " + "; ".join(
                f"{a} " + ", ".join(
                    f"{tol} " + (f"N {ver['V5'][f'{a}|{pop}|{sg}|{tol}']['first_pinned_N']}"
                                 if ver['V5'][f'{a}|{pop}|{sg}|{tol}']['first_pinned_N'] else
                                 (lambda w: "-" if w is None else (w if isinstance(w, str) else ("K* <= 1" if w <= 1 else f"K* {math.ceil(w)}")))(
                                     ver['V5'][f'{a}|{pop}|{sg}|{tol}']['worst']))
                    for tol in TOL) for a in ARM_ORDER))
    P_("\nITEM 39 (blur 0.01; V1 at 25% and V2 per arm, V4 common at 25%):")
    for c in CALENDARS:
        P_(f"  {c:4s} {ver['item39']['classes'][c]}   (arms {', '.join(CAL_ARMS[c])}: V1 "
           + ", ".join(ver['V1'][f'{a}|spread|0.01|25%'] for a in CAL_ARMS[c]) + "; V2 "
           + ", ".join(ver['V2'][f'{a}|spread|0.01'] for a in CAL_ARMS[c]) + ")")
    P_(f"  overall on the four real calendars: {ver['item39']['overall']}")


def compact(store, stands):
    out = {}
    for i in stands:
        o = {}
        for k, b in store.rec[i].items():
            r = unpack(b)
            a, pop, sg, x = k
            o[f"{a}|{pop}|{sg}|{x}"] = [int(r[R_PASS]), int(r[R_NW])] + \
                [(-1 if r[R_NW] < 1 else int(r[R_JKS + y])) for y in range(3)] + \
                [(-1 if r[R_NW] < 1 else int(r[R_MKF + y])) for y in range(3)]
        r0 = unpack(store.rec[i][("E4L", "spread", 0.01, "tent")])
        r1 = unpack(store.rec[i][("E4L", "common", 0.01, "tent")])
        o["pace"], o["common_pace"] = r0[R_PACE], r1[R_PACE]
        out[str(i)] = o
    return out


# ---- provenance -----------------------------------------------------------------------------------------------------

def git(*args):
    return subprocess.run(["git", "-C", ROOT, *args], capture_output=True, text=True).stdout.strip()


def preamble(cache, mode):
    ph = hashlib.sha256(open(PREDICTIONS, "rb").read()).hexdigest() if os.path.exists(PREDICTIONS) else "MISSING"
    pc_ = git("log", "-1", "--format=%H %cI", "--", os.path.relpath(PREDICTIONS, ROOT))
    lines = [f"rate89 (tracker #89) mode {mode}; HEAD {git('rev-parse', 'HEAD')}; predictions.md sha256 {ph}; "
             f"predictions last committed: {pc_ or 'NOT COMMITTED'}; cwd {os.getcwd()}",
             f"interpreter {sys.executable} {'.'.join(map(str, sys.version_info[:3]))} flags isolated={sys.flags.isolated}; "
             f"this file blob {P.blob_id(os.path.abspath(__file__))}"]
    for a in ARM_ORDER:
        lines.append(f"  arm {a:5s} {ARMS[a][0]:4s} framing {ARMS[a][1]:6s} r_w {tuple(round(r, 6) for r in RS[a])} "
                     f"span {span_of(a):.4f} intervals; days {ARMS[a][3]}; assumed intervals per week at pace 1 "
                     f"{per_week(a):.4f} (stand-in, reporting only)")
    inputs = [os.path.join(COUNTED, "counted87.py"), os.path.join(U.HERE, "uneven82.py"), os.path.join(U.SIX, "six78.py"),
              os.path.join(S6.SET76, "settler76.py"), os.path.join(M.HERE, "mixed74.py"),
              os.path.join(M.V2, "pilot64.py"), os.path.join(M.OWN, "own_target_pilot.py"),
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
        ("counted87", "uneven82", "six78", "settler76", "mixed74", "pilot64", "own_target_pilot", "timescale_check",
         "timescale_check_v2", "timescale_check_v3", "timescale_check_v4", "lik", "_load")))
    got = git("hash-object", cache) if os.path.exists(cache) else "MISSING"
    lines.append(f"  sector grid {cache} git hash-object {got}{'' if got == CACHE_BLOB else '  != ' + CACHE_BLOB}")
    b87 = P.blob_id(STANDS87) if os.path.exists(STANDS87) else "MISSING"
    b82 = P.blob_id(STANDS82) if os.path.exists(STANDS82) else "MISSING"
    lines.append(f"  gate C references: stands87.json blob {b87}{'' if b87 == STANDS87_BLOB else '  != ' + STANDS87_BLOB}; "
                 f"stands82.json blob {b82}{'' if b82 == STANDS82_BLOB else '  != ' + STANDS82_BLOB}")
    dirty = git("status", "--porcelain", "--", os.path.relpath(HERE, ROOT), os.path.relpath(COUNTED, ROOT),
                os.path.relpath(U.HERE, ROOT), os.path.relpath(U.SIX, ROOT), os.path.relpath(S6.SET76, ROOT),
                os.path.relpath(M.HERE, ROOT), os.path.relpath(M.V2, ROOT), os.path.relpath(M.OWN, ROOT),
                os.path.relpath(P.SCOPE1, ROOT), "records/runs/20261024-ident-protocol",
                "records/runs/20261023-flow-tent-default", "package/src")
    lines.append("  uncommitted in the inputs and the run folder: " + (dirty.replace("\n", "; ") if dirty else "none"))
    return lines, got == CACHE_BLOB, (b87 == STANDS87_BLOB and b82 == STANDS82_BLOB)


def check_budget(workers, cache):
    if workers > 4:
        raise SystemExit("budget: at most 4 workers (tracker #89)")
    got = git("hash-object", cache) if os.path.exists(cache) else "MISSING"
    assert got == CACHE_BLOB, f"sector grid blob {got} != {CACHE_BLOB}"


def init_worker(cache):
    T._init(cache)
    _load_refs()


# ---- modes --------------------------------------------------------------------------------------------------------------

def collect(pool, prefix, rng_, store, cap=None):
    idents, cut, done = [], None, 0
    jobs = [(prefix, i) for i in range(*rng_)]
    for i, res, ident in pool.imap(stand_job, jobs, chunksize=1):
        store.add(i, res)
        done += 1
        if ident is not None:
            idents.append((i, ident))
        if cap is not None and time.time() - T_START >= cap:
            cut = f"after {done}/{len(jobs)} stands"
            break
    return idents, cut


def start(cache, mode):
    check_budget(4, cache)
    pre, cache_ok, ref_ok = preamble(cache, mode)
    for line in pre:
        print(line, flush=True)
    if not cache_ok:
        raise SystemExit("STOP: sector grid blob differs")
    if not ref_ok:
        raise SystemExit("STOP: a gate C reference file differs from its committed blob")
    T._init(cache)
    _load_refs()
    sl, s_ok = selftests()
    for line in sl:
        print(line, flush=True)
    if not s_ok:
        raise SystemExit("STOP: a self-test failed (gate 1)")
    print("gate 1 (self-tests): PASS", flush=True)
    return pre, sl


def main_plan(cache, workers):
    check_budget(workers, cache)
    pre, sl = start(cache, "plan (keys pp89; before predictions.md)")
    store = Store(PLAN_RANGE[0])
    with mp.Pool(workers, initializer=init_worker, initargs=(cache,)) as pool:
        t0 = time.time()
        nf = dict(pool.imap(nf_job, [(PLAN_PREFIX, i) for i in range(*PLAN_RANGE)], chunksize=2))
        print(f"noise-free planning: {len(nf)} stands, {time.time() - t0:.1f} s", flush=True)
        t0 = time.time()
        idents, _ = collect(pool, PLAN_PREFIX, PLAN_RANGE, store)
        wall = time.time() - t0
        print(f"planning stands {len(store.rec)} (keys {PLAN_PREFIX}), wall {wall:.0f} s "
              f"({wall * workers / len(store.rec):.2f} s per stand per worker)", flush=True)
    bad = [b for _, d in idents for b in d["bad"]]
    print(f"gate 4 on {len(idents)} planning stands: {'PASS' if not bad else 'FAILED ' + json.dumps(bad[:10])}")
    nfs = nf_summary(nf)
    print("\nNOISE-FREE (spread population, every window, no checks): median total and first-window displacement in "
          "the height-departure plane, % landed by the last look, median ln(k/pace) under the right drawing, delta "
          "heuristic sd at 0.01, median ln(k_Y/k_X) and median |.| for the wrong drawings")
    for a in ARM_ORDER:
        print(f"  {a:5s} " + " | ".join(
            f"{x[:3]} {nfs[f'{a}|{x}']['disp_total_med']:.3f} {nfs[f'{a}|{x}']['disp_first_med']:.3f} "
            f"L{pc(nfs[f'{a}|{x}']['landed'])} r{fl(nfs[f'{a}|{x}']['right_med'], '{:+.3f}')} "
            f"h{nfs[f'{a}|{x}']['heur_sd_med_0.01']:.2f} "
            + " ".join(f"{y[:3]}{fl(nfs[f'{a}|{x}'][f'wrong_{y}_med'])}/{fl(nfs[f'{a}|{x}'][f'wrong_{y}_medabs'], '{:.2f}')}"
                       for y in D if y != x) for x in D))
    t0 = time.time()
    stands = sorted(store.rec)
    tab, _ = tally(store, stands, PLAN_PREFIX)
    ver = verdicts(tab, True)
    print(f"tallies {time.time() - t0:.1f} s", flush=True)
    print_tables(tab, ver)
    with open(os.path.join(os.getcwd(), "plan89.json"), "w") as fh:
        json.dump({"tracker": "#89", "preamble": pre, "selftests": sl, "noise_free": nfs, "tallies": tab,
                   "verdicts": ver, "gate4": {"checked": len(idents), "bad": bad}}, fh, indent=1, sort_keys=True,
                  default=str)
    print(f"wall {time.time() - T_START:.1f} s (process)")
    return 0


def main_smoke(cache, workers):
    check_budget(workers, cache)
    pre, sl = start(cache, "smoke (keys sk89)")
    store = Store(SMOKE_RANGE[0])
    with mp.Pool(workers, initializer=init_worker, initargs=(cache,)) as pool:
        t0 = time.time()
        gc = run_c(pool, 4, None)
        print(f"gate C on 4 stands of each control: {json.dumps(gc)} ({time.time() - t0:.1f} s)", flush=True)
        t0 = time.time()
        idents, _ = collect(pool, SMOKE_PREFIX, SMOKE_RANGE, store)
        wall = time.time() - t0
    print(f"smoke stands {len(store.rec)}: {wall:.1f} s wall, {wall * workers / len(store.rec):.2f} s per stand per "
          f"worker (identity stands included: {len(idents)})", flush=True)
    bad = [b for _, d in idents for b in d["bad"]]
    print(f"gate 4: {'PASS' if not bad else 'FAILED ' + json.dumps(bad[:10])} on {len(idents)} stands "
          f"({sum(d['checked'] for _, d in idents)} cells)")
    stands = sorted(store.rec)
    tab, _ = tally(store, stands, SMOKE_PREFIX)
    print(f"tally on {len(stands)} stands ran; process wall {time.time() - T_START:.1f} s")
    return 0


def main_run(cache, workers):
    check_budget(workers, cache)
    pre, sl = start(cache, "run (WIRING TEST, keys sw89)" if WIRING else "run")
    out_dir = os.getcwd() if WIRING else HERE
    out_path = os.path.join(out_dir, "results89-wiring.json" if WIRING else "results89.json")
    results = {"tracker": "#89", "preamble": pre, "selftests": sl,
               "arms": {a: {"calendar": ARMS[a][0], "framing": ARMS[a][1], "rs": RS[a], "span": span_of(a),
                            "days": ARMS[a][3], "per_week_at_pace_1": per_week(a)} for a in ARM_ORDER}}
    store = Store(BLOCKS[0][0])
    idents, blocks_done, cut = [], [], None
    with mp.Pool(workers, initializer=init_worker, initargs=(cache,)) as pool:
        t0 = time.time()
        gc = run_c(pool, 4 if WIRING else 20, C_CAP)
        results["gate_c"] = gc
        print(f"gate C ({gc['stands']} of {gc['of']} stands, {time.time() - t0:.1f} s): #87's E4, E5, E6, B5, T50, T57; "
              f"#82's E6, H6; #78's E4, E6 (six78.cal_job live), honest movers, bit for bit: "
              f"{'PASS' if gc['pass'] else 'FAILED'}" + (f"; failures {json.dumps(gc['failures'][:10])}"
                                                         if gc["failures"] else "") + (" (cut)" if gc["cut"] else ""),
              flush=True)
        if not gc["pass"]:
            results["status"] = "STOPPED: gate C " + ("cut by its cap" if gc["cut"] else "failed")
            json.dump(results, open(out_path, "w"), indent=1, sort_keys=True, default=str)
            print(results["status"])
            return 4
        for bi, (a, b) in enumerate(BLOCKS):
            t1 = time.time()
            idb, c = collect(pool, PREFIX, (a, b), store, cap=DISPATCH_CAP)
            if c:
                cut = f"block {'AB'[bi]} {c}"
                print(f"[cap] dispatch cap reached in {cut}; this block is dropped whole", flush=True)
                store.drop_from(a)
                break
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
        json.dump(results, open(out_path, "w"), indent=1, sort_keys=True, default=str)
        return 5
    bad = [(i, b) for i, d in idents for b in d["bad"]]
    g4 = not bad
    print(f"gate 3 held on every stand; gate 4 (scoreU and mergedU identities) on {len(idents)} stands "
          f"({sum(d['checked'] for _, d in idents)} cells): {'PASS' if g4 else 'FAILED ' + json.dumps(bad[:10])}",
          flush=True)
    results["gate4"] = {"pass": g4, "checked_stands": len(idents), "bad": bad[:20]}
    if not g4:
        results["status"] = "STOPPED: gate 4 (identity) failed"
        json.dump(results, open(out_path, "w"), indent=1, sort_keys=True, default=str)
        print(results["status"])
        return 6
    stands = sorted(store.rec)
    both = len(blocks_done) == len(BLOCKS)
    t2 = time.time()
    tab, tcut = tally(store, stands, PREFIX, deadline=WALL_CAP)
    if tcut:
        results["status"] = "INCOMPLETE: the 40-minute cap was reached during the tallies; nothing is interpreted"
        results["wall_s"] = time.time() - T_START
        json.dump(results, open(out_path, "w"), indent=1, sort_keys=True, default=str)
        print(results["status"])
        return 7
    ver = verdicts(tab, both)
    results.update({"tallies": tab, "verdicts": ver, "stands": len(stands), "tally_s": time.time() - t2,
                    "status": "complete" if both else "complete on block A only; V4 at N 40 is not interpreted",
                    "wall_s": time.time() - T_START})
    with open(out_path, "w") as fh:
        json.dump(results, fh, indent=1, sort_keys=True, default=str)
    with open(os.path.join(out_dir, "stands89-wiring.json" if WIRING else "stands89.json"), "w") as fh:
        json.dump(compact(store, stands), fh, sort_keys=True)
    print(f"stands {len(stands)}; tallies {results['tally_s']:.1f} s; status {results['status']}")
    print_tables(tab, ver)
    print(f"wall {results['wall_s']:.1f} s (process)")
    return 0


if __name__ == "__main__":
    mode = sys.argv[1]
    cache = sys.argv[2] if len(sys.argv) > 2 else DEFAULT_CACHE
    workers = int(sys.argv[3]) if len(sys.argv) > 3 else 4
    if workers > 4:
        raise SystemExit("budget: at most 4 workers (tracker #89)")
    fn = {"plan": main_plan, "run": main_run, "smoke": main_smoke}[mode]
    sys.exit(fn(cache, workers))
