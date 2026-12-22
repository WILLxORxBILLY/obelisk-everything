"""The quadrant filter under Billy's rulings of 18:08 CST: symmetric poles and quadrant baselines (his order of 19:27
CST, 2026-11-09, verbatim in notes/reconciliation-20261107/DECISIONS.md). Agent-written 2026-11-09, run once. Standard
library only. No data; nothing fitted.

Declared before running (written into this file and checksummed first, check_quadrant_score_4.sha256):
  Records: the 18:08 law, IntegratedField with its defaults (symmetric poles, kappa_MK = kappa_K = 0.5), pi = 1
  everywhere (no pi_law), beta 6, chi 0.5, trigger 2.0 into M at cell 0 at moment 10, 100 moments, the quadrant record
  of movement and counter counts. Fresh seeds 6080-6119 (40 records), in two sets:
    A  one theta (0.9) and one load (0.3): the 7-parameter layout;
    B  theta [0.9, 0.9, 0.9, 1.2] and load [0.3, 0.2, 0.3, 0.1] per quadrant [E, S, I, O]: the 10-parameter layout
       (quadrant_constants=True), components 2-5 the baselines E, S, I, O and 7 the shared beta*kappa_K.
  Filter: quadrant_inference.particle_filter with symmetric_poles=True, fixed lag 10, 128 particles, generator seeded
  by the record's seed; each record also scored exactly at the cell level (kinetic_ising.grad of decisions).
  Points: the truth; beta*wK raised by 1.0 (component 1); the shared cross-reaction beta*kappa_K raised by 1.0
  (component 4 in A, 7 in B); in B also the output baseline raised by 1.0 (component 5).
  Q0 (no particle deaths): in every record of both sets, at every point, no particle loses its weight (stats["dead"]
      is 0) and no record loses every particle.
  Q2 (the quadrant score points back): at each raised point, the mean estimated score in the raised component is
      negative and more than 3 standard errors from 0.
  Reported, not declared criteria: at the truth, the mean estimated score in components 0-5 (A) and 0-8 (B) against
      3 standard errors, and the mean paired difference from the exact cell-level score. At 128 particles the earlier
      check (check_quadrant_score_2) found a finite-particle bias of 2 to 3.5 standard errors in some components, so
      some may exceed 3 here too. The exact cell-level score at the truth is expected to average to zero (KI11, KI12).
Usage: python3 -E -s -B check_quadrant_score_4.py OUTFILE"""
import json
import math
import sys
from multiprocessing import Pool

from integrated_law import IntegratedField
from kinetic_ising import decisions, grad, natural_params
from quadrant_inference import counts, particle_filter

SEEDS = range(6080, 6120)
THQ, GQ = [0.9, 0.9, 0.9, 1.2], [0.3, 0.2, 0.3, 0.1]
SETS = {"A": dict(field=dict(theta=0.9, load=0.3), layout={}, raised={"wK": 1, "kappa_K": 4}),
        "B": dict(field=dict(theta=THQ, load=GQ), layout=dict(quadrant_constants=True),
                  raised={"wK": 1, "kappa_K": 7, "base_O": 5})}


def truth(name):
    S = SETS[name]
    return natural_params(6.0, 0.5, S["field"]["load"], theta=S["field"]["theta"], **S["layout"])


def job(args):
    name, k = args
    S = SETS[name]
    f = IntegratedField(chi=0.5, trigger=(10, 0, 2.0), beta=6.0, seed=k, **S["field"])
    for _ in range(100):
        f.step()
    rec = counts(f.history)
    D = decisions(f.history, trigger=(10, 0), **S["layout"])
    th = truth(name)
    points = {"truth": th}
    for label, c in S["raised"].items():
        w = list(th)
        w[c] += 1.0
        points[label] = w
    out = dict(set=name, seed=k, firings=[sum(map(sum, f.history[X])) for X in "MK"])
    for label, pt in points.items():
        st = {}
        _, sc = particle_filter(rec, pt, N=128, seed=k, lag=10, stats=st, **S["layout"])
        out[label] = dict(score=sc, cell=grad(pt, D), dead=st["dead"], failed=st["failed"])
    return out


def mse(v):
    n = len(v)
    m = sum(v) / n
    return m, math.sqrt(sum((x - m) ** 2 for x in v) / (n - 1)) / math.sqrt(n)


def main():
    with Pool(6) as p:
        rows = p.map(job, [(name, k) for name in SETS for k in SEEDS])
    res = {}
    for name, S in SETS.items():
        R = [r for r in rows if r["set"] == name]
        P = len(truth(name))
        r = {"Q0": {lab: dict(dead=sum(x[lab]["dead"] for x in R), failed=sum(x[lab]["failed"] for x in R))
                    for lab in ["truth"] + list(S["raised"])}}
        r["Q0_pass"] = all(v["dead"] == 0 and v["failed"] == 0 for v in r["Q0"].values())
        r["Q2"] = {}
        for lab, c in S["raised"].items():
            m, se = mse([x[lab]["score"][c] for x in R if x[lab]["score"]])
            r["Q2"][lab] = dict(component=c, mean=m, se=se, passed=(m < 0 and m < -3 * se))
        r["Q2_pass"] = all(v["passed"] for v in r["Q2"].values())
        rep = {}
        for c in range(P - 1):                         # every component but the trigger's, which acts once a record
            est = mse([x["truth"]["score"][c] for x in R])
            cell = mse([x["truth"]["cell"][c] for x in R])
            diff = mse([x["truth"]["score"][c] - x["truth"]["cell"][c] for x in R])
            rep[c] = dict(est_mean=est[0], est_se=est[1], cell_mean=cell[0], cell_se=cell[1], diff_mean=diff[0],
                          diff_se=diff[1])
        r["reported_truth"] = rep
        r["firings_mean"] = [sum(x["firings"][i] for x in R) / len(R) for i in (0, 1)]
        res[name] = r
        print(name, "Q0", "pass" if r["Q0_pass"] else "FAIL", r["Q0"])
        print(name, "Q2", "pass" if r["Q2_pass"] else "FAIL",
              {k: (v["component"], round(v["mean"], 2), round(v["se"], 2)) for k, v in r["Q2"].items()})
        for c, v in rep.items():
            print("  %s truth component %d: estimate %.2f +- %.2f; cell %.2f +- %.2f; difference %.2f +- %.2f"
                  % (name, c, v["est_mean"], v["est_se"], v["cell_mean"], v["cell_se"], v["diff_mean"], v["diff_se"]))
    json.dump(dict(results=res, runs=rows), open(sys.argv[1], "w"))


if __name__ == "__main__":
    main()
