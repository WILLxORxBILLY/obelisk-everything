#!/usr/bin/env python3
"""Exact finite checks for bit-preserving-fold.md. Python stdlib only.

Run: python3 -B 2031/check_bit_fold.py
These checks support the written proofs; they are not a physical experiment
or a proof assistant certificate.
"""

import sys
import unittest
from collections import defaultdict
from fractions import Fraction as F
from itertools import combinations, product
from math import log2
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "math" / "py"))

from obelisk_canon.canon_model import (
    Point, departure, is_cell, radial_setpoint, swap, vertical_setpoint,
)
from obelisk_fold import (
    BoundaryInterval as Interval, coarse_grain, decode_cut, encode_cut,
    field_at, gauge_flip, masked_encode, refine_cut, split_share, xor,
)


def entropy(law):
    return -sum(float(p) * log2(float(p)) for p in law.values() if p)


def push(law, function):
    output = defaultdict(F)
    for state, mass in law.items():
        output[function(state)] += mass
    return dict(output)


def compositions(n):
    for cuts in product((0, 1), repeat=n - 1):
        ends = (0,) + tuple(i + 1 for i, cut in enumerate(cuts) if cut) + (n,)
        yield tuple(b - a for a, b in zip(ends, ends[1:]))


def parity_law(n, bit):
    return {
        state: F(1, 2 ** (n - 1))
        for state in product((0, 1), repeat=n) if xor(state) == bit
    }


class BitFoldChecks(unittest.TestCase):
    def test_canonical_geometry_and_reflection(self):
        heights = tuple(F(i, 8) for i in range(8))
        for low, high in combinations(heights, 2):
            for angle, bit, threshold in product((0.0, 1.2), (0, 1), heights):
                interval = Interval(low, high, angle)
                p = interval.cell()
                self.assertTrue(is_cell(p))
                self.assertEqual(radial_setpoint(p).h, high)
                self.assertEqual(vertical_setpoint(p).h, low)
                self.assertEqual(departure(p), high - low)
                reflected = swap(p)
                self.assertEqual(swap(reflected), p)
                self.assertEqual(field_at(p, bit, threshold),
                                 field_at(reflected, bit, threshold))

    def test_flatness_including_degenerate_intervals(self):
        heights = tuple(F(i, 7) for i in range(7))
        for low, middle, high in product(heights, repeat=3):
            if not low <= middle <= high:
                continue
            for threshold, bit in product(heights, (0, 1)):
                value = lambda a, b: Interval(a, b).expression(bit, threshold)
                self.assertEqual(value(low, high), value(low, middle) ^ value(middle, high))
                self.assertEqual(value(low, low), 0)
                self.assertEqual(Interval(low, middle).join(Interval(middle, high)),
                                 Interval(low, high))

    def test_strict_bit_survives_every_contiguous_partition(self):
        for n in range(1, 9):
            vertices = tuple(F(i, n + 1) for i in range(n + 1))
            for k in range(1, n + 1):
                for threshold in (vertices[k], (vertices[k - 1] + vertices[k]) / 2):
                    law = {encode_cut(bit, vertices, threshold): F(1, 2) for bit in (0, 1)}
                    self.assertAlmostEqual(entropy(law), 1)
                    for state in law:
                        self.assertEqual(decode_cut(state, vertices, threshold), xor(state))
                    for sizes in compositions(n):
                        coarse_vertices = [vertices[0]]
                        position = 0
                        for size in sizes:
                            position += size
                            coarse_vertices.append(vertices[position])
                        output = push(law, lambda state: coarse_grain(state, sizes))
                        self.assertAlmostEqual(entropy(output), 1)
                        for bit in (0, 1):
                            self.assertEqual(
                                coarse_grain(encode_cut(bit, vertices, threshold), sizes),
                                encode_cut(bit, coarse_vertices, threshold),
                            )

    def test_full_field_entropy_and_redundant_readout(self):
        for n in range(1, 8):
            vertices = tuple(F(i, n + 1) for i in range(n + 1))
            intervals = [Interval(a, b) for a, b in combinations(vertices, 2)]
            for k in range(1, n + 1):
                threshold = vertices[k]
                coefficients = tuple(interval.coefficient(threshold) for interval in intervals)
                distance = k * (n + 1 - k)
                self.assertEqual(sum(coefficients), distance)
                law = {tuple(bit * c for c in coefficients): F(1, 2) for bit in (0, 1)}
                self.assertAlmostEqual(entropy(law), 1)
                self.assertEqual(sum(x != y for x, y in zip(*law)), distance)
        # Four crossing cells, one incorrect reading: majority still recovers B.
        for bit in (0, 1):
            for wrong in range(4):
                received = [bit] * 4
                received[wrong] ^= 1
                self.assertEqual(int(sum(received) > 2), bit)

    def test_scale_covariance_and_finite_refinement(self):
        root = Interval(F(1, 8), F(7, 8), 0.4)
        threshold = F(3, 8)
        for factor in (F(1), F(1, 2), F(1, 13)):
            image = root.contract(factor)
            new_threshold = 1 - factor * (1 - threshold)
            p, q = root.cell(), image.cell()
            self.assertEqual((q.r, q.h), (factor * p.r, 1 - factor * (1 - p.h)))
            for bit in (0, 1):
                self.assertEqual(root.expression(bit, threshold), image.expression(bit, new_threshold))
        partition = (root,)
        for _ in range(10):
            partition = tuple(child for interval in partition
                              for child in interval.split((interval.low + interval.high) / 2))
            self.assertEqual(sum(interval.coefficient(threshold) for interval in partition), 1)
            self.assertTrue(all(interval.high <= root.high < 1 for interval in partition))

    def test_local_refinement_needs_no_hidden_bit(self):
        heights = tuple(F(i, 8) for i in range(8))
        for low, middle, high in combinations(heights, 3):
            root = Interval(low, high)
            for threshold, bit in product(heights, (0, 1)):
                value = root.expression(bit, threshold)
                children = refine_cut(root, value, middle, threshold)
                self.assertEqual(xor(child_value for _, child_value in children), value)
                for child, child_value in children:
                    self.assertEqual(child_value, child.expression(bit, threshold))

    def test_masked_encoding_orbits_and_entropy_cost(self):
        for n in range(1, 9):
            for bit in (0, 1):
                encoded = {masked_encode(bit, masks)
                           for masks in product((0, 1), repeat=n - 1)}
                self.assertEqual(encoded, set(parity_law(n, bit)))
                self.assertEqual(len(encoded), 2 ** (n - 1))
                for state in encoded:
                    for vertex in range(1, n):
                        flipped = gauge_flip(state, vertex)
                        self.assertEqual(xor(flipped), bit)
                        self.assertEqual(gauge_flip(flipped, vertex), state)
            full_law = {state: F(1, 2 ** n) for state in product((0, 1), repeat=n)}
            self.assertAlmostEqual(entropy(full_law), n)
            self.assertAlmostEqual(entropy(push(full_law, xor)), 1)

    def test_masked_coarse_graining_preserves_conditional_law(self):
        for n in range(1, 8):
            for bit in (0, 1):
                fine = parity_law(n, bit)
                for sizes in compositions(n):
                    self.assertEqual(push(fine, lambda state: coarse_grain(state, sizes)),
                                     parity_law(len(sizes), bit))

    def test_proper_subset_privacy(self):
        for n in range(2, 7):
            for size in range(n):
                for selected in combinations(range(n), size):
                    observe = lambda state: tuple(state[i] for i in selected)
                    laws = [push(parity_law(n, bit), observe) for bit in (0, 1)]
                    expected = {state: F(1, 2 ** size) for state in product((0, 1), repeat=size)}
                    self.assertEqual(laws, [expected, expected])

    def test_randomized_refinement_and_mass_for_biased_input(self):
        for n, p in product(range(1, 7), (F(0), F(1, 5), F(1, 2), F(1))):
            refined = defaultdict(F)
            for bit, mass in ((0, 1 - p), (1, p)):
                for masks in product((0, 1), repeat=n - 1):
                    refined[masked_encode(bit, masks)] += mass / 2 ** (n - 1)
            self.assertEqual(sum(refined.values()), 1)
            self.assertEqual(push(refined, xor), {0: 1 - p, 1: p})
        for bit in (0, 1):
            self.assertEqual({split_share(bit, mask) for mask in (0, 1)},
                             set(parity_law(2, bit)))

    def test_gauge_averaging_is_idempotent_and_noninvertible(self):
        n = 4
        # Average the explicit internal-vertex action; don't construct via parity.
        def average(state):
            output = defaultdict(F)
            for masks in product((0, 1), repeat=n - 1):
                image = state
                for vertex, active in enumerate(masks, 1):
                    if active:
                        image = gauge_flip(image, vertex)
                output[image] += F(1, 2 ** (n - 1))
            return dict(output)
        for state in product((0, 1), repeat=n):
            once = average(state)
            twice = defaultdict(F)
            for middle, first_mass in once.items():
                for image, second_mass in average(middle).items():
                    twice[image] += first_mass * second_mass
            self.assertEqual(once, dict(twice))
            self.assertEqual(once, parity_law(n, xor(state)))
        self.assertEqual(average((0, 0, 0, 0)), average((1, 1, 0, 0)))

    def test_no_go_every_interval_fair_with_one_total_bit(self):
        # All deterministic balanced binary functions of one fair bit.
        balanced = ((0, 1), (1, 0))
        for first, second in product(balanced, repeat=2):
            parent = tuple(a ^ b for a, b in zip(first, second))
            self.assertEqual(parent[0], parent[1])

    def test_classification_of_all_two_state_flat_fields(self):
        # Enumerate arbitrary elementary-edge configurations independently of
        # the threshold implementation; each extends to intervals by XOR.
        for n in range(1, 5):
            for first, second in product(product((0, 1), repeat=n), repeat=2):
                if first == second:
                    continue
                v0 = (0,) + tuple(xor(first[:i]) for i in range(1, n + 1))
                v1 = (0,) + tuple(xor(second[:i]) for i in range(1, n + 1))
                pattern = tuple(a ^ b for a, b in zip(v0, v1))
                for low, high in combinations(range(n + 1), 2):
                    for bit, edges in ((0, first), (1, second)):
                        reconstructed = v0[low] ^ v0[high] ^ (bit * (pattern[low] ^ pattern[high]))
                        self.assertEqual(reconstructed, xor(edges[low:high]))

    def test_iterative_binding_and_fairness_do_not_imply_memory(self):
        vertices = (F(0), F(1, 4), F(1, 2), F(3, 4))
        threshold = F(3, 8)
        for bit, inputs in product((0, 1), product((0, 1), repeat=5)):
            state = encode_cut(bit, vertices, threshold)
            logical = bit
            for incoming in inputs:
                delta = encode_cut(incoming, vertices, threshold)
                state = tuple(a ^ b for a, b in zip(state, delta))
                logical ^= incoming
                self.assertEqual(state, encode_cut(logical, vertices, threshold))
            self.assertEqual(logical, bit ^ xor(inputs))
        # Replacing a fair input bit with an independent fair output preserves
        # output entropy but loses all input/output mutual information.
        independent = {(a, b): F(1, 4) for a, b in product((0, 1), repeat=2)}
        self.assertAlmostEqual(entropy(push(independent, lambda pair: pair[0]))
                               + entropy(push(independent, lambda pair: pair[1]))
                               - entropy(independent), 0)

    def test_noise_formula_and_undetectable_logical_tampering(self):
        for n in range(1, 8):
            p = F(1, 10)
            error_law = {errors: p ** sum(errors) * (1 - p) ** (n - sum(errors))
                         for errors in product((0, 1), repeat=n)}
            odd_mass = sum(mass for errors, mass in error_law.items() if xor(errors))
            self.assertEqual(odd_mass, (1 - (1 - 2 * p) ** n) / 2)
        vertices = (F(0), F(1, 4), F(1, 2), F(3, 4))
        threshold = F(3, 8)
        original = encode_cut(0, vertices, threshold)
        forged = encode_cut(1, vertices, threshold)
        self.assertNotEqual(original, forged)
        self.assertEqual(decode_cut(forged, vertices, threshold), 1)

    def test_reject_invalid_operations(self):
        invalid = (
            lambda: Interval(F(1, 2), F(1)),
            lambda: Interval(F(1, 2), F(1, 4)),
            lambda: Interval(F(0), F(1, 2)).split(F(0)),
            lambda: Interval(F(0), F(1, 4)).join(Interval(F(1, 2), F(3, 4))),
            lambda: coarse_grain((0, 1), (1,)),
            lambda: coarse_grain((0, 1), (0, 2)),
            lambda: encode_cut(1, (F(0), F(1, 2)), F(3, 4)),
            lambda: field_at(Point(0, 0, F(1, 2)), 1, F(1, 4)),
            lambda: gauge_flip((0, 1), 0),
            lambda: decode_cut((1, 1), (F(0), F(1, 4), F(1, 2)), F(1, 4)),
        )
        for action in invalid:
            with self.assertRaises(ValueError):
                action()


if __name__ == "__main__":
    unittest.main(verbosity=2)
