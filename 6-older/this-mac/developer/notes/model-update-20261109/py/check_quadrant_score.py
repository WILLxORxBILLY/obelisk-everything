"""The hidden-state score from quadrant records, checked like KI4 (LAW-AS-NETWORK.md N4 built). Agent-written
2026-11-09, run once. Standard library only. No data; nothing fitted.

Declared before running (written into this file first):
  Records: the noisy field law at beta 6, chi 0.5, load 0.3, trigger 2.0 at cell 0 at moment 10 (KI4's setting),
  100 moments, 40 fresh seeds 6000-6039; each reduced to its quadrant record (movement and counter counts per
  quadrant per moment). Filter: 128 particles, generator seeded by the record's seed.
  Q1 (mean zero at the truth): for components 0-5 (the trigger acts once per record and is left out, as in KI4), the
      mean over records of the estimated score at the true theta lies within 4 standard errors of 0.
      Reason: Fisher's identity makes E[score of the quadrant record] = 0 at the truth; the filter is consistent;
      its finite-particle bias is expected to be small next to the spread between records.
  Q2 (points back on the chiral weight): at theta with beta*wK raised by 1.0, the mean estimated score's component 1
      is negative and more than 3 standard errors from 0. Reason: near the truth the expected score is about
      -I delta, and the quadrant record carries the direction of the loop, so the information on beta*wK is positive.
  Reported: the same records' exact cell-level scores at both points, for the information the quadrants keep.
  Pre-run fix (15:0x, before any result was seen): the first attempt crashed at record 6008 on a filter bug
  (zero-weight particles' histories fell out of step); quadrant_inference.py now skips them, and this file counts
  any record whose filter loses every particle instead of crashing. The expectations above are unchanged.
Usage: python3 -E -s -B check_quadrant_score.py OUTFILE"""
import json
import math
import sys

from field_law_stochastic import StochasticThresholdField
from kinetic_ising import decisions, grad, natural_params
from quadrant_inference import counts, particle_filter

SEEDS = range(6000, 6040)


def summary(rows, k):
    n = len(rows)
    m = sum(r[k] for r in rows) / n
    sd = math.sqrt(sum((r[k] - m) ** 2 for r in rows) / (n - 1))
    return m, sd / math.sqrt(n)


def main():
    truth = natural_params(6.0, 0.5, 0.3)
    wrong = list(truth)
    wrong[1] += 1.0
    out = {"truth": {"quad": [], "cell": []}, "wrong": {"quad": [], "cell": []}}
    for k in SEEDS:
        f = StochasticThresholdField(chi=0.5, load=0.3, trigger=(10, 0, 2.0), beta=6.0, seed=k)
        for _ in range(100):
            f.step()
        rec, D = counts(f.history), decisions(f.history, trigger=(10, 0))
        for name, th in (("truth", truth), ("wrong", wrong)):
            _, sc = particle_filter(rec, th, N=128, seed=k)
            if sc is None:                               # every particle died: counted, and the record left out
                out[name].setdefault("failed", []).append(k)
                continue
            out[name]["quad"].append(sc)
            out[name]["cell"].append(grad(th, D))
        print(k, "done", flush=True)
    res = {}
    for name in ("truth", "wrong"):
        res[name] = {kind: [summary(out[name][kind], c) for c in range(7)] for kind in ("quad", "cell")}
    res["Q1_pass"] = all(abs(res["truth"]["quad"][c][0]) < 4 * res["truth"]["quad"][c][1] for c in range(6))
    m, se = res["wrong"]["quad"][1]
    res["Q2_pass"] = m < 0 and abs(m) > 3 * se
    res["information_kept_on_beta_wK"] = res["wrong"]["quad"][1][0] / res["wrong"]["cell"][1][0]
    json.dump(dict(results=res, scores=out), open(sys.argv[1], "w"), indent=1)
    print(json.dumps(res, indent=1))


if __name__ == "__main__":
    main()
