# SPDX-License-Identifier: MIT
"""Real-motion scope (tracker #43), check T v3, after starscream's recheck (review.md, R1, R3).

R1 found that a straight-line drift (a fixed step inward and/or downward per look) passes check M and
the misfit check, and that its direction alone picks the drawing. v3 adds a guard G that must tell the
rule's motion from straight-line drift, and tests it on the reviewer's drift probe and on true motion.

Guard G, applied per cell to the noisy looks R_0..R_n (n windows, n + 1 looks, times t_i), using only
the looks, their times and the declared sigma s (or its upper bound, below):
  G1 (the path is not a straight line at constant speed): fit R_i = a + b * t_i by least squares in
     (x, y, h), giving SSE_L with dof = 3 (n + 1) - 6. Pass if SSE_L / s^2 > the 99% point of
     chi-square with dof degrees of freedom (dof 3: 11.345; dof 12: 26.217). Under a straight,
     constant-speed drift with independent Gaussian blur, SSE_L / s^2 is chi-square(dof), so about 1%
     of such cells pass. A cell needs at least three looks (two windows) for G1 to exist.
  G2 (the declared rule explains the path better than the straight line): the best drawing's
     per-cell-rate misfit, divided by its blur-only expectation (6 s^2 per window), must be below
     SSE_L divided by its blur-only expectation (dof * s^2).
  A batch of C cells names drawings only if at least k_min(C) cells pass W, M, G1 and G2 together
  (k_min as in v2: 4 of 60). Only those cells enter the decision.

Modes (all at #29's D starts, seeds 0-59, 8 draws, noise keys "rm43|..." as v1 and v2):
  equal       true motion, every cell at the rule's pace;
  mixed       true motion, paces 2^U(-1,1) (v2's draw);
  stationary  six identical looks (v2);
  drift_dd    straight drift, (axis distance, height) step per look (-0.02, -0.02), the reviewer's;
  drift_in    (-0.03, -0.01);
  drift_down  (-0.01, -0.03).
  Drift worlds start at the tent world's record 0 and are the same under every nominal truth, as in
  the reviewer's probe; their 24 batches per setting are 8 independent batches (R2).

Sigma used by checks M, G1 and G2: the true sigma (factor 1.0) and a conservative upper bound of
1.25 x sigma (R3), reported separately. The decision itself does not use sigma (plug-in scores).

Windows n = 2 and n = 5. Blur 0.01 and 0.03. Batch 60.

Predictions: predictions-v3.md, which the lead commits BEFORE this script is run. The run prints its
sha256 and the HEAD commit on the first line.

Usage: /usr/bin/python3 -u timescale_check_v3.py CACHE.json WORKERS > timescale-v3-output.txt
"""
import hashlib
import math
import multiprocessing as mp
import os
import random
import subprocess
import sys
import time

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import timescale_check_v2 as V  # noqa: E402

T, lik = V.T, V.lik
D, NK = T.D, V.NK
CHI2_99 = {3: 11.345, 12: 26.217}
DRIFTS = {"drift_dd": (0.02, 0.02), "drift_in": (0.03, 0.01), "drift_down": (0.01, 0.03)}
SIGMA_FACTORS = (1.0, 1.25)
NS = (2, 5)


def drift_world(rec0, a, b):
    r0, th, h0 = lik.to_rh(rec0)
    return [lik.to_xyz(r0 - a * w, th, h0 - b * w) for w in range(6)]


def line_sse(recs):
    n = len(recs)
    ts = list(range(n))
    tm = sum(ts) / n
    stt = sum((t - tm) ** 2 for t in ts)
    sse = 0.0
    for c in range(3):
        y = [p[c] for p in recs]
        ym = sum(y) / n
        b = sum((t - tm) * (v - ym) for t, v in zip(ts, y)) / stt
        sse += sum((v - ym - b * (t - tm)) ** 2 for t, v in zip(ts, y))
    return sse


def tally(rows, sigma, n, fac, label):
    sc = sigma * fac
    dof = 3 * (n + 1) - 6
    crit = CHI2_99[dof]
    cells = []
    counts = {k: [[0, 0] for _ in D] for k in ("M", "G1", "G2", "all")}
    for seed, _, j, res in rows:
        for ti, d_true in enumerate(D):
            recs, grid, route = res[d_true]
            wins = [w for w in range(n) if V.keep_window(recs[w], sc)]
            if not wins:
                continue
            m_ok = math.dist(recs[n], recs[0]) ** 2 / (2 * sc ** 2) > V.CHI2_3_99
            sse_l = line_sse(recs[: n + 1])
            g1 = sse_l / sc ** 2 > crit
            best = min(min(sum(grid[x][w][ki] for w in wins) for ki in range(NK)) for x in range(3))
            g2 = best / (6 * sc ** 2 * len(wins)) < sse_l / (dof * sc ** 2)
            ok = m_ok and g1 and g2
            for k, v in (("M", m_ok), ("G1", g1), ("G2", g2), ("all", ok)):
                counts[k][ti][0] += v
                counts[k][ti][1] += 1
            cells.append((seed, j, ti, grid, route, wins, ok))
    batches = {}
    for c in cells:
        batches.setdefault((c[2], c[1]), []).append(c)
    nb = 24
    kept, decided = 0, {}
    for bk, members in batches.items():
        use = [c for c in members if c[6]]
        if len(use) < V.kmin(60):
            continue
        kept += 1
        ks = []
        for xi in range(3):
            tot = [sum(sum(c[3][xi][w][ki] for w in c[5]) for c in use) for ki in range(NK)]
            ks.append(min(range(NK), key=lambda ki: tot[ki]))
        for c in use:
            decided[(c[0], c[1], c[2])] = (c, ks)
    err = {a: 0 for a in ("clock", "route", "free_cell", "free_global")}
    dist = {a: [0, 0, 0] for a in err}
    for (seed, j, ti), (c, ks) in decided.items():
        grid, route, wins = c[3], c[4], c[5]
        key = f"rm43|{seed}|{sigma!r}|{j}|{D[ti]}"
        v = {"clock": [sum(grid[x][w][T.K1] for w in wins) for x in range(3)],
             "route": [sum(route[x][w] for w in wins) for x in range(3)],
             "free_cell": [min(sum(grid[x][w][ki] for w in wins) for ki in range(NK)) for x in range(3)],
             "free_global": [sum(grid[x][w][ks[x]] for w in wins) for x in range(3)]}
        for a, vals in v.items():
            i, _ = V.pick(vals, f"{key}|{a}|{n}|60")
            err[a] += i != ti
            dist[a][i] += 1
    nd = len(decided)
    out = [f"[{label}] sigma {sigma} n {n} check-sigma x{fac}: batches with a result {kept}/{nb}, decided cells {nd}"]
    out.append("    pass (tent/sector/sweep truth): " + "; ".join(
        f"{k} " + ", ".join(f"{p}/{t}" for p, t in counts[k]) for k in counts))
    if nd:
        out.append("    " + "; ".join(
            f"{a} err {100.0 * err[a] / nd:.1f}% (dec {dist[a][0]}/{dist[a][1]}/{dist[a][2]})" for a in err))
    return out


def main():
    cache, workers = sys.argv[1], int(sys.argv[2])
    with open(os.path.join(HERE, "predictions-v3.md"), "rb") as f:
        ph = hashlib.sha256(f.read()).hexdigest()
    head = subprocess.run(["git", "-C", HERE, "rev-parse", "HEAD"], capture_output=True, text=True).stdout.strip()
    pc = subprocess.run(["git", "-C", HERE, "log", "-1", "--format=%H %cI", "--", "predictions-v3.md"],
                        capture_output=True, text=True).stdout.strip()
    print(f"timescale_check_v3 (tracker #43): predictions-v3.md sha256 {ph}; HEAD {head}; "
          f"predictions last committed: {pc or 'NOT COMMITTED'}")
    t0 = time.time()
    with mp.Pool(workers, initializer=T._init, initargs=(cache,)) as pool:
        base = pool.map(T.truth, [(s, d) for s in T.SEEDS for d in D])
        rng = random.Random("starscream-hetero")
        cs = {s: 2.0 ** rng.uniform(-1, 1) for s in T.SEEDS}
        mixed = pool.map(V.truth_rate, [(s, d, cs[s]) for s in T.SEEDS for d in D])
        worlds = {m: {} for m in ("equal", "mixed", "stationary", *DRIFTS)}
        for s, d, recs in base:
            worlds["equal"].setdefault(s, {})[d] = recs
            if d == "tent":
                worlds["stationary"][s] = {x: [recs[0]] * 6 for x in D}
                for name, (a, b) in DRIFTS.items():
                    w = drift_world(recs[0], a, b)
                    worlds[name][s] = {x: w for x in D}
        for s, d, recs in mixed:
            worlds["mixed"].setdefault(s, {})[d] = recs
        outs = {}
        for mode in worlds:
            jobs = [(s, sg, j, worlds[mode][s]) for sg in T.SIGMAS for s in T.SEEDS for j in range(T.DRAWS)]
            outs[mode] = pool.map(V.job, jobs, chunksize=4)
    print(f"wall {time.time() - t0:.1f} s after the grid load (grid build not included)")
    for mode in worlds:
        for sigma in T.SIGMAS:
            rows = [o for o in outs[mode] if o[1] == sigma]
            for n in NS:
                for fac in SIGMA_FACTORS:
                    for line in tally(rows, sigma, n, fac, mode):
                        print(line)


if __name__ == "__main__":
    main()
