# SPDX-License-Identifier: MIT
"""Assumption audit (tracker #52), probe A: does #29's decision rule behave the same under blur
models a real reader is more likely to produce than #29's isotropic Gaussian in (x, y, h)?

Read-only use of: records/runs/20261024-ident-protocol/lik.py (the #29 decision rule, unchanged),
records/runs/20261025-ident-test-v4/state.json.gz (#29's noise-free records, D seeds),
a copy of the sector cache whose git hash-object is 5ec09901ab51... (the v5 protocol's pin).

Not #29's protocol: no stop rules, fewer starts (D seeds 0..N-1), fewer draws, my own noise keys.
Blur is applied in (r, h) with the azimuth kept exact (the real test's direction items are not in
cone units). Every condition is scored by #29's clock and route arms, n = 1 and n = 5.

Conditions (sigma in cone-height units):
  iso3_0.01      #29's model: N(0, s^2) on x, y, h            (reference; should match #29's ~1.9%)
  hd_0.01        reader-coordinate model: independent N(0, s^2) on height and on departure
                 (so r = d + 1 - h gets s*sqrt(2) and is correlated with h)
  hd_aniso_d3    height s = 0.01, departure s = 0.03
  hd_aniso_h3    height s = 0.03, departure s = 0.01
  hd_corr+0.8    height and departure errors correlated +0.8, s = 0.01 each
  hd_corr-0.8    the same, correlation -0.8
  round_0.1      height and departure rounded to steps of 0.1 (height capped at 0.9, as the reader's
                 h = s/10 is), no other noise: deterministic, one trial per start and truth
  round_0.1_dith the same after N(0, 0.01^2) jitter on height and departure (a reader that dithers)
  round_d0.25    height to 0.1, departure to steps of 0.25 (five levels over 0..1: one conversion)
  iso3_0.029     #29's model at the rounding's nominal spread 0.1/sqrt(12)
"""
import gzip
import json
import math
import os
import random
import sys
from multiprocessing import Pool

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, "..", "..", ".."))
sys.path.insert(0, os.path.join(ROOT, "records", "runs", "20261024-ident-protocol"))
import lik  # noqa: E402

CACHE = sys.argv[1]
N_SEEDS = int(sys.argv[2]) if len(sys.argv) > 2 else 60
DRAWS = int(sys.argv[3]) if len(sys.argv) > 3 else 8
DT = 0.25

STATE = json.load(gzip.open(os.path.join(ROOT, "records", "runs", "20261025-ident-test-v4", "state.json.gz")))
MODEL = None


def init():
    global MODEL
    MODEL = lik.Model(lik.SectorCache.load(CACHE))


def rh(p):
    r, th, h = lik.to_rh(p)
    return r, th, h


def blur(rec, cond, rng):
    """One observed record from a noise-free (x, y, h)."""
    x, y, h = rec
    if cond.startswith("iso3_"):
        s = float(cond.split("_")[1])
        return (x + rng.gauss(0, s), y + rng.gauss(0, s), h + rng.gauss(0, s))
    r, th, h = rh(rec)
    d = r - (1.0 - h)
    if cond == "hd_0.01":
        eh, ed = rng.gauss(0, 0.01), rng.gauss(0, 0.01)
    elif cond == "hd_aniso_d3":
        eh, ed = rng.gauss(0, 0.01), rng.gauss(0, 0.03)
    elif cond == "hd_aniso_h3":
        eh, ed = rng.gauss(0, 0.03), rng.gauss(0, 0.01)
    elif cond.startswith("hd_corr"):
        rho = float(cond[len("hd_corr"):])
        z1, z2 = rng.gauss(0, 1), rng.gauss(0, 1)
        eh, ed = 0.01 * z1, 0.01 * (rho * z1 + math.sqrt(1 - rho * rho) * z2)
    elif cond.startswith("round"):
        if cond.endswith("_dith"):
            h, d = h + rng.gauss(0, 0.01), d + rng.gauss(0, 0.01)
        step_d = 0.25 if "d0.25" in cond else 0.1
        h = min(0.9, max(0.0, round(h / 0.1) * 0.1))
        d = max(0.0, round(d / step_d) * step_d)
        eh = ed = 0.0
    else:
        raise ValueError(cond)
    h2, d2 = h + eh, d + ed
    r2 = d2 + 1.0 - h2
    return (r2 * math.cos(th), r2 * math.sin(th), h2)


NOMINAL = {"iso3_0.01": 0.01, "hd_0.01": 0.01, "hd_aniso_d3": 0.03, "hd_aniso_h3": 0.03,
           "hd_corr+0.8": 0.01, "hd_corr-0.8": 0.01, "round_0.1": 0.029, "round_0.1_dith": 0.029,
           "round_d0.25": 0.05, "iso3_0.029": 0.029}
DETERMINISTIC = {"round_0.1", "round_d0.25"}


def job(args):
    cond, i, truth = args
    recs0 = STATE["truths"]["D-%d" % i]["worlds"][truth]["records"]
    out = []
    draws = 1 if cond in DETERMINISTIC else DRAWS
    for j in range(draws):
        rng = random.Random("audit52|%s|%d|%d" % (cond, i, j))   # no truth in the key: paired noise
        recs = [blur(tuple(p), cond, rng) for p in recs0]
        sc = lik.score_windows(MODEL, recs, NOMINAL[cond], DT, arms=("clock", "route"))
        same = sum(1 for w in range(5) if recs[w] == recs[w + 1])
        row = {"cond": cond, "i": i, "truth": truth, "j": j, "still_windows": same}
        for arm in ("clock", "route"):
            for n in (1, 5):
                dec, tie = lik.decide(sc[arm][:n], "audit52|%s|%d|%d|%s|%d" % (cond, i, j, arm, n))
                row["%s_n%d" % (arm, n)] = dec
                row["%s_n%d_tie" % (arm, n)] = tie
        out.append(row)
    return out


def main():
    conds = list(NOMINAL)
    tasks = [(c, i, t) for c in conds for i in range(N_SEEDS) for t in lik.DRAWINGS]
    with Pool(4, initializer=init) as pool:
        rows = [r for chunk in pool.imap_unordered(job, tasks, chunksize=4) for r in chunk]
    json.dump(rows, open(os.path.join(HERE, "probe_blur_rows.json"), "w"))
    print("probe A: D seeds 0..%d, %d draws (1 for deterministic rounding), truths x3" % (N_SEEDS - 1, DRAWS))
    print("%-16s %6s | %-24s %-24s %-24s %-24s | %s" % ("condition", "trials", "clock n=1", "clock n=5",
                                                         "route n=1", "route n=5", "still windows / all"))
    for c in conds:
        rs = [r for r in rows if r["cond"] == c]
        cells = []
        for key in ("clock_n1", "clock_n5", "route_n1", "route_n5"):
            err = sum(1 for r in rs if r[key] != r["truth"])
            ties = sum(1 for r in rs if r[key + "_tie"])
            cells.append("%5.1f%% (ties %d)" % (100.0 * err / len(rs), ties))
        still = sum(r["still_windows"] for r in rs)
        print("%-16s %6d | %-24s %-24s %-24s %-24s | %d / %d" % (c, len(rs), *cells, still, 5 * len(rs)))
    print()
    print("confusion, clock n=1 (rows true tent/sector/sweep; cols decided tent/sector/sweep)")
    for c in conds:
        rs = [r for r in rows if r["cond"] == c]
        m = [[sum(1 for r in rs if r["truth"] == a and r["clock_n1"] == b) for b in lik.DRAWINGS] for a in lik.DRAWINGS]
        dec = [sum(m[a][b] for a in range(3)) for b in range(3)]
        print("%-16s %s   decided totals %s" % (c, " | ".join("/".join(str(v) for v in row) for row in m), dec))


if __name__ == "__main__":
    main()
