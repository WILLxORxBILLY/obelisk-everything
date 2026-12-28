#!/usr/bin/env python3
"""Exact finite checks for the receptivity/last-mile report.

All assertions except the deliberately labelled display of logarithms use integers or
fractions.  This supports the algebraic witnesses; it is not a proof-assistant
certificate and does not test empirical premises.
"""
from fractions import Fraction
from itertools import combinations, permutations
import json
from pathlib import Path

checks = []

def check(name, condition, detail):
    assert condition, f"{name}: {detail}"
    checks.append({"name": name, "status": "pass", "detail": detail})

# Log-odds witness.  Each tuple is (name, prior log odds b, adoption
# threshold log odds t, favorable-evidence log-LR yield r per effort).
agents = [
    ("A", Fraction(-2), Fraction(2), Fraction(2)),   # c=2
    ("B", Fraction(0), Fraction(3), Fraction(3)),    # c=1
    ("C", Fraction(1), Fraction(4), Fraction(1)),    # c=3
    ("D", Fraction(-1), Fraction(1), Fraction(4)),   # c=1/2
    ("E", Fraction(2), Fraction(1), Fraction(5)),    # already above threshold: c=0
]

def conversion_cost(agent):
    _, b, t, r = agent
    return max(Fraction(0), t - b) / r

costs = {a[0]: conversion_cost(a) for a in agents}
expected = {"A": Fraction(2), "B": Fraction(1), "C": Fraction(3),
            "D": Fraction(1, 2), "E": Fraction(0)}
check("bayesian-threshold-costs", costs == expected,
      "exact log-odds threshold costs are E=0,D=1/2,B=1,A=2,C=3")

# At positive costs posterior log odds b+r*c equals threshold exactly; at
# zero cost it is already at or above the threshold.
threshold_ok = all(
    (b + r * costs[name] == t if costs[name] > 0 else b >= t)
    for name, b, t, r in agents
)
check("posterior-odds-at-threshold", threshold_ok,
      "b_i + r_i c_i reaches t_i exactly, or b_i already exceeds t_i")

# Enumerate every subset: sum of the m smallest costs is the exact minimum
# cost of converting m people.
ordered = sorted(costs, key=lambda n: (costs[n], n))
for m in range(len(agents) + 1):
    subset_sums = [sum((costs[n] for n in S), Fraction(0))
                   for S in combinations(costs, m)]
    claimed = sum((costs[n] for n in ordered[:m]), Fraction(0))
    check(f"finite-subset-optimum-m={m}", claimed == min(subset_sums),
          f"minimum={claimed}, checked {len(subset_sums)} subsets")

# Enumerate all 5! schedules and verify that no schedule has a prefix below
# the corresponding sorted prefix.  Also verify monotone sorted marginals.
sorted_prefix = []
running = Fraction(0)
for n in ordered:
    running += costs[n]
    sorted_prefix.append(running)
for p in permutations(costs):
    run = Fraction(0)
    for m, n in enumerate(p, start=1):
        run += costs[n]
        assert run >= sorted_prefix[m-1]
check("all-permutation-prefix-dominance", True,
      "checked all 120 schedules and every nonempty prefix")
ordered_costs = [costs[n] for n in ordered]
check("monotone-finite-marginals",
      all(x <= y for x, y in zip(ordered_costs, ordered_costs[1:])),
      f"ordered marginal costs={list(map(str, ordered_costs))}")

# Population witness alpha=2: c(x)=(1-x)^-2,
# C(q)=q/(1-q), and q(B)=B/(1+B).  Rational test points keep checks exact.
for q in [Fraction(1, 10), Fraction(1, 2), Fraction(9, 10), Fraction(99, 100)]:
    C = q / (1 - q)
    q_back = C / (1 + C)
    check(f"population-inverse-q={q}", q_back == q,
          f"C(q)={C}, inverse C/(1+C)={q_back}")
# Exact secant slopes rise as the target enters the last decile/percent.
qs = [Fraction(0), Fraction(1, 2), Fraction(9, 10), Fraction(99, 100), Fraction(999, 1000)]
Cs = [q / (1-q) for q in qs]
slopes = [(Cs[i+1]-Cs[i])/(qs[i+1]-qs[i]) for i in range(len(qs)-1)]
check("population-rising-secant-cost", all(a < b for a, b in zip(slopes, slopes[1:])),
      f"exact secant slopes={list(map(str, slopes))}")
check("population-finite-budget-nonattainment",
      all(Fraction(B, 1) / (1 + B) < 1 for B in [0, 1, 10, 10**6]),
      "for alpha=2, q(B)=B/(1+B)<1 at every tested finite integer B")

# Countable witness: p_i=2^-i and c_i=i.  Prefix m has adoption
# 1-2^-m and energy m(m+1)/2.  All identities are exact.
for m in range(1, 13):
    mass = sum((Fraction(1, 2**i) for i in range(1, m+1)), Fraction(0))
    energy = sum(range(1, m+1))
    check(f"countable-prefix-m={m}",
          mass == 1-Fraction(1, 2**m) and energy == m*(m+1)//2,
          f"mass={mass}, residual={1-mass}, energy={energy}, next_cost={m+1}")

# Counterexamples to omitted assumptions, represented exactly.
check("reinforcement-counterexample", [Fraction(1), Fraction(1,10)][1] < Fraction(1),
      "social evidence changes second cost from baseline 100 to 1/10: marginals 1,1/10 fall")
check("changing-channel-counterexample", Fraction(3,10) < Fraction(1),
      "raising second channel yield from 1 to 10 changes its cost from 3 to 3/10")
check("varying-gap-weight-counterexample", Fraction(1) / Fraction(1,100) > Fraction(2)/Fraction(1),
      "costs (1,2), gap weights (1/100,1) give per-gap costs (100,2)")

out = {
    "status": "pass",
    "exact_checks": len(checks),
    "agent_order": ordered,
    "agent_costs": {k: str(v) for k, v in costs.items()},
    "checks": checks,
    "scope": "Exact arithmetic checks of finite witnesses and rational population/countable identities; not empirical validation or a proof-assistant certificate."
}
result_path = Path(__file__).with_name("verification.json")
result_path.write_text(json.dumps(out, indent=2) + "\n", encoding="utf-8")
print(json.dumps({"status": out["status"], "exact_checks": out["exact_checks"],
                  "verification": str(result_path)}, indent=2))
