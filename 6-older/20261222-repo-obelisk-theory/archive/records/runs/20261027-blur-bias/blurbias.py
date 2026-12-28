# SPDX-License-Identifier: MIT
"""Blur bias of the gap (tracker #65).

How far does blur in a cell's recorded place move the gap a reading is made of, and can it flip the
sign of a one-window reading? Declared synthetic system only: the gap is the package's
(obelisk.regions.gap_one_cell for one cell, drawing_gap for two), the motion is the declared
synthetic law (W-030) through obelisk.flow.run at its default setting. Nothing here selects a
drawing, a blur model, a normalization or a reading rule; the design is declared in predictions.md.

Parts (predictions.md, "Design"):
  1  one cell on the reader's grid (heights 0.1..0.9, departure levels 1..4 at 0.10 and 0.25 cone
     units per level): bias = E[gap(blurred, projected)] - gap(true) under #29's isotropic blur
     sigma in {0.01, 0.03, 0.05}, 1,000 antithetic pairs (2,000 draws; 500 pairs in part 2), common random numbers across
     drawings and sigmas; the rounding model of #52 (round_d0.25); the one-window gap change from
     flow.run over 0.25; |grad gap| from flow.gradient.
  2  two cells, the same height and departure, 30/60/90 degrees apart, drawing_gap at its default
     quadrature, 500 antithetic pairs (1,000 draws) per point and sigma.
  3  #29's D seeds 0..199, window 0, per generating drawing: how often the sign of the reading
     (gap at record 0 minus gap at record 1) flips when both records are blurred (500 draws) or
     rounded.
  4  bias differences between drawings at the same point against their paired Monte-Carlo error.

Usage (from anywhere; standard library only, /usr/bin/python3 3.9):
  python3 blurbias.py run      the run: prints the header, runs on 3 workers, writes out/rows.json.gz, analyses
  python3 blurbias.py analyse [OUT]  re-print the analysis from OUT/rows.json.gz (default out/)
  python3 blurbias.py dry OUT  every code path with tiny draws, results written under OUT, nothing printed
                               but timings (development check before the predictions were committed)
"""
from __future__ import annotations

import gzip
import hashlib
import json
import math
import os
import random
import subprocess
import sys
import time
from multiprocessing import Pool

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, "..", "..", ".."))
sys.path.insert(0, os.path.join(ROOT, "records", "runs", "20261024-ident-protocol"))
import lik  # noqa: E402  (imports records/runs/20261023-flow-tent-default/_load.py, then the package)
from obelisk import flow  # noqa: E402
from obelisk.geometry import Place  # noqa: E402
from obelisk.regions import components, drawing_gap, gap_one_cell  # noqa: E402

TRACKER = "tracker #65"
DRAWINGS = ("tent", "sector", "sweep")
SIGMAS = (0.01, 0.03, 0.05)
PAIRS = 1000            # antithetic pairs per point and sigma (2,000 draws), part 1
P2_PAIRS = 500          # antithetic pairs per point and sigma (1,000 draws), part 2 (0.38 s a pair at the default quadrature)
P3_DRAWS = 500          # independent draws per one-window pair and sigma
DT = 0.25
HEIGHTS = tuple(round(0.1 * k, 1) for k in range(1, 10))
LEVELS = (1, 2, 3, 4)
CONVS = (0.10, 0.25)
P2_POINTS = (((0.7, 0.5), 30), ((0.7, 0.5), 60), ((0.7, 0.5), 90), ((0.5, 0.25), 60),
             ((0.5, 0.25), 30), ((0.5, 0.25), 90))
P2_REQUIRED = 4         # the first four are the priority points; the rest run only if the clock allows
GUARD = 26 * 60         # an optional part-2 job does not start after this many seconds
N_WORKERS = 3
P3_SEEDS = 200
PROV_SEEDS = 10
PINS = ("package/src/obelisk/regions.py", "package/src/obelisk/polar.py", "package/src/obelisk/flow.py",
        "package/src/obelisk/geometry.py", "records/runs/20261024-ident-protocol/lik.py",
        "records/runs/20261023-flow-tent-default/_load.py", "records/runs/20261027-blur-bias/blurbias.py")
STATE_PATH = os.path.join(ROOT, "records", "runs", "20261025-ident-test-v4", "state.json.gz")

T0 = None
STATE = None
DRY = False


def init(t0, dry):
    global T0, STATE, DRY, PAIRS, P2_PAIRS, P3_DRAWS
    T0, DRY = t0, dry
    if dry:   # development check only: tiny draws
        PAIRS, P2_PAIRS, P3_DRAWS = 3, 3, 3
    STATE = json.load(gzip.open(STATE_PATH))["truths"]


# ---- places -----------------------------------------------------------------------

def project(x, y, h):
    """lik.onto_domain on (r, h), azimuth kept; returns the place and which rule fired."""
    r, th = math.hypot(x, y), math.atan2(y, x)
    clip = h < 0.0 or h > lik.H_MAX
    r2, h2, landed = lik.onto_domain(r, h)
    return (r2 * math.cos(th), r2 * math.sin(th), h2), clip, landed


def round_place(x, y, h):
    """#52's round_d0.25 (probe_blur.py): height to tenths in [0, 0.9], departure to 0.25 steps >= 0."""
    r, th = math.hypot(x, y), math.atan2(y, x)
    d = r - (1.0 - h)
    h = min(0.9, max(0.0, round(h / 0.1) * 0.1))
    d = max(0.0, round(d / 0.25) * 0.25)
    r2 = d + 1.0 - h
    return (r2 * math.cos(th), r2 * math.sin(th), h)


def gap1(p, drawing):
    return gap_one_cell(math.hypot(p[0], p[1]), p[2], drawing)


def gapn(ps, drawing):
    return drawing_gap([Place(*p) for p in ps], drawing)


def grid_points():
    return [(conv, h, lev) for conv in CONVS for h in HEIGHTS for lev in LEVELS]


def grid_place(conv, h, lev):
    d = round(lev * conv, 10)
    return (1.0 - h + d, 0.0, h), d


def two_cells(h, d, ang):
    r = 1.0 - h + d
    a = math.radians(ang)
    return [(r, 0.0, h), (r * math.cos(a), r * math.sin(a), h)]


def grad_norm(places, drawing):
    cells = [flow.FlowCell("c%d" % i, *p) for i, p in enumerate(places)]
    g = flow.gradient(cells, flow.FlowSetting(drawing=drawing))
    return math.sqrt(sum(c * c for v in g for c in v))


def stats(pm):
    n = len(pm)
    m = sum(pm) / n
    sd = math.sqrt(sum((v - m) ** 2 for v in pm) / (n - 1)) if n > 1 else 0.0
    return m, sd / math.sqrt(n)


def mc_block(places, gapf, sigma, Z):
    """Antithetic Monte Carlo of E[gap] for each drawing; every cell blurred independently."""
    pm = {X: [] for X in DRAWINGS}
    clips = lands = 0
    for z in Z:
        vals = {X: 0.0 for X in DRAWINGS}
        for sgn in (1.0, -1.0):
            ps = []
            for k, p in enumerate(places):
                q, c, l = project(p[0] + sgn * sigma * z[3 * k], p[1] + sgn * sigma * z[3 * k + 1],
                                  p[2] + sgn * sigma * z[3 * k + 2])
                clips += c
                lands += l
                ps.append(q)
            for X in DRAWINGS:
                vals[X] += 0.5 * gapf(ps, X)
        for X in DRAWINGS:
            pm[X].append(vals[X])
    out = {"clip": clips, "surface": lands, "draws": 2 * len(Z), "cells": len(places)}
    for X in DRAWINGS:
        out["mean_" + X], out["se_" + X] = stats(pm[X])
    for i, X in enumerate(DRAWINGS):
        for Y in DRAWINGS[i + 1:]:
            m, se = stats([a - b for a, b in zip(pm[X], pm[Y])])
            out["dmean_%s_%s" % (X, Y)], out["dse_%s_%s" % (X, Y)] = m, se
    return out


# ---- jobs ---------------------------------------------------------------------------

def p1_job(conv, h, lev):
    p, d = grid_place(conv, h, lev)
    rng = random.Random("bb65|p1|%.2f|%.1f|%d" % (conv, h, lev))
    Z = [tuple(rng.gauss(0.0, 1.0) for _ in range(3)) for _ in range(PAIRS)]
    one = lambda ps, X: gap1(ps[0], X)  # noqa: E731
    row = {"part": 1, "conv": conv, "h": h, "lev": lev, "d": d, "r": p[0]}
    for X in DRAWINGS:
        row["true_" + X] = gap1(p, X)
        row["grad_" + X] = grad_norm([p], X)
        row["round_" + X] = gap1(round_place(*p), X)
    row["sig"] = {str(s): mc_block([p], one, s, Z) for s in SIGMAS}
    return row


def window_job(places, X):
    cells = [flow.FlowCell("c%d" % i, *p) for i, p in enumerate(places)]
    fr = flow.run(cells, flow.FlowSetting(drawing=X), max_time=DT)
    ends = [fr.end(c.label)[1:4] for c in cells]
    g0 = gapn(places, X) if len(places) > 1 else gap1(places[0], X)
    g1 = gapn(ends, X) if len(places) > 1 else gap1(ends[0], X)
    return {"g0": g0, "g1": g1, "change": g1 - g0, "status": fr.status, "time": fr.time,
            "landed": [v is not None for v in fr.landed.values()], "bound_exhausted": fr.bound_exhausted,
            "steps": fr.steps}


def p1_window_job(conv, h, lev, X):
    p, d = grid_place(conv, h, lev)
    row = {"part": "1w", "conv": conv, "h": h, "lev": lev, "drawing": X}
    row.update(window_job([p], X))
    return row


def p2_static_job(k):
    (h, d), ang = P2_POINTS[k]
    ps = two_cells(h, d, ang)
    row = {"part": "2s", "k": k, "h": h, "d": d, "ang": ang, "groups": len(components([Place(*p) for p in ps]))}
    rp = [round_place(*p) for p in ps]
    for X in DRAWINGS:
        row["true_" + X] = gapn(ps, X)
        row["grad_" + X] = grad_norm(ps, X)
        row["round_" + X] = gapn(rp, X)
    return row


def p2_mc_job(k, s):
    (h, d), ang = P2_POINTS[k]
    ps = two_cells(h, d, ang)
    rng = random.Random("bb65|p2|%.1f|%.2f|%d" % (h, d, ang))
    Z = [tuple(rng.gauss(0.0, 1.0) for _ in range(6)) for _ in range(P2_PAIRS)]
    row = {"part": 2, "k": k, "h": h, "d": d, "ang": ang, "sigma": s}
    row.update(mc_block(ps, gapn, s, Z))
    return row


def p2_window_job(k, X):
    (h, d), ang = P2_POINTS[k]
    row = {"part": "2w", "k": k, "drawing": X}
    row.update(window_job(two_cells(h, d, ang), X))
    return row


def p3_job(seed, X):
    recs = STATE["D-%d" % seed]["worlds"][X]["records"]
    a, b = tuple(recs[0]), tuple(recs[1])
    ga, gb = gap1(a, X), gap1(b, X)
    true = ga - gb   # L3's sign: positive when the gap shrank
    sgn = (true > 0) - (true < 0)
    ra, rb = round_place(*a), round_place(*b)
    rch = gap1(ra, X) - gap1(rb, X)
    row = {"part": 3, "seed": seed, "drawing": X, "true": true, "g0": ga, "g1": gb,
           "dep0": math.hypot(a[0], a[1]) - (1.0 - a[2]), "h0": a[2],
           "round_change": rch, "round_sign": (rch > 0) - (rch < 0), "sig": {}}
    rng = random.Random("bb65|p3|%d" % seed)    # no drawing in the key: common noise across drawings
    Z = [tuple(rng.gauss(0.0, 1.0) for _ in range(6)) for _ in range(P3_DRAWS)]
    for s in SIGMAS:
        flips = zeros = clips = lands = 0
        tot = 0.0
        for z in Z:
            pa, c1, l1 = project(a[0] + s * z[0], a[1] + s * z[1], a[2] + s * z[2])
            pb, c2, l2 = project(b[0] + s * z[3], b[1] + s * z[4], b[2] + s * z[5])
            ch = gap1(pa, X) - gap1(pb, X)
            tot += ch
            bs = (ch > 0) - (ch < 0)
            flips += (bs == -sgn and sgn != 0)
            zeros += (bs == 0)
            clips += c1 + c2
            lands += l1 + l2
        row["sig"][str(s)] = {"flips": flips, "zeros": zeros, "mean_change": tot / len(Z), "clip": clips,
                              "surface": lands, "draws": len(Z)}
    return row


def prov_job(seed, X):
    recs = STATE["D-%d" % seed]["worlds"][X]["records"]
    a, b = recs[0], recs[1]
    fr = flow.run([flow.FlowCell("c", *a)], flow.FlowSetting(drawing=X), max_time=DT)
    e = fr.end("c")[1:4]
    return {"part": "prov", "seed": seed, "drawing": X, "diff": max(abs(e[i] - b[i]) for i in range(3))}


def dispatch(task):
    kind, args, optional = task
    if optional and time.time() - T0 > GUARD:
        return {"part": "skipped", "kind": kind, "args": list(args)}
    t = time.time()
    row = JOBS[kind](*args)
    row["cpu_s"] = time.time() - t
    row["kind"] = kind
    return row


JOBS = {"p1": p1_job, "p1w": p1_window_job, "p2s": p2_static_job, "p2": p2_mc_job, "p2w": p2_window_job,
        "p3": p3_job, "prov": prov_job}


def tasks(dry):
    req = list(range(P2_REQUIRED))
    opt = list(range(P2_REQUIRED, len(P2_POINTS)))
    out = []
    out += [("p2", (k, s), False) for k in req for s in SIGMAS]
    out += [("p2w", (k, X), False) for k in req for X in DRAWINGS]
    out += [("p2s", (k,), False) for k in req]
    out += [("p1", g, False) for g in grid_points()]
    out += [("p1w", g + (X,), False) for g in grid_points() for X in DRAWINGS]
    out += [("p3", (i, X), False) for i in range(P3_SEEDS) for X in DRAWINGS]
    out += [("prov", (i, X), False) for i in range(PROV_SEEDS) for X in DRAWINGS]
    out += [("p2", (k, s), True) for k in opt for s in SIGMAS]
    out += [("p2w", (k, X), True) for k in opt for X in DRAWINGS]
    out += [("p2s", (k,), True) for k in opt]
    if dry:   # one of each kind
        seen, short = set(), []
        for t in out:
            if t[0] not in seen:
                seen.add(t[0])
                short.append(t)
        out = short
    return out


# ---- header -------------------------------------------------------------------------

def git(*args):
    cp = subprocess.run(["git", "-C", ROOT] + list(args), capture_output=True, text=True)
    return cp.stdout.strip() if cp.returncode == 0 else "(not in HEAD)"


def header():
    print("%s  blur bias of the gap  (owner ratchet)" % TRACKER)
    print("HEAD", git("rev-parse", "HEAD"), "| status of the run folder:",
          git("status", "--porcelain", "--", "records/runs/20261027-blur-bias") or "clean")
    pred = os.path.join(HERE, "predictions.md")
    with open(pred, "rb") as f:
        print("predictions.md sha256", hashlib.sha256(f.read()).hexdigest(),
              "| blob", git("hash-object", pred), "| at HEAD", git("rev-parse", "HEAD:records/runs/20261027-blur-bias/predictions.md"))
    for path in PINS:
        print("pin %-55s blob %s  HEAD %s" % (path, git("hash-object", os.path.join(ROOT, path))[:12],
                                               git("rev-parse", "HEAD:" + path)[:12]))
    print("python", sys.version.split()[0], sys.executable, "| workers", N_WORKERS)
    print("law:", flow.LAW_STATUS)
    print("start", time.strftime("%Y-%m-%d %H:%M:%S %z"))
    sys.stdout.flush()


# ---- analysis -----------------------------------------------------------------------

def fmt(v, scale=1e5):
    # fixed after the run (tracker #65): the run's printer divided by scale, so run-output.txt shows 0.00 in
    # the "units of 1e-5" tables; the rows were unaffected and analysis-output.txt re-prints them
    return "%7.2f" % (v * scale) if v is not None else "      -"


def analyse(rows, outdir):
    p1 = {(r["conv"], r["h"], r["lev"]): r for r in rows if r.get("part") == 1}
    p1w = {(r["conv"], r["h"], r["lev"], r["drawing"]): r for r in rows if r.get("part") == "1w"}
    p2 = {(r["k"], r["sigma"]): r for r in rows if r.get("part") == 2}
    p2w = {(r["k"], r["drawing"]): r for r in rows if r.get("part") == "2w"}
    p2s = {r["k"]: r for r in rows if r.get("part") == "2s"}
    p3 = [r for r in rows if r.get("part") == 3]
    prov = [r for r in rows if r.get("part") == "prov"]
    skipped = [r for r in rows if r.get("part") == "skipped"]
    tsv = []

    print("\n==== PART 1: one cell, bias = E[gap(blurred)] - gap(true) ====")
    print("points %d of %d; window runs %d of %d" % (len(p1), 72, len(p1w), 216))
    for key in sorted(p1):
        r = p1[key]
        for s in SIGMAS:
            b = r["sig"][str(s)]
            for X in DRAWINGS:
                w = p1w.get(key + (X,))
                bias = b["mean_" + X] - r["true_" + X]
                se = b["se_" + X]
                wc = w["change"] if w else None
                g = r["grad_" + X]
                tsv.append(dict(conv=r["conv"], h=r["h"], lev=r["lev"], d=r["d"], sigma=s, drawing=X,
                                true=r["true_" + X], bias=bias, se=se, z=(bias / se if se > 0 else float("inf") if bias else 0.0),
                                window_change=wc, ratio=(abs(bias) / abs(wc) if wc else None),
                                grad=g, shift=(bias / g if g > 0 else None),
                                clip=b["clip"] / b["draws"], surface=b["surface"] / b["draws"],
                                round_bias=r["round_" + X] - r["true_" + X],
                                round_ratio=(abs(r["round_" + X] - r["true_" + X]) / abs(wc) if wc else None)))
    with open(os.path.join(outdir, "part1.tsv"), "w") as f:
        cols = list(tsv[0].keys()) if tsv else []
        f.write("# %s part 1, one row per (point, sigma, drawing)\n" % TRACKER)
        f.write("\t".join(cols) + "\n")
        for t in tsv:
            f.write("\t".join(repr(t[c]) for c in cols) + "\n")

    print("\n-- sign and size (Gaussian), over the 72 points --")
    print("%-6s %-6s | %4s %4s %4s %4s | %10s %-16s | %10s %-16s | %9s %9s | %8s %8s" % (
        "sigma", "draw", "pos", "neg", "neg3", "|z|<3", "max bias", "at (conv,h,lev)", "min bias", "at",
        "max ratio", "max shift", "max clip", "max surf"))
    for s in SIGMAS:
        for X in DRAWINGS:
            ts = [t for t in tsv if t["sigma"] == s and t["drawing"] == X]
            if not ts:
                continue
            pos = sum(t["bias"] > 0 for t in ts)
            neg = sum(t["bias"] < 0 for t in ts)
            neg3 = sum(t["z"] < -3 for t in ts)
            small = sum(abs(t["z"]) < 3 for t in ts)
            mx = max(ts, key=lambda t: t["bias"])
            mn = min(ts, key=lambda t: t["bias"])
            mr = max((t["ratio"] for t in ts if t["ratio"] is not None), default=float("nan"))
            ms = max((abs(t["shift"]) for t in ts if t["shift"] is not None), default=float("nan"))
            mc = max(t["clip"] for t in ts)
            msu = max(t["surface"] for t in ts)
            print("%-6s %-6s | %4d %4d %4d %4d | %10.3e (%.2f,%.1f,%d)   | %10.3e (%.2f,%.1f,%d)   | %9.4f %9.2e | %8.4f %8.4f" % (
                s, X, pos, neg, neg3, small, mx["bias"], mx["conv"], mx["h"], mx["lev"],
                mn["bias"], mn["conv"], mn["h"], mn["lev"], mr, ms, mc, msu))

    print("\n-- bias in units of 1e-5, rows departure level, columns heights 0.1..0.9 --")
    for conv in CONVS:
        for s in SIGMAS:
            for X in DRAWINGS:
                print("conv %.2f  sigma %.2f  %s" % (conv, s, X))
                for lev in LEVELS:
                    vals = [next((t["bias"] for t in tsv if t["conv"] == conv and t["h"] == h and t["lev"] == lev
                                  and t["sigma"] == s and t["drawing"] == X), None) for h in HEIGHTS]
                    print("  lev %d (d=%.2f) %s" % (lev, lev * conv, " ".join(fmt(v) for v in vals)))

    print("\n-- |bias| / |window change| in %, rows level, columns heights 0.1..0.9 --")
    for conv in CONVS:
        for s in SIGMAS:
            for X in DRAWINGS:
                print("conv %.2f  sigma %.2f  %s" % (conv, s, X))
                for lev in LEVELS:
                    vals = [next((t["ratio"] for t in tsv if t["conv"] == conv and t["h"] == h and t["lev"] == lev
                                  and t["sigma"] == s and t["drawing"] == X), None) for h in HEIGHTS]
                    print("  lev %d %s" % (lev, " ".join("%7.2f" % (100 * v) if v is not None else "      -" for v in vals)))

    print("\n-- equivalent shift bias/|grad| against the W-032 bar 0.01: points (of 72) above 0.001 / above 0.01 --")
    for s in SIGMAS:
        print("sigma %.2f  " % s + "  ".join("%s %d / %d" % (X, sum(abs(t["shift"]) > 0.001 for t in tsv if t["sigma"] == s and t["drawing"] == X and t["shift"] is not None),
                                                             sum(abs(t["shift"]) > 0.01 for t in tsv if t["sigma"] == s and t["drawing"] == X and t["shift"] is not None)) for X in DRAWINGS))

    print("\n-- projection rate (fraction of 2,000 draws), height clip + onto the surface, largest per sigma --")
    for s in SIGMAS:
        ts = [t for t in tsv if t["sigma"] == s and t["drawing"] == "tent"]
        if ts:
            m = max(ts, key=lambda t: t["clip"] + t["surface"])
            print("sigma %.2f  largest %.4f (clip %.4f, surface %.4f) at conv %.2f h %.1f lev %d; points with any projection %d of 72" % (
                s, m["clip"] + m["surface"], m["clip"], m["surface"], m["conv"], m["h"], m["lev"],
                sum(t["clip"] + t["surface"] > 0 for t in ts)))

    print("\n-- rounding model (#52 round_d0.25): bias sign by level, and |bias|/|window change| range --")
    for conv in CONVS:
        for X in DRAWINGS:
            parts = []
            for lev in LEVELS:
                ts = [t for t in tsv if t["conv"] == conv and t["lev"] == lev and t["sigma"] == SIGMAS[0] and t["drawing"] == X]
                if not ts:
                    continue
                rb = [t["round_bias"] for t in ts]
                rr = [t["round_ratio"] for t in ts if t["round_ratio"] is not None]
                sg = "".join("+" if v > 1e-12 else "-" if v < -1e-12 else "0" for v in rb)
                parts.append("lev%d %s max|b| %.2e ratio %s" % (lev, sg, max(abs(v) for v in rb),
                                                               ("%.3f-%.3f" % (min(rr), max(rr))) if rr else "-"))
            print("conv %.2f %-6s %s" % (conv, X, " | ".join(parts)))

    print("\n-- window runs: status counts --")
    st = {}
    for w in p1w.values():
        st[(w["drawing"], w["status"], any(w["landed"]))] = st.get((w["drawing"], w["status"], any(w["landed"])), 0) + 1
    for k in sorted(st):
        print("  %s status %s landed %s: %d" % (k[0], k[1], k[2], st[k]))
    print("  bound_exhausted total", sum(w["bound_exhausted"] for w in p1w.values()))

    print("\n==== PART 4: bias differences between drawings at the same point (paired MC error) ====")
    print("%-6s %-14s | %5s %5s | %-30s | %-30s" % ("sigma", "pair", ">3SE", ">1SE", "largest |delta| at (conv,h,lev)", "largest |z| at"))
    p4rows = []
    for key in sorted(p1):
        r = p1[key]
        for s in SIGMAS:
            b = r["sig"][str(s)]
            for i, X in enumerate(DRAWINGS):
                for Y in DRAWINGS[i + 1:]:
                    dl = b["dmean_%s_%s" % (X, Y)] - (r["true_" + X] - r["true_" + Y])
                    se = b["dse_%s_%s" % (X, Y)]
                    p4rows.append((s, X + "-" + Y, key, dl, dl / se if se > 0 else 0.0))
    for s in SIGMAS:
        for pair in ("tent-sector", "tent-sweep", "sector-sweep"):
            ts = [t for t in p4rows if t[0] == s and t[1] == pair]
            if not ts:
                continue
            m = max(ts, key=lambda t: abs(t[3]))
            mz = max(ts, key=lambda t: abs(t[4]))
            print("%-6s %-14s | %5d %5d | %+.3e (%.2f,%.1f,%d) | z %+.1f (%.2f,%.1f,%d)" % (
                s, pair, sum(abs(t[4]) > 3 for t in ts), sum(abs(t[4]) > 1 for t in ts), m[3], *m[2], mz[4], *mz[2]))
    print("points with |z| <= 3 (sigma, pair, conv, h, lev, delta, z):")
    for t in p4rows:
        if abs(t[4]) <= 3:
            print("  %.2f %-12s %.2f %.1f %d  %+.2e  %+.2f" % (t[0], t[1], *t[2], t[3], t[4]))

    print("\n==== PART 2: two cells, same height and departure, drawing_gap (default quadrature) ====")
    for k in range(len(P2_POINTS)):
        if k not in p2s:
            print("point %d %s: not run (clock guard)" % (k, P2_POINTS[k]))
            continue
        st_ = p2s[k]
        lone_key = (0.25, st_["h"], int(round(st_["d"] / 0.25)))
        print("point %d: h %.1f d %.2f angle %d, wedge groups %d" % (k, st_["h"], st_["d"], st_["ang"], st_["groups"]))
        for X in DRAWINGS:
            w = p2w.get((k, X))
            wc = w["change"] if w else None
            rb = st_["round_" + X] - st_["true_" + X]
            print("  %-6s true %.6f  window change %s  |grad| %.4f  rounding bias %+.3e (ratio %s)%s" % (
                X, st_["true_" + X], ("%+.6f" % wc) if wc is not None else "-", st_["grad_" + X], rb,
                ("%.3f" % (abs(rb) / abs(wc))) if wc else "-",
                ("  status %s landed %s" % (w["status"], w["landed"])) if w else ""))
            for s in SIGMAS:
                b = p2.get((k, s))
                if not b:
                    print("    sigma %.2f not run" % s)
                    continue
                bias = b["mean_" + X] - st_["true_" + X]
                lone = p1.get(lone_key)
                lone_b = (lone["sig"][str(s)]["mean_" + X] - lone["true_" + X]) if lone else None
                print("    sigma %.2f  bias %+.3e  se %.1e  z %+7.1f  ratio %s  shift %+.2e  2-cell/sum-of-lone %s  proj clip %.4f surf %.4f" % (
                    s, bias, b["se_" + X], bias / b["se_" + X] if b["se_" + X] > 0 else 0.0,
                    ("%.4f" % (abs(bias) / abs(wc))) if wc else "-", bias / st_["grad_" + X],
                    ("%.3f" % (bias / (2 * lone_b))) if lone_b else "-",
                    b["clip"] / (b["draws"] * 2), b["surface"] / (b["draws"] * 2)))
        for s in SIGMAS:
            b = p2.get((k, s))
            if b:
                print("    part 4 at sigma %.2f: " % s + "  ".join(
                    "%s-%s delta %+.2e z %+.1f" % (X, Y, b["dmean_%s_%s" % (X, Y)] - (st_["true_" + X] - st_["true_" + Y]),
                                                   (b["dmean_%s_%s" % (X, Y)] - (st_["true_" + X] - st_["true_" + Y])) / b["dse_%s_%s" % (X, Y)])
                    for i, X in enumerate(DRAWINGS) for Y in DRAWINGS[i + 1:]))

    print("\n==== PART 3: sign flips of one-window readings, #29 D seeds 0..199, window 0 ====")
    for X in DRAWINGS:
        rs = [r for r in p3 if r["drawing"] == X]
        if not rs:
            continue
        nz = [r for r in rs if r["true"] != 0.0]
        print("%s: pairs %d, true change 0 in %d (left out), true sign + in %d, - in %d" % (
            X, len(rs), len(rs) - len(nz), sum(r["true"] > 0 for r in nz), sum(r["true"] < 0 for r in nz)))
        deps = sorted(r["dep0"] for r in nz)
        cuts = (deps[len(deps) // 3], deps[2 * len(deps) // 3]) if deps else (0, 0)
        for s in SIGMAS:
            tot = sum(r["sig"][str(s)]["draws"] for r in nz)
            fl = sum(r["sig"][str(s)]["flips"] for r in nz)
            ze = sum(r["sig"][str(s)]["zeros"] for r in nz)
            anyf = sum(r["sig"][str(s)]["flips"] > 0 for r in nz)
            terc = []
            for lo, hi in ((-1, cuts[0]), (cuts[0], cuts[1]), (cuts[1], 99)):
                sub = [r for r in nz if lo < r["dep0"] <= hi]
                terc.append(sum(r["sig"][str(s)]["flips"] for r in sub) / max(1, sum(r["sig"][str(s)]["draws"] for r in sub)))
            mb = sum(r["sig"][str(s)]["mean_change"] - r["true"] for r in nz) / max(1, len(nz))
            pr = sum(r["sig"][str(s)]["clip"] + r["sig"][str(s)]["surface"] for r in nz) / max(1, 2 * tot)
            print("  sigma %.2f  flips %.4f (%d / %d)  zeroed %.4f  pairs with any flip %d  by start-departure tercile %s  "
                  "mean (blurred - true) reading %+.2e  projected records %.4f" % (
                      s, fl / tot, fl, tot, ze / tot, anyf, "/".join("%.4f" % v for v in terc), mb, pr))
        rf = sum(r["round_sign"] == -((r["true"] > 0) - (r["true"] < 0)) for r in nz)
        rz = sum(r["round_sign"] == 0 for r in nz)
        print("  rounding    flips %.4f (%d / %d)  zeroed %.4f (%d)  tercile cuts on start departure %.3f %.3f" % (
            rf / max(1, len(nz)), rf, len(nz), rz / max(1, len(nz)), rz, *cuts))
        tc = sorted(abs(r["true"]) for r in nz)
        if tc:
            print("  |true reading| min %.2e median %.2e max %.2e" % (tc[0], tc[len(tc) // 2], tc[-1]))
    if prov:
        print("provenance: record 1 regenerated from record 0 with today's flow.run, seeds 0..%d x 3: largest |diff| %.2e" % (
            PROV_SEEDS - 1, max(r["diff"] for r in prov)))

    print("\n==== jobs ====")
    print("skipped by the clock guard:", [(r["kind"], r["args"]) for r in skipped] or "none")
    cpu = {}
    for r in rows:
        if "cpu_s" in r:
            cpu[r["kind"]] = cpu.get(r["kind"], 0.0) + r["cpu_s"]
    print("worker seconds by kind:", {k: round(v, 1) for k, v in sorted(cpu.items())})


def main():
    mode = sys.argv[1] if len(sys.argv) > 1 else "run"
    if mode == "analyse":
        outdir = sys.argv[2] if len(sys.argv) > 2 else os.path.join(HERE, "out")
        analyse(json.load(gzip.open(os.path.join(outdir, "rows.json.gz"))), outdir)
        return
    dry = mode == "dry"
    outdir = sys.argv[2] if dry else os.path.join(HERE, "out")
    os.makedirs(outdir, exist_ok=True)
    t0 = time.time()
    if not dry:
        header()
    ts = tasks(dry)
    rows = []
    with Pool(N_WORKERS, initializer=init, initargs=(t0, dry)) as pool:
        for i, row in enumerate(pool.imap_unordered(dispatch, ts, chunksize=1)):
            rows.append(row)
            if not dry and (i + 1) % 50 == 0:
                print("  %d / %d jobs, %.0f s" % (i + 1, len(ts), time.time() - t0))
                sys.stdout.flush()
    with gzip.open(os.path.join(outdir, "rows.json.gz"), "wt") as f:
        json.dump(rows, f)
    if dry:
        print("dry: %d jobs ok in %.1f s; per kind %s" % (len(rows), time.time() - t0,
                                                         {r["kind"]: round(r["cpu_s"], 2) for r in rows}))
        return
    print("end", time.strftime("%Y-%m-%d %H:%M:%S %z"), "wall %.1f s" % (time.time() - t0))
    analyse(rows, outdir)


if __name__ == "__main__":
    main()
