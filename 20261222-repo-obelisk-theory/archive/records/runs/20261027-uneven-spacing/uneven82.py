# SPDX-License-Identifier: MIT
"""Uneven spacing and small groups (tracker #82): #78's six-look settler test when the six dated looks are
unevenly spaced, and #78's arms at groups of 5 and 10. One job per stand builds every spacing arm on the same
writer (start, pace, target depth, random draws and look-by-look noise), so no arm survives a cut another does not.

Run record: records/runs/20261027-uneven-spacing/ (brief.md, predictions.md). Owner quintus-prime.
Synthetic system only (W-030's declared law). Nothing here is adopted; the drawing rule stays unselected (#8).

MACHINERY REUSED UNCHANGED BY IMPORT (blob ids printed): records/runs/20261027-six-looks/six78.py (stand_job,
cal_job, gen6, decel6, tally, stand_table, overall_ext, selftests, the frozen thresholds TAU4_*, TAU6_*, TAU76_*),
and through it settler76.py, mixed74.py, pilot64.py, own_target_pilot.py, #43's timescale_check*.py, #29's lik.py
and the package. The EVEN arm E is six78.stand_job itself, unchanged: it is #78's six-look pipeline.
Run-time settings (declared; no file is edited):
  six78.arms     replaced by a function returning #78's three arms (A4, R4, A6, unchanged) plus this run's
                 spacing arms (E6, H6, M6), so six78.tally and six78.stand_table read them;
  six78.PREFIX   set to this run's prefix, so six78.tally's tie-break keys are this run's, not #78's.
  (six78 itself sets pilot64.MASKS[5] and settler76.NW at run time, as #78 declared.)

FUNCTIONS COPIED WITH ONE DECLARED CHANGE EACH (marked COPY; every one is checked to reproduce its original BIT FOR
BIT when every gap is the even interval, on every 20th run stand and on the 120-stand sample of #78's own keys):
  genU           the package's generate_flow_world loop (as six78.gen6 calls it); CHANGE: window w lasts
                 DT x pace x r_w law units instead of DT x pace.
  places_atU     timescale_check.places_at; CHANGE: the rate grid's times are k x DT x r_w.
  places_pathU   settler76.places_path; CHANGE: the same.
  scoreU         pilot64.score; CHANGE: window w uses places_atU with its own r_w.
  stand_statsU   pilot64.stand_stats; CHANGE: G1's straight constant-speed line is fitted in DATED time tau
                 (tau_k = r_0 + ... + r_{k-1}) instead of look number k. At even spacing tau_k = k exactly.
  settle_statsU  settler76.settle_stats; CHANGES: (a) and (c) read the rule at k x DT x r_w; (b) is the settle in
                 dated time (below). At even spacing (b) IS settler76.settle_fit (dispatched to it).
  _stop_tableU   settler76._stop_table; CHANGE: the stop time is placed on window w's own scaled rate grid.
  chord_worldU   own_target_pilot.chord_world; CHANGE: look k = H + (P0 - H) q^tau_k (q^k at even spacing).
  decelU         six78.decel6; CHANGE: distance travelled by dated time tau is 0.15 (1 - 0.6^tau) along (1, 1)
                 in (axis distance, height); at even spacing it is decel6 itself (dispatched to it).

SPACING ARMS (predictions.md §1.2). Gap patterns are relative ratios; r_w = span x g_w / sum(g), in units of
#78's even interval (DT x pace = 0.25 x pace law units):
  E   1:1:1:1:1                    span 5     #78's even spacing (control)
  H   15:16:4:1:3                  span 5     Hamilton (Publius) on the taxing clause, tracker #81's count
                                              (count-output.txt, clause level, W1): Federalist 12 Nov 27, 21 Dec 12,
                                              30 Dec 28 1787, 31 Jan 1, 32 Jan 2, 34 + 35 Jan 5 1788 (his first six
                                              looks of seven; the seventh, 36 Jan 8, is dropped as #78 keeps first looks)
  M   82:1:3:3:1                   span 5     Madison (Publius) on apportionment, #81's count (clause level, W1):
                                              Federalist 10 Nov 22 1787, 54 Feb 12, 55 Feb 13, 56 Feb 16, 57 Feb 19,
                                              58 Feb 20 1788
  NOT RUN: an arm at the span the real days imply (predictions.md §1.2 says why no days-per-rule-time is
  defensible: the reader fits each writer's rate, so such an arm is a pattern arm with every pace rescaled).
The reader knows the dates: every fit uses the window's own r_w, and the per-writer rate k is fitted on v2.1's grid
as before (it absorbs the writer's pace and any days-per-rule-time). The settle (b) is in dated time: next look
= H + q^r_w (this look - H), q per even interval, fitted by a grid of 241 q values (0, 40 geometric points from
1e-12 to 1e-2.1, 1/200 steps from 0.005 to 1) and a golden-section refinement in the bracket of the best grid
point; H (2 free) by least squares at each q, written as a = (1 - q) H so that q = 1 is the constant-speed drift
in dated time. The settler worlds settle in dated time with the same q per even interval.

ARMS AND THRESHOLDS. Six-look arms read at five windows:
  E6, H6, M6        thresholds recalibrated per spacing arm on the SAME calibration stands (keys cu82, honest
                    movers only; each threshold at the worst drawing's 2.5% point, as #76 and #78);
  A6 (#78's)        E with #78's frozen six-look thresholds; A4 and R4 (#78's) at four looks (E only).
Group warning R_set, separation, kind verdicts: #76's and #78's, unchanged.

THE SPACING CLAIM, per uneven pattern P in (H, M), against E6 on the same stands (declared; predictions §1.5):
"P costs nothing at this operating point" holds iff ALL of, each stratum on its own:
  (i)   P's false-settler rate on honest movers passing on their own is at most 7.5% under EACH drawing;
  (ii)  every (kind, N) of the twelve kinds x {20, 40} that E6 separates, P6 separates;
  (iii) for every one of the eleven settler worlds (chord, gentle and route toward each drawing's path, chord_random,
        decel), P's catch among passing stands is at least E6's minus 10 points;
  (iv)  the counting rule counts under P at N 20 and at N 40.
No average across strata counts. Adversarial self-tests (gate 1) check that perfect straight-settler detection with
every stopper missed, a 9% false rate, a single lost (kind, N), and a counting failure each give "costs".

SMALL GROUPS (E only; #78's A4, R4, A6 unchanged): N 5 and 10, the same tallies, plus the named share. A kind is
separated at N as before (50, 75 and 100% all "yes", at least 10 named under each truth); "the nine kinds are
separated at N" needs all nine.

GATES. (1) six78.selftests() unchanged, and this file's self-tests, before anything is dispatched. (C1) the
control: on 120 of #78's own run stands (keys sx78, 400000 + 25 j), six78.stand_job (which produced #78's numbers)
and this file's copies with even gaps give identical worlds, six-look stand statistics, Deltas, pass and first-held
look for every world, BIT FOR BIT; the sample's per-world rates are printed beside #78's. C1 runs first; if it fails
or is cut, nothing else runs. (3) on every stand, world and arm: the copied rule fit equals the scored best and
S_c <= S_a <= S_a(v2.1 grid) (asserted). (4) six78's own gate 4 on every 20th stand (inside six78.stand_job), and
on every 20th stand the copies with even gaps reproduce E bit for bit. A failed assertion or identity stops the
run before any table.

ORDER, BUDGET, STOPS: calibration (cu82) and planning (pu82) ran before predictions.md; the run never re-fits a
threshold. In the run: gate 1, gate C1 (capped at 6 minutes from process start; a cut stops the run), block A, then
block B of keys su82 (block A 500000-500599, block B 500600-501199: 1,200 stands; N 20: 60 batches, N 40: 30,
N 10: 120, N 5: 240), every job building E, H, M and the identity checks. One process with at most 4 workers
owns the budget: dispatch stops at 34 minutes from process start and the process at 40. A cut in block A:
INCOMPLETE, no rate computed. A cut in block B: block B dropped whole, every table on block A. The cap reached in
the tallies: INCOMPLETE, nothing interpreted.

Usage (from an EMPTY working directory, with -I):
  /usr/bin/python3 -I -u uneven82.py calib [CACHE] [WORKERS]   # keys cu82; calib82.json in the working directory
  /usr/bin/python3 -I -u uneven82.py plan  [CACHE] [WORKERS]   # keys pu82; plan82.json in the working directory
  /usr/bin/python3 -I -u uneven82.py smoke [CACHE] [WORKERS]   # keys sm82; self-tests, wiring and timing only
  /usr/bin/python3 -I -u uneven82.py run   [CACHE] [WORKERS]   # keys su82; results82.json beside this file
  UNEVEN82_WIRING=1 ... run   # wiring test of the run path only: keys sw82; output in the working directory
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
from dataclasses import replace

T_START = time.time()
sys.dont_write_bytecode = True
HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, "..", "..", ".."))
SIX = os.path.join(ROOT, "records", "runs", "20261027-six-looks")
sys.path.insert(0, SIX)
import six78 as S6  # noqa: E402

S, M, P, O, T, lik, D, V = S6.S, S6.M, S6.P, S6.O, S6.T, S6.lik, S6.D, S6.V
assert P.MASKS[5] == tuple(range(1, 32))
KS, NK, DT = T.KS, len(T.KS), T.DT
DEFAULT_CACHE = P.DEFAULT_CACHE
CACHE_BLOB = P.CACHE_BLOB
PREDICTIONS = os.path.join(HERE, "predictions.md")
SIGMA, SC = S6.SIGMA, S6.SC
FRACS = M.FRACS
NS_BIG = (20, 40)
NS_SMALL = (5, 10)
FALSE_MAX = 0.075
CATCH_DROP = 10.0                        # points: the spacing claim's (iii)

WIRING = os.environ.get("UNEVEN82_WIRING") == "1"
PREFIX = "sw82" if WIRING else "su82"
BLOCKS = ((540000, 540040), (540040, 540080)) if WIRING else ((500000, 500600), (500600, 501200))
CAL_PREFIX, CAL_RANGE = "cu82", (510000, 514000)
PLAN_PREFIX, PLAN_RANGE = "pu82", (520000, 520600)
SMOKE_PREFIX, SMOKE_RANGE = "sm82", (530000, 530024)
C1_PREFIX = "sx78"
C1_STANDS = tuple(400000 + 25 * j for j in range(120))     # 120 of #78's own run stands, both blocks
C1_CAP = 6 * 60.0
DISPATCH_CAP = 34 * 60.0
WALL_CAP = 40 * 60.0
CHECK_EVERY = 20

S6.PREFIX = PREFIX                         # declared run-time setting: this run's tie-break keys in six78.tally

# ---- spacing patterns (declared; predictions.md §1.2) --------------------------------------------------------
GAPS = {"E": (1, 1, 1, 1, 1), "H": (15, 16, 4, 1, 3), "M": (82, 1, 3, 3, 1)}
SPAN = {"E": 5.0, "H": 5.0, "M": 5.0}
PATTERNS = ("E", "H", "M")
UNEVEN = ("H", "M")


def rs_of(p):
    g = GAPS[p]
    tot = float(sum(g))
    return tuple(SPAN[p] * x / tot for x in g)


def taus_of(rs):
    t = [0.0]
    for r in rs:
        t.append(t[-1] + r)
    return tuple(t)


RS = {p: rs_of(p) for p in PATTERNS}
TAUS = {p: taus_of(RS[p]) for p in PATTERNS}
assert RS["E"] == (1.0,) * 5 and TAUS["E"] == (0.0, 1.0, 2.0, 3.0, 4.0, 5.0)

# ---- FROZEN THRESHOLDS (from mode calib, keys cu82; copied here by hand before predictions.md) ---------------
TAU_SP = {"E": (16.170942209185043, 2.8504743978768396),   # calib-output.txt: sweep's b, sector's c (2.5% points)
          "H": (17.87113981409629, 3.512543958123259),    # calib-output.txt: sector's b, sector's c
          "M": (32.34947305552729, 3.750498881475938)}    # calib-output.txt: sector's b, sector's c

_ARMS = {"A4": (3, S6.TAU4_B, S6.TAU4_C), "R4": (3, S6.TAU76_B, S6.TAU76_C), "A6": (5, S6.TAU6_B, S6.TAU6_C)}
for _p in PATTERNS:
    _ARMS[_p + "6"] = (5,) + tuple(TAU_SP[_p])
SPACING_ARMS = tuple(p + "6" for p in PATTERNS)
ARM_PATTERN = {**{p + "6": p for p in PATTERNS}, "A6": "E", "A4": "E", "R4": "E"}


def _arms():
    return _ARMS


S6.arms = _arms                            # declared run-time setting: six78.tally / stand_table read these arms

WORLDS = S6.WORLDS
KINDS9, KINDS_G, KINDS = S6.KINDS9, S6.KINDS_G, S6.KINDS
SETTLER_WORLDS = tuple(f"chord|{y}" for y in D) + tuple(f"gentle|{y}" for y in D) + \
    tuple(f"route|{y}" for y in D) + ("chord_random", "decel")


# ---- copied functions (one change each, marked) ----------------------------------------------------------------

def genU(prefix, i, rs):
    """COPY of the package's generate_flow_world loop as six78.gen6 calls it; CHANGE: window w lasts DT x pace x r_w."""
    from obelisk.cells import Configuration
    from obelisk.flow import FlowCell, FlowSetting, run
    from obelisk.worlds.flow_world import _configuration
    r, th, h, pace, special = P.stand_start(prefix, "D", i)
    out = {}
    for d in D:
        setting = FlowSetting(drawing=d)
        start = Configuration([FlowCell("c1", r * math.cos(th), r * math.sin(th), h).to_cell()])
        cells = [FlowCell.from_cell(c) for c in start.cells()]
        configs = [_configuration(cells)]
        for rw in rs:
            o = run(cells, setting, max_time=P.DT * pace * rw)
            ends = {label: o.end(label) for label in o.trajectory}
            cells = [replace(c, x=ends[c.label][1], y=ends[c.label][2], height=ends[c.label][3],
                             landed=c.landed or o.landed[c.label] is not None) for c in cells]
            configs.append(_configuration(cells))
        out[d] = [(p.x, p.y, p.height) for p in (c.cells()[0].place() for c in configs)]
    return {"pace": pace, "special": special, "h0": h, "dep0": r - (1.0 - h), "recs": out, "start": (r, th, h)}


def places_atU(start_xyz, drawing, rw):
    """COPY of timescale_check.places_at; CHANGE: the rate grid's times are k x DT x r_w."""
    r, th, h = lik.to_rh(start_xyz)
    r, h, landed = lik.onto_domain(r, h)
    if landed:
        p = lik.to_xyz(r, th, h)
        return [p] * len(KS), 0
    path, _, status = lik.flow(T._M, r, h, drawing, "gradient", max_time=KS[-1] * DT * rw)
    ts = [row[0] for row in path]
    out, nheld = [], 0
    for k in KS:
        t = k * DT * rw
        if t >= ts[-1]:
            _, er, eh = path[-1]
            if status not in ("landed", "still") and t > ts[-1] + 1e-12:
                nheld += 1
        else:
            j = bisect.bisect_right(ts, t)
            t0, r0, h0 = path[j - 1]
            t1, r1, h1 = path[j]
            f = 0.0 if t1 == t0 else (t - t0) / (t1 - t0)
            er, eh = r0 + f * (r1 - r0), h0 + f * (h1 - h0)
        out.append(lik.to_xyz(er, th, eh))
    return out, nheld


def places_pathU(start_xyz, drawing, rw):
    """COPY of settler76.places_path; CHANGE: the rate grid's times are k x DT x r_w."""
    r, th, h = lik.to_rh(start_xyz)
    r, h, landed = lik.onto_domain(r, h)
    if landed:
        p = lik.to_xyz(r, th, h)
        return [p] * NK, [(0.0, r, h)], th
    path, _, status = lik.flow(T._M, r, h, drawing, "gradient", max_time=KS[-1] * DT * rw)
    ts = [row[0] for row in path]
    out = []
    for k in KS:
        t = k * DT * rw
        if t >= ts[-1]:
            _, er, eh = path[-1]
        else:
            j = bisect.bisect_right(ts, t)
            t0, r0, h0 = path[j - 1]
            t1, r1, h1 = path[j]
            f = 0.0 if t1 == t0 else (t - t0) / (t1 - t0)
            er, eh = r0 + f * (r1 - r0), h0 + f * (h1 - h0)
        out.append(lik.to_xyz(er, th, eh))
    return out, path, th


def scoreU(recs, n_w, sig_route, rs):
    """COPY of pilot64.score; CHANGE: window w uses places_atU with its own r_w."""
    fit, route = [], []
    for x in D:
        g, rr = [], []
        for w in range(n_w):
            pl, _ = places_atU(recs[w], x, rs[w])
            e = recs[w + 1]
            g.append([math.dist(e, p) ** 2 for p in pl])
            rr.append(lik.route_distance(T._M, recs[w], e, x, sig_route) ** 2)
        f = {}
        for mask in P.MASKS[n_w]:
            ws = [w for w in range(n_w) if mask >> w & 1]
            f[mask] = min(sum(g[w][k] for w in ws) for k in range(NK))
        fit.append(f)
        route.append(rr)
    lik._MEMO.clear()
    return fit, route


def score_worldsU(prefix, i, worlds, rs):
    """pilot64.score_job's body (kind 'main', Gaussian blur SIGMA) with scoreU; the noise is pilot64.blurred's."""
    sr = P.sigma_look(SIGMA, "gauss")
    out = {}
    for name, recs0 in worlds.items():
        recs = P.blurred(recs0[: len(rs) + 1], prefix, "D", i, SIGMA, "gauss")
        fit, route = scoreU(recs, len(rs), sr, rs)
        out[name] = {"looks": recs, "fit": fit, "route": route}
    return out


def line_sse_t(pts, taus):
    """pilot64.line_sse_hd with the look number replaced by dated time tau (identical at tau_k = k)."""
    n = len(pts)
    tm = sum(taus) / n
    stt = sum((t - tm) ** 2 for t in taus)
    sse = 0.0
    for c in range(2):
        y = [p[c] for p in pts]
        ym = sum(y) / n
        b = sum((t - tm) * (v - ym) for t, v in zip(taus, y)) / stt
        sse += sum((v - ym - b * (t - tm)) ** 2 for t, v in zip(taus, y))
    return sse


def stand_statsU(rec, n, sc, model, taus):
    """COPY of pilot64.stand_stats; CHANGE: G1's straight constant-speed line is fitted in dated time tau."""
    looks = rec["looks"][: n + 1]
    pts = [P.hd(p) for p in looks]
    wins = [w for w in range(n) if V.keep_window(looks[w], sc)]
    mask = sum(1 << w for w in wins)
    m_stat = ((pts[n][0] - pts[0][0]) ** 2 + (pts[n][1] - pts[0][1]) ** 2) / (2.0 * sc * sc)
    sse = line_sse_t(pts, taus[: n + 1]) / (sc * sc) if n >= 2 else None
    t = max(1.96 * math.sqrt(2.0) * sc, P.Q if model == "round" else 0.0)
    signs = []
    for w in range(n):
        dh, dd = pts[w + 1][0] - pts[w][0], pts[w + 1][1] - pts[w][1]
        fall = dh < -t - P.EPS or dd < -t - P.EPS
        rise = dh > t + P.EPS or dd > t + P.EPS
        signs.append(0 if not (fall or rise) else (2 if rise else 1))
    fits = [rec["fit"][x].get(mask, None) if mask else None for x in range(3)]
    routes = [sum(rec["route"][x][w] for w in wins) for x in range(3)]
    best = min(fits) if mask else None
    return {"h0": pts[0][0], "wins": wins, "nw": len(wins), "m": m_stat, "sse": sse, "signs": signs,
            "fits": fits, "routes": routes, "best": best,
            "fits_all": [rec["fit"][x][(1 << n) - 1] for x in range(3)],
            "routes_all": [sum(rec["route"][x][w] for w in range(n)) for x in range(3)]}


def _stop_tableU(path, th, e, grid, times_w):
    """COPY of settler76._stop_table; CHANGE: the stop time is placed on window w's own scaled rate grid."""
    deps = [r - (1.0 - h) for _, r, h in path]
    out = []
    j = 0
    n = len(path)
    for d in grid:
        if d >= deps[0]:
            t0, r0, h0 = path[0]
            out.append((0, math.dist(e, lik.to_xyz(r0, th, h0)) ** 2))
            continue
        while j + 1 < n and deps[j + 1] > d:
            j += 1
        if j + 1 >= n:
            out.append((S.NF, 0.0))
            continue
        t0, r0, h0 = path[j]
        t1, r1, h1 = path[j + 1]
        f = (deps[j] - d) / (deps[j] - deps[j + 1])
        ts = t0 + f * (t1 - t0)
        pt = lik.to_xyz(r0 + f * (r1 - r0), th, h0 + f * (h1 - h0))
        out.append((bisect.bisect_left(times_w, ts), math.dist(e, pt) ** 2))
    return out


Q_GRID = tuple(sorted(set([0.0] + [10.0 ** (-12.0 + 9.9 * j / 39.0) for j in range(40)] +
                          [j / 200.0 for j in range(1, 201)])))


def settle_fit_t(looks, wins, rs):
    """(b) in dated time: next = q^r_w this + (1 - q^r_w) H over the kept windows, q in [0, 1] per even interval.
    With a = (1 - q) H: next - q^r_w this = c_w(q) a, c_w = (1 - q^r_w) / (1 - q) (= r_w at q = 1, 1 at q = 0).
    For each q, a by least squares; q by the grid Q_GRID and a golden-section refinement in the best bracket."""
    if not wins:
        return None, None
    u = [(lik.to_rh(looks[w])[0], looks[w][2]) for w in wins]
    v = [(lik.to_rh(looks[w + 1])[0], looks[w + 1][2]) for w in wins]
    rr = [rs[w] for w in wins]

    def sse(q):
        qw = [q ** r for r in rr]
        cw = list(rr) if q == 1.0 else [(1.0 - a) / (1.0 - q) for a in qw]
        scc = sum(c * c for c in cw)
        a0 = sum(c * (b[0] - qq * p[0]) for c, qq, p, b in zip(cw, qw, u, v)) / scc
        a1 = sum(c * (b[1] - qq * p[1]) for c, qq, p, b in zip(cw, qw, u, v)) / scc
        return sum((b[0] - qq * p[0] - c * a0) ** 2 + (b[1] - qq * p[1] - c * a1) ** 2
                   for c, qq, p, b in zip(cw, qw, u, v))

    vals = [sse(q) for q in Q_GRID]
    j = min(range(len(Q_GRID)), key=lambda k: vals[k])
    best_q, best_s = Q_GRID[j], vals[j]
    lo, hi = Q_GRID[max(0, j - 1)], Q_GRID[min(len(Q_GRID) - 1, j + 1)]
    g = (math.sqrt(5.0) - 1.0) / 2.0
    a, b = lo, hi
    c, d = b - g * (b - a), a + g * (b - a)
    fc, fd = sse(c), sse(d)
    for _ in range(80):
        if fc < fd:
            b, d, fd = d, c, fc
            c = b - g * (b - a)
            fc = sse(c)
        else:
            a, c, fc = c, d, fd
            d = a + g * (b - a)
            fd = sse(d)
    for q, s in ((c, fc), (d, fd)):
        if s < best_s:
            best_q, best_s = q, s
    return best_s, best_q


def settle_fitU(looks, wins, rs):
    """At even spacing: settler76.settle_fit itself. Otherwise the settle in dated time (settle_fit_t)."""
    if all(rs[w] == 1.0 for w in range(len(rs))):
        return S.settle_fit(looks, wins)
    return settle_fit_t(looks, wins, rs)


def settle_statsU(looks, rs, sc=SC):
    """COPY of settler76.settle_stats (n = len(rs) windows); CHANGES: (a) and (c) read the rule at k x DT x r_w
    (places_pathU, positions at TIMES_F x r_w, _stop_tableU); (b) is settle_fitU."""
    nwin_all = len(rs)
    wins = [w for w in range(nwin_all) if V.keep_window(looks[w], sc)]
    out = {"nw": len(wins)}
    if not wins:
        return out
    deps = [S.dep_of(p) for p in looks[: nwin_all + 1]]
    d_hi = max(S.dep_of(lik.to_xyz(*S._proj(looks[w]))) for w in wins)
    d_hi = math.ceil(d_hi / S.DS_STEP) * S.DS_STEP
    d_lo = max(0.0, min(deps) - S.DS_BELOW)
    grid = []
    j = 0
    while d_hi - j * S.DS_STEP >= d_lo - 1e-12:
        grid.append(d_hi - j * S.DS_STEP)
        j += 1
    times = {w: [t * rs[w] for t in S.TIMES_F] for w in wins}
    NF = S.NF
    sa_x, sa_grid_x, sc_x = [], [], []
    best_c = (math.inf, None, None, None)
    for xi, x in enumerate(D):
        gx, st, gg = [], [], []
        for w in wins:
            pl, path, th = places_pathU(looks[w], x, rs[w])
            e = looks[w + 1]
            gg.append([math.dist(e, p) ** 2 for p in pl])
            gx.append([math.dist(e, p) ** 2 for p in S.positions(path, th, times[w])])
            st.append(_stop_tableU(path, th, e, grid, times[w]))
        lik._MEMO.clear()
        nwin = len(wins)
        sa_grid_x.append(min(sum(gg[wi][k] for wi in range(nwin)) for k in range(NK)))
        sumg = [[sum(gx[wi][k] for wi in range(nwin) if mask >> wi & 1) for k in range(NF)]
                for mask in range(1 << nwin)]
        sa = min(sumg[(1 << nwin) - 1])
        sa_x.append(sa)
        bc = sa
        for di, dd in enumerate(grid):
            ks = [st[wi][di][0] for wi in range(nwin)]
            es = [st[wi][di][1] for wi in range(nwin)]
            cuts = sorted(set([0, NF] + [min(NF, kk) for kk in ks]))
            for a, b in zip(cuts, cuts[1:]):
                if a >= b:
                    continue
                mask = sum(1 << wi for wi in range(nwin) if a < ks[wi])
                s = min(sumg[mask][a:b]) + sum(es[wi] for wi in range(nwin) if not mask >> wi & 1)
                if s < bc:
                    bc = s
                    if s < best_c[0]:
                        best_c = (s, x, dd, None)
        sc_x.append(bc)
    s_a, s_c = min(sa_x), min(sc_x)
    s_b, q = settle_fitU(looks, wins, rs)
    u = sc * sc
    out.update({"S_a_grid": min(sa_grid_x), "S_a": s_a, "S_b": s_b, "S_c": s_c, "q": q, "db": (s_a - s_b) / u,
                "dc": (s_a - s_c) / u, "c_x": best_c[1], "c_ds": best_c[2], "c_k": best_c[3], "grid": len(grid)})
    return out


def chord_worldU(rec0, hx, q, taus):
    """COPY of own_target_pilot.chord_world; CHANGE: look k = H + (P0 - H) q^tau_k (q^k at even spacing)."""
    return [tuple(hx[c] + (rec0[c] - hx[c]) * q ** t for c in range(3)) for t in taus]


def decelU(rec0, taus):
    """COPY of six78.decel6; CHANGE: in dated time, distance 0.15 (1 - 0.6^tau) along (1, 1)/sqrt 2 in (axis
    distance, height). At even spacing it is six78.decel6 itself."""
    if tuple(taus) == TAUS["E"]:
        return S6.decel6(rec0)
    r0, th, h0 = lik.to_rh(rec0)
    u = 1.0 / math.sqrt(2.0)
    return [lik.to_xyz(r0 - 0.15 * (1.0 - 0.6 ** t) * u, th, h0 - 0.15 * (1.0 - 0.6 ** t) * u) for t in taus]


# ---- one stand ------------------------------------------------------------------------------------------------------

def mergedU(rec, rs, taus):
    """stand_statsU at the pattern's windows plus settle_statsU; gate 3 asserted (as six78.merged)."""
    n = len(rs)
    s = dict(stand_statsU(rec, n, SC, "gauss", taus))
    ss = settle_statsU(rec["looks"], rs)
    if s["nw"] != ss["nw"]:
        raise AssertionError("kept windows differ")
    if s["nw"]:
        if abs(s["best"] - ss["S_a_grid"]) > 1e-12 * max(1.0, s["best"]):
            raise AssertionError("gate 3: copied rule fit differs from the scored best")
        if ss["S_a"] > ss["S_a_grid"] + 1e-15 or ss["S_c"] > ss["S_a"] + 1e-15:
            raise AssertionError("gate 3: S_c <= S_a <= S_a(v2.1 grid) fails")
    s.update({k: ss.get(k) for k in ("db", "dc", "S_a", "S_b", "S_c", "q")})
    s["pass"] = M.ps_pass(s, n)
    return s


def shared_targets(prefix, i):
    """What does not depend on the spacing: start, d*, the targets H_Y (mixed74.target_point), the random target."""
    r, th, h, pace, _ = P.stand_start(prefix, "D", i)
    ds = M.dstar(i)
    tgt = {y: M.target_point(i, y, (r, th, h), ds)[0] for y in D}
    return ds, tgt


def worldsU(prefix, i, p, ds, tgt):
    rs, taus = RS[p], TAUS[p]
    g = genU(prefix, i, rs)
    recs = g["recs"]
    info = {"dstar": ds, "dep0": g["dep0"], "h0": g["h0"], "pace": g["pace"], "held_at": {}, "rdraw": M.rdraw(i)}
    worlds = {f"mover|{x}": recs[x] for x in D}
    for y in D:
        worlds["chord|" + y] = chord_worldU(recs[y][0], tgt[y], M.Q_CHORD, taus)
        worlds["gentle|" + y] = chord_worldU(recs[y][0], tgt[y], S6.Q_GENTLE, taus)
        rw = O.route_world(recs[y], tgt[y], ds)
        held = [k for k in range(6) if rw[k] != recs[y][k]]
        info["held_at"][y] = held[0] if held else None
        worlds["route|" + y] = rw
    rec0 = recs["tent"][0]
    tq, phi = M.off_quad(rec0, f"mx74|offquad|{i}")
    info["offquad_phi"] = phi
    worlds["chord_random"] = chord_worldU(rec0, tq if tq else rec0, M.Q_CHORD, taus)
    worlds["decel"] = decelU(rec0, taus)
    return g, worlds, info


def arm_job(prefix, i, p, ds, tgt):
    g, worlds, info = worldsU(prefix, i, p, ds, tgt)
    to_score = {w: v for w, v in worlds.items() if not (w.startswith("route|") and info["held_at"][w[6:]] is None)}
    sc = score_worldsU(prefix, i, to_score, RS[p])
    out = {w: mergedU(sc[w], RS[p], TAUS[p]) for w in to_score}
    for y in D:
        if info["held_at"][y] is None:
            out["route|" + y] = out["mover|" + y]
    lik._MEMO.clear()
    return out, info, worlds, g


def compare_E(prefix, i, outE5, infoE):
    """Gate C1 / gate 4b: the copies with even gaps against six78's E (worlds, six-look stats, held_at), bit for bit."""
    _, worlds6, _ = S6.build_worlds(prefix, i)
    ds, tgt = shared_targets(prefix, i)
    out, info, worlds, g = arm_job(prefix, i, "E", ds, tgt)
    g6 = S6.gen6(prefix, i)
    ok_gen = all(g["recs"][x] == g6["recs"][x] for x in D)
    ok_w = all(worlds[w] == worlds6[w] for w in worlds6)
    ok_s = all(out[w] == outE5[w] for w in WORLDS)
    ok_h = info["held_at"] == infoE["held_at"]
    return {"gen": ok_gen, "worlds": ok_w, "stats": ok_s, "held": ok_h}


def stand_job82(args):
    """One stand: E (six78.stand_job, unchanged; four and six looks), then H and M (the copies; six looks)."""
    prefix, i = args
    _, outE, infoE, ident6 = S6.stand_job((prefix, i))
    ds, tgt = shared_targets(prefix, i)
    res = {"E": outE}
    infos = {"E": infoE}
    for p in UNEVEN:
        out, info, _, _ = arm_job(prefix, i, p, ds, tgt)
        res[p] = {5: out}
        infos[p] = info
    ident = None
    if i % CHECK_EVERY == 0:
        ident = {"six78": ident6, "copyE": compare_E(prefix, i, outE[5], infoE)}
    lik._MEMO.clear()
    return i, res, infos, ident


def c1_job(args):
    """Gate C1 on #78's own keys: six78.stand_job (which produced #78's numbers) against the copies with even gaps."""
    prefix, i = args
    _, outE, infoE, ident6 = S6.stand_job((prefix, i))
    cmp = compare_E(prefix, i, outE[5], infoE)
    row = {w: (outE[5][w]["pass"], S6.sl_of(outE[5][w], S6.TAU6_B, S6.TAU6_C)) for w in WORLDS}
    lik._MEMO.clear()
    return i, cmp, ident6, row, infoE["held_at"]


def cal_job82(args):
    """Honest movers only (calibration), every pattern: pass, Delta_b, Delta_c at six looks (E via six78.cal_job)."""
    prefix, i = args
    _, resE, _ = S6.cal_job((prefix, i))
    res = {"E": {x: resE[5][x] for x in D}}
    for p in UNEVEN:
        g = genU(prefix, i, RS[p])
        sc = score_worldsU(prefix, i, {x: g["recs"][x] for x in D}, RS[p])
        res[p] = {}
        for x in D:
            s = mergedU(sc[x], RS[p], TAUS[p])
            res[p][x] = {"pass": s["pass"], "nw": s["nw"], "db": s["db"], "dc": s["dc"]}
    lik._MEMO.clear()
    return i, res


# ---- self-tests (gate 1) --------------------------------------------------------------------------------------------

def spacing_claim(e, p):
    """The spacing claim for pattern p against E6 (docstring). e, p: dicts with 'false' {drawing: rate or None},
    'kv' {(kind, N): bool}, 'catch' {world: percent or None}, 'counts' {N: bool}. Returns (verdict, failed strata)."""
    failed = []
    for x in D:
        v = p["false"].get(x)
        if v is None or v > FALSE_MAX:
            failed.append(f"false rate under {x}")
    for k in KINDS:
        for N in NS_BIG:
            if e["kv"].get((k, N), False) and not p["kv"].get((k, N), False):
                failed.append(f"{k} at N {N}")
    for w in SETTLER_WORLDS:
        ce, cp = e["catch"].get(w), p["catch"].get(w)
        if ce is None or cp is None or cp < ce - CATCH_DROP:
            failed.append(f"catch {w}")
    for N in NS_BIG:
        if not p["counts"].get(N, False):
            failed.append(f"counting rule at N {N}")
    return ("costs nothing" if not failed else "costs"), failed


def selftests():
    out, ok = S6.selftests()
    out = ["  [six78.selftests, unchanged]"] + list(out) + ["  [uneven82 self-tests]"]
    th = 0.7
    # (1) the settle in dated time: exact settles at 0.6 and 0.8 under every uneven pattern fit (b) with that q
    for p in UNEVEN:
        for q in (0.6, 0.8):
            ch = [lik.to_xyz(1.2 + (0.9 - 1.2) * (1 - q ** t), th, 0.7 + (0.5 - 0.7) * (1 - q ** t)) for t in TAUS[p]]
            sb, qq = settle_fit_t(ch, [0, 1, 2, 3, 4], RS[p])
            good = sb < 1e-16 and abs(qq - q) < 1e-6
            ok = ok and good
            out.append(f"  fit self-test: exact settle at {q} in dated time, pattern {p}, fits (b) with q {qq:.9f}: "
                       f"{'ok' if good else 'FAILED'}")
        line = [lik.to_xyz(1.2 - 0.02 * t, th, 0.7 - 0.01 * t) for t in TAUS[p]]
        sb, qq = settle_fit_t(line, [0, 1, 2, 3, 4], RS[p])
        good = sb < 1e-16 and abs(qq - 1.0) < 1e-6
        ok = ok and good
        out.append(f"  fit self-test: constant-speed line in dated time, pattern {p}, fits (b) with q 1: "
                   f"{'ok' if good else 'FAILED'}")
    # (2) at even gaps the dated-time settle fit equals settler76.settle_fit (closed form) on random looks
    rng = random.Random("uneven82|selftest")
    worst = 0.0
    for _ in range(200):
        looks = [lik.to_xyz(1.0 + rng.uniform(-0.2, 0.2), th, 0.6 + rng.uniform(-0.2, 0.2)) for _ in range(6)]
        s1, _ = S.settle_fit(looks, [0, 1, 2, 3, 4])
        s2, _ = settle_fit_t(looks, [0, 1, 2, 3, 4], RS["E"])
        worst = max(worst, (s2 - s1) / max(s1, 1e-300))
    good = worst < 1e-9
    ok = ok and good
    out.append(f"  fit self-test: at even gaps the dated-time fit's minimum equals settler76.settle_fit's on 200 random "
               f"six-look sets (worst relative excess {worst:.2e}): {'ok' if good else 'FAILED'}")
    # (3) the dated-time line: equals pilot64.line_sse_hd at tau = 0..5; a constant-speed line in dated time has SSE 0
    pts = [(rng.uniform(0, 1), rng.uniform(0, 1)) for _ in range(6)]
    good = line_sse_t(pts, TAUS["E"]) == P.line_sse_hd(pts)
    for p in UNEVEN:
        lp = [(0.7 - 0.01 * t, 0.4 - 0.02 * t) for t in TAUS[p]]
        good = good and line_sse_t(lp, TAUS[p]) < 1e-24
    ok = ok and good
    out.append(f"  line self-test: dated-time line equals pilot64.line_sse_hd at even gaps, and fits constant-speed "
               f"lines in dated time exactly under H and M: {'ok' if good else 'FAILED'}")
    # (4) decel in dated time at whole-number tau equals decel6 to rounding; chord_worldU at even gaps is chord_world
    rec0 = lik.to_xyz(1.3, th, 0.6)
    a, b = decelU(rec0, (0.0, 1.0, 2.0, 3.0, 4.0, 5.0000000001)), S6.decel6(rec0)
    good = max(math.dist(x, y) for x, y in zip(a, b)) < 1e-9 and decelU(rec0, TAUS["E"]) == b
    hx = lik.to_xyz(1.0, th, 0.45)
    good = good and chord_worldU(rec0, hx, 0.6, TAUS["E"]) == O.chord_world(rec0, hx, 0.6)
    ok = ok and good
    out.append(f"  world self-test: dated-time decel equals decel6 at whole-number times, chord_worldU equals "
               f"chord_world at even gaps: {'ok' if good else 'FAILED'}")
    # (5) the patterns: spans and ratios as declared
    good = all(abs(sum(RS[p]) - SPAN[p]) < 1e-12 for p in PATTERNS) and \
        all(abs(RS[p][w] / RS[p][0] - GAPS[p][w] / GAPS[p][0]) < 1e-12 for p in PATTERNS for w in range(5))
    ok = ok and good
    out.append(f"  pattern self-test: spans {', '.join(f'{p} {sum(RS[p]):.4f}' for p in PATTERNS)}, ratios as "
               f"declared: {'ok' if good else 'FAILED'}")
    # (6) the spacing claim on adversarial tables
    allk = {(k, n): True for k in KINDS9 for n in NS_BIG}
    allk.update({(k, n): False for k in KINDS_G for n in NS_BIG})
    base = {"false": {x: 0.04 for x in D}, "kv": allk, "catch": {w: 90.0 for w in SETTLER_WORLDS},
            "counts": {20: True, 40: True}}
    cases = (("identical to even spacing", base, "costs nothing"),
             ("straight settlers perfect, every stopper missed",
              {**base, "catch": {w: (100.0 if not w.startswith("route") else 0.0) for w in SETTLER_WORLDS},
               "kv": {**allk, **{(f"route_to_{y}", n): False for y in D for n in NS_BIG}}}, "costs"),
             ("everything kept but the sector's false rate is 9%", {**base, "false": {**base["false"], "sector": 0.09}},
              "costs"),
             ("one (kind, N) lost: stoppers on the sector's path at N 20",
              {**base, "kv": {**allk, ("route_to_sector", 20): False}}, "costs"),
             ("catch of the slowing drifter 11 points lower", {**base, "catch": {**base["catch"], "decel": 79.0}},
              "costs"),
             ("counting rule fails at N 20", {**base, "counts": {20: False, 40: True}}, "costs"),
             ("a false rate missing", {**base, "false": {"tent": 0.01, "sector": 0.02}}, "costs"),
             ("gains a gentle kind E misses (not a cost)", {**base, "kv": {**allk, ("gentle_to_tent", 40): True}},
              "costs nothing"))
    for name, tab, want in cases:
        got, _ = spacing_claim(base, tab)
        ok = ok and got == want
        out.append(f"  spacing-claim self-test: {name}: {got} (required {want}){'' if got == want else '  FAILED'}")
    # (7) small-group verdict: nine kinds at one N
    for name, tab, want in (("all nine at N 10", {k: True for k in KINDS9}, True),
                            ("eight of nine at N 10", {**{k: True for k in KINDS9}, "decel": False}, False)):
        got = all(tab.get(k, False) for k in KINDS9)
        ok = ok and got == want
        out.append(f"  small-group self-test: {name}: {got} (required {want}){'' if got == want else '  FAILED'}")
    return out, ok


# ---- provenance -----------------------------------------------------------------------------------------------------

def git(*args):
    return subprocess.run(["git", "-C", ROOT, *args], capture_output=True, text=True).stdout.strip()


def preamble(cache, mode):
    ph = hashlib.sha256(open(PREDICTIONS, "rb").read()).hexdigest() if os.path.exists(PREDICTIONS) else "MISSING"
    pc = git("log", "-1", "--format=%H %cI", "--", os.path.relpath(PREDICTIONS, ROOT))
    lines = [f"uneven82 (tracker #82) mode {mode}; HEAD {git('rev-parse', 'HEAD')}; predictions.md sha256 {ph}; "
             f"predictions last committed: {pc or 'NOT COMMITTED'}; cwd {os.getcwd()}",
             f"interpreter {sys.executable} {'.'.join(map(str, sys.version_info[:3]))} flags isolated={sys.flags.isolated}; "
             f"this file blob {P.blob_id(os.path.abspath(__file__))}",
             "frozen thresholds: " + "; ".join(f"{a} TAU_B {v[1]!r} TAU_C {v[2]!r}" for a, v in _ARMS.items()),
             "patterns (r_w, span): " + "; ".join(f"{p} {tuple(round(r, 6) for r in RS[p])} {SPAN[p]:.4f}" for p in PATTERNS)]
    inputs = [os.path.join(SIX, "six78.py"), os.path.join(S6.SET76, "settler76.py"), os.path.join(M.HERE, "mixed74.py"),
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
        ("six78", "settler76", "mixed74", "pilot64", "own_target_pilot", "timescale_check", "timescale_check_v2",
         "timescale_check_v3", "timescale_check_v4", "lik", "_load")))
    got = git("hash-object", cache) if os.path.exists(cache) else "MISSING"
    lines.append(f"  sector grid {cache} git hash-object {got}{'' if got == CACHE_BLOB else '  != ' + CACHE_BLOB}")
    dirty = git("status", "--porcelain", "--", os.path.relpath(HERE, ROOT), os.path.relpath(SIX, ROOT),
                os.path.relpath(S6.SET76, ROOT), os.path.relpath(M.HERE, ROOT), os.path.relpath(M.V2, ROOT),
                os.path.relpath(M.OWN, ROOT), os.path.relpath(P.SCOPE1, ROOT), "records/runs/20261024-ident-protocol",
                "records/runs/20261023-flow-tent-default", "package/src")
    lines.append("  uncommitted in the inputs and the run folder: " + (dirty.replace("\n", "; ") if dirty else "none"))
    return lines, got == CACHE_BLOB


def check_budget(workers, cache):
    if workers > 4:
        raise SystemExit("budget: at most 4 workers (tracker #82)")
    got = git("hash-object", cache) if os.path.exists(cache) else "MISSING"
    assert got == CACHE_BLOB, f"sector grid blob {got} != {CACHE_BLOB}"


def pct(a, b):
    return f"{100.0 * a / b:.1f}" if b else "-"


# ---- reading the stands ---------------------------------------------------------------------------------------------

def arm_data(data, arm):
    """(st, infos) for six78.tally / stand_table: st[i][n][world], infos[i] (held_at, rdraw)."""
    p = ARM_PATTERN[arm]
    st = {i: data[i][0][p] for i in data}
    infos = {i: data[i][1][p] for i in data}
    return st, infos


def false_rates(tab):
    return {x: (tab[f"mover|{x}"]["sl"] / tab[f"mover|{x}"]["pass"]) if tab[f"mover|{x}"]["pass"] else None for x in D}


def catches(tab):
    return {w: (100.0 * tab[w]["sl"] / tab[w]["pass"]) if tab[w]["pass"] else None for w in WORLDS}


def paired_spacing(data, stands):
    """Per world: stands passing under BOTH E and P; settler-like among them under E6 and under P6."""
    out = {}
    nE, tbE, tcE = _ARMS["E6"]
    for p in UNEVEN:
        n, tb, tc = _ARMS[p + "6"]
        for w in WORLDS:
            k = a = b = 0
            for i in stands:
                se, sp = data[i][0]["E"][5][w], data[i][0][p][5][w]
                if not (se["pass"] and sp["pass"]):
                    continue
                k += 1
                a += S6.sl_of(se, tbE, tcE)
                b += S6.sl_of(sp, tb, tc)
            out[f"{p}|{w}"] = {"both": k, "E6": a, p + "6": b}
    return out


CELLS_BIG = tuple(SPACING_ARMS) + ("A6",)
CELLS_SMALL = ("A4", "R4", "A6")


def populations(data, seqs, deadline=None):
    """Every cell. seqs: {N: stand sequence}. Spacing arms (and A6) at N 20, 40; A4, R4, A6 at N 5, 10."""
    main = {}
    per_arm = {arm: arm_data(data, arm) for arm in set(CELLS_BIG) | set(CELLS_SMALL)}
    plan = [(N, arm) for N in NS_BIG for arm in CELLS_BIG] + [(N, arm) for N in NS_SMALL for arm in CELLS_SMALL]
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


def verdicts(main, tabs):
    out = {}
    for arm, Ns in [(a, NS_BIG) for a in CELLS_BIG] + [(a + "|small", NS_SMALL) for a in CELLS_SMALL]:
        a = arm.split("|")[0]
        sep, kv = {}, {}
        for N in Ns:
            pure = {x: (main[f"{a}|N{N}|pure|0.0|{x}"]["named"], main[f"{a}|N{N}|pure|0.0|{x}"]["flag_set"]) for x in D}
            for kind in KINDS:
                byf = {}
                for f in FRACS[1:]:
                    mix = {x: (main[f"{a}|N{N}|{kind}|{f}|{x}"]["named"], main[f"{a}|N{N}|{kind}|{f}|{x}"]["flag_set"])
                           for x in D}
                    byf[f] = M.separates(pure, mix)
                    sep[f"N{N}|{kind}|{f}"] = byf[f]
                kv[(kind, N)] = S.kind_separated(byf)
        o = {"separation": sep, "kind_separated": {f"{k}|N{n}": v for (k, n), v in kv.items()}, "_kv": kv,
             "nine_at": {N: all(kv[(k, N)] for k in KINDS9) for N in Ns},
             "count9_at": {N: sum(kv[(k, N)] for k in KINDS9) for N in Ns},
             "count12_at": {N: sum(kv[(k, N)] for k in KINDS) for N in Ns}}
        if Ns == NS_BIG:
            o["overall9"] = S.overall({k: v for k, v in kv.items() if k[0] in KINDS9})
            o["overall12"] = S6.overall_ext(kv)
        out[arm] = o
    cnt = counting(main)
    claims = {}
    e = {"false": false_rates(tabs["E6"]), "kv": out["E6"]["_kv"], "catch": catches(tabs["E6"]),
         "counts": {N: cnt[f"E6|N{N}"]["counts"] for N in NS_BIG}}
    for p in UNEVEN:
        a = p + "6"
        pp = {"false": false_rates(tabs[a]), "kv": out[a]["_kv"], "catch": catches(tabs[a]),
              "counts": {N: cnt[f"{a}|N{N}"]["counts"] for N in NS_BIG}}
        v, failed = spacing_claim(e, pp)
        claims[p] = {"verdict": v, "failed": failed}
    out["spacing_claim"] = claims
    for arm in list(out):
        if isinstance(out[arm], dict):
            out[arm].pop("_kv", None)
    return out, cnt


def counting(main):
    out = {}
    for arm, Ns in [(a, NS_BIG) for a in CELLS_BIG] + [(a, NS_SMALL) for a in CELLS_SMALL]:
        for N in Ns:
            tal = {x: main[f"{arm}|N{N}|pure|0.0|{x}"] for x in D}
            out[f"{arm}|N{N}"] = {"counts": P.counts(tal),
                                  "per_truth": {x: {"named": tal[x]["named"], "batches": tal[x]["batches"],
                                                    "wrong_t": tal[x]["wrong_t"], "wrong_r": tal[x]["wrong_r"],
                                                    "decided_per_named": (tal[x]["used_mover"] / tal[x]["named"])
                                                    if tal[x]["named"] else None,
                                                    "rp": tal[x]["flag_rp"], "reasons": tal[x]["reasons"]} for x in D}}
    return out


def unflagged(main):
    """Groups named wrongly with neither warning raised, pooled over the three truths, per cell."""
    out = {}
    for key, r in main.items():
        arm, Nk, kind, f, x = key.split("|")
        k2 = f"{arm}|{Nk}|{kind}|{f}"
        o = out.setdefault(k2, {"batches": 0, "named": 0, "wrong": 0, "unflagged_wrong": 0})
        o["batches"] += r["batches"]
        o["named"] += r["named"]
        o["wrong"] += r["wrong_t"]
        o["unflagged_wrong"] += r["wrong_t"] - r["flag_either_wrong"]
    return out


def print_tables(tabs, paired, main, ver, cnt, unf):
    for arm in ("E6", "H6", "M6", "A6", "A4", "R4"):
        n, tb, tc = _ARMS[arm]
        print(f"\nPer world, arm {arm} ({n + 1} looks, pattern {ARM_PATTERN[arm]}; tau_b {tb}, tau_c {tc}): passing; "
              f"settler-like among passing (either / b / c); route worlds by first-held look:")
        for w, r in tabs[arm].items():
            p = r["pass"]
            extra = ""
            if w.startswith("route|"):
                extra = (f"  held 1-3 {r['held13'][1]}/{r['held13'][0]} ({pct(r['held13'][1], r['held13'][0])}%), "
                         f"held 4-5 {r['held45'][1]}/{r['held45'][0]}, not held {r['held_none'][1]}/{r['held_none'][0]}")
            print(f"  {w:14s} pass {p}/{r['stands']} ({pct(p, r['stands'])}%)  settler-like {r['sl']} ({pct(r['sl'], p)}%)"
                  f"  b {r['slb']} c {r['slc']}" + extra)
    print("\nPaired over spacing (stands passing under E and under P; settler-like under E6 and P6):")
    for k, r in paired.items():
        p = k.split("|")[0]
        print(f"  {k:20s} both {r['both']}: E6 {pct(r['E6'], r['both'])}%  {p}6 {pct(r[p + '6'], r['both'])}%")
    print("\nPopulations (arm|N|kind|fraction|truth: named/batches; timed error %; R_set %; R_p %; wrong flagged "
          "by R_set / R_p / either of wrong):")
    for k, r in main.items():
        nm = r["named"]
        print(f"  {k:40s} {nm}/{r['batches']} et {pct(r['wrong_t'], nm)}  sl {r['sl_mover']}/{r['used_mover']} "
              f"{r['sl_kind']}/{r['used_kind']}  set {pct(r['flag_set'], nm)}  rp {pct(r['flag_rp'], nm)}  wrong-flagged "
              f"{r['flag_set_wrong']}/{r['flag_rp_wrong']}/{r['flag_either_wrong']} of {r['wrong_t']}")
    for arm, v in ver.items():
        if arm == "spacing_claim":
            continue
        print(f"\nArm {arm}: kind separated (50, 75, 100% all 'yes'); per fraction 25/50/75/100:")
        Ns = NS_SMALL if arm.endswith("|small") else NS_BIG
        for kind in KINDS:
            for N in Ns:
                fr = " / ".join(v["separation"][f"N{N}|{kind}|{f}"] for f in FRACS[1:])
                print(f"  {kind:18s} N{N}: {fr}  -> {v['kind_separated'][f'{kind}|N{N}']}")
        print(f"  nine kinds separated at N: {v['nine_at']}; counts of nine {v['count9_at']}; of twelve {v['count12_at']}"
              + (f"; OVERALL nine {v['overall9']}; extended twelve {v['overall12']}" if "overall9" in v else ""))
    print("\nSPACING CLAIM (P costs nothing against E6):")
    for p, c in ver["spacing_claim"].items():
        print(f"  {p}: {c['verdict']}" + (f"; failed strata: {', '.join(c['failed'])}" if c["failed"] else ""))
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


def all_tabs(data, stands):
    tabs = {}
    for arm in ("E6", "H6", "M6", "A6", "A4", "R4"):
        st, infos = arm_data(data, arm)
        tabs[arm] = S6.stand_table(st, infos, stands, arm)
    return tabs


def held_counts(data, stands):
    out = {}
    for p in PATTERNS:
        out[p] = {y: {} for y in D}
        for i in stands:
            for y in D:
                k = str(data[i][1][p]["held_at"][y])
                out[p][y][k] = out[p][y].get(k, 0) + 1
    return out


# ---- modes ----------------------------------------------------------------------------------------------------------

def frozen():
    return all(v is not None for p in PATTERNS for v in TAU_SP[p])


def main_calib(cache, workers):
    check_budget(workers, cache)
    pre, _ = preamble(cache, "calib")
    for line in pre:
        print(line, flush=True)
    with mp.Pool(workers, initializer=T._init, initargs=(cache,)) as pool:
        got = dict(pool.imap(cal_job82, [(CAL_PREFIX, i) for i in range(*CAL_RANGE)], chunksize=2))
    wall = time.time() - T_START
    print(f"calibration stands {len(got)} (keys {CAL_PREFIX}, {CAL_RANGE}), wall {wall:.0f} s", flush=True)
    res = {"tracker": "#82", "preamble": pre, "wall_s": wall}
    for p in PATTERNS:
        taus = {}
        print(f"\npattern {p} (six looks):")
        for c in ("db", "dc"):
            per = {}
            for x in D:
                vals = [got[i][p][x][c] for i in got if got[i][p][x]["pass"]]
                per[x] = S.quant_threshold(vals, S.CAL_SHARE)
                sv = sorted(vals)
                print(f"  {c} {x}: passing {len(vals)}; 2.5% threshold {per[x]:.4f}; quantiles 10/50/90/97.5/99% "
                      + " ".join(f"{sv[int(q * (len(sv) - 1))]:.3f}" for q in (0.1, 0.5, 0.9, 0.975, 0.99)))
            taus[c] = max(per.values())
            res[f"{p}|{c}"] = per
        print(f"  FROZEN CANDIDATES ({p}): TAU_B = {taus['db']!r}  TAU_C = {taus['dc']!r}")
        res[f"{p}|taus"] = taus
        sets = [("recalibrated", taus["db"], taus["dc"])]
        if p == "E":
            sets.append(("#78's A6", S6.TAU6_B, S6.TAU6_C))
        for lab, tb, tc in sets:
            for x in D:
                ps = [got[i][p][x] for i in got if got[i][p][x]["pass"]]
                fe = sum(1 for s in ps if s["db"] > tb or s["dc"] > tc)
                print(f"  [{lab}] {x}: passing {len(ps)}; above TAU_B {sum(1 for s in ps if s['db'] > tb)}, above TAU_C "
                      f"{sum(1 for s in ps if s['dc'] > tc)}, either {fe} ({pct(fe, len(ps))}%)")
                res[f"{p}|{lab}|{x}"] = {"pass": len(ps), "either": fe}
    res["stands"] = {str(i): got[i] for i in got}
    with open(os.path.join(os.getcwd(), "calib82.json"), "w") as fh:
        json.dump(res, fh, indent=0, sort_keys=True)
    print(f"calib wall {time.time() - T_START:.1f} s")
    return 0


def collect(pool, prefix, rng_, cap=None):
    data, idents, cut = {}, [], None
    jobs = [(prefix, i) for i in range(*rng_)]
    for i, res, infos, ident in pool.imap(stand_job82, jobs, chunksize=1):
        data[i] = (res, infos)
        if ident is not None:
            idents.append((i, ident))
        if cap is not None and time.time() - T_START >= cap:
            cut = f"after {len(data)}/{len(jobs)} stands"
            break
    return data, idents, cut


def c1_row_ok(cmp, i6):
    return all(cmp.values()) and (i6 is None or (i6["gen"] and i6["score"]))


def ident_ok(idents):
    return all(d["six78"]["gen"] and d["six78"]["score"] and all(d["copyE"].values()) for _, d in idents)


def analyse(data, stands, seqs, deadline=None):
    tabs = all_tabs(data, stands)
    paired = paired_spacing(data, stands)
    main, cut = populations(data, seqs, deadline)
    if cut:
        return tabs, paired, main, None, None, None, True
    ver, cnt = verdicts(main, tabs)
    unf = unflagged(main)
    return tabs, paired, main, ver, cnt, unf, False


def compact(data):
    """Per stand, arm and world: (pass, db, dc) for later probes."""
    out = {}
    for i, (res, infos) in data.items():
        o = {}
        for p in PATTERNS:
            for n in ((3, 5) if p == "E" else (5,)):
                o[f"{p}{n + 1}"] = {w: [res[p][n][w]["pass"], res[p][n][w]["db"], res[p][n][w]["dc"]] for w in WORLDS}
            o[f"{p}|held"] = infos[p]["held_at"]
        out[str(i)] = o
    return out


def main_plan(cache, workers, resample=200):
    check_budget(workers, cache)
    if not frozen():
        raise SystemExit("thresholds not frozen: run calib and copy them into this file")
    pre, _ = preamble(cache, "plan")
    for line in pre:
        print(line, flush=True)
    with mp.Pool(workers, initializer=T._init, initargs=(cache,)) as pool:
        data, idents, _ = collect(pool, PLAN_PREFIX, PLAN_RANGE)
    wall = time.time() - T_START
    print(f"planning stands {len(data)} (keys {PLAN_PREFIX}), wall {wall:.0f} s ({wall * workers / len(data):.2f} s per "
          f"stand per worker); identity {sum(1 for _, d in idents if ident_ok([(0, d)]))}/{len(idents)}", flush=True)
    stands = sorted(data)
    rng = random.Random("pu82|resample")
    seqs = {N: [stands[rng.randrange(len(stands))] for _ in range(resample * N)] for N in NS_BIG + NS_SMALL}
    tabs, paired, main, ver, cnt, unf, _ = analyse(data, stands, seqs)
    print_tables(tabs, paired, main, ver, cnt, unf)
    held = held_counts(data, stands)
    print(f"\nroute settlers first held at look k per pattern: {json.dumps(held, sort_keys=True)}")
    out = {"tracker": "#82", "preamble": pre, "stand": tabs, "paired": paired, "pop": main, "verdicts": ver,
           "counting": cnt, "unflagged": unf, "held": held, "wall_s": time.time() - T_START}
    with open(os.path.join(os.getcwd(), "plan82.json"), "w") as fh:
        json.dump(out, fh, indent=0, sort_keys=True)
    print(f"plan wall {time.time() - T_START:.1f} s")
    return 0


def main_smoke(cache, workers):
    check_budget(workers, cache)
    pre, _ = preamble(cache, "smoke")
    for line in pre:
        print(line, flush=True)
    T._init(cache)
    sl, ok = selftests()
    for line in sl:
        print(line, flush=True)
    print("self-tests " + ("PASS" if ok else "FAILED"), flush=True)
    t0 = time.time()
    with mp.Pool(workers, initializer=T._init, initargs=(cache,)) as pool:
        data, idents, _ = collect(pool, SMOKE_PREFIX, SMOKE_RANGE)
        t1 = time.time()
        c1 = list(pool.imap(c1_job, [(C1_PREFIX, i) for i in C1_STANDS[:8]], chunksize=1))
    w = t1 - t0
    print(f"smoke stands {len(data)}, {w:.1f} s wall ({w / len(data):.3f} s per stand with {workers} workers); identity "
          f"{json.dumps(idents)}")
    print(f"C1 on 8 stands, {time.time() - t1:.1f} s: " + json.dumps([(i, cmp, i6) for i, cmp, i6, _, _ in c1]))
    return 0


def main_run(cache, workers):
    check_budget(workers, cache)
    if not frozen():
        raise SystemExit("thresholds not frozen")
    pre, cache_ok = preamble(cache, "run (WIRING TEST, keys sw82)" if WIRING else "run")
    for line in pre:
        print(line, flush=True)
    if not cache_ok:
        print("STOP: sector grid blob differs")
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
    out_path = os.path.join(out_dir, "results82-wiring.json" if WIRING else "results82.json")
    results = {"tracker": "#82", "preamble": pre, "selftests": sl, "taus": {a: list(v[1:]) for a, v in _ARMS.items()}}
    data, idents, blocks_done, cut = {}, [], [], None
    with mp.Pool(workers, initializer=T._init, initargs=(cache,)) as pool:
        # gate C1: the control on #78's own keys, first; a failure or a cut stops everything
        t0 = time.time()
        c1, c1_cut = [], False
        for row in pool.imap(c1_job, [(C1_PREFIX, i) for i in (C1_STANDS[:8] if WIRING else C1_STANDS)], chunksize=1):
            c1.append(row)
            if time.time() - T_START >= C1_CAP:
                c1_cut = True
                break
        c1_ok = (not c1_cut) and len(c1) > 0 and all(c1_row_ok(cmp, i6) for _, cmp, i6, _, _ in c1)
        samp = {w: [sum(1 for r in c1 if r[3][w][0]), sum(1 for r in c1 if r[3][w][0] and r[3][w][1])] for w in WORLDS}
        results["gate_c1"] = {"stands": len(c1), "cut": c1_cut, "pass": c1_ok,
                              "failures": [(i, cmp, i6) for i, cmp, i6, _, _ in c1 if not c1_row_ok(cmp, i6)],
                              "sample_rates": samp}
        print(f"gate C1 (control on #78's keys {C1_PREFIX}): {len(c1)} stands, {time.time() - t0:.1f} s; copies with even "
              f"gaps equal six78.stand_job bit for bit: {'PASS' if c1_ok else 'FAILED'}", flush=True)
        for w in WORLDS:
            print(f"  C1 sample {w:14s} pass {samp[w][0]}/{len(c1)}  settler-like (A6) {samp[w][1]} "
                  f"({pct(samp[w][1], samp[w][0])}%)")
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
    print(f"gate 3 held on every stand, world and arm; gate 4 (six78's identity and the copies at even gaps against E) "
          f"on {sum(1 for _, d in idents if ident_ok([(0, d)]))} of {len(idents)} checked stands -> "
          f"{'PASS' if g4 else 'FAILED'}", flush=True)
    results["gate4"] = {"pass": g4, "checked": len(idents)}
    if not g4:
        results["status"] = "STOPPED: gate 4 (identity) failed"
        json.dump(results, open(out_path, "w"), indent=1, sort_keys=True)
        print(results["status"])
        return 6
    stands = sorted(data)
    seqs = {N: stands for N in NS_BIG + NS_SMALL}
    tabs, paired, main, ver, cnt, unf, tcut = analyse(data, stands, seqs, deadline=WALL_CAP)
    results.update({"stand": tabs, "paired": paired, "main": main})
    if tcut:
        results["status"] = "INCOMPLETE: the 40-minute cap was reached during the tallies; nothing is interpreted"
        results["wall_s"] = time.time() - T_START
        json.dump(results, open(out_path, "w"), indent=1, sort_keys=True)
        print(results["status"])
        return 7
    held = held_counts(data, stands)
    results.update({"verdicts": ver, "counting": cnt, "unflagged": unf, "held": held, "status": "complete",
                    "wall_s": time.time() - T_START})
    with open(out_path, "w") as fh:
        json.dump(results, fh, indent=1, sort_keys=True)
    with open(os.path.join(out_dir, "stands82-wiring.json" if WIRING else "stands82.json"), "w") as fh:
        json.dump(compact(data), fh, sort_keys=True)
    print_tables(tabs, paired, main, ver, cnt, unf)
    print(f"\nroute settlers first held at look k per pattern: {json.dumps(held, sort_keys=True)}")
    print(f"wall {results['wall_s']:.1f} s (process)")
    return 0


if __name__ == "__main__":
    mode = sys.argv[1]
    cache = sys.argv[2] if len(sys.argv) > 2 else DEFAULT_CACHE
    workers = int(sys.argv[3]) if len(sys.argv) > 3 else 4
    if workers > 4:
        raise SystemExit("budget: at most 4 workers (tracker #82)")
    fn = {"calib": main_calib, "plan": main_plan, "run": main_run, "smoke": main_smoke}[mode]
    sys.exit(fn(cache, workers))
