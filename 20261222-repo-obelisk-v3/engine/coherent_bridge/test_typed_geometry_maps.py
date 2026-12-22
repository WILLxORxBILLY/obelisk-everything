"""Typed maps from the canonical geometry. No NumPy.

theory/dynamics/typed-geometry-maps.md
"""
from __future__ import annotations

import math
import unittest
from fractions import Fraction


def _volume_ratio(r: Fraction, d: Fraction) -> Fraction:
    """dV(y) / dV(x) at y = Φ(x), with Φ(r, D) = (D, r). Canon J_3D = D/r."""
    return d / r


def _density_push(rho_e: Fraction, r: Fraction, d: Fraction) -> Fraction:
    return rho_e / _volume_ratio(r, d)


class TypedGeometryMapTests(unittest.TestCase):
    def test_swap_volume_and_density_are_not_scalar_copy(self):
        r, d = Fraction(3, 5), Fraction(1, 5)
        self.assertEqual(_volume_ratio(r, d), Fraction(1, 3))
        self.assertEqual(_density_push(Fraction(1), r, d), Fraction(3, 1))
        # Copying the scalar leaves the value 1. Pushing the density multiplies by r/D.
        self.assertNotEqual(_density_push(Fraction(1), r, d), Fraction(1))

    def test_fold_odds_split_depends_on_the_base_measure(self):
        u, v = Fraction(4, 5), Fraction(1, 5)
        # Cylindrical density 1. The two preimages carry volume weights u and v.
        cylindrical = u / v
        self.assertEqual(cylindrical, Fraction(4, 1))
        # Same law, written as σ against sqrt(r D) dr dD. Then σ = sqrt(r/D), and
        # σ_exterior / σ_interior recovers the cylindrical odds exactly.
        sigma_e, sigma_i = Fraction(2, 1), Fraction(1, 2)
        self.assertEqual(sigma_e / sigma_i, cylindrical)
        # Reading those σ values as if they were cylindrical densities invents a different law.
        misread = (u * sigma_e) / (v * sigma_i)
        self.assertEqual(misread, Fraction(16, 1))
        self.assertNotEqual(misread, cylindrical)

    def test_branch_kl_is_not_bounded_by_one_bit(self):
        # Binary fiber. P is certain of the exterior branch. Q puts mass ε there.
        epsilon = Fraction(1, 1024)
        kl = -math.log(float(epsilon))  # nats; equals log(1/ε)
        self.assertGreater(kl, math.log(2.0))
        self.assertAlmostEqual(kl, math.log(1024.0), places=12)

    def test_fresh_euclidean_chart_unequal_arms(self):
        r, d, p = Fraction(1, 2), Fraction(1, 4), 2
        old_gap = r - d
        new_gap = r ** p - d ** p
        self.assertEqual(old_gap, Fraction(1, 4))
        self.assertEqual(new_gap, Fraction(3, 16))
        c = Fraction(1, 2)
        # (r, D^p) scales as (c r, c^p D^p), not (c r, c D^p).
        self.assertEqual((c * r, (c ** p) * (d ** p)), (Fraction(1, 4), Fraction(1, 64)))
        self.assertNotEqual((c ** p) * (d ** p), c * (d ** p))

    def test_noncanonical_slope_swap_is_not_the_euclidean_reflection(self):
        kappa = Fraction(2, 1)
        r, d = Fraction(1, 1), Fraction(1, 4)

        def swap(rr, dd):
            return (kappa * dd, rr / kappa)

        self.assertEqual(swap(*swap(r, d)), (r, d))
        # Meridional Jacobian matrix [[0, κ], [1/κ, 0]] has determinant -1.
        self.assertEqual(kappa * (1 / kappa) * -1, Fraction(-1, 1))
        self.assertEqual(abs(kappa * (Fraction(1) / kappa)), 1)
        self.assertEqual(kappa * d / r, Fraction(1, 2))
        # Arms r - κ D and r/κ - D agree for every cell only at κ = 1.
        arm_a = r - kappa * d
        arm_b = r / kappa - d
        self.assertNotEqual(arm_a, arm_b)
        self.assertEqual(r - 1 * d, r / 1 - d)

    def test_interior_bump_does_not_change_the_exterior(self):
        # Two densities agree on r > D and differ by a bump supported in r < D.
        def exterior_mass(samples):
            total = Fraction(0)
            for r, d, weight in samples:
                if r > d:
                    total += weight
            return total

        samples = [
            (Fraction(3, 5), Fraction(1, 5), Fraction(1, 2)),
            (Fraction(1, 5), Fraction(3, 5), Fraction(1, 2)),
        ]
        bumped = list(samples)
        bumped[1] = (samples[1][0], samples[1][1], samples[1][2] + Fraction(7))
        self.assertEqual(exterior_mass(samples), exterior_mass(bumped))
        self.assertNotEqual(samples[1][2], bumped[1][2])


if __name__ == "__main__":
    unittest.main()
