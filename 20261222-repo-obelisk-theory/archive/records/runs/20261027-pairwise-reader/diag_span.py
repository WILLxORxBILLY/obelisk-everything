# SPDX-License-Identifier: MIT
"""tracker #50. POST-HOC diagnostic, written after pairwise_sim.py's run (not a prediction test).
Question: what is the error that two independent runs share (E_T much larger than E_S)? Measures the
span of the recovered scale: the slope b of recovered on true (recovered ~ a + b * true), mean over the
first 5 replicates of the committed seeds, for selected cells. b < 1: the scale is squeezed; b > 1: stretched.
Reuses pairwise_sim.py's functions unchanged (same seeds, so the runs are those of the main grid)."""
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import pairwise_sim as ps
from multiprocessing import Pool

def slope(est, truth):
    n = len(truth); mx = sum(truth)/n; my = sum(est)/n
    sxx = sum((t-mx)**2 for t in truth); sxy = sum((t-mx)*(e-my) for t, e in zip(truth, est))
    return sxy/sxx

def job(a):
    n, s, arm, rep = a
    truth = ps.truth_for(n, rep)
    base = "N%d|s%g|%s|rep%d" % (n, s, arm, rep)
    out = {}
    for run in ("runA", "runB"):
        r = ps.one_run(truth, [0.0]*n, s, arm, base + "|" + run, ps.M_LIST[n])
        for m in ps.M_LIST[n]:
            out.setdefault(m, []).append(slope(r[m][0], truth))
    return (n, s, arm, rep, out)

if __name__ == "__main__":
    cells = [(60, 0.05, "random"), (60, 0.2, "random"), (200, 0.05, "adaptive"), (200, 0.1, "adaptive"), (200, 0.2, "adaptive")]
    tasks = [(n, s, arm, rep) for n, s, arm in cells for rep in range(5)]
    with Pool(8) as p:
        res = p.map(job, tasks, chunksize=1)
    print("post-hoc span diagnostic (tracker #50): mean slope of recovered on true, 5 replicates x 2 runs")
    for n, s, arm in cells:
        rows = [r for r in res if r[:3] == (n, s, arm)]
        print("N=%d s=%g %s: " % (n, s, arm) + "  ".join(
            "m=%d %.2f" % (m, sum(x for r in rows for x in r[4][m]) / (2*len(rows))) for m in ps.M_LIST[n]))
