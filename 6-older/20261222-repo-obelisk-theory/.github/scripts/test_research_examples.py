"""Constructed research examples, not observations or model runtime tests.

SPDX-License-Identifier: MIT
Only these selected calculations are repeated. This is not a proof package.
"""

import unittest
from fractions import Fraction as F
from itertools import product


class ResearchExampleTests(unittest.TestCase):
    def test_posterior_changes_with_identity_dynamics(self):
        prior = [F(1, 2), F(1, 2)]
        kernel = [[1, 0], [0, 1]]
        predicted = [sum(prior[i] * kernel[i][j] for i in range(2)) for j in range(2)]
        self.assertEqual(predicted, prior)
        weights = [predicted[i] * likelihood for i, likelihood in enumerate([F(3, 4), F(1, 4)])]
        self.assertEqual([weight / sum(weights) for weight in weights], [F(3, 4), F(1, 4)])

    def test_joint_product_differs_from_product_of_means(self):
        pairs = [(F(1, 5), F(4, 5)), (F(4, 5), F(1, 5))]
        expected_product = sum(a * b for a, b in pairs) / 2
        product_of_means = (sum(a for a, _ in pairs) / 2) * (sum(b for _, b in pairs) / 2)
        self.assertEqual(expected_product, F(4, 25))
        self.assertEqual(product_of_means, F(1, 4))
        self.assertNotEqual(expected_product, product_of_means)

    def test_lumped_chain_retains_predictive_history(self):
        kernel = [[F(1, 2), F(1, 2), 0], [0, F(1, 2), F(1, 2)], [F(1, 2), 0, F(1, 2)]]
        paths = [(i, j, k, F(1, 3) * kernel[i][j] * kernel[j][k]) for i, j, k in product(range(3), repeat=3)]
        for previous, expected in [(None, F(1, 4)), ({2}, F(0)), ({0, 1}, F(1, 3))]:
            selected = [(k, weight) for i, j, k, weight in paths if j in {0, 1} and (previous is None or i in previous)]
            probability = sum(weight for k, weight in selected if k == 2) / sum(weight for _, weight in selected)
            self.assertEqual(probability, expected)

    def test_stationarity_is_not_inactivity(self):
        kernel = [[F(1, 2), F(1, 2), 0], [0, F(1, 2), F(1, 2)], [F(1, 2), 0, F(1, 2)]]
        next_distribution = [sum(F(1, 3) * kernel[i][j] for i in range(3)) for j in range(3)]
        self.assertEqual(next_distribution, [F(1, 3)] * 3)
        change_probability = sum(F(1, 3) * kernel[i][j] for i, j in product(range(3), repeat=2) if i != j)
        self.assertEqual(change_probability, F(1, 2))

    def test_mean_surface_position_can_be_inadmissible(self):
        height = F(1, 2)
        positions = [F(1, 2), F(-1, 2)]
        self.assertTrue(all(abs(x) - (1 - height) == 0 for x in positions))
        mean = sum(positions) / len(positions)
        self.assertLess(abs(mean) - (1 - height), 0)

    def test_matrix_correspondence_at_selected_points(self):
        # Rational 3-4-5 directions avoid rounding in the eigenvalue check.
        x, y, radius = F(3, 5), F(4, 5), F(1)
        self.assertEqual(x * x + y * y, radius * radius)
        for s in [F(1), F(3, 4), F(1, 2)]:
            eigenvalues = [s + radius, s - radius]
            determinant = (s + x) * (s - x) - y * y
            self.assertEqual(eigenvalues[0] * eigenvalues[1], determinant)
            self.assertEqual(sum(eigenvalues), 2 * s)
            self.assertEqual(radius - s, -min(eigenvalues))

    def test_dimensions_and_interval_distortion(self):
        self.assertEqual([n * (n - 1) for n in [2, 3]], [2, 6])
        first = (F(1, 5), F(2, 5))
        second = (F(4, 5), F(1))
        self.assertEqual(first[1] - first[0], second[1] - second[0])
        self.assertEqual(first[1] ** 2 - first[0] ** 2, F(12, 100))
        self.assertEqual(second[1] ** 2 - second[0] ** 2, F(36, 100))


if __name__ == "__main__":
    unittest.main()
