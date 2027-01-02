#!/usr/bin/env python3
"""Deterministic checks for the adversarial proof report."""

from __future__ import annotations

import json
import math
import subprocess
import sys
from datetime import datetime, timezone
from pathlib import Path

HERE = Path(__file__).resolve().parent
RESULTS = []


def check(name, condition, detail):
    if not condition:
        raise AssertionError(f"{name}: {detail}")
    RESULTS.append({"id": name, "status": "pass", "detail": detail})


def odds(p):
    return p / (1.0 - p)


def metric_ok(labels, d):
    for x in labels:
        if d[x, x] != 0:
            return False
        for y in labels:
            if d[x, y] < 0 or d[x, y] != d[y, x]:
                return False
            if x != y and d[x, y] == 0:
                return False
            for z in labels:
                if d[x, z] > d[x, y] + d[y, z] + 1e-12:
                    return False
    return True


def main():
    # U1: unrestricted discrete update reproduces any positive trajectory.
    gamma = [3.0, 0.25, 4.5, 1.125, 8.0]
    q = gamma[0]
    realized = [q]
    for n in range(len(gamma) - 1):
        q = gamma[n + 1]  # U(q, b_n) = gamma[n+1]
        realized.append(q)
    check("U1-discrete-universality", realized == gamma and all(x > 0 for x in realized), str(realized))

    # S2: localized nonnegative weights detect failed set inclusion.
    omega0 = {"a", "b"}
    omega1 = {"b", "c"}
    weights = {
        "on_added": {"a": 0.0, "b": 0.0, "c": 1.0},
        "on_removed": {"a": 1.0, "b": 0.0, "c": 0.0},
    }
    delta_added = sum(weights["on_added"].get(x, 0.0) for x in omega1) - sum(weights["on_added"].get(x, 0.0) for x in omega0)
    delta_removed = sum(weights["on_removed"].get(x, 0.0) for x in omega1) - sum(weights["on_removed"].get(x, 0.0) for x in omega0)
    check("S2-localized-weight-separation", delta_added > 0 and delta_removed < 0, f"deltas={delta_added},{delta_removed}")

    # C1: opposite signs, same positivity/nonattainment on sampled times.
    ts = [0.0, 0.5, 1.0, 2.0]
    growth = [math.exp(-t) for t in ts]
    decay = [1.0 + t for t in ts]
    check("C1-opposite-directions", all(growth[i + 1] < growth[i] for i in range(3)) and all(decay[i + 1] > decay[i] for i in range(3)), f"growth={growth}; decay={decay}")

    # C3: two valid three-point metrics reverse the movement x -> y.
    labels = ["A", "x", "y"]
    d1 = {}
    d2 = {}
    for d in (d1, d2):
        for a in labels:
            for b in labels:
                d[a, b] = 0.0 if a == b else None
    for d, ax, ay in ((d1, 1.0, 2.0), (d2, 2.0, 1.0)):
        d["A", "x"] = d["x", "A"] = ax
        d["A", "y"] = d["y", "A"] = ay
        d["x", "y"] = d["y", "x"] = 2.0
    check("C3-metric-validity", metric_ok(labels, d1) and metric_ok(labels, d2), "both side triples are (1,2,2)")
    check("C3-classification-reversal", d1["A", "y"] > d1["A", "x"] and d2["A", "y"] < d2["A", "x"], "x->y is decay under d1 and growth under d2")

    # C2: same observational record; interventions differ.
    observed_b1 = 1
    causal_observed = 2 - observed_b1
    noncausal_observed = 1
    causal_do_zero = 2 - 0
    noncausal_do_zero = 1
    check("C2-observational-equivalence", causal_observed == noncausal_observed == 1, "both observed q1=1")
    check("C2-interventional-separation", causal_do_zero == 2 and noncausal_do_zero == 1, "do(B1=0) separates models")

    # C6: bounded, strictly rising last-mile density as q decreases.
    qs = [1.0, 0.75, 0.5, 0.25, 1e-6]
    rho_bounded = [2.0 - q for q in qs]
    c_bounded = lambda q: 2.0 * q - q * q / 2.0
    check("C6-bounded-rising-density", all(rho_bounded[i + 1] > rho_bounded[i] for i in range(len(qs) - 1)) and max(rho_bounded) < 2.0, str(rho_bounded))
    check("C6-finite-total-work", 0 < c_bounded(1.0) == 1.5 and c_bounded(1e-6) < 2e-6, f"C(1)={c_bounded(1.0)}")

    # C7: fixed heterogeneous holdouts create monotone but bounded costs.
    finite_costs = [1.0, 2.0]
    infinite_prefix = [2.0 - 1.0 / n for n in range(1, 101)]
    check("C7-holdout-monotonicity", finite_costs == sorted(finite_costs) and all(infinite_prefix[i + 1] >= infinite_prefix[i] for i in range(99)), "easiest-first costs nondecreasing")
    check("C7-no-divergence", max(infinite_prefix) < 2.0, f"100th cost={infinite_prefix[-1]}")

    # C8: divergent rho=x^-1/2 has finite integral 2 sqrt(q).
    near = [1e-2, 1e-4, 1e-8]
    rhos = [x ** -0.5 for x in near]
    totals = [2.0 * math.sqrt(x) for x in near]
    check("C8-pointwise-divergence", rhos == sorted(rhos), str(rhos))
    check("C8-integrable-divergence", all(math.isfinite(c) for c in totals) and totals[-1] < totals[0], str(totals))

    # C9: exact finite arrival and unit power before arrival.
    q0 = 9.0
    arrival = 2.0 * math.sqrt(q0)
    sample_times = [0.0, 1.0, 3.0, 5.999]
    qvals = [(math.sqrt(q0) - t / 2.0) ** 2 for t in sample_times]
    powers = [(q ** -0.5) * math.sqrt(q) for q in qvals if q > 0]
    check("C9-finite-arrival", arrival == 6.0 and abs((math.sqrt(q0) - arrival / 2.0) ** 2) < 1e-15, f"arrival={arrival}")
    check("C9-unit-power", all(abs(p - 1.0) < 1e-12 for p in powers), str(powers))

    # U5: arbitrary posterior path reconstructed by Bayes factors.
    target = [0.2, 0.8, 0.35, 0.9, 0.1]
    reconstructed = [target[0]]
    current_odds = odds(target[0])
    likelihoods = []
    for p_next in target[1:]:
        L = odds(p_next) / current_odds
        ph = L / (1.0 + L)
        pnot = 1.0 / (1.0 + L)
        assert 0 < ph < 1 and 0 < pnot < 1
        likelihoods.append((ph, pnot))
        current_odds *= ph / pnot
        reconstructed.append(current_odds / (1.0 + current_odds))
    check("U5-bayesian-universality", all(abs(a - b) < 1e-12 for a, b in zip(target, reconstructed)), f"target={target}; reconstructed={reconstructed}")

    # F1: equal q with opposite derivatives rejects qdot=f(q).
    t1, t2 = 0.5, 1.5
    qfun = lambda t: 1.0 + (t - 1.0) ** 2
    dqfun = lambda t: 2.0 * (t - 1.0)
    check("F1-scalar-autonomy-falsifier", qfun(t1) == qfun(t2) and dqfun(t1) != dqfun(t2), f"q={qfun(t1)}; derivatives={dqfun(t1)},{dqfun(t2)}")

    # R4: exact sign threshold under the proposed conditional bridge.
    lam, P, c = 2.0, 3.0, 4.0
    inward = lam * P / c
    growth_d = 1.0
    decay_d = 2.0
    check("R4-sign-threshold", growth_d - inward < 0 and decay_d - inward > 0, f"inward={inward}")

    payload = {
        "generated_at": datetime.now(timezone.utc).isoformat(),
        "script": str(Path(__file__).name),
        "python": sys.version.split()[0],
        "status": "pass",
        "passed": len(RESULTS),
        "failed": 0,
        "checks": RESULTS,
        "limitations": [
            "Finite and numerical checks support but do not replace the written quantified proofs.",
            "This is not a proof-assistant certificate.",
            "This is not empirical validation of a social law."
        ]
    }
    (HERE / "verification.json").write_text(json.dumps(payload, indent=2) + "\n", encoding="utf-8")
    print(json.dumps({"status": "pass", "passed": len(RESULTS), "failed": 0}))


if __name__ == "__main__":
    main()
