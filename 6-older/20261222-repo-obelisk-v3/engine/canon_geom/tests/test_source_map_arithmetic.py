"""Arithmetic checks of selected entries of SOURCE_MAP.md. RESEARCH, NOT CANON.

Nothing in this file supports, extends or amends a canonical statement. Every check sits
inside the model its source declares, and the classification printed with each test is the
research classification that SOURCE_MAP.md section 2 gives it.

Scope. Only entries whose model and numbers are stated in full inside SOURCE_MAP.md are
checked, so that no external source file is read:

* Section 5, correction A6, points 1 to 3.
* Section 4, claim 31: the mixed-mask identity for K_ij.
* Section 4, claim 42: the setting counts.

Not checked here, because SOURCE_MAP.md gives the result without its full inputs: n = 429
(claim 12), Q = 71, m_d = 398, m_I = 532 (claim 15), 262,144 (claim 22), 441,092,575
(claim 34) and kappa_2 = 0.192745 (claim 41).

Two canonical facts are used as fixed inputs and are not re-derived here: vol(C) = pi/3
(canon/measurement.md 3.3) and the requirement that an enclosing region lie within
0 <= h <= 1 (canon/measurement.md 3.2, item 2).

Run from the repository root:

    /usr/bin/python3 -m unittest discover -s math/py/research -v
"""

import math
import random
import unittest
from fractions import Fraction as F

VOL_CONE_OVER_PI = F(1, 3)       # canon/measurement.md 3.3


def integrate_poly(coeffs, lo, hi):
    """Exact integral over [lo, hi] of sum(coeffs[k] * h**k)."""
    return sum(F(c) / (k + 1) * (F(hi) ** (k + 1) - F(lo) ** (k + 1))
               for k, c in enumerate(coeffs))


def solid_of_revolution_over_pi(radius_coeffs, lo, hi):
    """Volume / pi of {lo <= h <= hi, 0 <= r <= radius(h)}, radius a polynomial in h."""
    sq = [F(0)] * (2 * len(radius_coeffs) - 1)
    for i, x in enumerate(radius_coeffs):
        for j, y in enumerate(radius_coeffs):
            sq[i + j] += F(x) * F(y)
    return integrate_poly(sq, lo, hi)


class TestA6Point1FullVersusTruncatedDilation(unittest.TestCase):
    """SOURCE_MAP section 5, A6 point 1. Standing of A6 there: "Mixed"."""

    @staticmethod
    def full_dilation_gap(c):
        # (1 + c)C about the base centre: 0 <= h <= 1 + c, r <= (1 + c) - h.
        return solid_of_revolution_over_pi([1 + c, -1], 0, 1 + c) - VOL_CONE_OVER_PI

    @staticmethod
    def truncated_dilation_gap(c):
        # The same region cut off at h = 1: 0 <= h <= 1, r <= (1 + c) - h.
        return solid_of_revolution_over_pi([1 + c, -1], 0, 1) - VOL_CONE_OVER_PI

    def test_closed_forms(self):
        for c in (F(1, 10), F(1, 2), F(1), F(7, 3)):
            self.assertEqual(self.full_dilation_gap(c), c + c ** 2 + c ** 3 / 3)
            self.assertEqual(self.truncated_dilation_gap(c), c + c ** 2)

    def test_values_at_c_one_half(self):
        c = F(1, 2)
        self.assertEqual(self.full_dilation_gap(c), F(19, 24))
        self.assertEqual(round(float(self.full_dilation_gap(c)), 4), 0.7917)
        self.assertEqual(self.truncated_dilation_gap(c), F(3, 4))

    def test_full_dilation_leaves_the_canonical_height_range(self):
        # It reaches h = 1 + c > 1, so it is not an admissible S (measurement 3.2, item 2).
        for c in (F(1, 10), F(1, 2)):
            above = solid_of_revolution_over_pi([1 + c, -1], 1, 1 + c)   # part with h > 1
            self.assertGreater(above, 0)
            self.assertEqual(above, c ** 3 / 3)
            self.assertEqual(self.full_dilation_gap(c) - self.truncated_dilation_gap(c), above)

    def test_c_zero_is_the_boundary_case_with_zero_gap(self):
        self.assertEqual(self.full_dilation_gap(F(0)), 0)
        self.assertEqual(self.truncated_dilation_gap(F(0)), 0)

    def test_a_radial_only_scaling_is_a_different_region(self):
        # Reading "horizontal dilation" as r <= (1 + c)(1 - h) gives (2c + c²)/3, which is
        # not the reported value. The reading used above is the one that reproduces it.
        c = F(1, 2)
        radial = solid_of_revolution_over_pi([1 + c, -(1 + c)], 0, 1) - VOL_CONE_OVER_PI
        self.assertEqual(radial, (2 * c + c ** 2) / 3)
        self.assertNotEqual(radial, F(3, 4))


class TestA6Point2ScaledConeVersusShell(unittest.TestCase):
    """SOURCE_MAP section 5, A6 point 2. Standing of A6 there: "Mixed"."""

    @staticmethod
    def a(g):
        return (1 + 3 * g / math.pi) ** (1 / 3)

    def test_scale_factor_at_g_0_3(self):
        self.assertEqual(round(self.a(0.3), 4), 1.0876)

    def test_scaled_cone_has_gap_g(self):
        for g in (0.01, 0.3, 2.0):
            gap = (self.a(g) ** 3 - 1) * math.pi / 3
            self.assertAlmostEqual(gap, g, places=12)

    def test_scaled_cone_is_not_admissible_whenever_g_is_positive(self):
        # a(c)C reaches height a(c). Admissibility needs heights within [0, 1].
        for g in (1e-9, 0.01, 0.3, 2.0):
            self.assertGreater(self.a(g), 1)
        self.assertEqual(self.a(0.0), 1.0)       # boundary case g = 0: a = 1, S = C

    def test_shell_has_gap_g(self):
        # C ∪ {1 <= r <= R, 0 <= h <= 1} with R = sqrt(1 + g/pi). Its heights are within
        # [0, 1] by construction, so it meets measurement 3.2 item 2.
        for g in (0.01, 0.3, 2.0):
            R = math.sqrt(1 + g / math.pi)
            height = 1
            self.assertAlmostEqual(math.pi * (R ** 2 - 1) * height, g, places=12)

    def test_shell_meets_the_cone_only_on_the_base_rim(self):
        # A point in both has r >= 1 and r <= 1 - h with h >= 0, which forces r = 1, h = 0.
        steps = [F(k, 16) for k in range(0, 33)]
        common = [(r, h) for r in steps for h in steps
                  if 0 <= h <= 1 and r >= 1 and r <= 1 - h]
        self.assertEqual(common, [(F(1), F(0))])

    def test_negative_g_is_not_a_gap(self):
        # A gap is a volume and is never negative (measurement 3.5). g < 0 is an invalid
        # input for both constructions, not a boundary case.
        g = -0.3
        self.assertLess(self.a(g), 1)                    # a(c)C would not contain C
        self.assertLess(1 + g / math.pi, 1)              # shell outer radius below 1


class TestA6Point3SignConvention(unittest.TestCase):
    """SOURCE_MAP section 5, A6 point 3. One sentence of S1 §A6 is classed Disputed."""

    def test_union_rule_value(self):
        value = F(1, 10) - F(1, 1000) / 3
        self.assertEqual(value, F(299, 3000))
        self.assertEqual(round(float(value), 4), 0.0997)

    def test_dilation_rule_values(self):
        self.assertEqual(F(1, 2) + F(1, 2) ** 2, F(3, 4))        # 0.75π at c = 0.5
        self.assertEqual(F(1, 10) + F(1, 10) ** 2, F(11, 100))   # 0.11π at c = 0.1

    def test_the_two_rules_give_opposite_signs_under_either_convention(self):
        # Gaps in units of π. X is the earlier configuration, Y the later one.
        dilation = (F(3, 4), F(11, 100))
        for eps in (F(1, 10 ** 3), F(1, 10 ** 9)):
            union = (eps, F(299, 3000))
            for g_x, g_y in (dilation, union):
                d_g = g_x - g_y              # measurement 8.2, the convention S4 states
                delta_g = g_y - g_x          # measurement 8.1, the forward difference
                self.assertEqual(d_g, -delta_g)                  # measurement 8.3
            self.assertGreater(dilation[0] - dilation[1], 0)     # D_G > 0 for dilation
            self.assertLess(union[0] - union[1], 0)              # D_G < 0 for union
            self.assertLess(dilation[1] - dilation[0], 0)        # ΔG < 0 for dilation
            self.assertGreater(union[1] - union[0], 0)           # ΔG > 0 for union

    def test_small_epsilon_is_needed_for_the_union_sign(self):
        # D_G = eps - 299/3000 for the union rule. It is negative only for eps below
        # 299/3000, zero at that value and positive above it.
        def d_g(g_x, g_y):
            return g_x - g_y

        g_y = F(299, 3000)
        self.assertLess(d_g(g_y - F(1, 10 ** 6), g_y), 0)
        self.assertEqual(d_g(g_y, g_y), 0)
        self.assertGreater(d_g(F(1, 2), g_y), 0)


class TestClaim31MixedMaskIdentity(unittest.TestCase):
    """SOURCE_MAP section 4, claim 31. Class: Conditional.

    Model, as stated there: v(g) = -aᵀg + gᵀKg. Masks: g = h·e_i, h·e_j and h·(e_i + e_j).
    Claim: K_ij = (v_ij - v_i - v_j) / (2h²).
    """

    @staticmethod
    def v(a, K, g):
        n = len(g)
        linear = sum(a[i] * g[i] for i in range(n))
        quadratic = sum(g[i] * K[i][j] * g[j] for i in range(n) for j in range(n))
        return -linear + quadratic

    @staticmethod
    def mask(n, h, *on):
        return [h if k in on else F(0) for k in range(n)]

    def reconstruct(self, a, K, i, j, h):
        n = len(a)
        v_i = self.v(a, K, self.mask(n, h, i))
        v_j = self.v(a, K, self.mask(n, h, j))
        v_ij = self.v(a, K, self.mask(n, h, i, j))
        return (v_ij - v_i - v_j) / (2 * h ** 2)

    def random_instance(self, rng, n, symmetric):
        a = [F(rng.randint(0, 40), 7) for _ in range(n)]
        K = [[F(rng.randint(0, 40), 9) for _ in range(n)] for _ in range(n)]
        if symmetric:
            for i in range(n):
                for j in range(i):
                    K[i][j] = K[j][i]
        return a, K

    def test_identity_recovers_K_ij_exactly_for_symmetric_K(self):
        rng = random.Random(31)
        for _ in range(25):
            a, K = self.random_instance(rng, 5, symmetric=True)
            for h in (F(1), F(1, 5), F(3, 7)):
                for i in range(5):
                    for j in range(5):
                        if i != j:
                            self.assertEqual(self.reconstruct(a, K, i, j, h), K[i][j])

    def test_result_does_not_depend_on_the_linear_term_or_on_h(self):
        rng = random.Random(32)
        a, K = self.random_instance(rng, 4, symmetric=True)
        zero = [F(0)] * 4
        for h in (F(1), F(1, 100)):
            self.assertEqual(self.reconstruct(a, K, 0, 3, h), self.reconstruct(zero, K, 0, 3, h))

    def test_only_the_symmetric_part_of_K_is_recovered(self):
        # A quadratic form sees K only through (K + Kᵀ)/2.
        rng = random.Random(33)
        a, K = self.random_instance(rng, 4, symmetric=False)
        self.assertNotEqual(K[1][2], K[2][1])
        self.assertEqual(self.reconstruct(a, K, 1, 2, F(1, 3)), (K[1][2] + K[2][1]) / 2)

    def test_h_equal_one_is_a_boundary_case_and_h_zero_is_invalid(self):
        rng = random.Random(34)
        a, K = self.random_instance(rng, 3, symmetric=True)
        self.assertEqual(self.reconstruct(a, K, 0, 1, F(1)), K[0][1])     # full strength
        with self.assertRaises(ZeroDivisionError):                        # no attenuation
            self.reconstruct(a, K, 0, 1, F(0))

    def test_the_formula_is_for_two_different_bins(self):
        # With i = j the three masks coincide and the expression is not K_ii.
        rng = random.Random(35)
        a, K = self.random_instance(rng, 3, symmetric=True)
        h = F(1, 2)
        value = self.reconstruct(a, K, 0, 0, h)
        self.assertEqual(value, a[0] / (2 * h) - K[0][0] / 2)
        self.assertNotEqual(value, K[0][0])


class TestClaim42SettingCounts(unittest.TestCase):
    """SOURCE_MAP section 4, claim 42. Class: Derived.

    Claim: s sectors of r radial bins need M = s·r(r+1)/2 settings, against n(n+1)/2 for
    dense support, and a generic network with the same block support has the same count.

    Reading used here, which SOURCE_MAP.md does not spell out: a setting is one single-bin
    mask or one two-bin mask on an allowed pair (the masks claim 31 needs), and n = s·r is
    the total number of bins.
    """

    @staticmethod
    def count_settings(blocks):
        """Count single-bin masks and within-block pair masks by enumeration."""
        singles = sum(len(b) for b in blocks)
        pairs = sum(1 for b in blocks for x in b for y in b if x < y)
        return singles + pairs

    @staticmethod
    def sector_blocks(s, r):
        return [[(sector, k) for k in range(r)] for sector in range(s)]

    def test_sector_count(self):
        for s in range(1, 7):
            for r in range(1, 9):
                self.assertEqual(self.count_settings(self.sector_blocks(s, r)),
                                 s * r * (r + 1) // 2)

    def test_dense_count(self):
        for n in range(1, 40):
            dense = [[k for k in range(n)]]
            self.assertEqual(self.count_settings(dense), n * (n + 1) // 2)

    def test_sector_support_needs_fewer_settings_than_dense_support(self):
        for s in range(2, 7):
            for r in range(1, 9):
                n = s * r
                self.assertLess(s * r * (r + 1) // 2, n * (n + 1) // 2)

    def test_boundary_cases(self):
        self.assertEqual(self.count_settings(self.sector_blocks(1, 5)), 5 * 6 // 2)  # s = 1
        self.assertEqual(self.count_settings(self.sector_blocks(4, 1)), 4)           # r = 1
        self.assertEqual(self.count_settings([]), 0)                                 # no bins

    def test_a_generic_network_with_the_same_block_support_has_the_same_count(self):
        # The count uses block sizes only. Labels with no geometric meaning give the same.
        rng = random.Random(42)
        s, r = 5, 4
        labels = list(range(1000, 1000 + s * r))
        rng.shuffle(labels)
        generic = [labels[k * r:(k + 1) * r] for k in range(s)]
        self.assertEqual(self.count_settings(generic),
                         self.count_settings(self.sector_blocks(s, r)))


if __name__ == "__main__":
    unittest.main()
