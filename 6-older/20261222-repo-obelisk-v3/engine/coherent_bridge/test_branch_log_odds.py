"""The metric volume's branch log-odds are the coordinate ℓ.

theory/dynamics/branch-log-odds.md
"""
from __future__ import annotations

import math
import unittest
from fractions import Fraction


def _odds(r: Fraction, d: Fraction) -> Fraction:
    """Exterior:interior odds of cylindrical volume at the folded address."""
    u, v = (r, d) if r > d else (d, r)
    return u / v


def _cell(a: Fraction, b: Fraction):
    """Canon cell (r, D) = (1 - b, 1 - a), departure a - b."""
    return 1 - b, 1 - a


class BranchLogOddsTests(unittest.TestCase):
    def test_volume_odds_are_the_radius_ratio(self):
        r, d = Fraction(3, 5), Fraction(1, 5)
        self.assertEqual(_odds(r, d), Fraction(3, 1))
        self.assertAlmostEqual(math.log(float(_odds(r, d))), math.log(3.0), places=12)

    def test_cell_log_odds_equal_scale_separation(self):
        a, b = Fraction(1, 2), Fraction(1, 4)
        r, d = _cell(a, b)
        self.assertEqual((r, d), (Fraction(3, 4), Fraction(1, 2)))
        self.assertEqual(_odds(r, d), Fraction(3, 2))
        ell = math.log(float(r)) - math.log(float(d))
        scale_gap = -math.log(float(1 - a)) + math.log(float(1 - b))
        self.assertAlmostEqual(ell, scale_gap, places=12)
        self.assertAlmostEqual(ell, math.log(1.5), places=12)
        # Posterior on the exterior branch.
        self.assertEqual(r / (r + d), Fraction(3, 5))

    def test_contraction_preserves_the_odds_and_the_swap_inverts_them(self):
        r, d = Fraction(3, 4), Fraction(1, 2)
        for c in (Fraction(1, 2), Fraction(1, 3), Fraction(2, 5)):
            self.assertEqual(_odds(c * r, c * d), _odds(r, d))
        # Φ sends the exterior point to the interior point and flips the sign of ℓ.
        self.assertEqual(_odds(d, r), _odds(r, d))
        self.assertAlmostEqual(-(math.log(float(r)) - math.log(float(d))), math.log(float(d)) - math.log(float(r)), places=12)

    def test_swap_symmetric_density_has_fair_branches(self):
        u, v = Fraction(3, 4), Fraction(1, 2)

        def symmetric(rr, dd):
            return rr * dd  # σ(r, D) = σ(D, r)

        self.assertEqual(symmetric(u, v), symmetric(v, u))
        fair_odds = symmetric(u, v) / symmetric(v, u)
        self.assertEqual(fair_odds, Fraction(1, 1))
        # Volume odds over fair odds are exactly the radius ratio.
        self.assertEqual(_odds(u, v) / fair_odds, u / v)

    def test_only_the_swap_odd_density_changes_the_odds(self):
        u, v = Fraction(4, 5), Fraction(1, 5)
        # ρ = s * t, s symmetric, t antisymmetric in the log: t(v,u) = 1/t(u,v).
        symmetric = u * v
        contrast = Fraction(2, 1)  # t(u,v); t(v,u) = 1/2
        odds = (u * symmetric * contrast) / (v * symmetric * (1 / contrast))
        self.assertEqual(odds, (u / v) * contrast * contrast)
        # A symmetric factor cancels.
        self.assertEqual(symmetric, v * u)

    def test_interface_is_one_bit_and_the_divergence_depends_only_on_ell(self):
        def bernoulli_kl_from_fair(p: float) -> float:
            return p * math.log(2 * p) + (1 - p) * math.log(2 * (1 - p))

        # On the interface the volume itself is fair.
        self.assertEqual(_odds(Fraction(1, 2), Fraction(1, 2)), Fraction(1, 1))
        self.assertAlmostEqual(bernoulli_kl_from_fair(0.5), 0.0, places=12)
        p = 0.6  # 3/5, the cell above
        ell = math.log(p / (1 - p))
        self.assertAlmostEqual(ell, math.log(1.5), places=12)
        self.assertGreater(bernoulli_kl_from_fair(p), 0.0)
        # Same ℓ after contraction, hence the same divergence.
        self.assertAlmostEqual(ell, math.log(float(_odds(Fraction(3, 8), Fraction(1, 4)))), places=12)


if __name__ == "__main__":
    unittest.main()
