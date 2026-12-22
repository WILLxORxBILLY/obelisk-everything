"""Checks that the particle filter's pi = 1 path is unchanged by the endogenous-pi option (about 16:45, 2026-11-09):
reruns the first three records of the checksummed 512-particle check (check_quadrant_score_3.py, sha256 706d7808...)
and compares their score vectors with quadrant-score-3.json, bit for bit. Agent-written 2026-11-09.
Usage: python3 -E -s -B reproduce_quadrant_score_3_head.py"""
import json
import os

from field_law_stochastic import StochasticThresholdField
from kinetic_ising import natural_params
from quadrant_inference import counts, particle_filter

rec = json.load(open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "quadrant-score-3.json")))["quad"]
th = natural_params(6.0, 0.5, 0.3)
same = 0
for n, k in enumerate(range(6040, 6043)):
    f = StochasticThresholdField(chi=0.5, load=0.3, trigger=(10, 0, 2.0), beta=6.0, seed=k)
    for _ in range(100):
        f.step()
    _, sc = particle_filter(counts(f.history), th, N=512, seed=k, lag=10,
                            symmetric_poles=False)   # pinned 2026-11-09 ~19:32 CST: the filter of the record (19:27 order)
    same += sc == rec[n]
    print(k, "identical" if sc == rec[n] else "DIFFERENT", flush=True)
print("records identical to the 512-particle record:", same, "of 3")
