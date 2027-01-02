"""The hidden-state score from quadrant records, rechecked after Billy's corrections of 15:00 (LAW-AS-NETWORK §10).
Agent-written 2026-11-09, run once. Standard library only. No data; nothing fitted.

Declared before running (written into this file first):
  Records: exactly as check_quadrant_score.py (beta 6, chi 0.5, load 0.3, trigger 2.0 at cell 0 at moment 10,
  100 moments, the same seeds 6000-6039, the quadrant record of movement and counter counts), so the two runs compare
  record for record. 128 particles, generator seeded by the record's seed. Probabilities are now stable: each cell's
  q = sigma(-eta) is passed separately (quadrant_inference.py after 15:00).
  Filters ("arms"), each at the true theta and at theta with beta*wK raised by 1.0:
    A  path-space smoothing (the first check's estimator, with the stability fix only);
    B  fixed-lag smoothing, lag 10: the primary estimator;
    C  fixed-lag 10 with each step Rao-Blackwellized by the step count's inclusion probabilities.
  Q0 (no particle deaths): no record loses every particle, in any arm, at either point.
  Q1 (B unbiased at the truth): for components 0-5, the mean over records lies within 3 standard errors of 0; and the
      mean of the paired difference (B's score minus the record's exact cell-level score) lies within 3 standard
      errors of 0. Reason: with lag 10, each step is averaged before paths coalesce; the remaining bias is the lag's,
      expected small because a step's influence on counts beyond 10 moments is weak.
  Q2 (B points back): component 1 at the raised beta*wK is negative and more than 3 standard errors from 0.
  Expected, reported: A keeps a bias like the first check's (2-3.5 standard errors in several components), since
      its paths still coalesce; C is biased in at least one component beyond 3 standard errors, because the step
      count's inclusion probabilities give the score of p(y_t | x_(t-1)) only and drop the score of
      p(x_t | x_(t-1), y_t), whose mean given the whole record is not zero.
Usage: python3 -E -s -B check_quadrant_score_2.py OUTFILE"""
import json
import math
import sys

from field_law_stochastic import StochasticThresholdField
from kinetic_ising import decisions, grad, natural_params
from quadrant_inference import counts, particle_filter

SEEDS = range(6000, 6040)
ARMS = {"A": dict(lag=None, rb=False), "B": dict(lag=10, rb=False), "C": dict(lag=10, rb=True)}


def summary(rows, k):
    n = len(rows)
    m = sum(r[k] for r in rows) / n
    sd = math.sqrt(sum((r[k] - m) ** 2 for r in rows) / (n - 1))
    return m, sd / math.sqrt(n)


def main():
    truth = natural_params(6.0, 0.5, 0.3)
    wrong = list(truth)
    wrong[1] += 1.0
    out = {pt: {"cell": [], **{a: [] for a in ARMS}, "failed": {a: [] for a in ARMS}} for pt in ("truth", "wrong")}
    for k in SEEDS:
        f = StochasticThresholdField(chi=0.5, load=0.3, trigger=(10, 0, 2.0), beta=6.0, seed=k)
        for _ in range(100):
            f.step()
        rec, D = counts(f.history), decisions(f.history, trigger=(10, 0))
        for pt, th in (("truth", truth), ("wrong", wrong)):
            out[pt]["cell"].append(grad(th, D))
            for a, kw in ARMS.items():
                _, sc = particle_filter(rec, th, N=128, seed=k, **kw)
                if sc is None:
                    out[pt]["failed"][a].append(k)
                    sc = [float("nan")] * 7
                out[pt][a].append(sc)
        print(k, "done", flush=True)
    res = {"deaths": {pt: out[pt]["failed"] for pt in out}}
    for pt in ("truth", "wrong"):
        res[pt] = {kind: [summary(out[pt][kind], c) for c in range(7)] for kind in ["cell"] + list(ARMS)}
        res[pt]["paired"] = {a: [summary([[x - y for x, y in zip(q, c)] for q, c in zip(out[pt][a], out[pt]["cell"])], c)
                                 for c in range(7)] for a in ARMS}
    res["Q0_pass"] = all(not v for pt in out for v in out[pt]["failed"].values())
    res["Q1_pass"] = (all(abs(res["truth"]["B"][c][0]) < 3 * res["truth"]["B"][c][1] for c in range(6)) and
                      all(abs(res["truth"]["paired"]["B"][c][0]) < 3 * res["truth"]["paired"]["B"][c][1] for c in range(6)))
    m, se = res["wrong"]["B"][1]
    res["Q2_pass"] = m < 0 and abs(m) > 3 * se
    res["A_components_beyond_2se"] = sum(abs(res["truth"]["A"][c][0]) > 2 * res["truth"]["A"][c][1] for c in range(6))
    res["C_components_beyond_3se"] = sum(abs(res["truth"]["C"][c][0]) > 3 * res["truth"]["C"][c][1] for c in range(6))
    res["information_kept_on_beta_wK_B"] = ((res["wrong"]["B"][1][0] - res["truth"]["B"][1][0]) /
                                           (res["wrong"]["cell"][1][0] - res["truth"]["cell"][1][0]))
    json.dump(dict(results=res, scores=out), open(sys.argv[1], "w"), indent=1)
    print(json.dumps({k: v for k, v in res.items() if k not in ("truth", "wrong")}, indent=1))


if __name__ == "__main__":
    main()
