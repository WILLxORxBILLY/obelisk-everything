"""Reproduces the checksummed 16:12 persistence check (check_pi_persistence_3.py, sha256 c75a8521...) now that Billy's
rulings of 2026-11-09 18:08 CST made the poles symmetric by default: same arms and seeds, with symmetric_poles=False
passed explicitly, the law that check ran (the clock is not used there, so Ruling 1 does not enter). Agent-written
2026-11-09 about 19:04 CST. Compares every per-run number with pi-persistence-3.json and reports any difference.
Usage: python3 -E -s -B reproduce_pi_persistence_1612.py"""
import json
import os

import check_pi_persistence_3 as C

recorded = json.load(open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "pi-persistence-3.json")))["runs"]
diffs = 0
for arm, law in C.ARMS.items():
    for k, rec in zip(C.SEEDS, recorded[arm]):
        f = C.IntegratedField(chi=0.5, load=0.3, trigger=(10, 0, 2.0), beta=20.0, seed=k, pi_law=law,
                              symmetric_poles=False)
        for _ in range(300):
            f.step()
        M, K = f.history["M"], f.history["K"]
        cells, D = C.lineage(M)
        total = sum(M[s][j] for s in range(11, 301) for j in range(24))
        sd = C.first_dark(M, K)
        end = sd if sd is not None else 301
        cut = sum(M[s][j] for s in range(11, end) for j in range(24))
        after = sum(M[s][j] + K[s][j] for s in range(end, 301) for j in range(24))
        row = dict(seed=k, D=D, off=total - len(cells), Q=C.quiet(M), dark=sd, after_dark=after,
                   off_cut=cut - sum(1 for (s, j) in cells if s < end))
        diffs += row != rec
    print(arm, "compared", flush=True)
print("runs differing from the 16:12 record:", diffs)
