# SPDX-License-Identifier: MIT
"""Planning-formula predictions (SCOPE §2.2) for PROTOCOL.md §7, from noise-free package ends only.

Default stratum = seeds 0-199 (the run's own starts; the same 200 starts as the scope review's R4),
grid stratum = SCOPE check.py's 25 starts. Window 0, one window (and k independent looks).
Per pair: P(error) = Phi(-sqrt(k) Delta / (2 sqrt(2) sigma)); three-way: sum over the two wrong
drawings, capped at 2/3. No noise is drawn and no decision is formed.
Usage: /usr/bin/python3 -u predict.py
"""
import math
import os
import statistics
import sys
import time

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import lik  # noqa: E402,F401
from obelisk.flow import FlowCell, FlowSetting, run  # noqa: E402
from obelisk.worlds.flow_world import _start  # noqa: E402

T0 = time.time()
DRW = lik.DRAWINGS
SIGMAS = (0.001, 0.003, 0.01, 0.03, 0.05, 0.1)
KS = (1, 2, 4, 8, 16, 32, 64, 100)
Phi = lambda z: 0.5 * math.erfc(-z / math.sqrt(2.0))  # noqa: E731


def end(x, y, h, d):
    out = run([FlowCell("x", x, y, h)], FlowSetting(drawing=d), max_time=0.25)
    _, ex, ey, eh, _ = out.trajectory["x"][-1]
    return (ex, ey, eh), out.landed["x"] is not None or eh <= 0.0


def three_way(e, sigma, k=1):
    tot = []
    for x in DRW:
        s = sum(Phi(-math.sqrt(k) * math.dist(e[x], e[y]) / (2.0 * math.sqrt(2.0) * sigma)) for y in DRW if y != x)
        tot.append(min(2.0 / 3.0, s))
    return statistics.mean(tot)


def report(name, starts):
    ends, informative = [], []
    for (x, y, h) in starts:
        res = {d: end(x, y, h, d) for d in DRW}
        ends.append({d: res[d][0] for d in DRW})
        informative.append(not any(res[d][1] for d in DRW))
    print(f"\n{name}: {len(starts)} starts, {sum(informative)} informative in window 0 (no drawing lands or "
          f"reaches the floor within it)")
    for a, b in (("tent", "sector"), ("tent", "sweep"), ("sector", "sweep")):
        ds = [math.dist(e[a], e[b]) for e, i in zip(ends, informative) if i]
        print(f"   {a}-{b} (informative): smallest {min(ds):.4f}, median {statistics.median(ds):.4f}")
    print("   blur    one-window three-way error: all / informative / not informative")
    for s in SIGMAS:
        al = [three_way(e, s) for e in ends]
        inf = [v for v, i in zip(al, informative) if i]
        ninf = [v for v, i in zip(al, informative) if not i]
        print(f"   {s:<6}  {statistics.mean(al) * 100:7.3f}% / {statistics.mean(inf) * 100:7.3f}% / "
              + (f"{statistics.mean(ninf) * 100:7.3f}%" if ninf else "   n/a"))
    return ends, informative


report("default stratum (seeds 0-199)", [(c.x, c.y, c.height) for c in
                                          (_start(s, 1, (0.4, 0.85), (0.6, 1.6), (0.5, 1.0))[0] for s in range(200))])
grid = [(1 - h + dep, 0.0, h) for h in (0.1, 0.3, 0.5, 0.7, 0.9) for dep in (0.05, 0.2, 0.5, 1.0, 2.0)]
ends, inf = report("grid stratum (25 starts)", grid)
print("\n   grid, k independent looks at window 0: pooled three-way error over the informative starts, and the")
print("   number of informative starts whose own error is <= 5% at k looks")
for s in SIGMAS:
    row = []
    for k in KS:
        vals = [three_way(e, s, k) for e, i in zip(ends, inf) if i]
        row.append(f"k={k}: {statistics.mean(vals) * 100:.1f}% ({sum(v <= 0.05 for v in vals)}/{len(vals)})")
    print(f"   blur {s}: " + "; ".join(row))
print(f"\n[{time.time() - T0:.1f} s]")
