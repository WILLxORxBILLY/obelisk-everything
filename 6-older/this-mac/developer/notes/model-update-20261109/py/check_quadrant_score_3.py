"""The quadrant score at 512 particles, on fresh records (LAW-AS-NETWORK §10). Agent-written 2026-11-09, run once.
Standard library only. No data; nothing fitted.

Declared before running (written into this file first):
  Why: check_quadrant_score_2 (15:2x) failed Q1 at 128 particles, with the same bias under path-space and fixed-lag
  smoothing. A diagnostic on seeds 6000-6019 (diag-particles.json) found the bias roughly halved at 512 particles,
  every component then within 2.2 standard errors: a finite-particle bias of the filtering approximation, not path
  coalescence. This check tests that on records the diagnostic never saw.
  Records: as before (beta 6, chi 0.5, load 0.3, trigger 2.0 at cell 0 at moment 10, 100 moments), fresh seeds
  6040-6079. Filter: fixed lag 10, 512 particles, stable probabilities. Truth only (pointing back passed at 128).
  Q0: no record loses every particle.
  Q1: for components 0-5, the mean estimated score lies within 3 standard errors of 0, and the mean paired difference
      (estimate minus the record's exact cell-level score) lies within 3 standard errors of 0.
Usage: python3 -E -s -B check_quadrant_score_3.py OUTFILE"""
import json
import math
import sys

from field_law_stochastic import StochasticThresholdField
from kinetic_ising import decisions, grad, natural_params
from quadrant_inference import counts, particle_filter


def summary(rows, k):
    n = len(rows)
    m = sum(r[k] for r in rows) / n
    return m, math.sqrt(sum((r[k] - m) ** 2 for r in rows) / (n - 1)) / math.sqrt(n)


def main():
    th = natural_params(6.0, 0.5, 0.3)
    quad, cell, failed = [], [], []
    for k in range(6040, 6080):
        f = StochasticThresholdField(chi=0.5, load=0.3, trigger=(10, 0, 2.0), beta=6.0, seed=k)
        for _ in range(100):
            f.step()
        _, sc = particle_filter(counts(f.history), th, N=512, seed=k, lag=10)
        if sc is None:
            failed.append(k)
            continue
        quad.append(sc)
        cell.append(grad(th, decisions(f.history, trigger=(10, 0))))
        print(k, "done", flush=True)
    paired = [[a - b for a, b in zip(q, c)] for q, c in zip(quad, cell)]
    res = dict(failed=failed, quad=[summary(quad, c) for c in range(7)], cell=[summary(cell, c) for c in range(7)],
               paired=[summary(paired, c) for c in range(7)])
    res["Q0_pass"] = not failed
    res["Q1_pass"] = (all(abs(res["quad"][c][0]) < 3 * res["quad"][c][1] for c in range(6)) and
                      all(abs(res["paired"][c][0]) < 3 * res["paired"][c][1] for c in range(6)))
    json.dump(dict(results=res, quad=quad, cell=cell), open(sys.argv[1], "w"), indent=1)
    print(json.dumps(res, indent=1))


if __name__ == "__main__":
    main()
