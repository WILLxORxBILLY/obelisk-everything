# SPDX-License-Identifier: MIT
"""Own-target pilot (tracker #55): a stand that settles on a target of its own short of the surface.

The real-motion scope (tracker #43, records/runs/20261027-real-motion-scope/SCOPE.md §4, §5.3 rows
11-13) tested checks W, M, G1 and G2 against stationary looks and straight drifts. The adviser (#53,
records/runs/20261027-meaning-lenses/ADVICE.md §1, §8 item 1, §9) names the case the lenses find most
likely in real writers: a stand that approaches a writer-specific departure d* > 0 and stops there.
This script runs that case through the scope's checks and decision rule, unchanged, by importing
timescale_check_v4.py (and through it v3, v2, v1 and lik.py) without modifying any of them.

Part 1, the own-target adversary. Same D starts (seeds 0-59, generate_flow_world defaults), blurs
0.01 and 0.03, 6 looks (n = 5 windows) and 3 looks (n = 2), 8 noise draws with keys "rm43|..." (v1-v4's
convention, so a draw's noise is the same as in v4 for the same seed, blur and draw), batches of 60
(one batch = one nominal drawing x one draw), check sigma x1.0 and x1.25, checks W, M, G1, G2 and the
batch rule k_min(60) = 4 exactly as v4's candidate (b). G3 (v4's bend test, not adopted) is printed
as a diagnostic only and takes no part in any decision.

  d*      per stand (seed): random.Random(f"own55|dstar|{seed}").uniform(0.1, 0.5), in the package's
          departure units (r - (1 - h)); the same d* for every drawing, blur, draw and shape.
  target  H_X(seed): the point of drawing X's own route from the stand's noise-free start (the package's
          lone-cell flow, speed law "gradient", read from generate_flow_world's step trajectory) where
          departure first reaches d*, by linear interpolation between the two integrator steps that
          bracket it. X is the stand's NOMINAL drawing: the drawing whose route the target lies on. If
          d* >= the start's departure, the target is the start itself (the stand is already at its
          target) and the stand does not move.
  shapes  own_chord     exponential approach along the straight start-to-target line:
                        P_k = H + (P_0 - H) * 0.6^k, k = 0..5 (each step 0.6 times the last, as the
                        reviewer's slowing drift).
          own_chord_08  the same with factor 0.8 (a gentler settling; a sensitivity variant).
          own_route     the rule's own motion under drawing X (the package's records at the rule's
                        pace) until departure reaches d*, then held at H_X: P_k = the package's record
                        k if its departure exceeds d*, else H_X.
  controls equal, decel_in: v4's worlds, rebuilt by v4's own functions; their lines must reproduce
          v4's printed lines (timescale-v4-output.txt, candidate b) exactly, else nothing else here
          is interpreted (the script, not the system, is suspect).

For the own-target shapes the "truth" columns are the nominal drawing X (the drawing whose route the
target lies on). For own_route, X is also the drawing whose motion the stand follows until it stops.

Reported per (shape, blur, n, check sigma): batches naming a drawing per nominal drawing (of 8 each);
per-cell pass counts of M, G1, G2, G3 (diagnostic) and all (W, M, G1, G2); among decided cells, the
3 x 3 table of nominal drawing against the drawing named, per arm (route, free_cell = the per-cell
rate, free_global = the shared rate); and, per kept batch, the drawing the batch names when its decided
cells' misfits are pooled (sum over decided cells of the per-cell-rate misfit, argmin; this pooled
read is added here, it is the form of SCOPE §3.3's conclusion; ties broken as v4's per-cell picks with
the key "own55|pool|...").

Part 2, the near-surface timing table (ADVICE §8 item 3): the package's own lone-cell routes
(obelisk.flow.run, one cell, the D starts of seeds 4, 0 and 1, start departures about 0.44, 0.76,
1.15) under speed laws "gradient" and "gradient_x_departure" and drawings tent, sector and sweep; at
departure levels 0.5 ... 0.001, the speed (distance per unit rule time) and the rate of fall of
departure, each averaged over the stretch of route where departure falls from 1.05 to 0.95 times the
level (integrator rows linearly interpolated at both ends), the rule time at which the level is reached,
and the local exponent of each between successive levels (log ratio over log ratio of the levels).

Predictions: predictions.md in this folder, committed by the head BEFORE this runs. The run prints its
sha256, HEAD, the commit that last touched it, and the working directory.

Run from an EMPTY working directory (a stray re.py once shadowed the standard library for a reviewer):
  mkdir -p /tmp/own55-run && cd /tmp/own55-run && /usr/bin/python3 -u <this file> CACHE.json WORKERS > out
CACHE.json: the #29 sector grid (records/runs/20261024-ident-protocol/build_cache.py 0.005 0.005 1.9 5),
git blob 5ec09901ab51. WORKERS <= 4 (budget, tracker #55 brief).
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
SCOPE = os.path.join(HERE, "..", "20261027-real-motion-scope")
sys.path.insert(0, SCOPE)
import timescale_check_v4 as G4  # noqa: E402

G, V, T, lik = G4.G, G4.V, G4.T, G4.lik
D, NK = T.D, V.NK
from obelisk.flow import FlowSetting, FlowCell, run as flow_run  # noqa: E402
from obelisk.worlds.flow_world import generate_flow_world  # noqa: E402

DSTAR_RANGE = (0.1, 0.5)
FACTORS = {"own_chord": 0.6, "own_chord_08": 0.8}
OWN = ("own_chord", "own_chord_08", "own_route")
CONTROLS = ("equal", "decel_in")


def dstar(seed):
    return random.Random(f"own55|dstar|{seed}").uniform(*DSTAR_RANGE)


def target(args):
    """(seed, X) -> (seed, X, d*, records 0..5 of X's world, H_X, crossing time or None, NREC used)."""
    seed, x = args
    ds = dstar(seed)
    nrec = 26
    while True:
        w = generate_flow_world(seed=seed, n_cells=1, n_records=nrec, interval=T.DT, setting=FlowSetting(drawing=x))
        recs = [(p.x, p.y, p.height) for p in (cf.cells()[0].place() for cf in w.configurations)]
        path = list(w.trajectory.values())[0]
        if path[0][4] <= ds:
            return seed, x, ds, recs[:6], recs[0], None, nrec
        for a, b in zip(path, path[1:]):
            if b[4] <= ds:
                f = (a[4] - ds) / (a[4] - b[4])
                hx = tuple(a[i] + f * (b[i] - a[i]) for i in (1, 2, 3))
                return seed, x, ds, recs[:6], hx, a[0] + f * (b[0] - a[0]), nrec
        if nrec >= 1601:
            raise RuntimeError(f"seed {seed} {x}: departure {ds} not reached in {nrec} records")
        nrec = 2 * nrec - 1


def chord_world(rec0, hx, q):
    return [tuple(hx[i] + (rec0[i] - hx[i]) * q ** k for i in range(3)) for k in range(6)]


def route_world(recs, hx, ds):
    out = []
    for p in recs:
        r, _, h = lik.to_rh(p)
        out.append(p if r - (1.0 - h) > ds else hx)
    return out


def tally(rows, sigma, n, fac, label, pool_ok=True):
    """v4's tally for candidate (b), unchanged in every check and decision; adds the per-nominal-drawing
    decision table and the pooled batch read. The first two output lines have v4's exact format."""
    sc = sigma * fac
    dof = 3 * (n + 1) - 6
    crit = G.CHI2_99[dof]
    pdof = 2 * (n + 1) - 4
    pcrit = G4.CHI2_99_PERP[pdof]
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
            g3 = G4.perp_sse(recs[: n + 1]) / sc ** 2 > pcrit
            ok = m_ok and g1 and g2
            for k, v in (("M", m_ok), ("G1", g1), ("G2", g2), ("G3", g3), ("all", ok)):
                counts[k][ti][0] += v
                counts[k][ti][1] += 1
            cells.append((seed, j, ti, grid, route, wins, ok))
    batches = {}
    for c in cells:
        batches.setdefault((c[2], c[1]), []).append(c)
    kept = [0, 0, 0]
    decided = {}
    kept_keys = []
    for (ti, j), members in batches.items():
        use = [c for c in members if c[6]]
        if len(use) < V.kmin(60):
            continue
        kept[ti] += 1
        kept_keys.append((ti, j))
        ks = []
        for xi in range(3):
            tot = [sum(sum(c[3][xi][w][ki] for w in c[5]) for c in use) for ki in range(NK)]
            ks.append(min(range(NK), key=lambda ki: tot[ki]))
        for c in use:
            decided[(c[0], c[1], c[2])] = (c, ks)
    arms = ("route", "free_cell", "free_global")
    err = {a: 0 for a in arms}
    dist = {a: [0, 0, 0] for a in arms}
    table = {a: [[0, 0, 0] for _ in D] for a in arms}
    pooled = {a: {} for a in arms}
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
            table[a][ti][i] += 1
            acc = pooled[a].setdefault((ti, j), [0.0, 0.0, 0.0])
            for x in range(3):
                acc[x] += vals[x]
    nd = len(decided)
    out = [f"[{label}] cand b sigma {sigma} n {n} check-sigma x{fac}: batches with a result "
           f"(tent/sector/sweep truth, of 8 each) {kept[0]}/{kept[1]}/{kept[2]}, decided cells {nd}"]
    out.append("    pass (tent/sector/sweep truth): " + "; ".join(
        f"{k} " + ", ".join(f"{p}/{t}" for p, t in counts[k]) for k in keys))
    if nd:
        out.append("    " + "; ".join(
            f"{a} err {100.0 * err[a] / nd:.1f}% (dec {dist[a][0]}/{dist[a][1]}/{dist[a][2]})" for a in arms))
        if pool_ok:
            for a in arms:
                rowtxt = "; ".join(f"{D[ti]}: " + "/".join(str(table[a][ti][i]) for i in range(3)) for ti in range(3))
                named = [[0, 0, 0] for _ in D]
                for (ti, j), acc in pooled[a].items():
                    i, _ = V.pick(acc, f"own55|pool|{label}|{sigma!r}|{n}|{fac}|{a}|{ti}|{j}")
                    named[ti][i] += 1
                btxt = "; ".join(f"{D[ti]}: " + "/".join(str(named[ti][i]) for i in range(3)) for ti in range(3))
                out.append(f"      {a}: cells named tent/sector/sweep by nominal drawing {rowtxt} | "
                           f"pooled batch names {btxt}")
    return out


# ---- part 2: near-surface timing ----------------------------------------------------------------

LEVELS = (0.5, 0.3, 0.2, 0.1, 0.05, 0.02, 0.01, 0.005, 0.002, 0.001)
TABLE_SEEDS = (4, 0, 1)
LAWS = ("gradient", "gradient_x_departure")


def _at(path, lev):
    """The route's point (t, x, y, h, departure) where departure first falls to lev (linear between rows)."""
    for a, b in zip(path, path[1:]):
        if a[4] > lev >= b[4]:
            f = (a[4] - lev) / (a[4] - b[4])
            return tuple(a[i] + f * (b[i] - a[i]) for i in range(5))
    raise ValueError(lev)


def near_surface(args):
    seed, x, law = args
    st = generate_flow_world(seed=seed, n_cells=1, n_records=1, interval=T.DT, setting=FlowSetting(drawing=x))
    c0 = st.configurations[0].cells()[0].place()
    cell = FlowCell("c1", c0.x, c0.y, c0.height)
    d0 = cell.departure
    s = FlowSetting(drawing=x, speed_law=law)
    tmax = 4.0
    while True:
        fr = flow_run([cell], s, max_time=tmax, max_steps=200000)
        path = fr.trajectory["c1"]
        if path[-1][4] <= LEVELS[-1] or fr.status in ("landed", "still", "steps") or tmax >= 4096.0:
            break
        tmax *= 4.0
    t_end, status = path[-1][0], fr.status
    out = []
    for lv in LEVELS:
        hi, lo = 1.05 * lv, 0.95 * lv
        if path[0][4] <= hi or path[-1][4] > lo:
            out.append((lv, None, None, None))
            continue
        sub = [_at(path, hi)] + [row for row in path if lo < row[4] < hi] + [_at(path, lo)]
        arc = sum(math.dist(u[1:4], v[1:4]) for u, v in zip(sub, sub[1:]))
        t_hi, t_lo, t_lv = sub[0][0], sub[-1][0], _at(path, lv)[0]
        dt = t_lo - t_hi
        out.append((lv, arc / dt, (hi - lo) / dt, t_lv))
    return seed, x, law, d0, status, t_end, fr.landed["c1"], out


def print_near_surface(res):
    print("PART 2: near-surface timing (package lone-cell routes; speed = distance per unit rule time; "
          "fall = rate of fall of departure; t = rule time at which departure reaches the level)")
    for seed, x, law, d0, status, t_end, landed_at, out in sorted(res, key=lambda r: (r[2], r[1], TABLE_SEEDS.index(r[0]))):
        print(f"  [{law} | {x} | seed {seed}, start departure {d0:.3f}] run status {status}, "
              f"end time {t_end:.3f}, landed at {landed_at if landed_at is None else round(landed_at, 4)}")
        prev = None
        for lv, sp, fall, tl in out:
            if sp is None:
                print(f"      departure {lv:<6}: not reached")
                prev = None
                continue
            ex = ""
            if prev is not None:
                ex = (f"; local exponent of speed {math.log(sp / prev[1]) / math.log(lv / prev[0]):.3f}, "
                      f"of fall {math.log(fall / prev[2]) / math.log(lv / prev[0]):.3f}")
            print(f"      departure {lv:<6}: speed {sp:.5g}, fall {fall:.5g}, t {tl:.4f}{ex}")
            prev = (lv, sp, fall)


def main():
    cache, workers = sys.argv[1], int(sys.argv[2])
    if workers > 4:
        raise SystemExit("budget: at most 4 workers (tracker #55)")
    with open(os.path.join(HERE, "predictions.md"), "rb") as f:
        ph = hashlib.sha256(f.read()).hexdigest()
    with open(cache, "rb") as f:
        cb = f.read()
    blob = hashlib.sha1(b"blob %d\0" % len(cb) + cb).hexdigest()
    head = subprocess.run(["git", "-C", HERE, "rev-parse", "HEAD"], capture_output=True, text=True).stdout.strip()
    pc = subprocess.run(["git", "-C", HERE, "log", "-1", "--format=%H %cI", "--", "predictions.md"],
                        capture_output=True, text=True).stdout.strip()
    dirty = subprocess.run(["git", "-C", HERE, "status", "--porcelain", "--", ".", SCOPE,
                            os.path.join(HERE, "..", "20261024-ident-protocol"),
                            os.path.join(HERE, "..", "..", "..", "package", "src")],
                           capture_output=True, text=True).stdout.strip()
    print(f"own_target_pilot (tracker #55): predictions.md sha256 {ph}; HEAD {head}; "
          f"predictions last committed: {pc or 'NOT COMMITTED'}; cwd {os.getcwd()}; cache blob {blob[:12]}; "
          f"inputs uncommitted: {dirty.replace(chr(10), ' | ') or 'none'}")
    t0 = time.time()
    with mp.Pool(workers, initializer=T._init, initargs=(cache,)) as pool:
        base = pool.map(T.truth, [(s, d) for s in T.SEEDS for d in D])
        tg = pool.map(target, [(s, d) for s in T.SEEDS for d in D])
        worlds = {m: {} for m in CONTROLS + OWN}
        for s, d, recs in base:
            worlds["equal"].setdefault(s, {})[d] = recs
            if d == "tent":
                w = G4.step_path(recs[0], G4.STEPS["decel_in"])
                worlds["decel_in"][s] = {x: w for x in D}
        truth = {(s, d): recs for s, d, recs in base}
        diag = {d: {"still": 0, "halt_by": [0] * 6, "nrec": 0, "first_step": []} for d in D}
        for s, x, ds, recs6, hx, tcross, nrec in tg:
            if recs6 != truth[(s, x)]:
                raise SystemExit(f"world mismatch seed {s} {x}: the longer world's first six records differ")
            worlds["own_route"].setdefault(s, {})[x] = route_world(recs6, hx, ds)
            for m, q in FACTORS.items():
                worlds[m].setdefault(s, {})[x] = chord_world(recs6[0], hx, q)
            dg = diag[x]
            dg["nrec"] = max(dg["nrec"], nrec)
            if tcross is None:
                dg["still"] += 1
            else:
                k = math.ceil(tcross / T.DT - 1e-12)
                if k <= 5:
                    dg["halt_by"][k] += 1
                dg["first_step"].append(0.4 * math.dist(recs6[0], hx))
        print(f"targets built: d* range {DSTAR_RANGE}, {time.time() - t0:.1f} s")
        for d in D:
            dg = diag[d]
            fs = sorted(dg["first_step"])
            print(f"  {d}: stands already at their target (do not move) {dg['still']}/60; own_route stands "
                  f"first held at look k (k = 1..5) {dg['halt_by'][1:]}, held by look 5 in total "
                  f"{sum(dg['halt_by'][1:])}/60; own_chord first step median {fs[len(fs) // 2]:.3f} "
                  f"(min {fs[0]:.3f}, max {fs[-1]:.3f}); largest world length used {dg['nrec']} records")
        outs = {}
        for mode in CONTROLS + OWN:
            jobs = [(s, sg, j, worlds[mode][s]) for sg in T.SIGMAS for s in T.SEEDS for j in range(T.DRAWS)]
            outs[mode] = pool.map(V.job, jobs, chunksize=4)
        t1 = time.time()
        print(f"wall {t1 - t0:.1f} s for part 1's worlds and scores after the grid load")
        ns = pool.map(near_surface, [(s, x, law) for law in LAWS for x in D for s in TABLE_SEEDS])
        print(f"wall {time.time() - t1:.1f} s for part 2")
    for mode in CONTROLS + OWN:
        for sigma in T.SIGMAS:
            rows = [o for o in outs[mode] if o[1] == sigma]
            for n in G.NS:
                for fac in G.SIGMA_FACTORS:
                    for line in tally(rows, sigma, n, fac, mode, pool_ok=mode in OWN):
                        print(line)
    print_near_surface(ns)


if __name__ == "__main__":
    main()
