"""Point 3 again, with Billy's order of operations (14:13): close on fatigue and relax to the baseline first, then
open on present excitation. Agent-written 2026-11-09, run once. Standard library only. No data.

Declared before running (written into this file first):
  Everything as in check_pi_persistence.py (beta 20, chi 0.5, load 0.3, trigger 2.0 at cell 0 at moment 10,
  300 moments, the same seeds 3000-3199, bootstrap 2,000 with generator 20261111, percentile 95% intervals), except
  that arms B-slow and B-fast use order = "close_then_open". Arm A (pi fixed at 1) is rerun on the same seeds and
  must reproduce the first check's A exactly (off-lineage mean 163.615, RMST 123.19): a control.
  E1 (suppression): mean off-lineage firings lower than A, interval below 0, for both B arms. Reason: a stray firing
      at a quiet cell is not itself excited, so its gate rests near pi0 and its first relay is weak
      (g about 0.3, g w_f + G - theta about -0.17 at zero fatigue).
  E2 (sustaining): RMST(B) > RMST(A), interval above 0, for BOTH B arms. Reason: at the front the gate reopens to
      about 1 each moment, as in A, while the cascades that cut A's fronts short are suppressed; with no noise every
      B front now lasts the whole run.
  E3: time to quiet reported, no expectation.
Usage: python3 -E -s -B check_pi_persistence_2.py OUTFILE"""
import json
import random
import sys

from check_pi_persistence import lineage, quiet
from integrated_law import IntegratedField

ARMS = {"A": None,
        "B-slow": dict(pi0=0.3, alpha=3.0, gamma=0.05, lam=0.05, kappa_pi=0.1, order="close_then_open"),
        "B-fast": dict(pi0=0.3, alpha=3.0, gamma=0.2, lam=0.2, kappa_pi=0.1, order="close_then_open")}
SEEDS = range(3000, 3200)


def main():
    out = {}
    for arm, law in ARMS.items():
        rows = []
        for k in SEEDS:
            f = IntegratedField(chi=0.5, load=0.3, trigger=(10, 0, 2.0), beta=20.0, seed=k, pi_law=law)
            for _ in range(300):
                f.step()
            M = f.history["M"]
            cells, D = lineage(M)
            total = sum(M[s][j] for s in range(11, 301) for j in range(24))
            rows.append(dict(seed=k, D=D, off=total - len(cells), Q=quiet(M)))
        out[arm] = rows
        print(arm, "done", flush=True)
    rng = random.Random(20261111)
    mean = lambda rs, key: sum(r[key] for r in rs) / len(rs)

    def interval(fn, a, b):
        v = sorted(fn([rng.choice(a) for _ in a], [rng.choice(b) for _ in b]) for _ in range(2000))
        return [v[50], v[1949]]
    res = {"A_control": dict(off_mean=mean(out["A"], "off"), RMST=mean(out["A"], "D"))}
    for arm in ("B-slow", "B-fast"):
        a, b = out["A"], out[arm]
        d = sorted(r["D"] for r in b)
        res[arm] = dict(
            off_mean={"A": mean(a, "off"), arm: mean(b, "off")},
            off_diff_interval=interval(lambda x, y: mean(y, "off") - mean(x, "off"), a, b),
            multiplied={"A": sum(r["off"] >= 24 for r in a) / len(a), arm: sum(r["off"] >= 24 for r in b) / len(b)},
            RMST={"A": mean(a, "D"), arm: mean(b, "D")},
            RMST_diff_interval=interval(lambda x, y: mean(y, "D") - mean(x, "D"), a, b),
            median_D=(d[99] + d[100]) / 2,
            alive_at_300={"A": sum(r["D"] >= 290 for r in a) / len(a), arm: sum(r["D"] >= 290 for r in b) / len(b)},
            Q={"A": mean(a, "Q"), arm: mean(b, "Q")})
        res[arm]["E1_pass"] = res[arm]["off_diff_interval"][1] < 0
        res[arm]["E2_pass"] = res[arm]["RMST_diff_interval"][0] > 0
    json.dump(dict(results=res, runs=out), open(sys.argv[1], "w"), indent=1)
    print(json.dumps(res, indent=1))


if __name__ == "__main__":
    main()
