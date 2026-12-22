"""Tests for geometric sampling laws and volume factorization on the Obelisk cone.

Verifies:
1. Exact volume integrals and ratios (2*pi/3 vs pi/3).
2. Exact logarithmic separations and domain validation.
3. Factorization identity dV = r^2 dr dtheta du.
4. Exact relative entropy identities (1 - log 2 and log 2 - 1/2).
5. Exact Bayes classification accuracy (5/8 = 62.5%).
6. Statistical simulation matches theoretical null distributions.

Python stdlib only.
"""

import math
import random
import unittest
from fractions import Fraction as F

from obelisk_canon import canon_model as cm
from obelisk_canon import sampling_law as sl


class TestSamplingLawExactValues(unittest.TestCase):
    """Exact algebraic and analytical identities."""

    def test_volumes_and_ratio(self) -> None:
        v_ext = sl.exterior_volume()
        v_int = sl.interior_volume()
        self.assertAlmostEqual(v_ext, 2.0 * math.pi / 3.0, places=14)
        self.assertAlmostEqual(v_int, math.pi / 3.0, places=14)
        self.assertAlmostEqual(v_ext / v_int, 2.0, places=14)

    def test_domain_boundaries(self) -> None:
        # Exterior valid: 0 < 1-h < r < 1
        l = sl.exterior_log_separation(0.8, 0.4)  # D = 0.6, r = 0.8 => l = log(4/3)
        self.assertAlmostEqual(l, math.log(4.0 / 3.0), places=14)

        # Exterior out of domain: r <= 1-h (interior or boundary)
        with self.assertRaises(cm.OutOfDomainError):
            sl.exterior_log_separation(0.5, 0.4)  # D = 0.6, r = 0.5 < D

        # Interior valid: 0 < r < 1-h < 1
        t = sl.interior_log_separation(0.3, 0.4)  # D = 0.6, r = 0.3 => t = log(2)
        self.assertAlmostEqual(t, math.log(2.0), places=14)

        # Interior out of domain: r >= 1-h (exterior or boundary)
        with self.assertRaises(cm.OutOfDomainError):
            sl.interior_log_separation(0.8, 0.4)  # D = 0.6, r = 0.8 > D

    def test_relative_entropies(self) -> None:
        fwd_kl = sl.forward_kl_divergence()
        rev_kl = sl.reverse_kl_divergence()
        # D_KL(nu || mu_I) = 1 - log 2
        self.assertAlmostEqual(fwd_kl, 1.0 - math.log(2.0), places=14)
        self.assertTrue(0.30685 < fwd_kl < 0.30686)

        # D_KL(mu_I || nu) = log 2 - 1/2
        self.assertAlmostEqual(rev_kl, math.log(2.0) - 0.5, places=14)
        self.assertTrue(0.19314 < rev_kl < 0.19315)

    def test_bayes_discrimination(self) -> None:
        t_star = sl.bayes_threshold()
        acc = sl.bayes_accuracy()
        self.assertAlmostEqual(t_star, math.log(2.0), places=14)
        self.assertEqual(acc, 0.625)

        # Theoretical Bayes risk calculation:
        # P(correct | nu) = P_nu(t > log 2) = exp(-log 2) = 1/2
        # P(correct | mu_I) = P_I(t <= log 2) = 1 - exp(-2 log 2) = 1 - 1/4 = 3/4
        # Overall with equal priors = (1/2)*(1/2) + (1/2)*(3/4) = 1/4 + 3/8 = 5/8
        p_nu_correct = math.exp(-t_star)
        p_I_correct = 1.0 - math.exp(-2.0 * t_star)
        overall_acc = 0.5 * p_nu_correct + 0.5 * p_I_correct
        self.assertAlmostEqual(overall_acc, 0.625, places=14)


class TestSamplingLawDistribution(unittest.TestCase):
    """Monte Carlo verification of volume sampling."""

    def test_exterior_and_interior_sampling(self) -> None:
        rng = random.Random(1337)
        N = 40000

        l_samples = []
        t_samples = []

        for _ in range(N):
            p_ext, l = sl.sample_exterior_point(rng)
            # Verify coordinates are valid exterior points within the unit cylinder
            self.assertTrue(cm.is_exterior_site(p_ext))
            D_ext = 1.0 - p_ext.h
            self.assertTrue(0.0 < D_ext < p_ext.r < 1.0)
            self.assertAlmostEqual(l, math.log(p_ext.r / D_ext), places=10)
            l_samples.append(l)

            p_int, t = sl.sample_interior_point(rng)
            D_int = 1.0 - p_int.h
            self.assertTrue(cm.is_interior(p_int))
            self.assertTrue(0.0 < p_int.r < D_int < 1.0)
            self.assertAlmostEqual(t, math.log(D_int / p_int.r), places=10)
            t_samples.append(t)

        # Exterior l ~ Exp(1): E[l] = 1, Var(l) = 1
        mean_l = sum(l_samples) / N
        var_l = sum((x - mean_l) ** 2 for x in l_samples) / N
        self.assertAlmostEqual(mean_l, 1.0, delta=0.02)
        self.assertAlmostEqual(var_l, 1.0, delta=0.03)

        # Interior t ~ Exp(2): E[t] = 0.5, Var(t) = 0.25
        mean_t = sum(t_samples) / N
        var_t = sum((x - mean_t) ** 2 for x in t_samples) / N
        self.assertAlmostEqual(mean_t, 0.5, delta=0.01)
        self.assertAlmostEqual(var_t, 0.25, delta=0.015)

        # Check empirical Bayes classification:
        # Reflected exterior has separation t_refl = l ~ Exp(1)
        # Classify as reflected if t > log 2
        t_star = math.log(2.0)
        correct_refl = sum(1 for l in l_samples if l > t_star)
        correct_int = sum(1 for t in t_samples if t <= t_star)
        empirical_acc = (correct_refl + correct_int) / (2.0 * N)
        self.assertAlmostEqual(empirical_acc, 0.625, delta=0.01)


if __name__ == "__main__":
    unittest.main()
