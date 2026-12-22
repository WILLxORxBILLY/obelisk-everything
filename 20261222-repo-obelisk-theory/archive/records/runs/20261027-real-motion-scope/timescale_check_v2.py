# SPDX-License-Identifier: MIT
"""Real-motion scope (tracker #43), check T v2, after starscream's review (review.md F1, F2, F5, F6).

v1 (timescale_check.py) is kept unchanged in method; this script imports its forward reads.

What v2 adds:
  * Ties are broken at random by a generator seeded with the noise key, the arm and n, as #29
    PROTOCOL §5.4 does. v1 broke ties toward the tent; it had no ties.
  * The same-draw route arm (lik.route_distance, #29's v4 route rule) replaces the cross-sample
    comparison with #29's route column (F5.4).
  * Pace modes:
      equal       every cell moves at the rule's pace (true rate 1), as in v1;
      mixed       each start's true pace is 2^U(-1,1), between half and double, drawn by
                  random.Random("starscream-hetero") in seed order, as the reviewer's probe (F1);
      stationary  six identical looks: record 0 of the tent world, plus blur (the reviewer's
                  no-motion adversary, F2).
  * Shared-rate batches of 60 cells (as v1) and of 10 cells (about the small real test).
  * The checks proposed for SCOPE §4 (F2, F6). Each is applied before the decision and uses only the
    noisy looks and the declared sigma:
      (a) window exclusion: a window whose noisy start, projected as lik.onto_domain does, lies within
          3 sigma of the surface (departure <= 3 sigma, landed included) or of the floor
          (height <= 3 sigma) is dropped from every arm's sum. A cell with no window left is
          excluded.
      (b) motion check, per cell: |R_n - R_0|^2 / (2 sigma^2) > 11.345 (the 99% point of chi-square
          with 3 degrees of freedom), with R_0 and R_n the first and last looks of the n windows.
          A cell that fails gets NO RESULT (no motion).
      (c) batch rule: a batch of C cells names drawings only if at least k_min(C) of its cells pass
          (b), with k_min the smallest k for which P(Binomial(C, 0.01) >= k) <= 0.01. Otherwise the
          whole batch is NO RESULT (no motion).
    The shared rate is fitted on the kept windows of the kept cells only.

Predictions: predictions-v2.md. Its sha256 is printed on the first output line. That shows the file
was present unchanged at run time, but not that it was written first; the owner could not commit.

Usage: /usr/bin/python3 -u timescale_check_v2.py CACHE.json WORKERS > timescale-v2-output.txt
"""
import hashlib
import math
import multiprocessing as mp
import os
import random
import sys
import time

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import timescale_check as T  # noqa: E402
import lik  # noqa: E402  (already on the path through timescale_check)
from obelisk.flow import FlowSetting  # noqa: E402
from obelisk.worlds.flow_world import generate_flow_world  # noqa: E402

CHI2_3_99 = 11.345
KS, K1, D = T.KS, T.K1, T.D
NK = len(KS)


def kmin(c, alpha=0.01, level=0.01):
    for k in range(c + 2):
        tail = sum(math.comb(c, i) * alpha ** i * (1 - alpha) ** (c - i) for i in range(k, c + 1))
        if tail <= level:
            return k
    return c + 1


def truth_rate(args):
    seed, d, c = args
    w = generate_flow_world(seed=seed, n_cells=1, n_records=6, interval=T.DT * c, setting=FlowSetting(drawing=d))
    return seed, d, [(p.x, p.y, p.height) for p in (cf.cells()[0].place() for cf in w.configurations)]


def job(args):
    seed, sigma, j, worlds = args
    lik._MEMO.clear()
    rng = random.Random(f"rm43|{seed}|{sigma!r}|{j}")
    noise = [tuple(rng.gauss(0.0, sigma) for _ in range(3)) for _ in range(6)]
    res = {}
    for d_true in D:
        recs = [tuple(p[i] + noise[w][i] for i in range(3)) for w, p in enumerate(worlds[d_true])]
        grid, route = [], []
        for x in D:
            rows, rrow = [], []
            for w in range(5):
                pl, _ = T.places_at(recs[w], x)
                e = recs[w + 1]
                rows.append([math.dist(e, p) ** 2 for p in pl])
                rrow.append(lik.route_distance(T._M, recs[w], e, x, sigma) ** 2)
            grid.append(rows)
            route.append(rrow)
        lik._MEMO.clear()
        res[d_true] = (recs, grid, route)
    return seed, sigma, j, res


def keep_window(rec, sigma):
    r, _, h = lik.to_rh(rec)
    r, h, landed = lik.onto_domain(r, h)
    dep = r - (1.0 - h)
    return not (landed or dep <= 3 * sigma or h <= 3 * sigma)


def pick(vals, key):
    b = min(vals)
    tied = [i for i in range(3) if vals[i] == b]
    return (tied[0] if len(tied) == 1 else random.Random(key).choice(tied)), len(tied) > 1


def tally(rows, sigma, n, checks, bsize, label):
    """rows: job outputs for one sigma. Returns printable lines."""
    cells = []   # (seed, j, ti, recs, grid, route, wins, moving)
    for seed, _, j, res in rows:
        for ti, d_true in enumerate(D):
            recs, grid, route = res[d_true]
            if checks:
                wins = [w for w in range(n) if keep_window(recs[w], sigma)]
                moving = math.dist(recs[n], recs[0]) ** 2 / (2 * sigma ** 2) > CHI2_3_99
            else:
                wins, moving = list(range(n)), True
            cells.append((seed, j, ti, recs, grid, route, wins, moving))
    # batches
    def bkey(c):
        return (c[2], c[1], c[0] // bsize)
    batches = {}
    for c in cells:
        batches.setdefault(bkey(c), []).append(c)
    kept_batches, decided = set(), {}
    for bk, members in batches.items():
        eligible = [c for c in members if c[6]]
        passing = [c for c in eligible if c[7]]
        if checks and len(passing) < kmin(len(members)):
            continue
        kept_batches.add(bk)
        use = passing if checks else members
        ks = []
        for xi in range(3):
            tot_k = [sum(sum(c[4][xi][w][ki] for w in c[6]) for c in use) for ki in range(NK)]
            ks.append(min(range(NK), key=lambda ki: tot_k[ki]))
        for c in use:
            decided[(c[0], c[1], c[2])] = ks
    err = {a: 0 for a in ("clock", "route", "free_cell", "free_global")}
    dist = {a: [0, 0, 0] for a in err}
    ties = {a: 0 for a in err}
    ndec = 0
    passrate = [[0, 0] for _ in D]
    for c in cells:
        seed, j, ti, recs, grid, route, wins, moving = c
        if wins:
            passrate[ti][1] += 1
            passrate[ti][0] += moving
        if (seed, j, ti) not in decided:
            continue
        ndec += 1
        ks = decided[(seed, j, ti)]
        key = f"rm43|{seed}|{sigma!r}|{j}|{D[ti]}"
        v = {"clock": [sum(grid[x][w][K1] for w in wins) for x in range(3)],
             "route": [sum(route[x][w] for w in wins) for x in range(3)],
             "free_cell": [min(sum(grid[x][w][ki] for w in wins) for ki in range(NK)) for x in range(3)],
             "free_global": [sum(grid[x][w][ks[x]] for w in wins) for x in range(3)]}
        for a, vals in v.items():
            i, t = pick(vals, f"{key}|{a}|{n}|{bsize}")
            err[a] += i != ti
            dist[a][i] += 1
            ties[a] += t
    nb = len(batches)
    out = [f"[{label}] sigma {sigma} n {n} checks {'on' if checks else 'off'} batch {bsize}: cells {len(cells)}, "
           f"decided {ndec}, batches with a result {len(kept_batches)}/{nb}"]
    if checks:
        out.append("    motion-check pass among cells with a kept window (tent/sector/sweep truth): " +
                   ", ".join(f"{p}/{t}" for p, t in passrate))
    if ndec:
        out.append("    " + "; ".join(
            f"{a} {100.0 * err[a] / ndec:.1f}% (dec {dist[a][0]}/{dist[a][1]}/{dist[a][2]}, ties {ties[a]})"
            for a in err))
    return out


def main():
    cache, workers = sys.argv[1], int(sys.argv[2])
    with open(os.path.join(HERE, "predictions-v2.md"), "rb") as f:
        ph = hashlib.sha256(f.read()).hexdigest()
    print(f"timescale_check_v2 (tracker #43): predictions-v2.md sha256 {ph}")
    print(f"k_min: batch 60 -> {kmin(60)}, batch 10 -> {kmin(10)}")
    t0 = time.time()
    with mp.Pool(workers, initializer=T._init, initargs=(cache,)) as pool:
        base = pool.map(T.truth, [(s, d) for s in T.SEEDS for d in D])
        rng = random.Random("starscream-hetero")
        cs = {s: 2.0 ** rng.uniform(-1, 1) for s in T.SEEDS}
        mixed = pool.map(truth_rate, [(s, d, cs[s]) for s in T.SEEDS for d in D])
        worlds = {"equal": {}, "mixed": {}, "stationary": {}}
        for s, d, recs in base:
            worlds["equal"].setdefault(s, {})[d] = recs
            if d == "tent":
                worlds["stationary"][s] = {x: [recs[0]] * 6 for x in D}
        for s, d, recs in mixed:
            worlds["mixed"].setdefault(s, {})[d] = recs
        outs = {}
        for mode in ("equal", "mixed", "stationary"):
            jobs = [(s, sg, j, worlds[mode][s]) for sg in T.SIGMAS for s in T.SEEDS for j in range(T.DRAWS)]
            outs[mode] = pool.map(job, jobs, chunksize=4)
    wall = time.time() - t0
    print(f"wall {wall:.1f} s after the grid load (grid build not included); paces (mixed) min "
          f"{min(cs.values()):.3f} max {max(cs.values()):.3f}")
    for mode in ("equal", "mixed", "stationary"):
        for sigma in T.SIGMAS:
            rows = [o for o in outs[mode] if o[1] == sigma]
            for n in (1, 5):
                for checks in (False, True):
                    for bsize in (60, 10):
                        for line in tally(rows, sigma, n, checks, bsize, mode):
                            print(line)


if __name__ == "__main__":
    main()
