# SPDX-License-Identifier: MIT
"""Throughput pilot for PROTOCOL.md §8: the full per-world scoring (all four window arms and the
landing arm) on development seeds, in WORKERS processes, timed in wall and CPU.

OUTCOME-BLIND: it computes scores and throws them away; no decision is formed, nothing is tallied,
no error rate is printed. Seeds 0-39 overlap the run's default stratum (seeds 0-199) on purpose, and
the grid stratum is the run's own; no decision is formed (PROTOCOL §12).
Usage: /usr/bin/python3 -u pilot.py CACHE.json WORKERS STRATUM   (STRATUM: default | grid)
The grid stratum is SCOPE check.py's 25 starts (azimuth 0); the pilot also times the window-0
clock-only "repeated looks" scoring (three plug-in predictions per look).
"""
import multiprocessing as mp
import os
import random
import sys
import time

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import lik  # noqa: E402
from obelisk.cells import Configuration  # noqa: E402
from obelisk.flow import FlowCell, FlowSetting, run  # noqa: E402
from obelisk.worlds.flow_world import generate_flow_world  # noqa: E402

DT = 0.25
_M = None
GRID = [(1 - h + dep, h) for h in (0.1, 0.3, 0.5, 0.7, 0.9) for dep in (0.05, 0.2, 0.5, 1.0, 2.0)]


def _init(path):
    global _M
    _M = lik.Model(lik.SectorCache.load(path))


def truth(args):
    """Package side: one paired world (5 windows) and its run to landing (horizon 50)."""
    seed, d, grid = args
    t = time.process_time()
    start = Configuration([FlowCell("c1", GRID[seed][0], 0.0, GRID[seed][1]).to_cell()]) if grid else None
    w = generate_flow_world(seed=seed, n_cells=1, n_records=6, interval=DT, setting=FlowSetting(drawing=d),
                            start=start)
    recs = [c.cells()[0].place() for c in w.configurations]
    recs = [(p.x, p.y, p.height) for p in recs]
    c0 = w.configurations[0].cells()[0]
    p0 = c0.place()
    out = run([FlowCell("x", p0.x, p0.y, p0.height)], FlowSetting(drawing=d), max_time=50.0, max_steps=200000)
    _, x, y, h, _ = out.trajectory["x"][-1]
    return seed, d, recs, (x, y, h), out.status, time.process_time() - t


def job(args):
    recs, land, sigma, key = args
    t = time.process_time()
    rng = random.Random(key)
    nz = [tuple(v + rng.gauss(0.0, sigma) for v in p) for p in recs]
    nl = tuple(v + rng.gauss(0.0, sigma) for v in land)
    lik.score_windows(_M, nz, sigma, DT)
    lik.score_landing(_M, nz[0], nl)
    return time.process_time() - t


def look(args):
    recs, sigma, key = args
    t = time.process_time()
    rng = random.Random(key)
    s = tuple(v + rng.gauss(0.0, sigma) for v in recs[0])
    for d in lik.DRAWINGS:
        lik.predict_end(_M, s, d, DT)
    return time.process_time() - t


if __name__ == "__main__":
    path, workers, stratum = sys.argv[1], int(sys.argv[2]), sys.argv[3]
    seeds = range(25) if stratum == "grid" else range(40)
    T0 = time.time()
    with mp.Pool(workers) as pool:
        tr = pool.map(truth, [(s, d, stratum == "grid") for s in seeds for d in lik.DRAWINGS])
    print(f"stratum {stratum}; truth: {len(tr)} paired worlds + runs to landing, wall {time.time() - T0:.1f} s, "
          f"CPU {sum(r[5] for r in tr):.1f} s; statuses {sorted(set(r[4] for r in tr))}")
    sigmas = (0.001, 0.003, 0.01, 0.03, 0.05, 0.1)
    jobs = [(r[2], r[3], s, f"pilot-{r[0]}-{s}-{k}") for r in tr for s in sigmas for k in range(4)]
    t1 = time.time()
    with mp.Pool(workers, initializer=_init, initargs=(path,)) as pool:
        cpu = pool.map(job, jobs, chunksize=8)
    wall = time.time() - t1
    print(f"scoring: {len(jobs)} noisy worlds (all arms), {workers} workers: wall {wall:.1f} s, "
          f"CPU {sum(cpu):.1f} s, {sum(cpu) / len(jobs) * 1e3:.1f} ms CPU per noisy world")
    per_sigma = {s: [] for s in sigmas}
    for (_, _, s, _), c in zip(jobs, cpu):
        per_sigma[s].append(c)
    print("   CPU per noisy world by blur (ms): " + ", ".join(f"{s}: {sum(v) / len(v) * 1e3:.1f}" for s, v in per_sigma.items()))
    jobs = [(r[2], s, f"look-{r[0]}-{s}-{k}") for r in tr for s in sigmas for k in range(20)]
    t1 = time.time()
    with mp.Pool(workers, initializer=_init, initargs=(path,)) as pool:
        cpu = pool.map(look, jobs, chunksize=64)
    print(f"window-0 looks (clock arm, 3 predictions each): {len(jobs)} looks, wall {time.time() - t1:.1f} s, "
          f"{sum(cpu) / len(jobs) * 1e3:.2f} ms CPU per look")
    print(f"[{time.time() - T0:.1f} s]")
