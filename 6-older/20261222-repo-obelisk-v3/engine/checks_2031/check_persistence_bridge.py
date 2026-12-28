#!/usr/bin/env python3
"""Finite checks for persistence-bridge.md; stdlib only, no theorem prover.

Run: python3 -B 2031/check_persistence_bridge.py
"""

import random
import sys
import unittest
from fractions import Fraction as F
from math import inf
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / 'math' / 'py'))
from obelisk_fold.persistence import (
    bar_to_cell, bottleneck, cell_to_bar, contract_bars, h0_distance, lower_star_h0,
)


def brute_bottleneck(left, right):
    """Independent exhaustive partial matching oracle for small diagrams."""
    if not left:
        return max(((d-b)/2 for b, d in right), default=F(0))
    b, d = left[0]
    best = max((d-b)/2, brute_bottleneck(left[1:], right))
    for j, (x, y) in enumerate(right):
        best = min(best, max(abs(b-x), abs(d-y),
                            brute_bottleneck(left[1:], right[:j]+right[j+1:])))
    return best


def component_count(values, edges, threshold):
    unseen = {i for i, v in enumerate(values) if v <= threshold}
    count = 0
    while unseen:
        count += 1
        frontier = [unseen.pop()]
        while frontier:
            u = frontier.pop()
            neighbors = {v if u == w else w for w, v in edges if u in (w, v)}
            new = neighbors & unseen
            unseen -= new
            frontier.extend(new)
    return count


class PersistenceBridgeChecks(unittest.TestCase):
    def test_chart_and_distances(self):
        for a in range(10):
            for b in range(a + 1):
                bar = (F(b, 10), F(a, 10))
                r, h = bar_to_cell(*bar)
                self.assertEqual(cell_to_bar(r, h), bar)
                self.assertEqual(h + r - 1, bar[1] - bar[0])
                self.assertEqual(bottleneck([bar], []), (bar[1]-bar[0])/2)

    def test_diagonal_multiplicity_and_essential_bars(self):
        p = (F(1, 5), F(4, 5))
        self.assertEqual(bottleneck([(F(1, 2), F(1, 2))], []), 0)
        self.assertEqual(bottleneck([p, p], [p]), F(3, 10))
        self.assertEqual(bottleneck([(0, 1)], []), F(1, 2))
        self.assertIsInstance(bottleneck([(0, 1)], []), F)
        isolated = lower_star_h0([0, F(1, 4)], [])
        connected = lower_star_h0([0, F(1, 4)], [(0, 1)])
        self.assertEqual(h0_distance(isolated, connected), inf)
        self.assertEqual(h0_distance(connected, lower_star_h0([F(1, 5), F(1, 2)], [(0, 1)])), F(1, 5))

    def test_reject_bad_inputs(self):
        for bar in [(-.1, .2), (.7, .5), (.2, 1), (0, inf), (True, .5)]:
            with self.assertRaises(ValueError):
                bar_to_cell(*bar)
        with self.assertRaises(ValueError):
            lower_star_h0([0], [(0, 1)])
        with self.assertRaises(ValueError):
            bottleneck([(0, float('nan'))], [])

    def test_matching_against_exhaustive_oracle(self):
        rng = random.Random(17112026)
        for _ in range(100):
            diagrams = []
            for _ in range(2):
                diagrams.append(tuple(tuple(sorted((F(rng.randrange(9), 10), F(rng.randrange(9), 10))))
                                      for _ in range(rng.randrange(5))))
            left, right = diagrams
            self.assertEqual(bottleneck(left, right), brute_bottleneck(left, right))

    def test_apex_contraction_scales_metric(self):
        left = [(F(1, 8), F(7, 8)), (F(1, 4), F(1, 2))]
        right = [(F(1, 5), F(4, 5))]
        for factor in [F(1), F(1, 2), F(2, 3)]:
            self.assertEqual(bottleneck(contract_bars(left, factor), contract_bars(right, factor)),
                             factor * bottleneck(left, right))
            for bar in left:
                r, h = bar_to_cell(*bar)
                self.assertEqual(cell_to_bar(factor*r, 1-factor*(1-h)), contract_bars([bar], factor)[0])

    def test_volume_pushforward(self):
        # Integral_0^1 (1-b)^2 db; marginal 3/2*(1-d^2).
        self.assertEqual(1 - 2*F(1, 2) + F(1, 3), F(1, 3))
        self.assertEqual(F(3, 2)*(1-F(1, 3)), 1)
        self.assertEqual(F(3, 2)*(F(1, 2)-F(1, 4)), F(3, 8))

    def test_lower_star_barcode_known_example(self):
        values = [F(0), F(4, 5), F(1, 5), F(3, 5), F(1, 10)]
        graph = [(i, i+1) for i in range(4)]
        diagram = lower_star_h0(values, graph)
        self.assertEqual(diagram.finite, ((F(1, 10), F(4, 5)), (F(1, 5), F(3, 5))))
        self.assertEqual(diagram.essential, (0,))

    def test_barcode_counts_against_graph_connectivity(self):
        rng = random.Random(8031)
        for _ in range(100):
            values = [F(rng.randrange(10), 10) for _ in range(7)]
            edges = [(i, j) for i in range(7) for j in range(i+1, 7) if rng.random() < .25]
            diagram = lower_star_h0(values, edges)
            for threshold in sorted(set(values)):
                bars_alive = sum(b <= threshold < d for b, d in diagram.finite)
                bars_alive += sum(b <= threshold for b in diagram.essential)
                self.assertEqual(bars_alive, component_count(values, edges, threshold))

    def test_fixed_graph_stability(self):
        rng = random.Random(1731)
        for _ in range(100):
            values = [F(rng.randrange(10), 10) for _ in range(8)]
            changed = [v + F(rng.randrange(-2, 3), 100) for v in values]
            edges = [(i, j) for i in range(8) for j in range(i+1, 8) if rng.random() < .25]
            distance = h0_distance(lower_star_h0(values, edges), lower_star_h0(changed, edges))
            self.assertLessEqual(distance, max(abs(v-w) for v, w in zip(values, changed)))

    def test_angular_family_can_fail_pht_continuity(self):
        left, right = [(F(1, 5), F(2, 5))], [(F(3, 5), F(4, 5))]
        self.assertEqual(bottleneck(left, right), F(1, 10))

    def test_arbitrarily_small_distance_can_erase_one_bit(self):
        for power in (4, 12, 40):
            epsilon = F(1, 2**power)
            source = [(), ((F(1, 4), F(1, 4)+2*epsilon),)]
            reduced = [tuple(p for p in diagram if p[1]-p[0] > 2*epsilon) for diagram in source]
            self.assertNotEqual(source[0], source[1])  # fair source label recoverable: 1 bit
            self.assertEqual(reduced[0], reduced[1])  # same output: 0 bits
            self.assertEqual(bottleneck(source[1], reduced[1]), epsilon)

    def test_exact_quantum_phase_pair_barcode_collision(self):
        # |psi+/-〉=sqrt(4/5)|00〉 +/- sqrt(1/5)|11〉.
        # Exact Born probabilities for the six Pauli effects on each register.
        local = [(i, j) for i in range(6) for j in range(i+1, 6) if i//2 != j//2]
        edges = ([(6*i+k, 6*j+k) for i, j in local for k in range(6)] +
                 [(6*k+i, 6*k+j) for i, j in local for k in range(6)])
        distributions = []
        for phase in (1, -1):
            correlations = [phase*F(4, 5), -phase*F(4, 5), F(1)]
            p = []
            for i in range(6):
                for j in range(6):
                    axis_i, axis_j = i//2, j//2
                    sign_i, sign_j = (-1)**i, (-1)**j
                    mean_i = F(3, 5) if axis_i == 2 else 0
                    mean_j = F(3, 5) if axis_j == 2 else 0
                    corr = correlations[axis_i] if axis_i == axis_j else 0
                    p.append((F(1)+sign_i*mean_i+sign_j*mean_j+sign_i*sign_j*corr)/36)
            self.assertEqual(sum(p), 1)
            self.assertGreaterEqual(min(p), 0)
            distributions.append(p)
        self.assertNotEqual(*distributions)
        left, right = [lower_star_h0(p, edges) for p in distributions]
        self.assertEqual(left, right)
        self.assertEqual(h0_distance(left, right), 0)


if __name__ == '__main__':
    unittest.main(verbosity=2)
