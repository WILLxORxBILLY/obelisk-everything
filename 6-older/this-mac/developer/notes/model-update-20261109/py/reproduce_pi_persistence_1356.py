"""Reproduces the checksummed 13:56 persistence check (check_pi_persistence.py, sha256 dc6ab2fb...) now that the
canonical order is the default: same arms, seeds and bootstrap, with order="open_then_close" passed explicitly.
Agent-written 2026-11-09. Compares every per-run number with pi-persistence.json and reports any difference.
Since about 16:00 the law's default excitation is multiplicative (Billy, about 15:56); the 13:56 check ran the additive
form, so it is passed explicitly too (added then; rerun, reproduce-pi-persistence-1356.log).
Pinned 2026-11-09 about 19:04 CST (agent-written): Billy's rulings of 18:08 CST made the poles symmetric by default, so
the field is built with symmetric_poles=False, the law the check ran."""
import json
import os

import check_pi_persistence as C

for arm, law in C.ARMS.items():
    if law:
        law["order"] = "open_then_close"
        law["excitation"] = "additive"
recorded = json.load(open(os.path.join(os.path.dirname(__file__), "..", "pi-persistence.json")))["runs"]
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
print("runs differing from the 13:56 record:", diffs)
