# SPDX-License-Identifier: MIT
"""Real-motion scope (tracker #43), check T v4, after starscream's final recheck (review.md, S1).

S1 found that a straight drift that slows (step x 0.6 per look) passes guard G of v3. G1 tests
"straight at constant speed", and slowing breaks that; G2 passes because the rule slows too. The
drift's direction then picks the drawing.

v4 measures two candidate responses side by side, on the same worlds, noise and checks:

  (a) add G3, a timing-free bend test. Fit the best straight line in space to the looks, ignoring
      their times: the total-least-squares line through the looks' mean, along the scatter matrix's
      leading eigenvector. SSE_perp is the sum of squared perpendicular distances (the trace minus
      the leading eigenvalue). Pass if SSE_perp / s^2 exceeds the 99% point of chi-square with
      2N - 4 degrees of freedom (N = n + 1 looks; dof 2: 9.210; dof 8: 20.090). A declared
      approximation: for a straight path in space with independent isotropic blur, SSE_perp / s^2
      is close to chi-square(2N - 4). A cell must pass W, M, G1, G2 and G3.
  (b) no new test: W, M, G1 and G2 as v3.
  Each candidate uses the batch rule of v2/v3 (at least k_min(60) = 4 passing cells per batch).

G1 uses the look index as time. That equals the dates only under even spacing, as here; on real data
G1 uses the looks' dates.

Worlds (D seeds 0-59, 8 draws, noise keys "rm43|..." as before; drift worlds start at the tent world's
record 0 and are identical under the three nominal truths, so each setting is 8 independent batches):
  equal, mixed, stationary               as v3;
  drift_dd, drift_in, drift_down          v3's straight drifts at constant speed;
  decel_dd, decel_in, decel_down          the reviewer's straight drifts that slow (first step 0.06,
                                          x 0.6 per look; directions (1,1), (3,1), (1,3) in (axis
                                          distance, height), inward and downward);
  twoseg                                  the reviewer's two-segment line;
  bend                                    the reviewer's steady bend.
Blur 0.01 and 0.03; windows 2 and 5; check sigma x1.0 and x1.25 (the upper bound of R3).

Predictions: predictions-v4.md, committed by the lead BEFORE this runs. The run prints its sha256, HEAD
and the commit that last touched it.

Run from an EMPTY working directory (a stray re.py in a shared scratch directory once shadowed the
standard library for the reviewer):
  mkdir -p /tmp/t43-run && cd /tmp/t43-run && /usr/bin/python3 -u <this file> CACHE.json WORKERS > out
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
import timescale_check_v3 as G  # noqa: E402

V, T, lik = G.V, G.T, G.lik
D, NK = T.D, V.NK
CHI2_99_PERP = {2: 9.210, 8: 20.090}


def _unit(a, b):
    n = math.hypot(a, b)
    return a / n, b / n


def _steps():
    k = {}
    for name, (a, b) in (("decel_dd", (1, 1)), ("decel_in", (3, 1)), ("decel_down", (1, 3))):
        ua, ub = _unit(a, b)
        k[name] = [(0.06 * 0.6 ** w * ua, 0.06 * 0.6 ** w * ub) for w in range(5)]
    ia, ib = _unit(3, 1)
    da, db = _unit(1, 3)
    k["twoseg"] = [(0.03 * ia, 0.03 * ib)] * 3 + [(0.03 * da, 0.03 * db)] * 2
    k["bend"] = []
    for w in range(5):
        ang = math.atan2(1, 3) + (math.atan2(3, 1) - math.atan2(1, 3)) * w / 4
        k["bend"].append((0.035 * math.cos(ang), 0.035 * math.sin(ang)))
    return k


STEPS = _steps()


def step_path(rec0, steps):
    r, th, h = lik.to_rh(rec0)
    out = [lik.to_xyz(r, th, h)]
    for dr, dh in steps:
        r, h = r - dr, h - dh
        out.append(lik.to_xyz(r, th, h))
    return out


def perp_sse(recs):
    n = len(recs)
    m = [sum(p[c] for p in recs) / n for c in range(3)]
    X = [[p[c] - m[c] for c in range(3)] for p in recs]
    S = [[sum(x[i] * x[j] for x in X) for j in range(3)] for i in range(3)]
    v = [1.0, 0.7, 0.3]
    for _ in range(200):
        w = [sum(S[i][j] * v[j] for j in range(3)) for i in range(3)]
        nn = math.sqrt(sum(a * a for a in w)) or 1.0
        v = [a / nn for a in w]
    lam = sum(v[i] * sum(S[i][j] * v[j] for j in range(3)) for i in range(3))
    return max(0.0, sum(S[i][i] for i in range(3)) - lam)


def tally(rows, sigma, n, fac, label, cand):
    sc = sigma * fac
    dof = 3 * (n + 1) - 6
    crit = G.CHI2_99[dof]
    pdof = 2 * (n + 1) - 4
    pcrit = CHI2_99_PERP[pdof]
    cells = []
    keys = ("M", "G1", "G2", "G3", "all")
    counts = {k: [[0, 0] for _ in D] for k in keys}
    for seed, _, j, res in rows:
        for ti, d_true in enumerate(D):
            recs, grid, route = res[d_true]
            wins = [w for w in range(n) if V.keep_window(recs[w], sc)]
            if not wins:
                continue
            m_ok = math.dist(recs[n], recs[0]) ** 2 / (2 * sc ** 2) > V.CHI2_3_99
            sse_l = G.line_sse(recs[: n + 1])
            g1 = sse_l / sc ** 2 > crit
            best = min(min(sum(grid[x][w][ki] for w in wins) for ki in range(NK)) for x in range(3))
            g2 = best / (6 * sc ** 2 * len(wins)) < sse_l / (dof * sc ** 2)
            g3 = perp_sse(recs[: n + 1]) / sc ** 2 > pcrit
            ok = m_ok and g1 and g2 and (g3 if cand == "a" else True)
            for k, v in (("M", m_ok), ("G1", g1), ("G2", g2), ("G3", g3), ("all", ok)):
                counts[k][ti][0] += v
                counts[k][ti][1] += 1
            cells.append((seed, j, ti, grid, route, wins, ok))
    batches = {}
    for c in cells:
        batches.setdefault((c[2], c[1]), []).append(c)
    kept = [0, 0, 0]
    decided = {}
    for (ti, j), members in batches.items():
        use = [c for c in members if c[6]]
        if len(use) < V.kmin(60):
            continue
        kept[ti] += 1
        ks = []
        for xi in range(3):
            tot = [sum(sum(c[3][xi][w][ki] for w in c[5]) for c in use) for ki in range(NK)]
            ks.append(min(range(NK), key=lambda ki: tot[ki]))
        for c in use:
            decided[(c[0], c[1], c[2])] = (c, ks)
    err = {a: 0 for a in ("route", "free_cell", "free_global")}
    dist = {a: [0, 0, 0] for a in err}
    for (seed, j, ti), (c, ks) in decided.items():
        grid, route, wins = c[3], c[4], c[5]
        key = f"rm43|{seed}|{sigma!r}|{j}|{D[ti]}"
        v = {"route": [sum(route[x][w] for w in wins) for x in range(3)],
             "free_cell": [min(sum(grid[x][w][ki] for w in wins) for ki in range(NK)) for x in range(3)],
             "free_global": [sum(grid[x][w][ks[x]] for w in wins) for x in range(3)]}
        for a, vals in v.items():
            i, _ = V.pick(vals, f"{key}|{a}|{n}|60")
            err[a] += i != ti
            dist[a][i] += 1
    nd = len(decided)
    out = [f"[{label}] cand {cand} sigma {sigma} n {n} check-sigma x{fac}: batches with a result "
           f"(tent/sector/sweep truth, of 8 each) {kept[0]}/{kept[1]}/{kept[2]}, decided cells {nd}"]
    out.append("    pass (tent/sector/sweep truth): " + "; ".join(
        f"{k} " + ", ".join(f"{p}/{t}" for p, t in counts[k]) for k in keys))
    if nd:
        out.append("    " + "; ".join(
            f"{a} err {100.0 * err[a] / nd:.1f}% (dec {dist[a][0]}/{dist[a][1]}/{dist[a][2]})" for a in err))
    return out


def main():
    cache, workers = sys.argv[1], int(sys.argv[2])
    with open(os.path.join(HERE, "predictions-v4.md"), "rb") as f:
        ph = hashlib.sha256(f.read()).hexdigest()
    head = subprocess.run(["git", "-C", HERE, "rev-parse", "HEAD"], capture_output=True, text=True).stdout.strip()
    pc = subprocess.run(["git", "-C", HERE, "log", "-1", "--format=%H %cI", "--", "predictions-v4.md"],
                        capture_output=True, text=True).stdout.strip()
    print(f"timescale_check_v4 (tracker #43): predictions-v4.md sha256 {ph}; HEAD {head}; "
          f"predictions last committed: {pc or 'NOT COMMITTED'}; cwd {os.getcwd()}")
    t0 = time.time()
    with mp.Pool(workers, initializer=T._init, initargs=(cache,)) as pool:
        base = pool.map(T.truth, [(s, d) for s in T.SEEDS for d in D])
        rng = random.Random("starscream-hetero")
        cs = {s: 2.0 ** rng.uniform(-1, 1) for s in T.SEEDS}
        mixed = pool.map(V.truth_rate, [(s, d, cs[s]) for s in T.SEEDS for d in D])
        modes = ("equal", "mixed", "stationary", *G.DRIFTS, *STEPS)
        worlds = {m: {} for m in modes}
        for s, d, recs in base:
            worlds["equal"].setdefault(s, {})[d] = recs
            if d == "tent":
                worlds["stationary"][s] = {x: [recs[0]] * 6 for x in D}
                for name, (a, b) in G.DRIFTS.items():
                    w = G.drift_world(recs[0], a, b)
                    worlds[name][s] = {x: w for x in D}
                for name, st in STEPS.items():
                    w = step_path(recs[0], st)
                    worlds[name][s] = {x: w for x in D}
        for s, d, recs in mixed:
            worlds["mixed"].setdefault(s, {})[d] = recs
        outs = {}
        for mode in modes:
            jobs = [(s, sg, j, worlds[mode][s]) for sg in T.SIGMAS for s in T.SEEDS for j in range(T.DRAWS)]
            outs[mode] = pool.map(V.job, jobs, chunksize=4)
    print(f"wall {time.time() - t0:.1f} s after the grid load (grid build not included)")
    for mode in modes:
        for cand in ("a", "b"):
            for sigma in T.SIGMAS:
                rows = [o for o in outs[mode] if o[1] == sigma]
                for n in G.NS:
                    for fac in G.SIGMA_FACTORS:
                        for line in tally(rows, sigma, n, fac, mode, cand):
                            print(line)


if __name__ == "__main__":
    main()
