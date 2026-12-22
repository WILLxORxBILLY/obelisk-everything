"""Part 2 numbers for COMPASS-ENCODER.md section 5. Agent-written 2026-11-09. Every setting run is written out; none is
dropped. Records are simulated by the law; nothing is trained. Run once:
/Users/wrm/Developer/boyd-jeff/.venv/bin/python -B run_part2.py"""
import json
import math
import os
import random

import numpy as np

import compass_encoder as ce

N, DEG = 24, math.pi / 180
OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "runs", "part2.json")


def perm(seed, m=N):
    rng = random.Random(seed)
    p = list(range(m))
    rng.shuffle(p)
    return p


res = {}
# 1. how much error the spectral read takes, against the guaranteed tolerance
tol, gap = ce.guaranteed_tolerance(), ce.spectral_gap()
rng = np.random.default_rng(0)
rows = []
for mult in (1, 5, 10, 20, 40, 80, 160):
    ok = dr = 0
    for trial in range(200):
        p = perm(trial)
        J = ce.to_channels(ce.ring_coupling(N, 1.0, 0.5), p)
        E = rng.standard_normal((N, N))
        E *= mult * tol / np.linalg.norm(E, 2)
        enc = ce.encode(J + E, p.index(0), 0.0, p.index(18), 270 * DEG)
        ok += enc["cells"] == p
        dr += (ce.circulation(J + E, enc["cells"]) > 0) if len(set(enc["cells"])) == N else 0
    rows.append({"error_over_guaranteed": mult, "spectral_norm_error": mult * tol, "all_24_placed_share": ok / 200,
                 "direction_by_circulation_share": dr / 200})
res["perturbation"] = {"gap": gap, "guaranteed_tolerance": tol, "rows": rows}

# 2. the moment route on records of the law: noise level and record length
rows = []
for beta in (20.0, 10.0, 6.0, 4.0):
    for S in (500, 3000):
        placed = dirs = fires = 0
        for seed in range(6):
            X = ce.simulate_cells(beta, 0.5, S, 0.01, seed)
            p = perm(300 + seed)
            enc = ce.encode(ce.lag_predictor(X[:, p]), p.index(0), 0.0, p.index(18), 270 * DEG)
            placed += sum(1 for c in range(N) if enc["cells"][c] == p[c])
            dirs += enc["direction"] == 1
            fires += int(X.sum())
        rows.append({"beta": beta, "moments": S, "channels_placed_share": placed / (6 * N), "direction_right_of_6": dirs,
                     "firings_per_record": fires / 6})
res["moment_route"] = rows

# 3. channels that are not cells: two channels per cell; each firing is reported by one of them
rows = []
for split in (0.5, 0.7, 0.9):
    placed = dirs = 0
    for seed in range(6):
        X = ce.simulate_cells(10.0, 0.5, 3000, 0.01, seed)
        r = random.Random(seed)
        C = np.zeros((len(X), 2 * N))
        for s in range(len(X)):
            for i in np.nonzero(X[s])[0]:
                C[s, 2 * i + (0 if r.random() < split else 1)] = 1
        p = perm(400 + seed, 2 * N)                              # p[c] = which of the 48 reporters channel c is
        cell_of = [q // 2 for q in p]
        a = next(c for c in range(2 * N) if p[c] == 0)           # a reporter of cell 0
        b = next(c for c in range(2 * N) if p[c] == 36)          # a reporter of cell 18
        enc = ce.encode(ce.lag_predictor(C[:, p]), a, 0.0, b, 270 * DEG)
        placed += sum(1 for c in range(2 * N) if enc["cells"][c] == cell_of[c])
        dirs += enc["direction"] == 1
    rows.append({"share_of_firings_on_first_reporter": split, "channels_placed_share": placed / (12 * N),
                 "direction_right_of_6": dirs})
res["two_reporters_per_cell"] = rows

json.dump(res, open(OUT, "w"), indent=1)
print(json.dumps(res, indent=1))
