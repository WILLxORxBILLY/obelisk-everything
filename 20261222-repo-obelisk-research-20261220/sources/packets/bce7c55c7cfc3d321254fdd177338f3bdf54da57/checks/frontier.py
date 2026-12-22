"""Rational witnesses for the six-lane frontier. A pass is not a universal law."""

from __future__ import annotations

import json
from fractions import Fraction as F
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]


def weak_height(rank: int, distinct: int) -> F:
    return 1 - F(rank + 1, distinct + 1)


def main() -> None:
    # H1 on a two-set chain. More falsifiers sit lower. No reciprocal scale.
    assert weak_height(0, 2) == F(2, 3)
    assert weak_height(1, 2) == F(1, 3)
    assert weak_height(0, 2) > weak_height(1, 2)
    assert F(3, 2) not in {weak_height(0, 2), weak_height(1, 2)}

    # Strict nesting need not meet an empty test intersection.
    falsifiers = ({"a"}, {"a", "b"})
    test = {"a"}
    assert falsifiers[0] < falsifiers[1]
    assert all(item & test for item in falsifiers)

    # Finite preassigned costs stay bounded. Geometry does not pick the cost.
    costs = (F(1), F(2), F(3))
    assert max(costs) == 3 and sum(costs, F(0)) == 6
    states = ((F(1), F(1, 2)), (F(1, 2), F(1, 2)))
    assert states[0][0] != states[1][0]
    assert states[0][1] == states[1][1]
    same_cost = {states[0][0]: F(4), states[1][0]: F(4)}
    assert same_cost[states[0][0]] == same_cost[states[1][0]]

    # Linear removal is partial. The floor is a later cap, not that comparison.
    initial = F(1)
    linear_removal = F(1) * F(1) / F(4)
    assert linear_removal == F(1, 4)
    assert initial - linear_removal == F(3, 4)
    assert linear_removal != 0
    floor = F(3, 4)
    reopening = F(1, 4)
    capacity = F(4)
    removal_cap = reopening
    offered = F(4)
    unconstrained_excess = F(1) * offered / F(4)
    assert unconstrained_excess == 1
    gross_removal = min(unconstrained_excess, removal_cap)
    assert gross_removal == F(1, 4)
    assert gross_removal != 0
    assert floor - gross_removal + reopening == floor
    assert capacity == 4 and offered <= capacity

    # Noise and fixed heterogeneity can produce the same observed order.
    noise_true = (F(1), F(1))
    noise_realized = tuple(sorted((F(1), F(3))))
    heterogeneous = tuple(sorted((F(1), F(3))))
    assert noise_true[0] == noise_true[1]
    assert noise_realized == heterogeneous == (F(1), F(3))
    source_ratio_n8 = F(761, 35)
    assert noise_realized[1] / noise_realized[0] != source_ratio_n8

    # C5 p=1/2: differential identity on the positive-gap interval only.
    def gap(t: F) -> F:
        return (1 - t / 2) ** 2

    def gap_rate(t: F) -> F:
        return -(1 - t / 2)

    for t in (F(0), F(1)):
        assert gap(t) > 0
        assert gap_rate(t) == -(gap(t) ** F(1, 2))
    assert gap(F(2)) == 0
    assert not (gap(F(2)) > 0)

    # Exogenous positive L3: V rises with activation. C3 effort falls.
    def product(activation: F) -> F:
        return activation * F(1, 2)

    assert product(F(1, 100)) == F(1, 200)
    assert product(F(1)) == F(1, 2)
    assert F(1) * (1 - F(1, 100)) == F(99, 100)
    assert F(1) * (1 - F(1, 4)) == F(3, 4)
    # Homogeneous (1-a) at 1/100. The heterogeneous offset is not admissible there.
    assert F(1, 100) - F(1, 4) < 0
    assert F(0) < F(1, 100) < F(1, 4)
    assert F(5, 2) < F(2911, 1152)
    assert F(2911, 1152) - F(5, 2) == F(31, 1152)
    assert F(253, 36) - 7 == F(1, 36)
    assert F(55, 9) - 7 == F(-8, 9)

    model = (ROOT / "MODEL.md").read_text()
    m20 = model.split("## M20", 1)[1].split("\n## M21", 1)[0]
    m30 = model.split("## M30", 1)[1]
    assert "Height is inverse falsifiability" in m20
    assert "Height remains falsifiability" not in m20
    assert "H1's formulas are unchanged" in m20
    assert "Base-plane placement" in m30
    assert "not a universal activation floor" in m30
    assert "Height remains falsifiability" not in m30
    conjecture = (ROOT / "CONJECTURE.md").read_text()
    assert "## Q9" in conjecture
    assert "inverse falsifiability" in conjecture
    q2 = conjecture.split("## Q2", 1)[1].split("\n## Q3", 1)[0]
    assert "Height is inverse falsifiability" in q2
    assert "Falsifiability below the apex concerns height" not in q2
    assert "normalized semantic falsifiability height" not in q2
    assert "36 passable cells" in m30
    assert "not a result of row 7265" in m30
    assert "same curves" not in m30
    assert "Parameter A" in m30 and "t=3" in m30 and "2911/1152" in m30
    assert "J2 twin" in m30 and "t=4" in m30 and "253/36>7" in m30
    print(json.dumps({"status": "PASS_SIX_LANE_FRONTIER_WITNESSES", "whole_model_proved": False}))


if __name__ == "__main__":
    main()
