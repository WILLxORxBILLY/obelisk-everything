"""Part 3 numbers for TRAVELLING-MELD.md section 6: the block under noise on the 24-cell ring. Agent-written
2026-11-09. Every setting run is written out. Run once: /Users/wrm/Developer/boyd-jeff/.venv/bin/python -B run_part3.py"""
import json
import os
import statistics

import travelling_meld as tm

OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "runs", "part3.json")
CAP, RUNS = 2400, 200                       # 100 turns of the ring at most


def life(beta, seed, **kw):
    """Seed a block, run until no cell is open. Returns moments lived, share of moments the block was whole (exactly
    the h open cells, in a row, all lit), mean number of separate open runs, and cells advanced per moment."""
    m = tm.GatedMeld(beta=beta, seed=seed, **kw)
    m.seed_block([10, 9])
    h, n = m.h, m.n
    whole = runs_sum = t = 0
    front0 = 9
    adv = 0
    while t < CAP:
        m.step()
        t += 1
        op = m.open_cells()
        if not op:
            break
        sop = set(op)
        starts = [i for i in op if (i - 1) % n not in sop]
        runs_sum += len(starts)
        if len(starts) == 1 and len(op) == h and all(m.a[i] for i in op):
            whole += 1
    return t, whole / t, runs_sum / t


res = []
for label, kw in (("declared weights, load 0.5, rest 0.4 (opening on uptake)", {}),
                  ("voltage-match gate: rest 0.7, unlike cells 0.5", {"pi_r": 0.7, "v_diff": 0.5}),
                  ("no load, rest 0.7 (the block keeps the seed's width)", {"G": 0.0, "pi_r": 0.7})):
    cond = tm.conditions(**kw)
    for beta in (80.0, 40.0, 20.0, 10.0):
        L = [life(beta, 100 + k, **kw) for k in range(RUNS)]
        lives = [x[0] for x in L]
        res.append({"setting": label, "beta": beta, "smallest_margin": min(cond.values()),
                    "median_moments": statistics.median(lives), "mean_moments": statistics.mean(lives),
                    "share_reaching_100_turns": sum(1 for x in lives if x >= CAP) / RUNS,
                    "share_of_moments_block_whole": statistics.mean(x[1] for x in L),
                    "mean_open_runs": statistics.mean(x[2] for x in L)})
        print(res[-1], flush=True)
json.dump(res, open(OUT, "w"), indent=1)
