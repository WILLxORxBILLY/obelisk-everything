# SPDX-License-Identifier: MIT
"""Shared-bias sensitivity of the pooled decision (tracker #73), in the declared synthetic system only.

Run record: records/runs/20261027-shared-bias/ (brief.md, predictions.md). Owner quintus-prime. Tracker #73.

Question. SCOPE-V2 v2.1 (#64) needs blur independent from stand to stand (condition (a)). A bias shared by
every stand is added N times (E9). How large a shared bias does the pooled decision tolerate before it names
the wrong drawing, and does the scope's second-reader check ((a2): the mean-difference test and the
trend-with-date test) catch it?

Machinery. Copied from records/runs/20261027-real-motion-scope-v2/pilot64.py (blob e63ac53f..., not edited):
the statistics helpers, provenance, stand_start, gen_job, score, sign_test, argmin3, line_sse_hd, counts and
rule_selftest are copied verbatim. Changed in the copies: `looks` (pilot64's `blurred` plus a reader
distortion), `stand_stats` (a check sigma per coordinate; identical arithmetic to pilot64 when the two are
equal), `decide` (pilot64's decide_batch, family PS only, condition (a) not applied: see below). Imported
unchanged as pilot64 does: records/runs/20261027-real-motion-scope/timescale_check.py and
timescale_check_v2.py, records/runs/20261024-ident-protocol/lik.py; worlds from the package.

Frozen design (predictions.md §0 repeats it):
  pool      the default pool D of pilot64 with ITS keys (prefix rm64): the same 2,000 stands, paces, noise-free
            records and reader-A noise as #64. N in {10, 20, 40}: 200, 100, 50 nested batches per truth.
  looks     four per stand (three windows), Gaussian blur 0.01 on height and departure (azimuth exact).
  decision  the governing family of v2.1: stand by stand (PS); checks (d) sign test, (b) zone 0.35, W, M,
            G1, G2 at the check sigma x1.25; k_min(N) stands must pass. Condition (a) is NOT applied in the
            decision arm: it measures what the pooled decision answers when the shared bias goes unchecked.
            (For rounding, (a1) fails by construction; the decision arm is pilot64's `no_a`.)
            Timed answer governs (per-stand rate); route-only beside (W-033).
  reader A  every look of every stand gets the same distortion g, then the Gaussian blur:
              look = g(true height, true departure) + (e_h, e_d)          [families a-d]
              look = round(true + (e_h, e_d)) to the lattice               [family e, #52 probe A]
            then height clipped to [0, 0.999] (lik.H_MAX) and the axis distance to >= 0 (both counted).
            a  height offset   +-0.005, +-0.01, +-0.02, +-0.05
            b  departure offset, the same sizes
            c  both offsets, the same signed size in both coordinates (+s, +s) and (-s, -s)
            d  departure x f and height x f, f in {0.8, 0.9, 1.1, 1.25}
            e  e1: height and departure to steps of 0.1 (height capped at 0.9, departure >= 0) after the
                   0.01 jitter: pilot64's `round` model exactly;
               e2: height to 0.1, departure to 0.25 (#52 probe A's round_d0.25) after the 0.01 jitter.
  check sigma  per coordinate, sigma_look = sqrt(0.01^2 + q^2/12) (q = 0 for a-d), times 1.25.
  reader B  (detection arm) its own Gaussian blur 0.01 (keys st73|noiseB) and one of:
              clean   no distortion;
              same    A's distortion (the shared case);
              mirror  offsets: the opposite sign; factors: the paired factor (0.8<->1.25, 0.9<->1.1);
                      rounding: the same steps on a lattice shifted by half a step;
              indep   per batch, drawn at random (key st73|indep|...) from the family's options of the same
                      size: offsets {+s, -s} (c: {(+s,+s), (-s,-s)}); factors {f, paired f}; rounding: the
                      same steps on a lattice with a uniform random phase per coordinate.
  tests     (a2) as SCOPE-V2 §3.1, each two-sided at 1%:
              T1h, T1d  one-sample t on the per-look differences A - B (height; departure), 4N looks;
              T2h, T2d  Pearson correlation of the per-window differences of the two readers' displacements
                        with the window's date (midpoint), 3N windows;
              detected  any of the four.
            Beside, labelled NOT the scope's: T3h, T3d, correlation of the per-look differences with the
            look's date.
  dates     synthetic, used only by T2/T3: stand i's first look at U_i ~ U(0, 10), looks every G_i ~ U(0.5, 2)
            (key st73|date|D|i). The decision never sees them (per-stand fitted pace, as pilot64).
  control   detection only, no decision: reader A = the undistorted looks plus a date-linked height drift
            0.002 x (date - 5); B clean, and B with the same drift.
  gates     G-a: the undistorted condition reproduces #64's results.json tallies for
                 D|gauss|0.01|n3|x1.25|PS|all|N10/N20/N40 exactly;
            G-b: e1 reproduces D|round|0.01|n3|x1.25|PS|no_a|N10/N20/N40 exactly.
            A failed gate: everything is printed, nothing is interpreted.

Order, budget, stops. Stages run in this frozen order, each completely before the next: 1 generate D;
2 base; 3 e1 (the two gates); 4 family d (departure factors 0.8, 0.9, 1.1, 1.25, then height factors; first
because it is predicted to matter most); 5 family a (sizes ascending, + then -); 6 family b; 7 e2; 8 family c
(last: predicted to repeat family b, so a cut costs the least there). A wall cap of 33 minutes from process start stops dispatch;
the stage in progress and every later stage are INCOMPLETE and nothing is tallied on their stands. Stage 1
cut blocks everything; stage 2 or 3 cut leaves its gate unchecked and nothing is interpreted. The tallies and
the print take about a minute, inside the brief's 35. 4 workers.

Usage (from an EMPTY working directory):
  /usr/bin/python3 -u shared73.py run  [CACHE] [WORKERS]    # the pilot; results73.json beside this file
  /usr/bin/python3 -u shared73.py plan [CACHE] [WORKERS]    # noise-free, UNDISTORTED geometry (keys plan73)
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
SCOPE1 = os.path.join(ROOT, "records", "runs", "20261027-real-motion-scope")
SCOPE2 = os.path.join(ROOT, "records", "runs", "20261027-real-motion-scope-v2")
sys.path.insert(0, SCOPE1)
import timescale_check as T  # noqa: E402
import timescale_check_v2 as V  # noqa: E402

lik = T.lik
D = T.D
NK = len(T.KS)
DT = T.DT
DEFAULT_CACHE = os.path.join(ROOT, "records", "runs", "20261027-ident-test-v5", "work", "sector_cache.json")
CACHE_BLOB = "5ec09901ab5199ccddd8946c2c515a40c839dfb9"
PILOT64_BLOB = "e63ac53fca35d00d8c75af62c1854eb3eb9af78c"
PREDICTIONS = os.path.join(HERE, "predictions.md")

SMOKE = os.environ.get("SHARED73_SMOKE") == "1"   # wiring test only: tiny counts, other keys, output elsewhere
PREFIX = "smoke73" if SMOKE else "rm64"            # rm64: #64's stands, paces and reader-A noise (gate G-a)
OUT = os.environ.get("SHARED73_OUT", HERE) if SMOKE else HERE
S = 80 if SMOKE else 2000
NS = (10, 20, 40)
SIGMA = 0.01
FACTOR = 1.25
Z_H = 0.35
H_CAP = 0.9
EPS = 1e-9
MASKS = {3: (1, 2, 3, 4, 5, 6, 7)}
N_W = 3
WALL_CAP = (4.0 if SMOKE else 33.0) * 60.0
SIZES = (0.005, 0.01, 0.02, 0.05)
FACS = (0.8, 0.9, 1.1, 1.25)
PAIR = {0.8: 1.25, 1.25: 0.8, 0.9: 1.1, 1.1: 0.9}
DRIFT_C = 0.002


# ---- the distortions -----------------------------------------------------------------------------------

def dist(name, **kw):
    return dict(name=name, **kw)


def build_conditions():
    """The frozen list, in run order. family: base, a, b, c, d, e."""
    out = [dist("base", fam="base"), dist("e1", fam="e", qh=0.1, qd=0.1)]
    for coord in ("d", "h"):
        for f in FACS:
            out.append(dist(f"d_{coord}x{f}", fam="d", coord=coord, f=f))
    for fam, coords in (("a", "h"), ("b", "d"), ("e2", None), ("c", "hd")):
        if fam == "e2":
            out.append(dist("e2", fam="e", qh=0.1, qd=0.25))
            continue
        for s in SIZES:
            for sign in (1, -1):
                v = sign * s
                out.append(dist(f"{fam}{'+' if sign > 0 else '-'}{s}", fam=fam, size=s, sign=sign,
                                oh=v if "h" in coords else 0.0, od=v if "d" in coords else 0.0))
    return out


CONDS = build_conditions()


def g_map(c, h, d):
    """The distortion applied to a true (height, departure), families base and a-d."""
    if c["fam"] in ("a", "b", "c"):
        return h + c["oh"], d + c["od"]
    if c["fam"] == "d":
        return (h, c["f"] * d) if c["coord"] == "d" else (c["f"] * h, d)
    return h, d


def round_to(x, q, phase):
    return round((x - phase) / q) * q + phase


def looks(recs0, c, rng, phase=(0.0, 0.0), clipct=None):
    """Observed looks (x, y, h) of one reader. rng yields the Gaussian blur (eh then ed per look, the order of
    pilot64's `blurred`, so base and e1 reproduce its looks exactly)."""
    out = []
    for p in recs0:
        eh, ed = rng.gauss(0.0, SIGMA), rng.gauss(0.0, SIGMA)
        r, th, h = lik.to_rh(p)
        d = r - (1.0 - h)
        if c["fam"] == "e":
            h2 = min(H_CAP, max(0.0, round_to(h + eh, c["qh"], phase[0])))
            d2 = max(0.0, round_to(d + ed, c["qd"], phase[1]))
        else:
            gh, gd = g_map(c, h, d)
            h2, d2 = gh + eh, gd + ed
        if c["fam"] not in ("base", "e"):
            if h2 > lik.H_MAX or h2 < 0.0:
                h2 = min(lik.H_MAX, max(0.0, h2))
                if clipct is not None:
                    clipct[0] += 1
            if d2 + 1.0 - h2 < 0.0:
                d2 = h2 - 1.0
                if clipct is not None:
                    clipct[1] += 1
        out.append(lik.to_xyz(d2 + 1.0 - h2, th, h2))
    return out


def sigma_look(c):
    if c["fam"] == "e":
        return (math.sqrt(SIGMA ** 2 + c["qh"] ** 2 / 12.0), math.sqrt(SIGMA ** 2 + c["qd"] ** 2 / 12.0))
    return SIGMA, SIGMA


def b_options(c):
    """Reader B's distortion per option: (condition dict, lattice phase)."""
    clean = (dist("clean", fam="base"), (0.0, 0.0))
    if c["fam"] == "base":
        return {"clean": clean, "same": clean}
    same = (c, (0.0, 0.0))
    if c["fam"] in ("a", "b", "c"):
        mir = dict(c, oh=-c["oh"], od=-c["od"])
        return {"clean": clean, "same": same, "mirror": (mir, (0.0, 0.0))}
    if c["fam"] == "d":
        return {"clean": clean, "same": same, "mirror": (dict(c, f=PAIR[c["f"]]), (0.0, 0.0))}
    return {"clean": clean, "same": same, "mirror": (c, (c["qh"] / 2.0, c["qd"] / 2.0))}


# ---- copied verbatim from pilot64.py (blob e63ac53f...) --------------------------------------------------

def _gser(a, x):
    s = term = 1.0 / a
    ap = a
    for _ in range(10000):
        ap += 1.0
        term *= x / ap
        s += term
        if abs(term) < abs(s) * 1e-15:
            break
    return s * math.exp(-x + a * math.log(x) - math.lgamma(a))


def _gcf(a, x):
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


def chi2_cdf(x, k):
    if x <= 0:
        return 0.0
    a, xx = k / 2.0, x / 2.0
    return _gser(a, xx) if xx < a + 1.0 else 1.0 - _gcf(a, xx)


_CHI2Q = {}


def chi2_99(k):
    """99% point of chi-square with k degrees of freedom (bisection on the regularised gamma)."""
    if k not in _CHI2Q:
        lo, hi = 0.0, 10.0 * k + 100.0
        for _ in range(200):
            mid = 0.5 * (lo + hi)
            if chi2_cdf(mid, k) < 0.99:
                lo = mid
            else:
                hi = mid
        _CHI2Q[k] = 0.5 * (lo + hi)
    return _CHI2Q[k]


def binom_upper(n, k, p):
    """P(Binomial(n, p) >= k)."""
    return sum(math.comb(n, i) * p ** i * (1 - p) ** (n - i) for i in range(k, n + 1))


def _betacf(a, b, x):   # copied from records/runs/20261027-rule-floor/rule_floor.py (Clopper-Pearson)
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


def cp_upper(k, n):
    if n == 0 or k == n:
        return 1.0
    lo, hi = 0.0, 1.0
    for _ in range(200):
        mid = 0.5 * (lo + hi)
        if betainc(k + 1, n - k, mid) < 0.975:
            lo = mid
        else:
            hi = mid
    return 0.5 * (lo + hi)


def blob_id(path):
    with open(path, "rb") as fh:
        data = fh.read()
    return hashlib.sha1(b"blob %d\0" % len(data) + data).hexdigest()


def git(*args):
    return subprocess.run(["git", "-C", ROOT, *args], capture_output=True, text=True).stdout.strip()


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


def gen_job(args):
    """Noise-free records (4 looks) of one stand under the three drawings, from the package."""
    prefix, pool, i = args
    from obelisk.cells import Configuration
    from obelisk.flow import FlowCell, FlowSetting
    from obelisk.worlds.flow_world import generate_flow_world
    r, th, h, pace, special = stand_start(prefix, pool, i)
    out = {}
    for d in D:
        w = generate_flow_world(seed=i, n_cells=1, n_records=4, interval=DT * pace, setting=FlowSetting(drawing=d),
                                start=Configuration([FlowCell("c1", r * math.cos(th), r * math.sin(th), h).to_cell()]))
        out[d] = [(p.x, p.y, p.height) for p in (c.cells()[0].place() for c in w.configurations)]
    return pool, i, {"pace": pace, "special": special, "h0": h, "dep0": r - (1.0 - h), "recs": out}


def score(recs, n_w, sig_route):
    """fit[x][mask] = min over the rate grid of the summed squared end distances over the windows in mask
    (bit w = window w); route[x][w] = lik.route_distance^2."""
    fit, route = [], []
    for x in D:
        g, rr = [], []
        for w in range(n_w):
            pl, _ = T.places_at(recs[w], x)
            e = recs[w + 1]
            g.append([math.dist(e, p) ** 2 for p in pl])
            rr.append(lik.route_distance(T._M, recs[w], e, x, sig_route) ** 2)
        f = {}
        for mask in MASKS[n_w]:
            ws = [w for w in range(n_w) if mask >> w & 1]
            f[mask] = min(sum(g[w][k] for w in ws) for k in range(NK))
        fit.append(f)
        route.append(rr)
    lik._MEMO.clear()
    return fit, route


def hd(p):
    r, _, h = lik.to_rh(p)
    return h, r - (1.0 - h)


def line_sse_hd(pts):
    n = len(pts)
    tm = (n - 1) / 2.0
    stt = sum((t - tm) ** 2 for t in range(n))
    sse = 0.0
    for c in range(2):
        y = [p[c] for p in pts]
        ym = sum(y) / n
        b = sum((t - tm) * (v - ym) for t, v in enumerate(y)) / stt
        sse += sum((v - ym - b * (t - tm)) ** 2 for t, v in enumerate(y))
    return sse


def sign_test(stats_list):
    moved = sum(1 for s in stats_list for v in s["signs"] if v)
    withr = sum(1 for s in stats_list for v in s["signs"] if v == 1)
    against = moved - withr
    if moved < 8:
        return "no_count", moved, withr
    if withr / moved >= 0.75 and binom_upper(moved, withr, 0.5) <= 0.05:
        return "with", moved, withr
    if against / moved >= 0.5 and binom_upper(moved, against, 0.10) <= 0.01:
        return "against", moved, withr
    return "undecided", moved, withr


def argmin3(v, key):
    b = min(v)
    tied = [k for k in range(3) if v[k] == b]
    return tied[0] if len(tied) == 1 else random.Random(key).choice(tied)


def counts(tal):
    """The frozen counting rule (SCOPE-V2 §5; predictions.md §0): every truth named in >= 80% of its batches,
    wrong among named <= 5% with a Clopper-Pearson 95% upper bound <= 15%."""
    for tr in D:
        r = tal[tr]
        if r["named"] < 0.8 * r["batches"]:
            return False
        if r["wrong_t"] > 0.05 * r["named"] or cp_upper(r["wrong_t"], r["named"]) > 0.15:
            return False
    return True


def rule_selftest():
    """The counting rule on adversarial score tables (SCOPE-V2 §5.4), before any scoring."""
    def tal(rows):
        return {tr: {"batches": 50, "named": nm, "wrong_t": w} for tr, (nm, w) in zip(D, rows)}
    cases = {"perfect, every truth named": (tal([(50, 0), (50, 0), (50, 0)]), True),
             "always names the sweep": (tal([(50, 50), (50, 50), (50, 0)]), False),
             "tent-sweep perfect, tent-sector at chance": (tal([(50, 25), (50, 25), (50, 0)]), False),
             "tent rarely named, never wrong when named": (tal([(10, 0), (50, 0), (50, 0)]), False),
             "3 of 50 wrong under one truth (6%)": (tal([(50, 3), (50, 0), (50, 0)]), False),
             "2 of 40 named wrong (5%, upper 16.9%)": (tal([(40, 2), (50, 0), (50, 0)]), False),
             "1 of 50 wrong under each truth": (tal([(50, 1), (50, 1), (50, 1)]), True)}
    out = []
    for name, (t, want) in cases.items():
        got = counts(t)
        out.append(f"  rule self-test: {name}: counts={got} (required {want}){'' if got == want else '  FAILED'}")
    return out, all(counts(t) == want for t, want in cases.values())


# ---- changed copies ----------------------------------------------------------------------------------------

def score_job(args):
    """One stand under one reader-A distortion: looks and scores for the three truths."""
    prefix, i, c, worlds = args
    sh, sd = sigma_look(c)
    sr = math.sqrt((sh * sh + sd * sd) / 2.0) if sh != sd else sh
    out = {}
    clip = [0, 0]
    for name, recs0 in worlds.items():
        rng = random.Random(f"{prefix}|noise|D|{i}|{SIGMA!r}")   # pilot64's key: truth- and model-free
        recs = looks(recs0[: N_W + 1], c, rng, clipct=clip)
        fit, route = score(recs, N_W, sr)
        out[name] = {"looks": recs, "fit": fit, "route": route}
    return i, c["name"], out, clip


def keep_window2(rec, sh, sd):
    if sh == sd:
        return V.keep_window(rec, sh)
    r, _, h = lik.to_rh(rec)
    r, h, landed = lik.onto_domain(r, h)
    dep = r - (1.0 - h)
    return not (landed or dep <= 3 * sd or h <= 3 * sh)


def stand_stats(rec, c):
    """pilot64's stand_stats with a check sigma per coordinate (identical arithmetic when they are equal)."""
    n = N_W
    sl = sigma_look(c)
    sh, sd = FACTOR * sl[0], FACTOR * sl[1]
    looks_ = rec["looks"][: n + 1]
    pts = [hd(p) for p in looks_]
    wins = [w for w in range(n) if keep_window2(looks_[w], sh, sd)]
    mask = sum(1 << w for w in wins)
    dh0, dd0 = pts[n][0] - pts[0][0], pts[n][1] - pts[0][1]
    if sh == sd:
        m_stat = (dh0 ** 2 + dd0 ** 2) / (2.0 * sh * sh)
        sse = line_sse_hd(pts) / (sh * sh)
        sc2 = sh * sh
    else:
        m_stat = dh0 ** 2 / (2.0 * sh * sh) + dd0 ** 2 / (2.0 * sd * sd)
        sse = line_sse_hd([(a, 0.0) for a, _ in pts]) / (sh * sh) + line_sse_hd([(0.0, b) for _, b in pts]) / (sd * sd)
        sc2 = (sh * sh + sd * sd) / 2.0
    rounding = c["fam"] == "e"
    th_ = max(1.96 * math.sqrt(2.0) * sh, c["qh"] if rounding else 0.0)
    td_ = max(1.96 * math.sqrt(2.0) * sd, c["qd"] if rounding else 0.0)
    signs = []
    for w in range(n):
        dh, dd = pts[w + 1][0] - pts[w][0], pts[w + 1][1] - pts[w][1]
        fall = dh < -th_ - EPS or dd < -td_ - EPS
        rise = dh > th_ + EPS or dd > td_ + EPS
        signs.append(0 if not (fall or rise) else (2 if rise else 1))
    fits = [rec["fit"][x].get(mask, None) if mask else None for x in range(3)]
    routes = [sum(rec["route"][x][w] for w in wins) for x in range(3)]
    best = min(fits) if mask else None
    return {"h0": pts[0][0], "wins": wins, "nw": len(wins), "m": m_stat, "sse": sse, "sc2": sc2, "signs": signs,
            "fits": fits, "routes": routes, "best": best}


def decide(sts, N, key):
    """pilot64 decide_batch, family PS, ablation no_a (condition (a) is the detection arm's)."""
    st, mv, wr = sign_test(sts)
    if st != "with":
        return "d_" + st, None, None, {}
    zone_ok = [s for s in sts if s["h0"] >= Z_H]
    if len(zone_ok) < V.kmin(N):
        return "b_few", None, None, {}
    kept = [s for s in zone_ok if s["nw"] > 0]
    use = []
    for s in kept:
        if s["m"] <= chi2_99(2):
            continue
        if s["sse"] <= chi2_99(2 * (N_W + 1) - 4):
            continue
        if not s["best"] / (6.0 * s["nw"]) / s["sc2"] < s["sse"] / (2 * (N_W + 1) - 4):
            continue
        use.append(s)
    if len(use) < V.kmin(N):
        return "ps_few", None, None, {}
    timed = [sum(s["fits"][x] for s in use) for x in range(3)]
    route = [sum(s["routes"][x] for s in use) for x in range(3)]
    it = argmin3(timed, key + "|timed")
    ir = argmin3(route, key + "|route")
    dis = sum(argmin3(s["fits"], f"{key}|st{j}|t") != argmin3(s["routes"], f"{key}|st{j}|r") for j, s in enumerate(use))
    return "named", it, ir, {"used": len(use), "disagree": dis}


# ---- the detection arm ------------------------------------------------------------------------------------

def t_two_sided(t, df):
    if df <= 0:
        return 1.0
    return betainc(df / 2.0, 0.5, df / (df + t * t))


def p_mean(xs):
    n = len(xs)
    m = sum(xs) / n
    v = sum((x - m) ** 2 for x in xs) / (n - 1)
    if v <= 0.0:
        return 0.0 if m != 0.0 else 1.0
    return t_two_sided(m / math.sqrt(v / n), n - 1)


def p_corr(xs, ys):
    n = len(xs)
    mx, my = sum(xs) / n, sum(ys) / n
    sxx = sum((x - mx) ** 2 for x in xs)
    syy = sum((y - my) ** 2 for y in ys)
    sxy = sum((x - mx) * (y - my) for x, y in zip(xs, ys))
    if sxx <= 0.0 or syy <= 0.0:
        return 1.0
    r = max(-0.999999999, min(0.999999999, sxy / math.sqrt(sxx * syy)))
    return t_two_sided(r * math.sqrt((n - 2) / (1.0 - r * r)), n - 2)


def dates(i):
    rng = random.Random(f"st73|date|D|{i}")
    u, g = rng.uniform(0.0, 10.0), rng.uniform(0.5, 2.0)
    return [u + w * g for w in range(N_W + 1)]


def detect(pairs):
    """pairs: per stand (A looks as (h, d), B looks as (h, d), dates). Returns the five flags at 1%."""
    dh, dd, wdh, wdd, wdt, lt = [], [], [], [], [], []
    for a, b, dts in pairs:
        for w in range(N_W + 1):
            dh.append(a[w][0] - b[w][0])
            dd.append(a[w][1] - b[w][1])
            lt.append(dts[w])
        for w in range(N_W):
            wdh.append((a[w + 1][0] - a[w][0]) - (b[w + 1][0] - b[w][0]))
            wdd.append((a[w + 1][1] - a[w][1]) - (b[w + 1][1] - b[w][1]))
            wdt.append(0.5 * (dts[w] + dts[w + 1]))
    f = {"T1h": p_mean(dh) <= 0.01, "T1d": p_mean(dd) <= 0.01,
         "T2h": p_corr(wdh, wdt) <= 0.01, "T2d": p_corr(wdd, wdt) <= 0.01,
         "T3h": p_corr(dh, lt) <= 0.01, "T3d": p_corr(dd, lt) <= 0.01}
    f["any"] = f["T1h"] or f["T1d"] or f["T2h"] or f["T2d"]
    return f


def b_looks(gen_rec, c_b, phase, i):
    """Reader B's looks (h, d) of one stand under each truth; its own noise, the same for all its options."""
    out = {}
    for tr in D:
        rng = random.Random(f"st73|noiseB|D|{i}|{SIGMA!r}")
        out[tr] = [hd(p) for p in looks(gen_rec["recs"][tr][: N_W + 1], c_b, rng, phase)]
    return out


# ---- tallies --------------------------------------------------------------------------------------------

def tie_label(c):
    if c["name"] == "base":
        return "D|gauss|0.01|n3|x1.25|PS|all"     # pilot64's tie keys (gate G-a)
    if c["name"] == "e1":
        return "D|round|0.01|n3|x1.25|PS|no_a"    # pilot64's tie keys (gate G-b)
    return "st73|" + c["name"]


def tally(c, data, gen):
    """Decision and detection per batch, per N, per truth."""
    st = {i: {tr: stand_stats(data[i][tr], c) for tr in D} for i in range(S)}
    a_hd = {i: {tr: [hd(p) for p in data[i][tr]["looks"]] for tr in D} for i in range(S)}
    dts = {i: dates(i) for i in range(S)}
    opts = b_options(c)
    bl = {name: {i: b_looks(gen[i], cb, ph, i) for i in range(S)} for name, (cb, ph) in opts.items()}
    res = {}
    for N in NS:
        nb = S // N
        lab = tie_label(c)
        for ti, tr in enumerate(D):
            r = {"batches": nb, "named": 0, "wrong_t": 0, "wrong_r": 0, "conf_t": [0, 0, 0], "conf_r": [0, 0, 0],
                 "reasons": {}, "used": 0, "disagree": 0, "det": {}, "wrong_undet": {}, "right_undet": {}}
            for t in range(nb):
                ids = range(t * N, (t + 1) * N)
                oc, it, ir, info = decide([st[i][tr] for i in ids], N, f"{PREFIX}|tie|{lab}|{N}|{t}")
                r["reasons"][oc] = r["reasons"].get(oc, 0) + 1
                wrong = right = False
                if oc == "named":
                    r["named"] += 1
                    r["conf_t"][it] += 1
                    r["conf_r"][ir] += 1
                    r["used"] += info["used"]
                    r["disagree"] += info["disagree"]
                    r["wrong_t"] += it != ti
                    r["wrong_r"] += ir != ti
                    wrong, right = it != ti, it == ti
                # detection, per reader-B option
                choice = {}
                if c["fam"] != "base":
                    rng = random.Random(f"st73|indep|{c['name']}|{N}|{t}")
                    if c["fam"] == "e":
                        choice["indep"] = ("phase", (rng.uniform(0.0, c["qh"]), rng.uniform(0.0, c["qd"])))
                    else:
                        choice["indep"] = ("pick", rng.choice(("same", "mirror")))
                for name in list(opts) + list(choice):
                    if name == "indep":
                        kind, val = choice["indep"]
                        if kind == "pick":
                            pairs = [(a_hd[i][tr], bl[val][i][tr], dts[i]) for i in ids]
                        else:
                            pairs = [(a_hd[i][tr], b_looks(gen[i], c, val, i)[tr], dts[i]) for i in ids]
                    else:
                        pairs = [(a_hd[i][tr], bl[name][i][tr], dts[i]) for i in ids]
                    f = detect(pairs)
                    dct = r["det"].setdefault(name, {k: 0 for k in f})
                    for k, v in f.items():
                        dct[k] += v
                    r["wrong_undet"][name] = r["wrong_undet"].get(name, 0) + (wrong and not f["any"])
                    r["right_undet"][name] = r["right_undet"].get(name, 0) + (right and not f["any"])
            res[(N, tr)] = r
    return res


def control_tally(gen, base_data):
    """Detection only: reader A = undistorted looks + DRIFT_C x (date - 5) in height."""
    out = {}
    clean = dist("clean", fam="base")
    bl = {i: b_looks(gen[i], clean, (0.0, 0.0), i) for i in range(S)}
    for N in NS:
        for tr in D:
            for bname in ("clean", "same_drift"):
                cnt = None
                for t in range(S // N):
                    pairs = []
                    for i in range(t * N, (t + 1) * N):
                        dts_ = dates(i)
                        a = [(h + DRIFT_C * (dts_[w] - 5.0), d) for w, (h, d) in
                             enumerate(hd(p) for p in base_data[i][tr]["looks"])]
                        b = bl[i][tr]
                        if bname == "same_drift":
                            b = [(h + DRIFT_C * (dts_[w] - 5.0), d) for w, (h, d) in enumerate(b)]
                        pairs.append((a, b, dts_))
                    f = detect(pairs)
                    cnt = cnt or {k: 0 for k in f}
                    for k, v in f.items():
                        cnt[k] += v
                out[f"N{N}|{tr}|B {bname}"] = dict(cnt, batches=S // N)
    return out


# ---- provenance and driver --------------------------------------------------------------------------------

def preamble(cache, mode):
    ph = hashlib.sha256(open(PREDICTIONS, "rb").read()).hexdigest() if os.path.exists(PREDICTIONS) else "MISSING"
    pc = git("log", "-1", "--format=%H %cI", "--", os.path.relpath(PREDICTIONS, ROOT))
    lines = [f"shared73 (tracker #73) mode {mode}{' SMOKE' if SMOKE else ''}; HEAD {git('rev-parse', 'HEAD')}; "
             f"predictions.md sha256 {ph}; predictions last committed: {pc or 'NOT COMMITTED'}; cwd {os.getcwd()}",
             f"interpreter {sys.executable} {'.'.join(map(str, sys.version_info[:3]))}; this file blob "
             f"{blob_id(os.path.abspath(__file__))}"]
    p64 = os.path.join(SCOPE2, "pilot64.py")
    b64 = blob_id(p64)
    lines.append(f"  copied-from records/runs/20261027-real-motion-scope-v2/pilot64.py blob {b64}"
                 f"{'' if b64 == PILOT64_BLOB else '  != ' + PILOT64_BLOB}")
    for p in (os.path.join(SCOPE1, "timescale_check.py"), os.path.join(SCOPE1, "timescale_check_v2.py"),
              os.path.join(ROOT, "records", "runs", "20261024-ident-protocol", "lik.py")):
        lines.append(f"  import {os.path.relpath(p, ROOT)} blob {blob_id(p)}")
    for name in ("flow.py", "regions.py", "polar.py", "cells.py", "geometry.py", "worlds/flow_world.py"):
        p = os.path.join(ROOT, "package", "src", "obelisk", name)
        lines.append(f"  package/src/obelisk/{name} blob {blob_id(p)}")
    import obelisk.flow
    lines.append(f"  obelisk.flow resolves to {os.path.realpath(obelisk.flow.__file__)}")
    got = git("hash-object", cache) if os.path.exists(cache) else "MISSING"
    lines.append(f"  sector cache {cache} git hash-object {got}{'' if got == CACHE_BLOB else '  != ' + CACHE_BLOB}")
    dirty = git("status", "--porcelain", "--", os.path.relpath(HERE, ROOT))
    lines.append("  uncommitted in the run folder: " + (dirty.replace("\n", "; ") if dirty else "none"))
    return lines, got == CACHE_BLOB


class Budget:
    def __init__(self):
        self.cut = None

    def left(self):
        return WALL_CAP - (time.time() - T_START)


def run_stage(pool, fn, jobs, label, budget, sink, chunksize=8):
    if budget.cut:
        return False
    t0 = time.time()
    done = 0
    for res in pool.imap(fn, jobs, chunksize=chunksize):
        sink(res)
        done += 1
        if budget.left() <= 0:
            budget.cut = label
            print(f"[cap] wall cap reached in stage {label} after {done}/{len(jobs)} jobs; this stage and all later "
                  f"stages are INCOMPLETE", flush=True)
            return False
    print(f"[stage] {label}: {len(jobs)} jobs, {time.time() - t0:.1f} s wall (process +{time.time() - T_START:.0f} s)",
          flush=True)
    return True


def gate_check(res, c):
    """Exact reproduction of #64's tallies (G-a for base, G-b for e1)."""
    ref = json.load(open(os.path.join(SCOPE2, "results.json")))["main"]
    key = {"base": "D|gauss|0.01|n3|x1.25|PS|all", "e1": "D|round|0.01|n3|x1.25|PS|no_a"}[c["name"]]
    ok = True
    lines = []
    for N in NS:
        for tr in D:
            want = ref[f"{key}|N{N}"]["tally"][tr]
            got = res[(N, tr)]
            same = all(want[k] == got[k] for k in ("batches", "named", "wrong_t", "wrong_r", "conf_t", "conf_r",
                                                    "reasons", "used", "disagree"))
            ok = ok and same
            if not same:
                lines.append(f"  gate {c['name']} N{N} {tr}: MISMATCH want {json.dumps(want)} got "
                             f"{json.dumps({k: got[k] for k in want if k in got})}")
    return ok, lines


def main_run(cache, workers):
    pre, cache_ok = preamble(cache, "run")
    for line in pre:
        print(line, flush=True)
    if not cache_ok:
        print("STOP: sector cache hash differs")
        return 2
    st_lines, st_ok = rule_selftest()
    for line in st_lines:
        print(line, flush=True)
    if not st_ok:
        print("STOP: the counting rule failed its adversarial self-test")
        return 3
    print("conditions, in run order: " + ", ".join(c["name"] for c in CONDS), flush=True)
    budget = Budget()
    gen = {}
    scores = {c["name"]: {} for c in CONDS}
    clips = {c["name"]: [0, 0] for c in CONDS}
    complete = {}

    def sink_gen(res):
        gen[res[1]] = res[2]

    def sink_score(res):
        i, name, out, clip = res
        scores[name][i] = out
        clips[name][0] += clip[0]
        clips[name][1] += clip[1]

    with mp.Pool(workers, initializer=T._init, initargs=(cache,)) as pool:
        complete["gen"] = run_stage(pool, gen_job, [(PREFIX, "D", i) for i in range(S)], "1 generate D", budget,
                                    sink_gen, 16)
        for c in CONDS:
            complete[c["name"]] = complete["gen"] and run_stage(
                pool, score_job, [(PREFIX, i, c, gen[i]["recs"]) for i in range(S)], f"score {c['name']}", budget,
                sink_score)
    print(f"scoring finished at +{time.time() - T_START:.1f} s; cut: {budget.cut or 'none'}", flush=True)

    results = {"tracker": "#73", "preamble": pre, "S": S, "cut": budget.cut, "complete": complete,
               "clips": clips, "conds": CONDS, "gates": {}, "tally": {}, "control": {}}
    for c in CONDS:
        if not complete.get(c["name"]):
            continue
        res = tally(c, scores[c["name"]], gen)
        if c["name"] in ("base", "e1") and not SMOKE:
            ok, lines = gate_check(res, c)
            results["gates"][c["name"]] = ok
            for line in lines:
                print(line, flush=True)
        results["tally"][c["name"]] = {f"N{N}|{tr}": v for (N, tr), v in res.items()}
        print(f"[tally] {c['name']} (+{time.time() - T_START:.0f} s)", flush=True)
    if complete.get("base"):
        results["control"] = control_tally(gen, scores["base"])
    results["interpretable"] = bool(results["gates"].get("base") and results["gates"].get("e1"))
    results["wall_s"] = time.time() - T_START
    with open(os.path.join(OUT, "results73.json"), "w") as f:
        json.dump(results, f, indent=1, sort_keys=True)
    print_summary(results)
    return 0


def print_summary(res):
    print()
    print("GATES " + json.dumps(res["gates"]) + f"  interpretable: {res['interpretable']}")
    print("clips (height clipped, axis distance clipped) per condition: " +
          json.dumps({k: v for k, v in res["clips"].items() if any(v)}))
    print()
    print("Decision arm, PS, x1.25, condition (a) off. Per truth tent | sector | sweep: named/batches, conf_t "
          "(named tent/sector/sweep), timed err % among named, route err %, reasons.")
    for name, tal in res["tally"].items():
        for N in NS:
            parts = []
            for ti, tr in enumerate(D):
                r = tal[f"N{N}|{tr}"]
                e = f"{100.0 * r['wrong_t'] / r['named']:.1f}" if r["named"] else "-"
                er = f"{100.0 * r['wrong_r'] / r['named']:.1f}" if r["named"] else "-"
                rs = ",".join(f"{k}:{v}" for k, v in sorted(r["reasons"].items()) if k != "named")
                parts.append(f"{r['named']}/{r['batches']} [{'/'.join(map(str, r['conf_t']))}] t{e} r{er} {rs}")
            cnt = counts({tr: tal[f"N{N}|{tr}"] for tr in D})
            print(f"{name:12s} N{N:<3d} {'COUNTS' if cnt else '      '} " + " | ".join(parts))
    print()
    print("Detection arm (batches flagged / batches; T1h T1d T2h T2d any [T3h T3d, not the scope's]; "
          "wrong-and-undetected), per reader-B option, pooled over the three truths:")
    for name, tal in res["tally"].items():
        for N in NS:
            opts = list(tal[f"N{N}|tent"]["det"])
            parts = []
            for o in opts:
                tot = {k: sum(tal[f"N{N}|{tr}"]["det"][o][k] for tr in D) for k in
                       ("T1h", "T1d", "T2h", "T2d", "any", "T3h", "T3d")}
                wu = sum(tal[f"N{N}|{tr}"]["wrong_undet"][o] for tr in D)
                nb = 3 * tal[f"N{N}|tent"]["batches"]
                parts.append(f"{o}: {tot['T1h']} {tot['T1d']} {tot['T2h']} {tot['T2d']} any {tot['any']}/{nb} "
                             f"[{tot['T3h']} {tot['T3d']}] wu {wu}")
            print(f"{name:12s} N{N:<3d} " + " ; ".join(parts))
    print()
    print("Control (detection only; date-linked height drift 0.002 per date unit in reader A):")
    for k, v in res["control"].items():
        print(f"  {k:28s} " + " ".join(f"{t} {v[t]}" for t in ("T1h", "T1d", "T2h", "T2d", "any", "T3h", "T3d"))
              + f" / {v['batches']}")
    print(f"\nwall {res['wall_s']:.1f} s (process)")


# ---- planning: noise-free, UNDISTORTED geometry only (keys plan73; no distorted record is scored) ----------

def plan_job(args):
    """Per window, per truth: the true displacement (dh, dd) and each drawing's best-rate predicted
    displacement from the true start (noise-free, undistorted)."""
    prefix, i = args
    _, _, g = gen_job((prefix, "D", i))
    out = {"h0": g["h0"], "dep0": g["dep0"], "pace": g["pace"], "w": {}}
    for tr in D:
        recs = g["recs"][tr]
        rows = []
        for w in range(N_W):
            h1, d1 = hd(recs[w])
            h2, d2 = hd(recs[w + 1])
            pred = {}
            for x in D:
                pl, _ = T.places_at(recs[w], x)
                k = min(range(NK), key=lambda j: math.dist(recs[w + 1], pl[j]))
                ph, pd = hd(pl[k])
                pred[x] = (ph - h1, pd - d1, math.dist(recs[w + 1], pl[k]))
            rows.append({"start": (h1, d1), "disp": (h2 - h1, d2 - d1), "pred": pred})
        lik._MEMO.clear()
        out["w"][tr] = rows
    return i, out


def main_plan(cache, workers, n_plan=300):
    pre, _ = preamble(cache, "plan")
    for line in pre:
        print(line, flush=True)
    with mp.Pool(workers, initializer=T._init, initargs=(cache,)) as pool:
        rows = dict(pool.imap(plan_job, [("plan73", i) for i in range(n_plan)], chunksize=4))
    print(f"noise-free undistorted planning: {n_plan} D stands (keys plan73), wall {time.time() - T_START:.1f} s")

    def q(v, ps=(0.1, 0.5, 0.9)):
        v = sorted(v)
        return "/".join(f"{v[min(len(v) - 1, int(p * len(v)))]:.4f}" for p in ps)

    for tr in D:
        for w in range(N_W):
            dh = [rows[i]["w"][tr][w]["disp"][0] for i in rows]
            dd = [rows[i]["w"][tr][w]["disp"][1] for i in rows]
            ang = [math.degrees(math.atan2(-b, -a)) for a, b in zip(dh, dd)]
            st_h = [rows[i]["w"][tr][w]["start"][0] for i in rows]
            st_d = [rows[i]["w"][tr][w]["start"][1] for i in rows]
            print(f"truth {tr:6s} window {w}: dh q10/50/90 {q(dh)}; dd {q(dd)}; angle inward-from-down deg {q(ang)}; "
                  f"start h {q(st_h)}; start d {q(st_d)}")
        for x in D:
            if x == tr:
                continue
            sep = [rows[i]["w"][tr][w]["pred"][x][2] for i in rows for w in range(N_W)]
            dang = []
            for i in rows:
                for w in range(N_W):
                    a, b = rows[i]["w"][tr][w]["disp"]
                    pa, pb = rows[i]["w"][tr][w]["pred"][x][:2]
                    dang.append(math.degrees(math.atan2(-pb, -pa) - math.atan2(-b, -a)))
            print(f"  truth {tr:6s} vs {x:6s}: per-window best-rate end separation q10/50/90 {q(sep)}; predicted angle "
                  f"minus true angle deg q10/50/90 {q(dang)}")
    allh = [rows[i]["w"][tr][w]["start"][0] for i in rows for tr in D for w in range(N_W)]
    alld = [rows[i]["w"][tr][w]["start"][1] for i in rows for tr in D for w in range(N_W)]
    print(f"window starts, all truths: mean h {sum(allh) / len(allh):.3f}, mean d {sum(alld) / len(alld):.3f}")
    for tr in D:
        dd_ = [rows[i]["w"][tr][w]["start"][1] for i in rows for w in range(N_W)]
        print(f"  {tr}: share of window starts with departure < 0.0875 (W drops them under a -0.05 departure "
              f"offset, noise aside): {sum(1 for v in dd_ if v < 0.0875) / len(dd_):.3f}; < 0.0375: "
              f"{sum(1 for v in dd_ if v < 0.0375) / len(dd_):.3f}")
    print(f"plan wall {time.time() - T_START:.1f} s")
    return 0


if __name__ == "__main__":
    mode = sys.argv[1]
    cache = sys.argv[2] if len(sys.argv) > 2 else DEFAULT_CACHE
    workers = int(sys.argv[3]) if len(sys.argv) > 3 else 4
    sys.exit(main_plan(cache, workers) if mode == "plan" else main_run(cache, workers))
