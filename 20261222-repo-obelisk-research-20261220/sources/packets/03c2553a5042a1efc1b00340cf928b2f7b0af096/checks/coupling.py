"""Exact rational witnesses; finite checks are examples, not universal proofs.

Stdlib only. Declared witness instruments: weighted mean adoption and
n(r)=r/(1+abs(r)) in units where the rate scale r0 equals one.
"""

import json
from fractions import Fraction as F
from typing import Any


def normalized_rate(r: F) -> F:
    return r / (1 + abs(r))


def adoption(values: list[F]) -> F:
    assert len(values) == 3 and all(0 <= x <= 1 for x in values)
    return sum(values, F(0)) / 3


def row(
    name: str, values: list[F], gap: F, gap_velocity: F, *, tenet: bool = True
) -> dict[str, Any]:
    assert gap > 0
    assert tenet == any(x > 0 for x in values)
    data = {
        "participant_ids": ["p1", "p2", "p3"],
        "measured": [True, True, True],
        "weights": [F(1, 3)] * 3,
        "adoption": values,
        "coadoption": [["alpha"], ["beta"], ["alpha", "beta"]],
        "network_edges": [["p1", "p2"], ["p2", "p3"]],
        "evidence_kind": "constructed mathematical witness",
    }
    if not tenet:
        return {"name": name, "state": "Inoperative", "A": "fixed-A", "L1": 0, "data": data}
    a = adoption(values)
    b = normalized_rate(-gap_velocity)
    return {
        "name": name,
        "state": "Measured",
        "A": "fixed-A",
        "L1": 1,
        "data": data,
        "q": gap,
        "q_dot": gap_velocity,
        "L2_witness_mean": a,
        "L3_witness_normalization": b,
        "V": a * b,
    }


def coupling_rate(
    adoptions: list[F],
    weights: list[F],
    base_loss: list[F],
    adoption_loss: list[F],
    effort: list[F],
    allocation: list[F],
    receptivity: list[F],
    cost: list[F],
) -> F:
    assert all(
        len(xs) == len(weights)
        for xs in [adoptions, base_loss, adoption_loss, effort, allocation, receptivity, cost]
    )
    assert sum(weights) == 1 and all(w > 0 for w in weights)
    assert all(c > 0 for c in cost)
    assert all(0 <= a <= 1 for a in adoptions)
    assert all(x >= 0 for xs in (base_loss, adoption_loss, effort, receptivity) for x in xs)
    assert all(0 <= x <= 1 for x in allocation)
    loss = sum(
        (w * (d + lam * a) for w, d, lam, a in zip(weights, base_loss, adoption_loss, adoptions)),
        F(0),
    )
    progress = sum(
        (
            w * e * theta * r * (1 - a) / c
            for w, e, theta, r, a, c in zip(
                weights, effort, allocation, receptivity, adoptions, cost
            )
        ),
        F(0),
    )
    return loss - progress


def main() -> None:
    high = [F(3, 4), F(1), F(1, 2)]
    middle = [F(1, 2), F(3, 4), F(1, 4)]
    low = [F(1, 4), F(1, 2), F(0)]
    rows = [
        row("high-adoption growth", high, F(1), F(-1, 4)),
        row("high-adoption decay", high, F(1), F(1, 4)),
        row("moderate adoption equal geometric decay", middle, F(1), F(1, 4)),
        row("low adoption faster decay", low, F(1), F(1, 2)),
        row("inoperative theoretical A", [F(0)] * 3, F(1), F(1, 4), tenet=False),
    ]
    assert rows[0]["V"] == F(3, 20)
    assert rows[1]["V"] == F(-3, 20)
    assert rows[2]["V"] == F(-1, 10)
    assert rows[3]["V"] == F(-1, 12)
    assert rows[1]["V"] < rows[2]["V"] and rows[1]["q_dot"] == rows[2]["q_dot"]
    assert rows[1]["V"] < rows[3]["V"] and rows[1]["q_dot"] < rows[3]["q_dot"]
    assert "V" not in rows[4]
    assert sum(((x - F(3, 4)) ** 2 for x in high), F(0)) / 3 == F(1, 24)
    # q parameterizes a strictly enclosing homothetic copy of the fixed cone.
    # Exact volume ratio gap = (1+q)^3 - 1; monotonicity is proved in prose.
    cone_samples = [
        {"q": q, "normalized_volume_gap": (1 + q) ** 3 - 1} for q in [F(3, 4), F(1), F(5, 4)]
    ]
    assert all(x["normalized_volume_gap"] > 0 for x in cone_samples)
    # A stationary scalar can coexist with both adoption and geometric change.
    stationary = [
        row(
            "stationary scalar / changing state",
            [F(1, 2) + t / 8, F(3, 4) - t / 8, F(1, 4)],
            1 + t / 4,
            F(1, 4),
        )
        for t in [F(0), F(1)]
    ]
    assert stationary[0]["V"] == stationary[1]["V"] == F(-1, 10)
    assert stationary[0]["data"] != stationary[1]["data"]
    assert stationary[0]["q"] != stationary[1]["q"]
    # Same no-new-signal event: each geometry direction is permitted absent a bridge.
    no_signal = [
        {"new_signals": 0, "q_start": F(1), "q_end": F(1) + v, "q_dot": v}
        for v in [F(-1, 4), F(1, 4), F(0)]
    ]
    # Positive gap and a single zero in the signed derivative bridge, branch Z2/Z3.
    isolated = [
        row("isolated zero", high, 1 + (t - F(1, 2)) ** 2, 2 * t - 1)
        for t in [F(0), F(1, 4), F(1, 2), F(3, 4), F(1)]
    ]
    assert [x["L3_witness_normalization"] for x in isolated] == [
        F(1, 2),
        F(1, 3),
        F(0),
        F(-1, 3),
        F(-1, 2),
    ]
    assert isolated[0]["q"] == isolated[-1]["q"]
    # Same nonzero finite-time rate, distinct limiting gaps (proof supplies limits).
    limiting = [
        {
            "t": t,
            "positive_limit_q": 1 + 1 / (1 + t),
            "zero_limit_q": 1 / (1 + t),
            "L3": 1 / ((1 + t) ** 2 + 1),
        }
        for t in [F(0), F(1), F(3), F(9)]
    ]
    assert all(
        x["positive_limit_q"] > 1 and x["zero_limit_q"] > 0 and x["L3"] > 0 for x in limiting
    )
    # Heterogeneous association is lost by a marginal distribution.
    a, c = [F(1, 4), F(3, 4)], [F(1), F(4)]
    first = sum((x / y for x, y in zip(a, c)), F(0))
    second = sum((x / y for x, y in zip(reversed(a), c)), F(0))
    assert first == F(7, 16) and second == F(13, 16)
    # Conditional mechanism: a_i=u_i+a; all weights/data below held fixed.
    weights = [F(1, 3)] * 3
    params = dict(
        weights=weights,
        base_loss=[F(1, 4)] * 3,
        adoption_loss=[F(1, 2)] * 3,
        effort=[F(1)] * 3,
        allocation=[F(1), F(1, 2), F(1, 4)],
        receptivity=[F(1), F(1, 2), F(1)],
        cost=[F(1), F(2), F(4)],
    )
    low_rate = coupling_rate(middle, **params)
    high_rate = coupling_rate(high, **params)
    slope = sum(
        (
            w * (lam + e * theta * r / cost)
            for w, lam, e, theta, r, cost in zip(
                weights,
                params["adoption_loss"],
                params["effort"],
                params["allocation"],
                params["receptivity"],
                params["cost"],
            )
        ),
        F(0),
    )
    assert high_rate - low_rate == slope / F(4)
    assert slope == F(43, 48) and high_rate > low_rate > 0
    exhausted_params = dict(params, receptivity=[F(0)] * 3)
    exhausted_low = coupling_rate(middle, **exhausted_params)
    exhausted_high = coupling_rate(high, **exhausted_params)
    assert exhausted_low == F(1, 2) and exhausted_high == F(5, 8)
    # Removing the added adoption-sensitive loss removes the conclusion.
    counter_params = dict(exhausted_params, adoption_loss=[F(0)] * 3)
    assert (
        coupling_rate(middle, **counter_params) == coupling_rate(high, **counter_params) == F(1, 4)
    )
    # Divergent last-mile density c(g)=g^(-1/2), power1: finite arrival at t2.
    finite_arrival = [{"t": t, "q": (1 - t / 2) ** 2} for t in [F(0), F(1), F(2)]]
    assert finite_arrival[-1]["q"] == 0  # Deliberately OUTSIDE finite-time MODEL domain at t=2.
    result = {
        "status": "passed",
        "scope": "exact constructed examples; universal claims require accompanying written proofs",
        "instruments": {
            "L2": "witness-only weighted mean",
            "L3": "r/(1+abs(r)), declared rate unit",
        },
        "simultaneous_witnesses": rows,
        "fixed_cone_samples": cone_samples,
        "stationary_scalar": stationary,
        "no_new_signal_countermodels": no_signal,
        "isolated_zero": isolated,
        "limiting_gap_examples": limiting,
        "association_countermodel": {"first": first, "second": second},
        "coupling": {
            "low_rate": low_rate,
            "high_rate": high_rate,
            "slope": slope,
            "exhausted_low_rate": exhausted_low,
            "exhausted_high_rate": exhausted_high,
        },
        "diverging_density_finite_arrival_diagnostic": finite_arrival,
    }
    print(json.dumps(result, indent=2, default=lambda x: str(x) if isinstance(x, F) else x))


if __name__ == "__main__":
    main()
