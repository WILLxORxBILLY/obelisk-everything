"""Part 2's predictor route on records of the theory track's law with endogenous persuadability. Agent-written
2026-11-09. Same settings and seeds as run_part2.py's second table. Every setting run is written out.
Run once: /Users/wrm/Developer/boyd-jeff/.venv/bin/python -B run_part2_canon.py"""
import json
import math
import os
import random

import canon
import compass_encoder as ce

N, DEG = 24, math.pi / 180
OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "runs", "part2-canon.json")
rows = []
for name, law in canon.RECORD_PI_LAWS.items()   # the 14:13 to 15:56 law these outputs were run on:
    for beta in (20.0, 10.0, 6.0, 4.0):
        for S in (500, 3000):
            placed = dirs = fires = 0
            for seed in range(6):
                X = ce.simulate_cells(beta, 0.5, S, 0.01, seed, pi_law=law)
                rng = random.Random(300 + seed)
                p = list(range(N))
                rng.shuffle(p)
                enc = ce.encode(ce.lag_predictor(X[:, p]), p.index(0), 0.0, p.index(18), 270 * DEG)
                placed += sum(1 for c in range(N) if enc["cells"][c] == p[c])
                dirs += enc["direction"] == 1
                fires += int(X.sum())
            rows.append({"pi_law": name, "beta": beta, "moments": S, "channels_placed_share": placed / (6 * N),
                         "direction_right_of_6": dirs, "firings_per_record": fires / 6})
            print(rows[-1], flush=True)
json.dump(rows, open(OUT, "w"), indent=1)
