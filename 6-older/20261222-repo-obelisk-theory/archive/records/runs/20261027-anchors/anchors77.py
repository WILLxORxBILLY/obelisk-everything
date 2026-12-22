# SPDX-License-Identifier: MIT
"""Anchors and a per-reader linear calibration against a shared squeeze (tracker #77).

Run record: records/runs/20261027-anchors/ (brief.md, DESIGN.md, predictions.md). Owner quintus-prime. Tracker #77.
A declared synthetic system. Simulation mappings below are declared here and never theory defaults. Nothing is
adopted; the reader protocol (records/runs/20261022-ratification-reader/PROTOCOL.md v3.7) is not edited.

Question. #73 found that a squeeze of departure against height, shared by every look, decides the population test,
and that a second reader is not a reliable check on it. Anchors at known places (calibration, JCGM 100:2008 §3.2.3;
King et al. 2004 p.199) are the published route that removes it. With k reads at each of m anchors, how much of a
10% departure squeeze (about the surface and about the middle) is left after a per-reader linear calibration, as a
factor and as a shift at #73's stands' placements, and at what call cost?

Frozen design (predictions.md section 0 repeats it):
  placements   the first looks of #73's 2,000 default-pool stands: stand_start("rm64", "D", i), i < 2000, copied
               verbatim from records/runs/20261027-shared-bias/shared73.py (no package call). Later looks (lower,
               nearer the surface) need the package flow and are not used.
  coordinates  cone units: height h in [0, 1); departure d = r - (1 - h), the distance beyond the surface (#73).
  reader       G(sigma): a read = true value after the distortion + Gaussian noise sigma, per coordinate, no clamp;
                 sigma in {0.01 (#73's blur), 0.03 (the relaxed bar), 0.05, 0.10 (#50 v2's pinned pairwise
                 placement error, about 32 and 8 comparisons per passage)}.
               I(j): #50 v2's present reader: steps = floor(x / 0.1 + N(0, j) + 0.5), height clamped to steps 0..9,
                 departure clamped at step 0 (no upper clamp), read = 0.1 * steps; j in {0.5 (#50's PR_SD), 0.1}.
                 The departure step of 0.1 cone is a simulation mapping; the protocol's departure steps (0..4) have
                 no cone size.
  distortion   departure only; height undistorted (but calibrated, since the analyst cannot know it is clean):
                 S0 none; S1 d x 0.9 about the surface; S2 d x 1.1 about the surface;
                 S3 d x 0.9 about 0.54; S4 d x 1.1 about 0.54 (0.54: #73's plan, mean window-start departure).
               The reader applies the same distortion to anchors and to stands, except arm C4.
  anchors      m anchors; anchor j sits at (h_j, d_j), both coordinates evenly spaced over the layout's span,
               paired in order; positions known exactly to the analyst (restriction correct), except C3 and C5:
                 wide     d 0 .. 1.2, h 0.1 .. 0.9   (every position a whole 0.1 step for m in {2, 3, 5});
                 narrow   d 0 .. 0.4, h 0.4 .. 0.8   (whole steps);
                 wideoff  d 0.05 .. 1.25, h 0.15 .. 0.85 (off the step lattice; I readers only; for G readers it
                          equals wide up to a shift of the anchors, which the fit absorbs).
               m = 1: the 1787 anchor alone, at d = 0 (known by design); departure shift only, height uncalibrated.
  calibration  per coordinate, ordinary least squares of the k*m reads on the known positions: read = a + b x;
               calibrated(read) = (read - a) / b. m = 1: departure calibrated(read) = read - mean(anchor reads).
               b <= 0.1 counts as a failed calibration (excluded from the residual statistics, counted).
  residuals    applied to the noise-free distorted placements g(x_s) of the 2,000 stands (the stands' own blur
               is #73's business, not the calibration's):
                 residual factor at stand s: rho_s = [g'(d_s) / b_d] / [1 / b_h]  (departure against height, the
                   quantity #73 found governs; for S0-S4 it is one number per replicate);
                 rho = rho_s averaged over stands (one per replicate); P95|rho - 1| over replicates;
                 out3 = share of (stand, replicate) pairs with |rho_s - 1| > 0.03; "under 3%" means out3 <= 5%
                   (for S0-S4 the same as P95|rho - 1| <= 0.03);
                 residual shift e_d = mean over stands of calibrated(g(d_s)) - d_s; e_h likewise; RMS over stands.
               Also the means over replicates of b_d, b_h, rho, e_d and e_h (the slopes' means are linear in the
               reads, so their expected values are exact for the step readers; predictions.md E-6).
  tests        departure slope b_d = 1 and height slope b_h = 1 (t test, two-sided 1%, km - 2 df); lack of fit
               (m >= 3; F on pure error, 1%). Reported as what the anchors themselves would show.
  calls        k * m reads per calibration unit (one reader, one session, one topic). m = 1: k.
  arms         main   G readers on wide and narrow, I readers on wide, narrow and wideoff; S0-S4; m in {2,3,5};
                      k in {3, 5, 10}.
               m1     every reader, S0-S4, the 1787 anchor alone, k in {3, 5, 10}.
               C1     curved: g(d) = d - 0.04 (1 - exp(-d / 0.2)) (local factor 0.8 at the surface, 1 far out); G
                      readers sigma 0.01 and 0.05; wide; m, k as main.
               C3     targets from the same reader: S1; the d = 0 anchor stays 0 by design; every other departure
                      target is the mean of 5 reads of that anchor by the same distorted reader (as #50's PIN-2).
               C4     anchors read without the distortion, stands with S1 (the reader treats anchors differently).
               C5     the restriction is wrong: S0 reader; every departure target above 0 is declared 10% too
                      large.
               C3-C5: G readers sigma 0.01 and 0.05; wide; m, k as main.
  replicates   R = 10000 per cell. Common random numbers: the noise stream depends on (reader, layout, m, k) only,
               so S0-S4 and the C arms share draws within a (reader, layout, m, k).
  gates        G-s: the copied stand_start with keys plan73 reproduces #73's plan-output.txt first-window start
               quantiles (h 0.4460/0.6205/0.7935; d 0.3096/0.7435/1.1852) to 4 decimals, with that file's
               quantile convention (sorted v[min(n - 1, int(p n))]).
               G-c: with sigma = 0 every main-arm affine distortion is removed exactly (|rho - 1| and |e| below
               1e-9) for m >= 2, and m = 1 leaves rho = f exactly.
               A failed gate: everything is printed, nothing is interpreted.

Order, budget, stops. One process with 2 workers (the brief's cap). Stages in this frozen order, each completely
before the next: 1 gates; 2 main G; 3 main I; 4 m1; 5 C arms. A wall cap of 20 minutes from process start stops
dispatch: the stage in progress and every later stage are INCOMPLETE and no statistic is printed for them. Cells do
not share a baseline: a cut never changes a completed cell. predictions.md's criteria are applied afterwards by
check77.py (written before the run, with predictions.md); it reads results77.json and these closed forms.

Usage (from any working directory; writes results77.json beside this file in run mode):
  /usr/bin/python3 -u anchors77.py closed     closed forms and gates only (no Monte Carlo); used for predictions
  /usr/bin/python3 -u anchors77.py timing     wall time of a few cells under other keys; prints no statistic
  /usr/bin/python3 -u anchors77.py run        the frozen run
  AN77_SMOKE=1 AN77_OUT=<path> ... run        wiring test: 20 replicates, noise keys smoke77, prints stage lines only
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
PRED = os.path.join(HERE, "predictions.md")
OUTJSON = os.path.join(HERE, "results77.json")

SMOKE = os.environ.get("AN77_SMOKE") == "1"     # wiring test only: 20 replicates, other noise keys, output elsewhere
R = 20 if SMOKE else 10000
NOISE = "smoke77" if SMOKE else "an77"
if SMOKE:
    OUTJSON = os.environ.get("AN77_OUT", os.path.join(os.getcwd(), "smoke77.json"))
WORKERS = 2
WALL_CAP = 20.0 * 60.0
Q = 0.1
H_STEP_MAX = 9
C_MID = 0.54
SIGMAS = (0.01, 0.03, 0.05, 0.10)
JITTERS = (0.5, 0.1)
KS = (3, 5, 10)
MS = (2, 3, 5)
TOL = 0.03
ALPHA = 0.01
B_FAIL = 0.1
C1_A, C1_L = 0.2, 0.2          # curved: local factor 1 - C1_A at the surface, scale C1_L
C5_F = 1.1
C3_READS = 5
REF_D = (0.05, 0.2, 0.75)
LAYOUTS = {
    "wide": {"d": (0.0, 1.2), "h": (0.1, 0.9)},
    "narrow": {"d": (0.0, 0.4), "h": (0.4, 0.8)},
    "wideoff": {"d": (0.05, 1.25), "h": (0.15, 0.85)},
}
PLAN73 = {"h": (0.4460, 0.6205, 0.7935), "d": (0.3096, 0.7435, 1.1852)}


# ---- copied verbatim from records/runs/20261027-shared-bias/shared73.py (stand_start) ---------------------

def stand_start(prefix, pool, i):
    rng = random.Random(f"{prefix}|start|{pool}|{i}")
    th = rng.uniform(0.0, 2.0 * math.pi)
    special = pool != "D" and rng.random() < 0.6
    if pool == "SURF" and special:
        h = rng.uniform(0.1, 0.9)
        dep = rng.uniform(0.02, 0.15)
    elif pool == "FLOOR" and special:
        h = rng.uniform(0.02, 0.15)
        dep = rng.uniform(0.05, 1.45)
    else:
        h = rng.uniform(0.4, 0.85)
        r = max(rng.uniform(0.6, 1.6), 1.0 - h + 0.05)
        dep = r - (1.0 - h)
    pace = 2.0 ** random.Random(f"{prefix}|pace|{pool}|{i}").uniform(-1.0, 1.0)
    return dep + 1.0 - h, th, h, pace, special


# ---- statistics (betainc copied from shared73.py, which copied rule_floor.py) ----------------------------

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


def t_p2(t, df):
    """Two-sided p of Student's t."""
    return betainc(0.5 * df, 0.5, df / (df + t * t))


def f_p(f, d1, d2):
    """Upper-tail p of F(d1, d2)."""
    return betainc(0.5 * d2, 0.5 * d1, d2 / (d2 + d1 * f))


_TCRIT = {}


def t_crit(df):
    if df not in _TCRIT:
        lo, hi = 0.0, 1000.0
        for _ in range(200):
            mid = 0.5 * (lo + hi)
            if t_p2(mid, df) > ALPHA:
                lo = mid
            else:
                hi = mid
        _TCRIT[df] = 0.5 * (lo + hi)
    return _TCRIT[df]


def phi(z):
    return 0.5 * (1.0 + math.erf(z / math.sqrt(2.0)))


def _gser(a, x):   # copied from shared73.py (which copied pilot64.py)
    s = term = 1.0 / a
    ap = a
    for _ in range(10000):
        ap += 1.0
        term *= x / ap
        s += term
        if abs(term) < abs(s) * 1e-15:
            break
    return s * math.exp(-x + a * math.log(x) - math.lgamma(a))


def _gcf(a, x):    # copied from shared73.py (which copied pilot64.py)
    b = x + 1.0 - a
    c = 1.0 / 1e-300
    d = 1.0 / b
    h = d
    for i in range(1, 10000):
        an = -i * (i - a)
        b += 2.0
        d = an * d + b
        d = 1e-300 if abs(d) < 1e-300 else d
        c = b + an / c
        c = 1e-300 if abs(c) < 1e-300 else c
        d = 1.0 / d
        de = d * c
        h *= de
        if abs(de - 1.0) < 1e-15:
            break
    return math.exp(-x + a * math.log(x) - math.lgamma(a)) * h


def chi2_sf(x, k):
    if x <= 0:
        return 1.0
    a, xx = k / 2.0, x / 2.0
    return 1.0 - _gser(a, xx) if xx < a + 1.0 else _gcf(a, xx)


def _chi2_grid(df, n=4000):
    """Midpoint grid over the chi-square(df) density: (v, weight) pairs summing to about 1."""
    hi = df + 40.0 * math.sqrt(2.0 * df) + 60.0
    dv = hi / n
    out = []
    for i in range(n):
        v = (i + 0.5) * dv
        lf = (0.5 * df - 1.0) * math.log(v) - 0.5 * v - 0.5 * df * math.log(2.0) - math.lgamma(0.5 * df)
        out.append((v, math.exp(lf) * dv))
    return out


def power_t(delta, df):
    """Exact power of the two-sided 1% t test against noncentrality delta (integration over the chi-square)."""
    c = t_crit(df)
    tot = 0.0
    for v, w in _chi2_grid(df):
        sc = c * math.sqrt(v / df)
        tot += w * (phi(-sc + delta) + phi(-sc - delta))
    return tot


def f_crit(d1, d2):
    lo, hi = 0.0, 1e4
    for _ in range(200):
        mid = 0.5 * (lo + hi)
        if f_p(mid, d1, d2) > ALPHA:
            lo = mid
        else:
            hi = mid
    return 0.5 * (lo + hi)


def power_f(lam, d1, d2):
    """Exact power of the 1% F test against noncentrality lam (Poisson mixture of central chi-squares)."""
    c = f_crit(d1, d2)
    tot = 0.0
    for v, w in _chi2_grid(d2):
        x = c * d1 * v / d2
        p = 0.0
        for j in range(0, 200):
            pj = math.exp(-0.5 * lam + j * math.log(0.5 * lam) - math.lgamma(j + 1)) if lam > 0 else (1.0 if j == 0 else 0.0)
            p += pj * chi2_sf(x, d1 + 2 * j)
            if j > 0.5 * lam + 10 and pj < 1e-14:
                break
        tot += w * p
    return tot


def quant(sorted_v, p):
    if not sorted_v:
        return None
    x = p * (len(sorted_v) - 1)
    lo = int(math.floor(x))
    hi = min(lo + 1, len(sorted_v) - 1)
    return sorted_v[lo] + (sorted_v[hi] - sorted_v[lo]) * (x - lo)


# ---- the declared system -------------------------------------------------------------------------------

def dist_fn(name):
    """(g, g') on departure. Height is never distorted."""
    if name == "S0":
        return (lambda d: d), (lambda d: 1.0)
    if name in ("S1", "S2"):
        f = 0.9 if name == "S1" else 1.1
        return (lambda d, f=f: f * d), (lambda d, f=f: f)
    if name in ("S3", "S4"):
        f = 0.9 if name == "S3" else 1.1
        return (lambda d, f=f: C_MID + f * (d - C_MID)), (lambda d, f=f: f)
    if name == "C1":
        return ((lambda d: d - C1_A * C1_L * (1.0 - math.exp(-d / C1_L))),
                (lambda d: 1.0 - C1_A * math.exp(-d / C1_L)))
    raise ValueError(name)


FACTOR = {"S0": 1.0, "S1": 0.9, "S2": 1.1, "S3": 0.9, "S4": 1.1}


def placements(prefix="rm64", pool="D", n=2000):
    out = []
    for i in range(n):
        r, th, h, pace, special = stand_start(prefix, pool, i)
        out.append((h, r - (1.0 - h)))
    return out


def anchor_positions(layout, m):
    if m == 1:
        return [], [0.0]
    lo, hi = LAYOUTS[layout]["h"]
    hs = [lo + (hi - lo) * j / (m - 1) for j in range(m)]
    lo, hi = LAYOUTS[layout]["d"]
    ds = [lo + (hi - lo) * j / (m - 1) for j in range(m)]
    return hs, ds


class Place:
    """Moments of the stands' placements under one distortion."""

    def __init__(self, pl, dname):
        g, gp = dist_fn(dname)
        n = float(len(pl))
        self.Eh = sum(h for h, _ in pl) / n
        self.Ed = sum(d for _, d in pl) / n
        self.Ed2 = sum(d * d for _, d in pl) / n
        self.Eg = sum(g(d) for _, d in pl) / n
        self.Eg2 = sum(g(d) ** 2 for _, d in pl) / n
        self.Egd = sum(g(d) * d for _, d in pl) / n
        self.GP = sorted(gp(d) for _, d in pl)
        self.meanGP = sum(self.GP) / n
        self.ref = [gp(x) for x in REF_D]


def make_reader(kind, par, rng):
    if kind == "G":
        s = par
        return (lambda x: x + rng.gauss(0.0, s)), (lambda x: x + rng.gauss(0.0, s))
    j = par

    def rd(x):
        return Q * max(0, math.floor(x / Q + rng.gauss(0.0, j) + 0.5))

    def rh(x):
        return Q * min(H_STEP_MAX, max(0, math.floor(x / Q + rng.gauss(0.0, j) + 0.5)))
    return rh, rd


def ols(t, ys):
    """t: m known positions; ys: m lists of k reads. Returns a, b, slope p (b = 1), lof p (or None)."""
    m = len(t)
    k = len(ys[0])
    tb = sum(t) / m
    ybar = [sum(y) / k for y in ys]
    yb = sum(ybar) / m
    stt = k * sum((x - tb) ** 2 for x in t)
    sty = k * sum((x - tb) * (yj - yb) for x, yj in zip(t, ybar))
    b = sty / stt
    a = yb - b * tb
    sspe = sum((v - yj) ** 2 for y, yj in zip(ys, ybar) for v in y)
    sslof = k * sum((yj - a - b * x) ** 2 for x, yj in zip(t, ybar))
    df = m * k - 2
    s2 = (sspe + sslof) / df
    if s2 <= 0.0:
        p_slope = 1.0 if abs(b - 1.0) < 1e-12 else 0.0
    else:
        p_slope = t_p2((b - 1.0) / math.sqrt(s2 / stt), df)
    p_lof = None
    if m >= 3:
        d1, d2 = m - 2, m * (k - 1)
        if sspe <= 0.0:
            p_lof = 1.0 if sslof <= 1e-24 else 0.0
        else:
            p_lof = f_p((sslof / d1) / (sspe / d2), d1, d2)
    return a, b, p_slope, p_lof


def cell_key(c):
    return f"{c['arm']}|{c['reader']}{c['par']}|{c['dist']}|{c['layout']}|m{c['m']}|k{c['k']}"


def run_cell(c, pl=None, reps=None, noise_prefix=None):
    """One cell: reps replicates of anchor reads, calibration, residuals at the stands."""
    if pl is None:
        pl = _PL
    reps = R if reps is None else reps
    noise_prefix = NOISE if noise_prefix is None else noise_prefix
    P = Place(pl, c["dist"])
    g, gp = dist_fn(c["dist"])
    ganch = (lambda d: d) if c["arm"] == "C4" else g
    hs, ds = anchor_positions(c["layout"], c["m"])
    m, k = c["m"], c["k"]
    base = f"{noise_prefix}|{c['reader']}{c['par']}|{c['layout']}|m{m}|k{k}"
    rng = random.Random(base)
    rng_t = random.Random(base + "|target")
    rh, rd = make_reader(c["reader"], c["par"], rng)
    if c["reader"] == "G" and c["par"] == 0.0:
        rh, rd = (lambda x: x), (lambda x: x)
    _, rd_t = make_reader(c["reader"], c["par"], rng_t)
    if c["arm"] == "C5":
        td = [x if x == 0.0 else C5_F * x for x in ds]
    else:
        td = list(ds)
    rho, absrho, ed, eh, rmsd, out_n, fails = [], [], [], [], [], 0, 0
    sum_bd = sum_bh = 0.0
    sl_d = sl_h = lof_d = lof_h = 0
    ref = [[] for _ in REF_D]
    for _ in range(reps):
        yd = [[] for _ in range(m)]
        yh = [[] for _ in range(m)]
        for j in range(m):
            for _i in range(k):
                yd[j].append(rd(ganch(ds[j])))
                if m >= 2:
                    yh[j].append(rh(hs[j]))
        if c["arm"] == "C3":
            tdr = [0.0 if x == 0.0 else sum(rd_t(g(x)) for _ in range(C3_READS)) / C3_READS for x in ds]
        else:
            tdr = td
        if m == 1:
            ad, bd = sum(yd[0]) / k - tdr[0], 1.0
            ah, bh = 0.0, 1.0
        else:
            ad, bd, pd, pld = ols(tdr, yd)
            ah, bh, ph, plh = ols(hs, yh)
            if bd <= B_FAIL or bh <= B_FAIL:
                fails += 1
                continue
            sl_d += pd < ALPHA
            sl_h += ph < ALPHA
            if m >= 3:
                lof_d += pld < ALPHA
                lof_h += plh < ALPHA
        sum_bd += bd
        sum_bh += bh
        cfac = bh / bd
        r = cfac * P.meanGP
        rho.append(r)
        absrho.append(abs(r - 1.0))
        lo_b = (1.0 - TOL) / cfac
        hi_b = (1.0 + TOL) / cfac
        out_n += bisect.bisect_left(P.GP, lo_b) + (len(P.GP) - bisect.bisect_right(P.GP, hi_b))
        ed.append((P.Eg - ad) / bd - P.Ed)
        eh.append((P.Eh - ah) / bh - P.Eh)
        msd = ((P.Eg2 - 2.0 * ad * P.Eg + ad * ad) / (bd * bd) - 2.0 * (P.Egd - ad * P.Ed) / bd + P.Ed2)
        rmsd.append(math.sqrt(max(0.0, msd)))
        for q_, gq in enumerate(P.ref):
            ref[q_].append(cfac * gq)
    n_ok = len(rho)
    nt0 = max(1, n_ok)
    means = dict(rho_mean=sum(rho) / nt0, ed_mean=sum(ed) / nt0, eh_mean=sum(eh) / nt0,
                 bd_mean=sum_bd / nt0, bh_mean=sum_bh / nt0)
    rho.sort()
    absrho.sort()
    aed = sorted(abs(x) for x in ed)
    aeh = sorted(abs(x) for x in eh)
    ed.sort()
    eh.sort()
    rmsd.sort()
    nt = max(1, n_ok)
    res = dict(key=cell_key(c), cell=c, reps=reps, ok=n_ok, fails=fails, calls=k * m,
               rho_med=quant(rho, 0.5), rho_lo=quant(rho, 0.025), rho_hi=quant(rho, 0.975),
               p95_absrho=quant(absrho, 0.95), out3=out_n / float(nt * len(P.GP)),
               ed_med=quant(ed, 0.5), ed_p95abs=quant(aed, 0.95), eh_med=quant(eh, 0.5), eh_p95abs=quant(aeh, 0.95),
               rmsd_med=quant(rmsd, 0.5),
               slope_d=sl_d / nt if m >= 2 else None, slope_h=sl_h / nt if m >= 2 else None,
               lof_d=lof_d / nt if m >= 3 else None, lof_h=lof_h / nt if m >= 3 else None,
               ref_med=[quant(sorted(v), 0.5) for v in ref])
    res.update(means)
    res["under3"] = res["out3"] <= 0.05
    return res


_PL = None


def _init():
    global _PL
    _PL = placements()


def _job(c):
    return run_cell(c)


# ---- the frozen cell list --------------------------------------------------------------------------------

def stages():
    main_g, main_i, m1, carms = [], [], [], []
    for s in SIGMAS:
        for lay in ("wide", "narrow"):
            for m in MS:
                for k in KS:
                    for dn in ("S0", "S1", "S2", "S3", "S4"):
                        main_g.append(dict(arm="main", reader="G", par=s, dist=dn, layout=lay, m=m, k=k))
    for j in JITTERS:
        for lay in ("wide", "narrow", "wideoff"):
            for m in MS:
                for k in KS:
                    for dn in ("S0", "S1", "S2", "S3", "S4"):
                        main_i.append(dict(arm="main", reader="I", par=j, dist=dn, layout=lay, m=m, k=k))
    for rk, par in [("G", s) for s in SIGMAS] + [("I", j) for j in JITTERS]:
        for k in KS:
            for dn in ("S0", "S1", "S2", "S3", "S4"):
                m1.append(dict(arm="m1", reader=rk, par=par, dist=dn, layout="wide", m=1, k=k))
    for arm, dn in (("C1", "C1"), ("C3", "S1"), ("C4", "S1"), ("C5", "S0")):
        for s in (0.01, 0.05):
            for m in MS:
                for k in KS:
                    carms.append(dict(arm=arm, reader="G", par=s, dist=dn, layout="wide", m=m, k=k))
    return [("main G", main_g), ("main I", main_i), ("m1", m1), ("C arms", carms)]


# ---- closed forms (equations only; used by predictions.md and by the checks after the run) ----------------

def sxx(pos):
    mu = sum(pos) / len(pos)
    return sum((x - mu) ** 2 for x in pos)


def closed_p95(sigma, f, layout, m, k):
    """First order: rho - 1 ~ N(0, s^2) with s^2 = sigma^2 / (f^2 k Sxx_d) + sigma^2 / (k Sxx_h)."""
    hs, ds = anchor_positions(layout, m)
    s2 = sigma ** 2 / (f * f * k * sxx(ds)) + sigma ** 2 / (k * sxx(hs))
    return 1.96 * math.sqrt(s2), math.sqrt(s2)


def closed_k_needed(sigma, f, layout, m):
    hs, ds = anchor_positions(layout, m)
    unit = sigma ** 2 / (f * f * sxx(ds)) + sigma ** 2 / sxx(hs)
    return (1.96 / TOL) ** 2 * unit


def closed_shift_sd(sigma, f, layout, m, k, xs_mean, coord):
    """sd of the fitted line's error at the stands' mean placement, divided by the slope."""
    hs, ds = anchor_positions(layout, m)
    pos = ds if coord == "d" else hs
    mu = sum(pos) / len(pos)
    v = sigma ** 2 * (1.0 / (k * m) + (xs_mean - mu) ** 2 / (k * sxx(pos)))
    return math.sqrt(v) / (f if coord == "d" else 1.0)


def exp_int_read(x, j, clamp_hi):
    """Expected read of the I(j) reader at true x (exact sum over steps; Gaussian jitter)."""
    centre = x / Q
    lo_n = int(math.floor(centre - 8 * j - 2))
    hi_n = int(math.ceil(centre + 8 * j + 2))
    e = 0.0
    for n in range(lo_n, hi_n + 1):
        if j > 0:
            p = phi((n + 0.5 - centre) / j) - phi((n - 0.5 - centre) / j)
        else:
            p = 1.0 if math.floor(centre + 0.5) == n else 0.0
        v = max(0, n)
        if clamp_hi is not None:
            v = min(clamp_hi, v)
        e += p * v
    return Q * e


def closed_int_slopes(j, dname, layout, m):
    """Exact expected OLS slopes (departure, height) of the I(j) reader: OLS is linear in the reads."""
    g, _ = dist_fn(dname)
    hs, ds = anchor_positions(layout, m)
    yd = [[exp_int_read(g(x), j, None)] for x in ds]
    yh = [[exp_int_read(x, j, H_STEP_MAX)] for x in hs]
    _, bd, _, _ = ols(ds, [y * 2 for y in yd])
    _, bh, _, _ = ols(hs, [y * 2 for y in yh])
    return bd, bh


def closed_int_rho(j, dname, layout, m, Pm):
    """rho from the expected reads: f E[b_h] / E[b_d] (first moment; not the mean or median of rho)."""
    bd, bh = closed_int_slopes(j, dname, layout, m)
    return bh / bd * Pm.meanGP


def closed_c1(layout, m, pl):
    """C1 at sigma = 0: rho at the reference places and the share of stands outside 3%."""
    g, gp = dist_fn("C1")
    hs, ds = anchor_positions(layout, m)
    _, bd, _, _ = ols(ds, [[g(x), g(x)] for x in ds])
    cf = 1.0 / bd
    P = Place(pl, "C1")
    out = sum(1 for v in P.GP if abs(cf * v - 1.0) > TOL) / len(P.GP)
    lof_dev = [g(x) - (sum(g(y) for y in ds) / m - bd * sum(ds) / m) - bd * x for x in ds]
    return cf * P.meanGP, [cf * v for v in P.ref], out, lof_dev


# ---- provenance and gates ------------------------------------------------------------------------------

def blob_id(path):
    with open(path, "rb") as fh:
        data = fh.read()
    return hashlib.sha1(b"blob %d\0" % len(data) + data).hexdigest()


def sh(*cmd):
    try:
        return subprocess.run(cmd, cwd=ROOT, capture_output=True, text=True, timeout=30).stdout.strip()
    except Exception as exc:  # noqa: BLE001
        return f"ERROR {exc}"


def preamble(mode):
    lines = [f"anchors77 (tracker #77) mode {mode}; HEAD {sh('git', 'rev-parse', 'HEAD')}; cwd {os.getcwd()}"]
    if os.path.exists(PRED):
        with open(PRED, "rb") as fh:
            lines.append(f"  predictions.md sha256 {hashlib.sha256(fh.read()).hexdigest()}")
        lines.append("  predictions last committed: "
                     + (sh("git", "log", "-1", "--format=%h %cI", "--", os.path.relpath(PRED, ROOT)) or "NOT COMMITTED"))
    else:
        lines.append("  predictions.md MISSING")
    lines.append(f"  interpreter {sys.executable} {sys.version.split()[0]}; this file blob {blob_id(os.path.abspath(__file__))}")
    lines.append("  stand_start copied from records/runs/20261027-shared-bias/shared73.py blob "
                 + blob_id(os.path.join(ROOT, "records", "runs", "20261027-shared-bias", "shared73.py")))
    st = sh("git", "status", "--short", "--", os.path.relpath(HERE, ROOT))
    lines.append("  uncommitted in the run folder: " + (st.replace("\n", "; ") if st else "none"))
    return lines


def gate_s():
    pl = placements("plan73", "D", 300)

    def q73(v, p):   # shared73.py plan's convention: v[min(n - 1, int(p n))]
        v = sorted(v)
        return v[min(len(v) - 1, int(p * len(v)))]
    hq = [q73([h for h, _ in pl], p) for p in (0.1, 0.5, 0.9)]
    dq = [q73([d for _, d in pl], p) for p in (0.1, 0.5, 0.9)]
    ok = all(abs(a - b) < 5e-5 for a, b in zip(hq, PLAN73["h"])) and all(abs(a - b) < 5e-5 for a, b in zip(dq, PLAN73["d"]))
    return ok, hq, dq


def gate_c(pl):
    worst = 0.0
    for lay in ("wide", "narrow", "wideoff"):
        for m in MS:
            for dn in ("S0", "S1", "S2", "S3", "S4"):
                r = run_cell(dict(arm="main", reader="G", par=0.0, dist=dn, layout=lay, m=m, k=3), pl, reps=3)
                worst = max(worst, abs(r["rho_med"] - 1.0), abs(r["ed_med"]), abs(r["eh_med"]))
    ok_main = worst < 1e-9
    worst1 = 0.0
    for dn in ("S0", "S1", "S2", "S3", "S4"):
        r = run_cell(dict(arm="m1", reader="G", par=0.0, dist=dn, layout="wide", m=1, k=3), pl, reps=3)
        worst1 = max(worst1, abs(r["rho_med"] - FACTOR[dn]))
    return ok_main and worst1 < 1e-9, worst, worst1


def closed_report(pl):
    out = []
    P0 = Place(pl, "S0")
    out.append(f"placements: {len(pl)} first looks (rm64, D); mean h {P0.Eh:.4f}, mean d {P0.Ed:.4f}; "
               f"d q10/50/90 {quant(sorted(d for _, d in pl), 0.1):.4f}/{quant(sorted(d for _, d in pl), 0.5):.4f}/"
               f"{quant(sorted(d for _, d in pl), 0.9):.4f}; h q10/50/90 {quant(sorted(h for h, _ in pl), 0.1):.4f}/"
               f"{quant(sorted(h for h, _ in pl), 0.5):.4f}/{quant(sorted(h for h, _ in pl), 0.9):.4f}")
    for lay in ("wide", "narrow"):
        for m in MS:
            hs, ds = anchor_positions(lay, m)
            out.append(f"Sxx {lay} m{m}: d {sxx(ds):.4f} h {sxx(hs):.4f}")
    out.append("closed-form P95|rho-1| (first order), G readers; f = 0.9 / 1.0 / 1.1; k = 3, 5, 10")
    for s in SIGMAS:
        for lay in ("wide", "narrow"):
            for m in MS:
                row = []
                for k in KS:
                    row.append("/".join(f"{closed_p95(s, f, lay, m, k)[0]:.4f}" for f in (0.9, 1.0, 1.1)))
                kn = closed_k_needed(s, 0.9, lay, m)
                out.append(f"  G{s} {lay:6s} m{m}: " + "  ".join(f"k{k} {v}" for k, v in zip(KS, row))
                           + f"   k needed for 3% at f=0.9: {kn:.1f} (calls {kn * m:.0f})")
    out.append("closed-form sd of the residual shift at the stands' mean placement (departure, f = 0.9; height)")
    for s in SIGMAS:
        for lay in ("wide", "narrow"):
            for m in MS:
                out.append(f"  G{s} {lay:6s} m{m}: " + "  ".join(
                    f"k{k} d {closed_shift_sd(s, 0.9, lay, m, k, P0.Ed, 'd'):.4f} h {closed_shift_sd(s, 1.0, lay, m, k, P0.Eh, 'h'):.4f}"
                    for k in KS))
    out.append("m1 (the 1787 anchor alone), sigma = 0: e_d = (f - 1) * mean d  [S1/S2]; S3/S4 the same")
    for dn in ("S1", "S2", "S3", "S4"):
        P = Place(pl, dn)
        g, _ = dist_fn(dn)
        out.append(f"  {dn}: rho {FACTOR[dn]}; e_d {(P.Eg - g(0.0)) - P.Ed:+.4f}")
    out.append("I readers: rho from expected reads (first moment), per jitter, layout, m, distortion S0..S4")
    for j in JITTERS:
        for lay in ("wide", "narrow", "wideoff"):
            for m in MS:
                vals = []
                for dn in ("S0", "S1", "S2", "S3", "S4"):
                    vals.append(f"{closed_int_rho(j, dn, lay, m, Place(pl, dn)):.4f}")
                out.append(f"  I{j} {lay:7s} m{m}: " + " ".join(vals))
    out.append("I readers: per-read sd in steps, sqrt(j^2 + 1/12): " + ", ".join(
        f"j {j}: {math.sqrt(j * j + 1 / 12):.3f} steps = {Q * math.sqrt(j * j + 1 / 12):.4f} cone" for j in JITTERS))
    out.append("C1 at sigma = 0, wide: mean rho, rho at d = 0.05/0.2/0.75, share of stands outside 3%, lack-of-fit deviations")
    for m in MS:
        mr, refs, o, dev = closed_c1("wide", m, pl)
        out.append(f"  m{m}: mean rho {mr:.4f}; ref {' '.join(f'{v:.4f}' for v in refs)}; out3 {o:.3f}; "
                   f"deviations {' '.join(f'{v:+.4f}' for v in dev)}")
    out.append("slope-test power, departure, exact noncentral t (two-sided 1%), |b - 1| = 0.1 (S1-S4, and C5 at 1/1.1)")
    for s in SIGMAS:
        for lay in ("wide", "narrow"):
            for m in MS:
                row = []
                for k in KS:
                    row.append(f"k{k} {closed_slope_power(s, 0.1, lay, m, k):.3f}")
                out.append(f"  G{s} {lay:6s} m{m}: " + " ".join(row))
    out.append("C1 lack-of-fit power, departure, exact noncentral F (1%), wide")
    for s in (0.01, 0.05):
        for m in (3, 5):
            out.append(f"  G{s} m{m}: " + " ".join(f"k{k} {closed_lof_power(s, m, k, pl):.3f}" for k in KS))
    out.append("C5 slope-test power: as above with |b - 1| = 1 - 1/1.1 = 0.0909 and the slope's SE on the declared places")
    for s in (0.01, 0.05):
        for m in MS:
            hs, ds = anchor_positions("wide", m)
            td = [x if x == 0.0 else C5_F * x for x in ds]
            out.append(f"  G{s} m{m}: " + " ".join(
                f"k{k} {power_t((1.0 - 1.0 / C5_F) / (s / math.sqrt(k * sxx(td))), m * k - 2):.3f}" for k in KS))
    return out


def closed_slope_power(sigma, dev, layout, m, k):
    hs, ds = anchor_positions(layout, m)
    return power_t(dev / (sigma / math.sqrt(k * sxx(ds))), m * k - 2)


def closed_lof_power(sigma, m, k, pl):
    _, _, _, dev = closed_c1("wide", m, pl)
    lam = k * sum(v * v for v in dev) / sigma ** 2
    return power_f(lam, m - 2, m * (k - 1))


# ---- run --------------------------------------------------------------------------------------------------

def fmt(r):
    c = r["cell"]
    s = (f"{c['arm']:4s} {c['reader']}{c['par']:<5} {c['dist']} {c['layout']:7s} m{c['m']} k{c['k']:<2d} calls {r['calls']:3d} | "
         f"rho {r['rho_med']:.4f} [{r['rho_lo']:.4f}, {r['rho_hi']:.4f}] P95|rho-1| {r['p95_absrho']:.4f} "
         f"out3 {r['out3']:.3f} {'UNDER3' if r['under3'] else 'over3 '} | e_d {r['ed_med']:+.4f} P95|e_d| {r['ed_p95abs']:.4f} "
         f"e_h {r['eh_med']:+.4f} P95|e_h| {r['eh_p95abs']:.4f} rms_d {r['rmsd_med']:.4f}")
    if r["slope_d"] is not None:
        s += f" | slope_d {r['slope_d']:.3f} slope_h {r['slope_h']:.3f}"
    if r["lof_d"] is not None:
        s += f" lof_d {r['lof_d']:.3f} lof_h {r['lof_h']:.3f}"
    if c["arm"] == "C1":
        s += " | rho@d " + "/".join(f"{v:.4f}" for v in r["ref_med"])
    if r["fails"]:
        s += f" | FAILED calibrations {r['fails']}"
    return s


def cheapest_under3(results, reader, par, layout):
    """Cheapest (calls, then k) cell with UNDER3 in all four 10% distortions S1-S4."""
    best = None
    for m in MS:
        for k in KS:
            keys = [cell_key(dict(arm="main", reader=reader, par=par, dist=dn, layout=layout, m=m, k=k))
                    for dn in ("S1", "S2", "S3", "S4")]
            if all(kk in results for kk in keys) and all(results[kk]["under3"] for kk in keys):
                cand = (k * m, k, m)
                if best is None or cand < best:
                    best = cand
    return best


def main():
    mode = sys.argv[1] if len(sys.argv) > 1 else "closed"
    for line in preamble(mode):
        print(line, flush=True)
    pl = placements()
    ok_s, hq, dq = gate_s()
    print(f"G-s stand_start copy vs #73 plan-output (plan73, 300 stands): h {['%.4f' % v for v in hq]} "
          f"d {['%.4f' % v for v in dq]} -> {'PASS' if ok_s else 'FAIL'}", flush=True)
    ok_c, w, w1 = gate_c(pl)
    print(f"G-c sigma = 0: worst |rho-1|, |e| over main affine cells {w:.2e}; m1 worst |rho - f| {w1:.2e} -> "
          f"{'PASS' if ok_c else 'FAIL'}", flush=True)
    interpretable = ok_s and ok_c
    if mode == "closed":
        for line in closed_report(pl):
            print(line, flush=True)
        print(f"wall {time.time() - T_START:.1f} s")
        return
    if mode == "timing":
        cells = [dict(arm="main", reader="G", par=0.05, dist="S1", layout="wide", m=5, k=10),
                 dict(arm="main", reader="I", par=0.5, dist="S3", layout="wide", m=5, k=10),
                 dict(arm="C3", reader="G", par=0.05, dist="S1", layout="wide", m=5, k=10)]
        for c in cells:
            t0 = time.time()
            run_cell(c, pl, reps=500, noise_prefix="timing77")
            print(f"timing {cell_key(c)}: {time.time() - t0:.2f} s per 500 replicates (no statistic printed)", flush=True)
        n = sum(len(v) for _, v in stages())
        print(f"cells in the frozen run: {n}; wall {time.time() - T_START:.1f} s")
        return
    if mode != "run":
        raise SystemExit("mode: closed | timing | run")
    results, status = {}, {}
    cut = False
    with mp.Pool(WORKERS, initializer=_init) as pool:
        for name, cells in stages():
            if cut:
                status[name] = "INCOMPLETE (not started: an earlier stage was cut)"
                continue
            t0 = time.time()
            got = []
            for r in pool.imap(_job, cells, chunksize=4):
                got.append(r)
                if time.time() - T_START > WALL_CAP:
                    cut = True
                    break
            if cut:
                pool.terminate()
                status[name] = f"INCOMPLETE (wall cap reached after {len(got)} of {len(cells)} cells)"
                continue
            status[name] = f"complete: {len(cells)} cells in {time.time() - t0:.1f} s"
            for r in got:
                results[r["key"]] = r
            print(f"== stage {name}: {status[name]}", flush=True)
            if not SMOKE:
                for r in got:
                    print(fmt(r), flush=True)
    print("== stage status: " + json.dumps(status), flush=True)
    print("== cheapest (calls, k, m) bringing all four 10% squeezes (S1-S4) under 3% (out3 <= 5%), main arm:", flush=True)
    for rk, par in ([] if SMOKE else [("G", s) for s in SIGMAS] + [("I", j) for j in JITTERS]):
        lays = ("wide", "narrow") if rk == "G" else ("wide", "narrow", "wideoff")
        for lay in lays:
            print(f"  {rk}{par} {lay}: {cheapest_under3(results, rk, par, lay)}", flush=True)
    print(f"interpretable: {interpretable}", flush=True)
    with open(OUTJSON, "w") as fh:
        json.dump(dict(tracker="#77", preamble=preamble(mode), gates=dict(G_s=ok_s, G_c=ok_c), interpretable=interpretable,
                       status=status, results=results, wall_s=time.time() - T_START), fh, sort_keys=True)
    print(f"wall {time.time() - T_START:.1f} s; results77.json written", flush=True)


if __name__ == "__main__":
    main()
