# SPDX-License-Identifier: MIT
"""Real-motion scope (tracker #43), check T: how much of the timed answer survives when the clock's
rate is not known.

On real data the clock is the calendar (days between dated essays). The declared law's clock is in
its own units (speed law `gradient`, coefficient 1). How many law units one day is, is unknown, so a
real test must either declare a rate or fit it. The identifiability run (#29) knew the rate exactly
(it generated and decided with the same clock). This check measures, in the same declared synthetic
system, three ways of handling an unknown rate, beside the known-rate (clock) arm:

  clock        rate known (k = 1), the #29 clock arm's statistic (plug-in, squared end distance).
  free_cell    rate fitted per cell and per hypothesis: S_n(X) = min_k sum_{w<n} |R_{w+1} - P_X(R_w, k*dt)|^2,
               k on a log grid 2^(i/4), i = -24..20 (k from 1/64 to 32). One window with a free rate
               is the clock-free (route) arm by construction (an equations-alone fact): its answer
               is what this check expects to reproduce there, up to the k grid's coarseness.
  free_global  one rate per hypothesis for the whole batch (all cells of one truth, one sigma, one
               draw index): k_X* = argmin_k of the batch's summed S_n(X, k); then each cell is decided
               with S_n(X, k_X*). Models "one month means the same motion time for every writer".

Positions at times k*dt are read off one integration per (window, hypothesis) to max_time 32*dt = 8
law units, by linear interpolation between the integrator's steps (a declared approximation; steps
are at most 0.005 law time); after landing the place is held; a path that ends otherwise before the
needed time is held at its end and counted.

Starts: D stratum seeds 0-59 of #29 (generate_flow_world defaults), 3 truths (paired), sigma 0.01 and
0.03, 8 noise draws each, with keys "rm43|{seed}|{sigma!r}|{j}" (not #29's keys; the three truths of
a draw share noise). Errors are three-way, per cell, n = 1 and n = 5 windows.

PREDICTIONS (reported in SCOPE.md §3.2; the earlier pointer to a "section 5.0" was wrong, review F7).
They are in this docstring, which was committed together with the output, so the order is not
independently recorded:
  P1 free_cell, n = 1: within the route arm's range, 19-25% at sigma 0.01 (#29 route arm D n=1:
     19.7%), 45-52% at 0.03 (46.0%). Equations-alone: not a finding.
  P2 free_cell, n = 5: between clock (#29: 0.42% at 0.01) and route (#29: 9.9%), most likely 2-8%
     at 0.01; at 0.03 between 5.6% and 31.1%, most likely 15-28%.
  P3 free_global, n = 1: between clock (1.9%) and route (19.7%) at 0.01, most likely 3-12%.
  P4 clock reproduces #29 on these seeds within sampling error (0.01: about 2%; 0.03: about 20%).
This is a pilot for a scope, not a frozen protocol: no stop rule, no pass/fail. If P4 fails, the
other numbers are not interpreted (the script, not the system, is suspect).

Usage: /usr/bin/python3 -u timescale_check.py CACHE.json WORKERS > timescale-output.txt
CACHE.json is lik.py's sector grid, built by records/runs/20261024-ident-protocol/build_cache.py
0.005 0.005 1.9 5 CACHE.json (the #29 arguments).
"""
import bisect
import math
import multiprocessing as mp
import os
import random
import sys
import time

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, "..", "20261024-ident-protocol"))
import lik  # noqa: E402
from obelisk.flow import FlowSetting  # noqa: E402
from obelisk.worlds.flow_world import generate_flow_world  # noqa: E402

DT = 0.25
KS = [2.0 ** (i / 4.0) for i in range(-24, 21)]
K1 = KS.index(1.0)
SEEDS = range(60)
SIGMAS = (0.01, 0.03)
DRAWS = 8
D = lik.DRAWINGS
_M = None
held = [0]


def _init(path):
    global _M
    _M = lik.Model(lik.SectorCache.load(path))


def truth(args):
    seed, d = args
    w = generate_flow_world(seed=seed, n_cells=1, n_records=6, interval=DT, setting=FlowSetting(drawing=d))
    recs = []
    for c in w.configurations:
        p = c.cells()[0].place()
        recs.append((p.x, p.y, p.height))
    return seed, d, recs


def places_at(start_xyz, drawing):
    """Place at every k*DT from the noisy start taken as exact (projected as lik.predict_end does)."""
    r, th, h = lik.to_rh(start_xyz)
    r, h, landed = lik.onto_domain(r, h)
    if landed:
        p = lik.to_xyz(r, th, h)
        return [p] * len(KS), 0
    path, _, status = lik.flow(_M, r, h, drawing, "gradient", max_time=KS[-1] * DT)
    ts = [row[0] for row in path]
    out, nheld = [], 0
    for k in KS:
        t = k * DT
        if t >= ts[-1]:
            _, er, eh = path[-1]
            if status not in ("landed", "still") and t > ts[-1] + 1e-12:
                nheld += 1
        else:
            i = bisect.bisect_right(ts, t)
            t0, r0, h0 = path[i - 1]
            t1, r1, h1 = path[i]
            f = 0.0 if t1 == t0 else (t - t0) / (t1 - t0)
            er, eh = r0 + f * (r1 - r0), h0 + f * (h1 - h0)
        out.append(lik.to_xyz(er, th, eh))
    return out, nheld


def job(args):
    """One (seed, sigma, draw): the three truths' noisy worlds, scored per hypothesis, window and k."""
    seed, sigma, j, worlds = args
    lik._MEMO.clear()
    rng = random.Random(f"rm43|{seed}|{sigma!r}|{j}")
    noise = [tuple(rng.gauss(0.0, sigma) for _ in range(3)) for _ in range(6)]
    res, nheld = {}, 0
    for d_true in D:
        recs = [tuple(p[i] + noise[w][i] for i in range(3)) for w, p in enumerate(worlds[d_true])]
        # s[x][w][kidx]
        s = []
        for x in D:
            rows = []
            for w in range(5):
                pl, nh = places_at(recs[w], x)
                nheld += nh
                e = recs[w + 1]
                rows.append([math.dist(e, p) ** 2 for p in pl])
            s.append(rows)
        lik._MEMO.clear()
        res[d_true] = s
    return seed, sigma, j, res, nheld


def argmin3(v):
    b = min(v)
    return [i for i in range(3) if v[i] == b][0]


def main():
    cache, workers = sys.argv[1], int(sys.argv[2])
    t0 = time.time()
    with mp.Pool(workers, initializer=_init, initargs=(cache,)) as pool:
        tr = pool.map(truth, [(s, d) for s in SEEDS for d in D])
        worlds = {}
        for seed, d, recs in tr:
            worlds.setdefault(seed, {})[d] = recs
        jobs = [(s, sg, j, worlds[s]) for sg in SIGMAS for s in SEEDS for j in range(DRAWS)]
        out = pool.map(job, jobs, chunksize=4)
    wall = time.time() - t0
    nheld = sum(o[4] for o in out)
    print(f"timescale_check (tracker #43): seeds {SEEDS.start}-{SEEDS.stop - 1}, sigmas {SIGMAS}, "
          f"{DRAWS} draws, k grid {len(KS)} values 1/64..32; wall {wall:.1f} s; held-at-end reads {nheld}")
    for sigma in SIGMAS:
        rows = [o for o in out if o[1] == sigma]
        for n in (1, 2, 5):
            err = {"clock": 0, "free_cell": 0, "free_global": 0}
            tot = 0
            # free_global: per (truth, draw j) batch, one k per hypothesis
            kstar = {}
            for d_true in D:
                for j in range(DRAWS):
                    batch = [o[3][d_true] for o in rows if o[2] == j]
                    ks = []
                    for xi in range(3):
                        tot_k = [sum(sum(s[xi][w][ki] for w in range(n)) for s in batch) for ki in range(len(KS))]
                        ks.append(min(range(len(KS)), key=lambda ki: tot_k[ki]))
                    kstar[(d_true, j)] = ks
            for o in rows:
                for ti, d_true in enumerate(D):
                    s = o[3][d_true]
                    tot += 1
                    clock = [sum(s[xi][w][K1] for w in range(n)) for xi in range(3)]
                    free = [min(sum(s[xi][w][ki] for w in range(n)) for ki in range(len(KS))) for xi in range(3)]
                    ks = kstar[(d_true, o[2])]
                    glob = [sum(s[xi][w][ks[xi]] for w in range(n)) for xi in range(3)]
                    err["clock"] += argmin3(clock) != ti
                    err["free_cell"] += argmin3(free) != ti
                    err["free_global"] += argmin3(glob) != ti
            print(f"sigma {sigma} n {n}: trials {tot}; " + "; ".join(
                f"{a} {100.0 * e / tot:.1f}% ({e})" for a, e in err.items()))
        ks_seen = sorted({tuple(KS[i] for i in v) for v in kstar.values()})
        print(f"  sigma {sigma}, n 5: fitted global rates (tent, sector, sweep) seen: "
              + ", ".join("(" + ", ".join(f"{k:.3g}" for k in t) + ")" for t in ks_seen[:12]))


if __name__ == "__main__":
    main()
