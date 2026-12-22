"""Finite diagnostics for written S1-S7; no universal-proof claim."""

import itertools
import json
from fractions import Fraction as Q
from typing import Any


def subsets(n: int) -> tuple[frozenset[int], ...]:
    return tuple(frozenset(i for i in range(n) if m & (1 << i)) for m in range(1 << n))


def run() -> dict[str, Any]:
    counts = dict(families=0, contacts=0, coincident_contacts=0, apex=0, height=0, geometry=0)
    for n in range(4):
        sets = subsets(n)
        for bits in range(1 << len(sets)):
            family = frozenset(s for j, s in enumerate(sets) if bits & (1 << j))
            if not family or any(t not in family for s in family for t in sets if t <= s):
                continue
            counts["families"] += 1
            regions = {b: {w for w in family if b in w} for b in range(n)}
            for f in sets:
                joint = {w for w in family if all(w in regions[b] for b in f)}
                assert bool(joint) == (f in family)
            for positive, negative in itertools.product(sets, repeat=2):
                feasible = any(positive <= w and not (w & negative) for w in family)
                assert feasible == (positive in family and not (positive & negative))
                counts["contacts"] += 1
            for p1, n1, p2, n2 in itertools.product(sets, repeat=4):
                p, absent = p1 | p2, n1 | n2
                feasible = any(p1 <= w and p2 <= w and not (w & (n1 | n2)) for w in family)
                assert feasible == (p in family and not (p & absent))
                counts["coincident_contacts"] += 1
            for apex in sets:
                represented = {f for f in sets if f in family or f <= apex}
                assert (represented == family) == (apex in family)
                counts["apex"] += 1
            admitted = frozenset(b for b in range(n) if frozenset({b}) in family)
            closure_compatible = all(f in family for f in sets if f <= admitted)
            assert closure_compatible == (family == frozenset(f for f in sets if f <= admitted))
            for heights in itertools.product((Q(1, 3), Q(2, 3)), repeat=n):
                realizable = all(len({heights[b] for b in f}) <= 1 for f in family)
                anchor_worlds = {f for f in family if len({heights[b] for b in f}) <= 1}
                resulting = {f for f in sets if any(f <= w for w in anchor_worlds)}
                assert realizable == (resulting == family)
                counts["height"] += 1
    for t, h, q in itertools.product(
        (Q(-2), Q(-1, 2), Q(0), Q(2, 3), Q(3)), (Q(0), Q(1, 4), Q(2, 3)), (Q(1, 10), Q(1), Q(3))
    ):
        z = ((1 - t * t) / (1 + t * t), 2 * t / (1 + t * t))
        assert sum(v * v for v in z) == 1
        x = ((1 - h) * z[0], (1 - h) * z[1], h)
        marker = ((1 + q) * x[0], (1 + q) * x[1], Q(1, 2) + (1 + q) * (h - Q(1, 2)))
        radius = (1 + q) * (1 - h)
        assert marker[0] ** 2 + marker[1] ** 2 == radius**2
        assert radius + marker[2] == 1 + q / 2
        inv = (marker[0] / (1 + q), marker[1] / (1 + q), Q(1, 2) + (marker[2] - Q(1, 2)) / (1 + q))
        assert inv == x
        counts["geometry"] += 1
    # Exact order obstruction and the direction of a strict rank convention.
    falsifiers = [frozenset(), frozenset({0}), frozenset({1}), frozenset({0, 1})]
    rank = [0, 1, 1, 2]
    height = [1 - Q(r + 1, 5) for r in rank]
    for i, j in itertools.product(range(4), repeat=2):
        if falsifiers[i] < falsifiers[j]:
            assert height[i] > height[j]
    assert not falsifiers[1] <= falsifiers[2] and not falsifiers[2] <= falsifiers[1]
    assert height[1] == height[2]  # Weak ranking does NOT reflect order exactly.
    # A2/A3 exact midpoint, calibration and aggregate-product counterexamples.
    a = Q(1, 2)
    assert a * (1 - a) == Q(1, 4) and a * a == Q(1, 4)
    product_mean = (Q(1, 4) ** 2 + Q(3, 4) ** 2) / 2
    assert product_mean == Q(5, 16)
    assert product_mean * Q(1, 4) - Q(1, 4) ** 2 == Q(1, 64)
    # A4 equal-endpoint weighted cancellation with a(t)=(1+t)/2 on [0,1].
    weighted_time = (Q(1, 2) + Q(1, 3)) / 2
    a_integral = Q(3, 4)
    midpoint = weighted_time / a_integral
    assert midpoint == Q(5, 9) and weighted_time - midpoint * a_integral == 0
    # A5 exact 3-4-5 sphere cap and apex-height normalization.
    departure = Q(5) - Q(4)
    assert Q(3) ** 2 + Q(4) ** 2 == Q(5) ** 2
    assert departure / Q(2) < departure and departure > 0
    # IC2261: fixed R=5, narrower radius3 has departure1; radius4 has departure2.
    assert Q(4) ** 2 + Q(3) ** 2 == Q(5) ** 2
    assert Q(3) < Q(4) and Q(5) - Q(4) < Q(5) - Q(3)
    # A6 sphere norm identity for every tested squared disk radius.
    for u in (Q(0), Q(1, 4), Q(1, 2), Q(1)):
        assert 4 * u * (1 - u) + (1 - 2 * u) ** 2 == 1
    return {
        "status": "PASS_FINITE_SURFACE_DIAGNOSTICS",
        "counts": counts,
        "scope": "Exact finite cases n<=3 and rational geometry only; universal claims are written S1-S7.",
    }


if __name__ == "__main__":
    print(json.dumps(run(), indent=2))
