"""Exact finite diagnostics for J1-J8; universal claims have separate proofs."""

import json
from fractions import Fraction as Q
from itertools import combinations


def main() -> None:
    tokens = {"p", "n", "r", "s"}
    packages = [frozenset(c) for size in range(5) for c in combinations(sorted(tokens), size)]
    worlds = [w for w in packages if not {"p", "n"} <= w]
    assert len(worlds) == 12
    code = {
        w: sum(Q(k, 16) for b, k in {"p": 2, "n": 4, "r": 8, "s": 1}.items() if b in w) - Q(1, 2)
        for w in worlds
    }
    assert len(set(code.values())) == 12 and all(-Q(1, 2) <= c <= Q(7, 16) for c in code.values())
    regions = {b: {w for w in worlds if b in w} for b in tokens}
    for package in packages:
        joint = set(worlds)
        for b in package:
            joint &= regions[b]
        assert bool(joint) == (package in worlds)
    holds = [frozenset({"p", "r"}), frozenset({"n"})]
    assert all(h in worlds for h in holds) and not any("s" in h for h in holds)
    weights = [Q(3, 4), Q(1, 4)]
    examples = []
    for active in [True, False]:
        scores = [Q(int(active)), Q(0)]
        tenets = [score > 0 for score in scores]
        assert any(tenets) == active
        a = sum(w * s for w, s in zip(weights, scores, strict=True))
        assert a == (Q(3, 4) if active else 0)
        for b in sorted(tokens):
            contacting = b in {"p", "n"}
            for u in [Q(-1, 2), Q(0), Q(1, 2)]:
                q = Q(1)
                after = q * (1 - a * int(contacting) * u / 2)
                progress = 2 * (q - after) / q
                observed = 2 * (q - after) / (q * a) if a > 0 else None
                assert after > 0 and progress == a * int(contacting) * u
                assert observed == (int(contacting) * u if active else None)
                value = a * observed if active and observed is not None else None
                if active and b == "p" and u != 0:
                    assert after == (Q(13, 16) if u > 0 else Q(19, 16))
                    assert value == (Q(3, 8) if u > 0 else Q(-3, 8))
                # Actual scalar clearance determines the same cone volume factor.
                removed_factor = (1 + q) ** 3 - (1 + after) ** 3
                if removed_factor > 0:
                    required = Q(8, 7) * removed_factor
                    assert required * Q(3, 4) + Q(1, 2) * required * Q(1, 4) == removed_factor
                examples.append(
                    dict(
                        active=active,
                        belief=b,
                        control=str(u),
                        q_next=str(after),
                        observed=None if observed is None else str(observed),
                        V=None if value is None else str(value),
                    )
                )
    # Same upstream permission, distinguish tagged and total package displays.
    good, bad = frozenset({"p"}), frozenset({"p", "n"})
    assert good in worlds and bad not in worlds
    assert ("apex", good in worlds) != ("apex", bad in worlds)
    # Rational unit-circle markers and L1 metric; four cardinals beat a noncardinal.
    q = Q(1)
    cardinals = [(Q(1), Q(0)), (Q(0), Q(1)), (Q(-1), Q(0)), (Q(0), Q(-1))]
    distances = []
    for x, y in cardinals + [(Q(3, 5), Q(4, 5))]:
        assert x * x + y * y == 1
        marker = ((1 + q) * x, (1 + q) * y, -q / 2)
        distances.append(abs(marker[0]) + abs(marker[1]) + abs(marker[2] - 1))
    assert all(d == 2 + 3 * q / 2 for d in distances[:4]) and distances[4] > distances[0]
    assert q / 2 < distances[0]  # All-frontier pole minimization is false in this metric.
    print(
        json.dumps(
            dict(
                status="PASS_EXACT_CONSTRUCTED_EXAMPLES",
                worlds=len(worlds),
                cases=len(examples),
                examples=examples,
                scope="Finite diagnostics; full cells, boundary, metric and work proofs are written J1-J8; central joins also Lean.",
            ),
            indent=2,
        )
    )


if __name__ == "__main__":
    main()
