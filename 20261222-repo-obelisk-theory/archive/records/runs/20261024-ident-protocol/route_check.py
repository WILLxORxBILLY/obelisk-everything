# SPDX-License-Identifier: MIT
"""PROTOCOL v4 (§16): the route arm's new stopping rule against the v3 rule.

1. Noise-free records of the stopped run (tracker #29, state.json.gz): for every window of every
   world (225 starts x 3 drawings x 5 windows), every hypothesis and both route arms, the v3 and v4
   route distances; the true drawing's distance against F1(i)'s per-window bound 2e-3; F1(ii)'s
   zero-error condition for the route arms; and which statistics changed.
2. Synthetic blurred windows from other seeds (5000-5199, noise from random.Random(5000); not the
   run's starts or keys): how often the v4 statistic differs from v3's and how often a decision changes.
   No error rate is printed.
Usage: /usr/bin/python3 -u route_check.py STATE.json.gz CACHE.json
"""
import gzip
import json
import math
import os
import random
import sys
import time

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import lik  # noqa: E402
from obelisk.flow import FlowSetting  # noqa: E402
from obelisk.worlds.flow_world import generate_flow_world  # noqa: E402

T0 = time.time()
D3 = lik.DRAWINGS
SL = {"route": "gradient", "route_dep": "gradient_x_departure"}


def route_v3(model, start_xyz, end_xyz, drawing, sigma, speed_law):
    """v1-v3's route_distance, verbatim (lik.py 28d99db2b2fc)."""
    r, th, h = lik.to_rh(start_xyz)
    r, h, landed = lik.onto_domain(r, h)
    s0 = lik.to_xyz(r, th, h)
    if landed:
        return math.dist(end_xyz, s0)
    target = math.dist(end_xyz, s0) + 3.0 * sigma + 0.01
    path, _, _ = lik.flow(model, r, h, drawing, speed_law, max_arc=target)
    pts = [lik.to_xyz(pr, th, ph) for _, pr, ph in path]
    if len(pts) == 1:
        return math.dist(end_xyz, pts[0])
    return min(lik._seg_dist(end_xyz, a, b) for a, b in zip(pts, pts[1:]))


st = json.load(gzip.open(sys.argv[1], "rt"))
model = lik.Model(lik.SectorCache.load(sys.argv[2]))

print("1. noise-free records of the stopped run (sigma = 0)")
worst_true = {a: (0.0, None) for a in SL}
over = {a: [] for a in SL}
changed_true, changed_wrong, n_win, sep_err, sep_n = [], [], 0, 0, 0
t = time.time()
for key, tr in st["truths"].items():
    for truth, wd in tr["worlds"].items():
        recs = [tuple(p) for p in wd["records"]]
        for w in range(5):
            n_win += 1
            for arm, sl in SL.items():
                new = {d: lik.route_distance(model, recs[w], recs[w + 1], d, 0.0, sl) for d in D3}
                old = {d: route_v3(model, recs[w], recs[w + 1], d, 0.0, sl) for d in D3}
                if new[truth] > worst_true[arm][0]:
                    worst_true[arm] = (new[truth], (key, truth, w))
                if new[truth] > 2e-3:
                    over[arm].append((key, truth, w, new[truth]))
                for d in D3:
                    if abs(new[d] - old[d]) > 1e-12:
                        (changed_true if d == truth else changed_wrong).append((arm, key, truth, w, d, old[d], new[d]))
                wrong = [new[d] for d in D3 if d != truth]
                if not wd["window_uninformative"][w] and min(wrong) > 1e-2:
                    sep_n += 1
                    sep_err += min(wrong) <= new[truth]
print(f"   {n_win} world-windows x 3 hypotheses x 2 route arms ({time.time() - t:.1f} s)")
for arm in SL:
    print(f"   {arm}: largest true-drawing route distance {worst_true[arm][0]:.2e} at {worst_true[arm][1]}; "
          f"windows over F1(i)'s 2e-3: {len(over[arm])}")
print(f"   F1(ii) route arms: {sep_err} errors in {sep_n} informative windows with every wrong distance > 1e-2")
print(f"   statistics changed (|v4 - v3| > 1e-12): true drawing {len(changed_true)}, wrong drawings {len(changed_wrong)}")
for c in changed_true:
    print(f"      true  {c[0]:9s} {c[1]:5s} {c[2]:6s} window {c[3]}: v3 {c[5]:.2e} -> v4 {c[6]:.2e}")
for c in changed_wrong:
    print(f"      wrong {c[0]:9s} {c[1]:5s} truth {c[2]:6s} window {c[3]} hyp {c[4]:6s}: v3 {c[5]:.4e} -> v4 {c[6]:.4e}")

print("\n2. synthetic blurred windows, seeds 5000-5199 (not the run's), 5 windows, 3 truths")
rng = random.Random(5000)
worlds = []
for s in range(5000, 5200):
    for d in D3:
        wd = generate_flow_world(seed=s, n_cells=1, n_records=6, interval=0.25, setting=FlowSetting(drawing=d))
        worlds.append([(p.x, p.y, p.height) for p in (c.cells()[0].place() for c in wd.configurations)])
for sigma in (0.001, 0.01, 0.1):
    n = ch = dec = 0
    worst = 0.0
    t = time.time()
    for recs in worlds:
        nz = [tuple(v + rng.gauss(0.0, sigma) for v in p) for p in recs]
        for w in range(5):
            for arm, sl in SL.items():
                new = [lik.route_distance(model, nz[w], nz[w + 1], d, sigma, sl) for d in D3]
                old = [route_v3(model, nz[w], nz[w + 1], d, sigma, sl) for d in D3]
                n += 3
                ch += sum(abs(a - b) > 1e-12 for a, b in zip(new, old))
                worst = max(worst, max(b - a for a, b in zip(new, old)))
                dec += new.index(min(new)) != old.index(min(old))
    print(f"   blur {sigma}: route statistics changed {ch} of {n} ({100 * ch / n:.2f}%), largest decrease {worst:.2e}; "
          f"single-window decisions changed {dec} of {n // 3} ({time.time() - t:.1f} s)")
print(f"\n[{time.time() - T0:.1f} s]")
