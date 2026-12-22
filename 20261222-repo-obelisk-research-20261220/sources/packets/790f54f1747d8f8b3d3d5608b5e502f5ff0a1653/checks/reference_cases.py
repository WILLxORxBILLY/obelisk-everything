"""Finite diagnostics for S11/A13/C8; no mapper, corpus or interior dynamics.

Exhaustive small cases diagnose the written arbitrary-finite arguments. They are
not a certificate of all cardinalities or of the empirical frontier hypothesis.
"""

import json
from fractions import Fraction as Q
from itertools import combinations, permutations, product


def acyclic(edges: set[tuple[int, int]], size: int) -> bool:
    remaining = set(range(size))
    while remaining:
        ready = {v for v in remaining if not any(b == v and a in remaining for a, b in edges)}
        if not ready:
            return False
        remaining -= ready
    return True


def frontier(points: tuple[tuple[int, int, int], ...]) -> set[int]:
    return {
        i
        for i, (effort, salience, clarity) in enumerate(points)
        if not any(
            e <= effort and s >= salience and c >= clarity and (e, s, c) != points[i]
            for e, s, c in points
        )
    }


def main() -> None:
    edges = tuple((a, b) for a in range(3) for b in range(3))
    graph_cases = 0
    for flags in product((False, True), repeat=len(edges)):
        graph = {edge for edge, keep in zip(edges, flags, strict=True) if keep}
        orders = permutations(range(3))
        feasible = any(all(order[a] < order[b] for a, b in graph) for order in orders)
        assert feasible == acyclic(graph, 3)
        graph_cases += 1
    # Strict comparison inside an equality class is the quotient's self-edge.
    assert not acyclic({(0, 0)}, 1)
    objective_points = tuple((a, b, c) for a in range(2) for b in range(2) for c in range(2))
    frontier_cases = 0
    for points in combinations(objective_points, 3):
        old = frontier(points)
        assert old
        for extra in objective_points:
            new = frontier((*points, extra))
            assert new and new.intersection(range(3)) <= old
            frontier_cases += 1
    assert frontier(((2, 1, 1), (2, 1, 1))) == {0, 1}
    assert frontier(((2, 1, 1), (2, 1, 1), (1, 1, 1))) == {2}
    measure_cases = 0
    for counts in product(range(3), repeat=3):
        for masses in product((Q(1, 2), Q(1), Q(2)), repeat=3):
            densities = tuple(Q(n) / m for n, m in zip(counts, masses, strict=True))
            assert all((d == 0) == (n == 0) for d, n in zip(densities, counts, strict=True))
            assert sum((m * d for m, d in zip(masses, densities, strict=True)), Q(0)) == sum(counts)
            merged = Q(sum(counts[:2])) / sum(masses[:2], Q(0))
            assert merged == sum((masses[i] * densities[i] for i in range(2)), Q(0)) / sum(
                masses[:2], Q(0)
            )
            for order in permutations(range(3)):
                assert tuple(Q(counts[i]) / masses[i] for i in order) == tuple(
                    densities[i] for i in order
                )
            measure_cases += 1
    assert Q(2 + 0, 1 + 1) == Q(0 + 2, 1 + 1)  # Coarsening loses which atom is empty.
    print(
        json.dumps(
            {
                "status": "PASS_STATIC_REFERENCE_DIAGNOSTICS",
                "graphs": graph_cases,
                "frontier_refinements": frontier_cases,
                "measure_cases": measure_cases,
                "scope": "finite diagnostics; general results remain written proofs",
            }
        )
    )


if __name__ == "__main__":
    main()
