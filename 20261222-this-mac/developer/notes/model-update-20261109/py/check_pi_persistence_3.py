"""Point 3 a third time, on the law as it stands since Billy's order of about 15:56 CST, 2026-11-09: close on fatigue
and relax first, then open, with multiplicative excitation E = (lit + ext)(1 + kappa_pi new_all). It verifies the
bridge session's T4 (notes/bridge-20261109/PROOFS-FOR-THEORY.md) on this folder's own code. Agent-written
2026-11-09, run once. Standard library only. No data.

Declared before running (written into this file first; the bridge session's run of the same arms, gate-check.json,
was read before this was written, and its numbers are the expectations of C1):
  Everything as in check_pi_persistence_2.py: beta 20, chi 0.5, load 0.3, trigger 2.0 at cell 0 at moment 10,
  300 moments, seeds 3000-3199, its lineage and quiet functions, bootstrap 2,000 with generator 20261111 drawn in
  its order, percentile 95% intervals, and its two criteria. Arms A (pi fixed at 1), B-slow and B-fast, the laws
  named in full (order close_then_open, excitation multiplicative), so that a later change of default leaves this
  check reproducible.
  C0 (control): arm A equals check_pi_persistence_2's arm A run by run (off-lineage mean 163.615, RMST 123.19).
  C1 (the bridge's run on this code): B-slow and B-fast equal the bridge's product-slow and product-fast run by run
      (seed, D, off, Q): off-lineage means 91.935 and 33.585, RMST 196.62 and 253.465. Reason: the same expression,
      evaluated in the same order, on the same seeds and the same random draws.
  E1 (suppression): mean off-lineage firings lower than A, interval below 0, for BOTH B arms. Reason (bridge T4.1,
      T4.2, checked by hand here): a quiet cell's E is 0 whatever it reads, so its gate goes back to pi0 = 0.3 and
      a stray firing between two cells at baseline needs load above 0.466 to pass; the load is 0.3.
  E2 (sustaining): RMST(B) > RMST(A), interval above 0, for BOTH B arms. Reason (bridge T4.5): the front's link stays
      at about 0.97, as in A, while the cascades that cut A's fronts short are fewer.
  E3 (moments of uptake, bridge T9): under P-Mom a run ends at its first dark moment (no cell of either species lit;
      no outside event is waiting after the trigger), and this check, like the two before it, steps on. Reported for
      each arm: runs that went dark, dark moments stepped, and firings of either species after the first dark
      moment (the bridge saw none in 30 runs per arm; here no number is declared). E1 and E2 are recomputed with
      every run cut at its first dark moment; expected: the same verdicts.
  E4: median survival, share of runs with a lap's worth of stray firings, fronts alive at 300, time to quiet:
      reported, no expectation.
Usage: python3 -E -s -B check_pi_persistence_3.py OUTFILE"""
import json
import os
import random
import sys

from check_pi_persistence import lineage, quiet
from integrated_law import IntegratedField

ARMS = {"A": None,
        "B-slow": dict(pi0=0.3, alpha=3.0, gamma=0.05, lam=0.05, kappa_pi=0.1, order="close_then_open",
                       excitation="multiplicative"),
        "B-fast": dict(pi0=0.3, alpha=3.0, gamma=0.2, lam=0.2, kappa_pi=0.1, order="close_then_open",
                       excitation="multiplicative")}
SEEDS = range(3000, 3200)
HERE = os.path.dirname(os.path.abspath(__file__))
CHECK2 = os.path.join(HERE, "..", "pi-persistence-2.json")
BRIDGE = "/Users/wrm/Developer/billy/notes/bridge-20261109/runs/gate-check.json"


def first_dark(M, K):
    for s in range(11, len(M)):
        if not any(M[s]) and not any(K[s]):
            return s
    return None


def main():
    out = {}
    for arm, law in ARMS.items():
        rows = []
        for k in SEEDS:
            f = IntegratedField(chi=0.5, load=0.3, trigger=(10, 0, 2.0), beta=20.0, seed=k, pi_law=law)
            for _ in range(300):
                f.step()
            M, K = f.history["M"], f.history["K"]
            cells, D = lineage(M)
            total = sum(M[s][j] for s in range(11, 301) for j in range(24))
            sd = first_dark(M, K)
            end = sd if sd is not None else 301
            cut = sum(M[s][j] for s in range(11, end) for j in range(24))
            after = sum(M[s][j] + K[s][j] for s in range(end, 301) for j in range(24))
            rows.append(dict(seed=k, D=D, off=total - len(cells), Q=quiet(M), dark=sd, after_dark=after,
                             off_cut=cut - sum(1 for (s, j) in cells if s < end)))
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
    # E3: cut at the first dark moment (separate generator, so the declared intervals above are drawn as in check 2)
    rng = random.Random(20261113)
    for arm in ("B-slow", "B-fast"):
        a, b = out["A"], out[arm]
        res[arm]["E3"] = dict(
            went_dark={"A": sum(r["dark"] is not None for r in a), arm: sum(r["dark"] is not None for r in b)},
            dark_moments_stepped={"A": sum(301 - r["dark"] for r in a if r["dark"] is not None),
                                  arm: sum(301 - r["dark"] for r in b if r["dark"] is not None)},
            firings_after_dark={"A": sum(r["after_dark"] for r in a), arm: sum(r["after_dark"] for r in b)},
            off_cut_mean={"A": mean(a, "off_cut"), arm: mean(b, "off_cut")},
            off_cut_diff_interval=interval(lambda x, y: mean(y, "off_cut") - mean(x, "off_cut"), a, b))
        res[arm]["E3"]["E1_cut_pass"] = res[arm]["E3"]["off_cut_diff_interval"][1] < 0
    # C0 and C1
    key = lambda r: (r["seed"], r["D"], r["off"], r["Q"])
    c2 = json.load(open(CHECK2))["runs"]
    res["C0_A_runs_differing_from_check_2"] = sum(key(x) != key(y) for x, y in zip(out["A"], c2["A"]))
    br = json.load(open(BRIDGE))["runs"]
    res["C1_runs_differing_from_bridge"] = {
        "B-slow": sum(key(x) != key(y) for x, y in zip(out["B-slow"], br["product-slow"])),
        "B-fast": sum(key(x) != key(y) for x, y in zip(out["B-fast"], br["product-fast"]))}
    json.dump(dict(results=res, runs=out), open(sys.argv[1], "w"), indent=1)
    print(json.dumps(res, indent=1))


if __name__ == "__main__":
    main()
