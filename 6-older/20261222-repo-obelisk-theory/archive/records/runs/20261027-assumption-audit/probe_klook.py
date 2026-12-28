# SPDX-License-Identifier: MIT
"""Assumption audit (tracker #52), probe B: is the k_look floor of #29 (RESULTS E2: pooled error at
k = 100 of 14.5% at blur 0.03 and 33.1% at 0.1, above the planning figure) a property of the data or
of the decision rule?

Same looks, two rules, on #29's 19 informative grid starts (window 0), #29's blur model (N(0, s^2)
on x, y, h, independent at record 0 and record 1 of every look):
  sum-first  (#29's rule): argmin_X sum over the k looks of |R1 - P_X(R0)|^2
  mean-first (not #29's):  argmin_X |mean R1 - P_X(mean R0)|^2
Both are plug-in rules; neither is optimal. My own noise keys; 8 groups of k looks per start and
truth. Read-only use of lik.py and #29's state.json.gz.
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
GROUPS = 8
STATE = json.load(gzip.open(os.path.join(ROOT, "records", "runs", "20261025-ident-test-v4", "state.json.gz")))
MODEL = None
INFORMATIVE = [g for g in range(25)
               if not any(STATE["truths"]["G-%d" % g]["worlds"][d]["window_uninformative"][0] for d in lik.DRAWINGS)]


def init():
    global MODEL
    MODEL = lik.Model(lik.SectorCache.load(CACHE))


def job(args):
    g, truth, sigma, k = args
    recs = STATE["truths"]["G-%d" % g]["worlds"][truth]["records"]
    r0, r1 = recs[0], recs[1]
    out = []
    for grp in range(GROUPS):
        rng = random.Random("audit52-look|%d|%r|%d|%d" % (g, sigma, k, grp))
        looks = []
        for _ in range(k):
            a = tuple(c + rng.gauss(0, sigma) for c in r0)
            b = tuple(c + rng.gauss(0, sigma) for c in r1)
            looks.append((a, b))
        tot = [0.0, 0.0, 0.0]
        for a, b in looks:
            for x, d in enumerate(lik.DRAWINGS):
                tot[x] += math.dist(b, lik.predict_end(MODEL, a, d, 0.25)) ** 2
        ma = tuple(sum(a[c] for a, _ in looks) / k for c in range(3))
        mb = tuple(sum(b[c] for _, b in looks) / k for c in range(3))
        mean_sc = [math.dist(mb, lik.predict_end(MODEL, ma, d, 0.25)) ** 2 for d in lik.DRAWINGS]
        out.append((g, truth, sigma, k, lik.DRAWINGS[tot.index(min(tot))], lik.DRAWINGS[mean_sc.index(min(mean_sc))]))
    return out


def main():
    tasks = [(g, t, s, k) for s in (0.01, 0.03, 0.1) for k in (1, 16, 100) for g in INFORMATIVE for t in lik.DRAWINGS]
    with Pool(4, initializer=init) as pool:
        rows = [r for chunk in pool.imap_unordered(job, tasks) for r in chunk]
    print("probe B: %d informative grid starts %s, %d groups per start and truth" % (len(INFORMATIVE), INFORMATIVE, GROUPS))
    print("%6s %4s %8s | %-10s %-10s" % ("sigma", "k", "decisions", "sum-first", "mean-first"))
    for s in (0.01, 0.03, 0.1):
        for k in (1, 16, 100):
            rs = [r for r in rows if r[2] == s and r[3] == k]
            e1 = sum(1 for r in rs if r[4] != r[1]) / len(rs)
            e2 = sum(1 for r in rs if r[5] != r[1]) / len(rs)
            print("%6.2f %4d %8d | %8.1f%% %8.1f%%" % (s, k, len(rs), 100 * e1, 100 * e2))
    print()
    print("#29 reported (sum-first, 800 draws per start, its keys): 0.01: k1 15.4%, k16 6.0%, k100 4.6%;"
          " 0.03: k1 31.6%, k16 15.1%, k100 14.5%; 0.1: k1 51.7%, k16 34.4%, k100 33.1%")


if __name__ == "__main__":
    main()
