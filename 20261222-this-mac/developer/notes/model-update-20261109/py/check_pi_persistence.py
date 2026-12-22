"""Point 3 of Billy's 13:56 message: does endogenous persuadability suppress spurious off-front cascades under load
while sustaining the trigger's own front? Agent-written 2026-11-09, run once. Standard library only. No data.

Declared before running (written into this file first):
  Settings: beta = 20, chi = 0.5, load G = 0.3, trigger 2.0 at cell 0, moment 10; 300 moments; fresh seeds
  3000-3199 (200 runs per arm); bootstrap 2,000 resamples, generator seeded 20261111, percentile 95% intervals.
  Arms: A = pi fixed at 1 (the law of both noisy runs); B-slow and B-fast = endogenous pi (LAW-AS-NETWORK §5:
  pi0 0.3, alpha 3, kappa_pi 0.1; gamma = lam = 0.05 and 0.2).
  Measures per run: off-lineage movement firings (moments >= 11, not in the trigger's lineage); lineage survival D
  (as in plan 2); time to quiet Q (as in plan 2).
  E1 (suppression): mean off-lineage firings lower than A, interval of the difference below 0, for B-slow and B-fast.
  E2 (sustaining): RMST(B-slow) > RMST(A), interval above 0. RMST(B-fast) < RMST(A), interval below 0, because
      fast closing kills even a lone loaded front at moment 106 with no noise.
  E3: Q reported, no expectation.
Usage: python3 -E -s -B check_pi_persistence.py OUTFILE"""
import json
import random
import sys

from field_law import ring_dist
from integrated_law import IntegratedField

ARMS = {"A": None,
        "B-slow": dict(pi0=0.3, alpha=3.0, gamma=0.05, lam=0.05, kappa_pi=0.1),
        "B-fast": dict(pi0=0.3, alpha=3.0, gamma=0.2, lam=0.2, kappa_pi=0.1)}
SEEDS = range(3000, 3200)


def lineage(M, t=0, first=11):
    if not M[first][t]:
        return set(), 0
    live, cells, last = {t}, {(first, t)}, first
    for s in range(first + 1, len(M)):
        nxt = {j for j, a in enumerate(M[s]) if a and any(ring_dist(j, i, 24) <= 1 for i in live)}
        if not nxt:
            break
        cells |= {(s, j) for j in nxt}
        live, last = nxt, s
    return cells, last - 10


def quiet(M):
    for s in range(11, len(M) - 23):
        if not any(any(M[u]) for u in range(s, s + 24)):
            return s
    return 300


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
    res = {}
    for arm in ("B-slow", "B-fast"):
        a, b = out["A"], out[arm]
        res[arm] = dict(
            off_mean={"A": mean(a, "off"), arm: mean(b, "off")},
            off_diff_interval=interval(lambda x, y: mean(y, "off") - mean(x, "off"), a, b),
            multiplied={"A": sum(r["off"] >= 24 for r in a) / len(a), arm: sum(r["off"] >= 24 for r in b) / len(b)},
            RMST={"A": mean(a, "D"), arm: mean(b, "D")},
            RMST_diff_interval=interval(lambda x, y: mean(y, "D") - mean(x, "D"), a, b),
            alive_at_300={"A": sum(r["D"] >= 290 for r in a) / len(a), arm: sum(r["D"] >= 290 for r in b) / len(b)},
            Q={"A": mean(a, "Q"), arm: mean(b, "Q")})
        res[arm]["E1_pass"] = res[arm]["off_diff_interval"][1] < 0
    res["B-slow"]["E2_pass"] = res["B-slow"]["RMST_diff_interval"][0] > 0
    res["B-fast"]["E2_pass"] = res["B-fast"]["RMST_diff_interval"][1] < 0
    json.dump(dict(results=res, runs=out), open(sys.argv[1], "w"), indent=1)
    print(json.dumps(res, indent=1))


if __name__ == "__main__":
    main()
