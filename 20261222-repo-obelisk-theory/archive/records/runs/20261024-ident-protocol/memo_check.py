# SPDX-License-Identifier: MIT
"""PROTOCOL.md §5.2 (v3): the step memo in lik.py gives bit-identical scores.

Synthetic noisy record sequences (not protocol worlds; starts from seeds 7000+, noise from
random.Random(7000)); every window arm and the landing arm scored with lik.USE_MEMO False and True.
Usage: /usr/bin/python3 -u memo_check.py CACHE.json N
"""
import os
import random
import sys
import time

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import lik  # noqa: E402
from obelisk.worlds.flow_world import _start  # noqa: E402

M = lik.Model(lik.SectorCache.load(sys.argv[1]))
rng = random.Random(7000)
worlds = []
for k in range(int(sys.argv[2])):
    c = _start(7000 + k, 1, (0.4, 0.85), (0.6, 1.6), (0.5, 1.0))[0]
    sig = rng.choice((0.001, 0.01, 0.1))
    recs = [(c.x * (1 - 0.06 * i) + rng.gauss(0, sig), c.y * (1 - 0.06 * i) + rng.gauss(0, sig),
             c.height * (1 - 0.08 * i) + rng.gauss(0, sig)) for i in range(6)]
    land = (0.6 * c.x / max(1e-9, (c.x ** 2 + c.y ** 2) ** 0.5), 0.0, 0.4)
    worlds.append((recs, land, sig))
res = {}
for flag in (False, True):
    lik.USE_MEMO = flag
    t = time.process_time()
    res[flag] = [(lik.score_windows(M, r, s, 0.25), lik.score_landing(M, r[0], l)) for r, l, s in worlds]
    print("memo" if flag else "no memo", f"{(time.process_time() - t) / len(worlds) * 1e3:.1f} ms CPU per world")
print("bit-identical:", res[False] == res[True], "worlds:", len(worlds))
