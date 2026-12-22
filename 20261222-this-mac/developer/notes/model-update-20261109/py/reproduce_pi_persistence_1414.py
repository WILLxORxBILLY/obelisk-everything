"""Reproduces the checksummed 14:14 persistence check (check_pi_persistence_2.py, sha256 fe39ea0e...) now that the
law's default excitation is multiplicative (Billy, about 15:56 CST, 2026-11-09): same arms and seeds, with
excitation="additive" passed explicitly, the form that check ran. Agent-written 2026-11-09. Compares every per-run
number with pi-persistence-2.json and reports any difference. Usage: python3 -E -s -B reproduce_pi_persistence_1414.py
Pinned 2026-11-09 about 19:04 CST (agent-written): Billy's rulings of 18:08 CST made the poles symmetric by default, so
the field is built with symmetric_poles=False, the law the check ran."""
import json
import os

import check_pi_persistence_2 as C

for arm, law in C.ARMS.items():
    if law:
        law["excitation"] = "additive"
recorded = json.load(open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "pi-persistence-2.json")))["runs"]
diffs = 0
for arm, law in C.ARMS.items():
    for k, rec in zip(C.SEEDS, recorded[arm]):
        f = C.IntegratedField(chi=0.5, load=0.3, trigger=(10, 0, 2.0), beta=20.0, seed=k, pi_law=law,
                              symmetric_poles=False)       # pinned 2026-11-09 ~19:04 CST: the poles of the record
        for _ in range(300):
            f.step()
        M = f.history["M"]
        cells, D = C.lineage(M)
        total = sum(M[s][j] for s in range(11, 301) for j in range(24))
        row = dict(seed=k, D=D, off=total - len(cells), Q=C.quiet(M))
        diffs += row != rec
    print(arm, "compared", flush=True)
print("runs differing from the 14:14 record:", diffs)
