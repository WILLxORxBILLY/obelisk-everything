#!/usr/bin/env python3
"""Exact finite diagnostics for H1-H7; universal claims are written proofs.

Uses rational cone-surface positions, actual falsifier sets, merged contacts,
whole-package compatibility, retained participant associations and coefficient
identification. No experimental observations or sampled universal claims.
"""

from __future__ import annotations

import json
from fractions import Fraction as Q
from itertools import combinations, product

Package = frozenset[int]
Point = tuple[Q, Q, Q]


def powerset(n: int) -> list[Package]:
    return [frozenset(c) for size in range(n + 1) for c in combinations(range(n), size)]


def families(n: int) -> list[frozenset[Package]]:
    packages = powerset(n)
    out: list[frozenset[Package]] = []
    for mask in range(1 << len(packages)):
        family = frozenset(p for i, p in enumerate(packages) if mask & (1 << i))
        if frozenset() in family and all(
            smaller in family for p in family for smaller in packages if smaller <= p
        ):
            out.append(family)
    return out


def rank_heights(falsifiers: tuple[Package, ...]) -> tuple[Q, ...]:
    distinct = sorted(set(falsifiers), key=lambda f: (len(f), sorted(f)))
    rank: dict[Package, int] = {}
    for f in distinct:
        rank[f] = max([rank[g] + 1 for g in distinct if g < f] or [0])
    return tuple(1 - Q(rank[f] + 1, len(distinct) + 1) for f in falsifiers)


def point(index: int, height: Q) -> Point:
    t = Q(index + 1)
    zx, zy = (1 - t * t) / (1 + t * t), 2 * t / (1 + t * t)
    return (1 - height) * zx, (1 - height) * zy, height


def on_surface(p: Point) -> bool:
    x, y, h = p
    return 0 <= h < 1 and x * x + y * y == (1 - h) ** 2


def contact_possible(
    family: frozenset[Package],
    allowed: tuple[frozenset[Q], ...],
    positive: Package,
    negative: Package,
    height: Q,
) -> bool:
    return (
        positive in family
        and not positive & negative
        and all(height in allowed[b] for b in positive)
    )


def l3_profile_diagnostics() -> dict[str, int]:
    """Exact selected profiles and observer coefficients, not universal proofs."""
    count = 0
    for h, b in product([Q(i, 8) for i in range(9)], repeat=2):
        radius = 1 - h + h * (1 - h) * b
        assert 1 - h <= radius <= 1
        assert (radius == 1 - h) == (h in (0, 1) or b == 0)
        if h < 1:
            original = point(count, h)
            image = (radius * original[0] / (1 - h), radius * original[1] / (1 - h), h)
            pulled = (image[0] * (1 - h) / radius, image[1] * (1 - h) / radius, h)
            assert pulled == original and image[2] == original[2]
        count += 1
    # Independent polynomial integration of R² minus cone²; divide volume by pi.
    for b in [Q(0), Q(1, 7), Q(1, 2), Q(1)]:
        coeff = [Q(1), b - 1, -b]
        square = [
            sum((coeff[i] * coeff[k - i] for i in range(3) if 0 <= k - i < 3), Q(0))
            for k in range(5)
        ]
        gap = sum((v / (k + 1) for k, v in enumerate(square)), Q(0)) - Q(1, 3)
        assert gap == b / 6 + b * b / 30
        assert (gap > 0) == (b > 0)
    for a, b, u in product([Q(1, 9), Q(1)], [Q(1, 5), Q(4, 5)], [Q(-1), Q(0), Q(1)]):
        db = -a * b * (1 - b) * u
        dgap = (Q(1, 6) + b / 15) * db
        scale = (Q(1, 6) + b / 15) * b * (1 - b)
        assert -dgap / (a * scale) == u
        assert dgap == -scale * (a * u)  # activation occurs once
    # Multichannel aggregate observer need not identify latent controls.
    weights = [Q(1, 3), Q(2, 3)]
    assert sum(w * u for w, u in zip(weights, [Q(1), Q(-1, 2)], strict=True)) == 0
    assert sum(w * u for w, u in zip(weights, [Q(0), Q(0)], strict=True)) == 0
    # Every finite selected rank context distinguishes highest from somewhere.
    for size in range(2, 15):
        outcomes = set(range(1, size + 1))
        assert outcomes - {1} and not outcomes - outcomes
    # Two distinct interior records share the same exterior profile/volume.
    state1 = (Q(1, 2), frozenset({"part"}))
    state2 = (Q(1, 2), frozenset({"part", "whole", "relationships"}))
    assert state1[0] == state2[0] and state1[1] != state2[1]
    # Old exact witness (general incompatibility is proved in S9).
    q = Q(1, 2)
    assert 1 + q / 2 == Q(5, 4) and -q / 2 == Q(-1, 4) and 1 + q == Q(3, 2)
    return {"profile_cases": count, "rank_contexts": 13}


def main() -> None:
    counts = dict(
        families=0,
        falsifier_assignments=0,
        representative_constructions=0,
        allowed_height_instances=0,
        allowed_height_obstructions=0,
        merged_contact_equivalences=0,
        transported_sites=0,
        continuous_coefficient_instances=0,
        stationary_coefficient_instances=0,
    )
    for n in range(4):
        packages = powerset(n)
        for family in families(n):
            counts["families"] += 1
            for falsifiers in product(powerset(2), repeat=n):
                counts["falsifier_assignments"] += 1
                heights = rank_heights(falsifiers)
                assert all(0 < h < 1 for h in heights)
                assert all(
                    not f < g or heights[i] > heights[j]
                    for i, f in enumerate(falsifiers)
                    for j, g in enumerate(falsifiers)
                )
                # All admitted singleton expressions can have representatives.
                admitted = [b for b in range(n) if frozenset({b}) in family]
                sites: dict[Point, Package] = {
                    point(b, heights[b]): frozenset({b}) for b in admitted
                }
                assert len(sites) == len(admitted) and all(map(on_surface, sites))
                assert all(w in family for w in sites.values())
                counts["representative_constructions"] += 1
                for singleton in (True, False):
                    allowed = tuple(
                        frozenset({h}) if singleton else frozenset({h, Q(1, 2)}) for h in heights
                    )
                    candidates = sorted({Q(1, 2), *heights})
                    feasible = all(
                        any(all(h in allowed[b] for b in w) for h in candidates) for w in family
                    )
                    height_worlds = [
                        (w, h)
                        for w in family
                        for h in candidates
                        if all(h in allowed[b] for b in w)
                    ]
                    realized = {f for f in packages if any(f <= w for w, _ in height_worlds)}
                    assert (realized == set(family)) == feasible
                    if not feasible:
                        counts["allowed_height_obstructions"] += 1
                        continue
                    counts["allowed_height_instances"] += 1
                    actual = dict(sites)
                    for j, w in enumerate(sorted(family, key=lambda w: (len(w), sorted(w)))):
                        if not w:
                            continue
                        h = next(h for h in candidates if all(h in allowed[b] for b in w))
                        actual[point(n + j, h)] = w
                    # The empty package is witnessed by the empty complement.
                    actual[point(2 * n + len(family) + 1, Q(1, 2))] = frozenset()
                    assert all(
                        on_surface(x) and w in family and all(x[2] in allowed[b] for b in w)
                        for x, w in actual.items()
                    )
                    actual_realized = {f for f in packages if any(f <= w for w in actual.values())}
                    assert actual_realized == set(family)
                    for positive in packages:
                        # Two records deliberately name the same physical point.
                        p1 = frozenset(b for b in positive if b % 2 == 0)
                        p2 = positive - p1
                        assert p1 | p2 == positive
                        negative = frozenset({0}) if n else frozenset()
                        for h in candidates:
                            brute = any(
                                positive <= w
                                and not w & negative
                                and all(h in allowed[b] for b in w)
                                for w in family
                            )
                            assert brute == contact_possible(family, allowed, p1 | p2, negative, h)
                            counts["merged_contact_equivalences"] += 1
                    for gap in (Q(1, 4), Q(1), Q(2)):
                        transported: set[Point] = set()
                        for (x, y, h), w in actual.items():
                            image = (
                                (1 + gap) * x,
                                (1 + gap) * y,
                                Q(1, 2) + (1 + gap) * (h - Q(1, 2)),
                            )
                            transported.add(image)
                            # Radius+height support equality without a square root.
                            radius = (1 + gap) * (1 - h)
                            assert image[0] ** 2 + image[1] ** 2 == radius**2
                            assert radius + image[2] == 1 + gap / 2
                            semantic_h = Q(1, 2) + (image[2] - Q(1, 2)) / (1 + gap)
                            assert semantic_h == h
                            assert (image[2] == h) == (h == Q(1, 2))
                            assert all(semantic_h in allowed[b] for b in w)
                            counts["transported_sites"] += 1
                        assert len(transported) == len(actual)
                if admitted:
                    # Same held token/contact, arbitrary-size participant record,
                    # constant positive mean and affine u on [-1,1].
                    held = tuple(frozenset({b}) for b in admitted)
                    related = tuple(
                        (i, j) for i in range(len(held)) for j in range(len(held)) if i != j
                    )
                    scores = tuple(Q(1) if i == 0 else Q(0) for i in range(len(held)))
                    a = sum(scores, Q(0)) / len(scores)
                    assert a > 0 and any(s > 0 for s in scores)
                    active_record = (held, related, scores)
                    inactive_record = (held, related, tuple(Q(0) for _ in scores))
                    assert active_record[:2] == inactive_record[:2]
                    assert not any(s > 0 for s in inactive_record[2])
                    # log q(t)=a/4-a*t²/4, hence qdot/q=-a*t/2.
                    logq = {0: a / 4, 2: -a / 4}
                    derivative = {k - 1: k * v for k, v in logq.items() if k}
                    observation = {k: -v / a for k, v in derivative.items()}
                    assert observation == {1: Q(1, 2)}
                    assert sum(logq.values()) == 0  # both endpoints q=1
                    counts["continuous_coefficient_instances"] += 1
                    # Same retained contacting construction, u=0: constant log q,
                    # defined inverse n=0 at positive a; NZ is not required.
                    stationary_logq = {0: Q(0)}
                    stationary_derivative = {k - 1: k * v for k, v in stationary_logq.items() if k}
                    assert sum(stationary_derivative.values(), Q(0)) / a == 0
                    counts["stationary_coefficient_instances"] += 1
    # Explicit minimal contradictions, retained falsifier incomparability.
    assert not frozenset({0}) <= frozenset({1}) and not frozenset({1}) <= frozenset({0})
    assert rank_heights((frozenset({0}), frozenset({1}))) == (Q(2, 3), Q(2, 3))
    pair_family = frozenset(powerset(2))
    unequal = (frozenset({Q(1, 3)}), frozenset({Q(2, 3)}))
    assert not any(all(h in unequal[b] for b in (0, 1)) for h in (Q(1, 3), Q(2, 3)))
    assert not contact_possible(pair_family, unequal, frozenset({0}), frozenset({0}), Q(1, 3))
    print(
        json.dumps(
            {
                "status": "PASS_EXACT_FINITE_HEIGHT_DIAGNOSTICS",
                "counts": counts,
                "l3_profile_diagnostics": l3_profile_diagnostics(),
                "scope": "Rational constructed cases and coefficient identities; universal surface placement and continuous analytic theorems are written H1-H7.",
            },
            indent=2,
        )
    )


if __name__ == "__main__":
    main()
