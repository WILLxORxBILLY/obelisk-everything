"""Checks of canon/measurement.md 3 to 5, 8, 9 and 10 against measurement_model.py.

The order and algebra statements and the category contracts are proved in
math/lean/Obelisk/Measurement.lean. This file checks them on concrete values and adds what
the Lean slice does not reach: exact volumes of example regions, concrete normalizers, and
an executable reading check. measurement_model.py states which of its features are modelling
choices and not statements of canon. These are finite checks. They are evidence, not proof.

Run from the repository root:

    PYTHONPATH=math/py /usr/bin/python3 -m unittest discover -s math/py/canon -v
"""

import math
import unittest
from fractions import Fraction as F

from obelisk_canon import measurement_model as mm
from obelisk_canon.measurement_model import (ABSENT, INOPERATIVE, MALFORMED_DOMAIN, MISSING_DATA,
                                             UNSIGNED, InvalidInputError, Reading, Region)

N = mm.rational_normalizer


class TestEnclosingRegionAndGap(unittest.TestCase):
    """measurement 3.1 to 3.6."""

    def test_3_3_volume_of_the_cone(self):
        self.assertEqual(mm.CONE.volume_over_pi(), F(1, 3))

    def test_3_2_and_3_4_the_cone_itself_is_admissible_with_gap_zero(self):
        self.assertEqual(mm.failed_requirements(mm.CONE), [])
        self.assertEqual(mm.gap_over_pi(mm.CONE), 0)            # a valid numerical zero

    def test_3_4_and_3_5_gap_is_the_volume_outside_the_cone_and_is_not_negative(self):
        regions = [mm.CONE, mm.ENVELOPE, mm.cylinder(2), mm.cylinder(F(5, 4)),
                   Region([(0, 1, F(3, 2), -1)]),               # r <= 3/2 - h
                   Region([(0, F(1, 2), 1, 0), (F(1, 2), 1, 1, -1)])]   # slab, then cone
        for s in regions:
            self.assertTrue(mm.is_enclosing_region(s))
            g = mm.gap_over_pi(s)
            self.assertGreaterEqual(g, 0)
            self.assertEqual(g, s.volume_over_pi() - mm.CONE.volume_over_pi())
        self.assertEqual(mm.gap_over_pi(mm.ENVELOPE), F(2, 3))  # the cell domain's volume
        self.assertEqual(mm.gap_over_pi(Region([(0, 1, F(3, 2), -1)])), F(3, 4))

    def test_3_5_item_2_gap_zero_does_not_mean_S_equals_C(self):
        with_point = Region([(0, 1, 1, -1)], points=[(2, 0)])   # C and the point (2, 0, 0)
        self.assertEqual(mm.failed_requirements(with_point), [])
        self.assertEqual(mm.gap_over_pi(with_point), 0)
        self.assertTrue(with_point.contains(2, 0))
        self.assertFalse(mm.CONE.contains(2, 0))                # so the two sets differ

    def test_3_6_no_outer_wall_and_no_upper_bound_of_two_thirds_pi(self):
        wide = mm.cylinder(2)                                   # reaches r = 2 > 1
        self.assertTrue(mm.is_enclosing_region(wide))
        self.assertEqual(mm.gap_over_pi(wide), 4 - F(1, 3))
        self.assertGreater(mm.gap_over_pi(wide), F(2, 3))
        for radius in (F(11, 10), 10, 1000):
            self.assertGreater(mm.gap_over_pi(mm.cylinder(radius)), F(2, 3))

    def test_3_2_item_1_a_region_that_does_not_contain_the_cone_is_not_admissible(self):
        for s in (mm.cylinder(F(1, 2)),                         # too narrow near the base
                  Region([(0, F(1, 2), 1, 0)]),                 # stops at h = 1/2
                  Region([(F(1, 4), 1, 1, 0)]),                 # starts at h = 1/4
                  Region([(0, 1, F(9, 10), -F(9, 10))])):       # a smaller cone
            self.assertIn(1, mm.failed_requirements(s))
            with self.assertRaises(InvalidInputError):
                mm.gap_over_pi(s)

    def test_3_2_item_2_a_region_outside_the_height_range_is_not_admissible(self):
        tall = Region([(0, F(3, 2), F(3, 2), -1)])              # the full dilation (3/2)·C
        below = Region([(F(-1, 4), 1, 1, 0)])
        point_above = Region([(0, 1, 1, -1)], points=[(0, 2)])
        for s in (tall, below, point_above):
            self.assertEqual(mm.failed_requirements(s), [2])
            with self.assertRaises(InvalidInputError):
                mm.gap_over_pi(s)

    def test_3_2_item_4_a_region_of_infinite_volume_is_not_admissible(self):
        unbounded = Region([(0, 1, math.inf, 0)])
        self.assertEqual(mm.failed_requirements(unbounded), [4])
        with self.assertRaises(InvalidInputError):
            mm.gap_over_pi(unbounded)

    def test_boundary_region_just_containing_the_cone(self):
        # Equal to the cone's radius at both ends of each piece: admissible, gap zero.
        split = Region([(0, F(1, 2), 1, -1), (F(1, 2), 1, 1, -1)])
        self.assertTrue(mm.is_enclosing_region(split))
        self.assertEqual(mm.gap_over_pi(split), 0)
        # Any amount inside the cone at one end: not admissible.
        short = Region([(0, 1, 1 - F(1, 10 ** 9), -1 + F(1, 10 ** 9))])
        self.assertIn(1, mm.failed_requirements(short))

    def test_malformed_region_descriptions_are_rejected(self):
        with self.assertRaises(InvalidInputError):
            Region([(1, 0, 1, 0)])                              # lo > hi
        with self.assertRaises(InvalidInputError):
            Region([(0, F(3, 4), 1, 0), (F(1, 2), 1, 1, 0)])    # overlapping heights


class TestL1AndL2Ext(unittest.TestCase):
    """measurement 4.1, 5.3."""

    def test_4_1_l1_is_zero_or_one(self):
        self.assertEqual(mm.check_l1(0), 0)
        self.assertEqual(mm.check_l1(1), 1)
        for bad in (2, -1, F(1, 2), 0.5, None, "1", True):
            with self.assertRaises(InvalidInputError):
                mm.check_l1(bad)

    def test_5_3_l2_ext_is_positive_exactly_when_l1_is_one(self):
        self.assertEqual(mm.check_l2_ext(0, 0), 0)                       # L1 = 0: L2_ext = 0
        for value in (F(1, 10 ** 12), F(1, 2), 1):                       # L1 = 1: positive
            self.assertEqual(mm.check_l2_ext(1, value), value)

    def test_5_3_inconsistent_or_out_of_range_values_are_invalid(self):
        for l1, l2 in ((0, F(1, 2)),        # positive while inoperative
                       (1, 0),              # zero while operative
                       (1, F(3, 2)),        # above 1
                       (1, F(-1, 10)),      # below 0
                       (1, float("nan")),
                       (1, None)):
            with self.assertRaises(InvalidInputError):
                mm.check_l2_ext(l1, l2)


class TestTemporalComparisons(unittest.TestCase):
    """measurement 8.1 to 8.6."""

    GAPS = [F(0), F(1, 10), F(2, 3), F(3, 4), F(11, 3)]

    def test_8_1_to_8_3_sign_relation(self):
        for g1 in self.GAPS:
            for g2 in self.GAPS:
                self.assertEqual(mm.forward_difference(g1, g2), g2 - g1)
                self.assertEqual(mm.d_g(g1, g2), g1 - g2)
                self.assertEqual(mm.d_g(g1, g2), -mm.forward_difference(g1, g2))

    def test_8_2_d_g_is_positive_exactly_when_the_gap_shrinks(self):
        for g1 in self.GAPS:
            for g2 in self.GAPS:
                self.assertEqual(mm.d_g(g1, g2) > 0, g2 < g1)
                self.assertEqual(mm.d_g(g1, g2) == 0, g2 == g1)

    def test_8_4_the_rational_normalizer_is_admissible(self):
        xs = [F(k, 7) for k in range(-70, 71)] + [F(10 ** 30), -F(10 ** 30)]
        xs.sort()
        values = [N(x) for x in xs]
        self.assertTrue(all(a < b for a, b in zip(values, values[1:])))   # strictly increasing
        self.assertEqual(N(0), 0)
        self.assertTrue(all(-1 < v < 1 for v in values))

    def test_8_5_the_bounds_are_not_reached_however_large_the_argument(self):
        for k in (1, 10, 100, 1000):
            x = F(10 ** k)
            self.assertLess(N(x), 1)
            self.assertGreater(N(-x), -1)
            self.assertEqual(1 - N(x), F(1, 1 + 10 ** k))

    def test_8_5_r_g_is_strictly_between_minus_one_and_one(self):
        for g1 in self.GAPS:
            for g2 in self.GAPS:
                r = mm.r_g(N, g1, g2)
                self.assertTrue(-1 < r < 1)
                self.assertEqual(r > 0, g2 < g1)          # sign follows D_G (from 8.4)
                self.assertEqual(r == 0, g1 == g2)

    def test_8_5_floating_point_tanh_reaches_one(self):
        # tanh is strictly increasing with values in (-1, 1) on the real line. In double
        # precision it returns exactly 1.0 for moderate arguments. That is a property of the
        # number format, not a counterexample to 8.5, and it is why exact rationals are
        # used for the checks above.
        self.assertEqual(math.tanh(20.0), 1.0)
        self.assertLess(math.tanh(5.0), 1.0)

    def test_8_5_last_sentence_a_normalizer_on_a_bounded_domain_can_reach_its_bound(self):
        # n(x) = x / M on [-M, M] only. It is not a normalizer in the sense of 8.4, which
        # needs all of the real line, and it does take the value 1.
        m = F(4)

        def bounded(x):
            if not -m <= x <= m:
                raise ValueError("defined on [-M, M] only")
            return F(x) / m

        self.assertEqual(bounded(m), 1)
        self.assertEqual(bounded(-m), -1)
        self.assertLess(bounded(m - F(1, 10 ** 9)), 1)
        with self.assertRaises(ValueError):
            bounded(m + 1)                                # no value beyond the domain

    def test_8_6_normalized_readings_need_not_add_across_windows(self):
        g0, g1, g2 = F(2), F(1), F(0)                     # the gap shrinks by 1, then by 1
        first, second, whole = mm.r_g(N, g0, g1), mm.r_g(N, g1, g2), mm.r_g(N, g0, g2)
        self.assertEqual((first, second, whole), (F(1, 2), F(1, 2), F(2, 3)))
        self.assertNotEqual(first + second, whole)
        # The comparison D_G itself does add.
        self.assertEqual(mm.d_g(g0, g1) + mm.d_g(g1, g2), mm.d_g(g0, g2))


class TestProduct(unittest.TestCase):
    """measurement 9.2 to 9.4."""

    def test_9_3_with_l3_geom_the_product_is_between_zero_and_the_gap(self):
        for l2 in (F(0), F(1, 10 ** 9), F(1, 2), F(1)):
            for g in (F(0), F(1, 10), F(2, 3), F(11, 3)):
                v = mm.v_product(l2, g)
                self.assertTrue(0 <= v <= g)

    def test_9_3_the_product_does_not_indicate_contraction(self):
        l2 = F(1, 2)
        large, small = F(3, 4), F(1, 10)
        self.assertGreater(mm.d_g(large, small), 0)       # the gap shrinks: D_G > 0
        self.assertLess(mm.d_g(small, large), 0)          # the gap grows: D_G < 0
        for g in (large, small):                          # the product is >= 0 either way
            self.assertGreaterEqual(mm.v_product(l2, g), 0)

    def test_9_4_the_product_is_not_one_to_one(self):
        self.assertEqual(mm.v_product(F(1, 2), F(1, 3)), mm.v_product(F(1, 3), F(1, 2)))
        self.assertEqual(mm.v_product(F(1, 2), F(1, 3)), mm.v_product(F(1, 4), F(2, 3)))
        self.assertNotEqual((F(1, 2), F(1, 3)), (F(1, 4), F(2, 3)))
        self.assertEqual(mm.v_product(F(0), F(5)), mm.v_product(F(1), F(0)))   # two zeros


class TestTwoEndpointReading(unittest.TestCase):
    """measurement 4.4, 8.7, 10.2 to 10.8, for the candidate R_G."""

    GAPS = {0: F(3, 4), 1: F(1, 2), 2: F(1, 2), 3: F(1, 10)}
    ALL_ON = {0: 1, 1: 1, 2: 1, 3: 1}

    def read(self, t_early=0, t_late=3, a_supplied=True, gaps=None, l1=None, normalizer=N,
             requires_operativity=True):
        return mm.evaluate_r_g(a_supplied, t_early, t_late,
                               self.GAPS if gaps is None else gaps,
                               self.ALL_ON if l1 is None else l1,
                               normalizer, requires_operativity)

    def test_a_valid_reading(self):
        r = self.read()
        self.assertTrue(r.evaluable)
        self.assertEqual(r.reasons, frozenset())
        self.assertEqual(r.value, N(F(3, 4) - F(1, 10)))
        self.assertGreater(r.value, 0)                    # the gap shrank

    def test_10_7_a_valid_numerical_zero(self):
        r = self.read(t_early=1, t_late=2)                # G(1) = G(2)
        self.assertTrue(r.evaluable)
        self.assertEqual(r.value, 0)
        self.assertEqual(r.reasons, frozenset())

    def test_10_2_item_1_and_10_5_moments_must_satisfy_early_before_late(self):
        same = self.read(t_early=2, t_late=2)             # t' = t
        reversed_ = self.read(t_early=3, t_late=0)        # t' > t
        for r in (same, reversed_):
            self.assertFalse(r.evaluable)
            self.assertIsNone(r.value)
            self.assertEqual(r.reasons, frozenset([MALFORMED_DOMAIN]))
        # A malformed domain is kept apart from unavailable data.
        self.assertNotIn(MISSING_DATA, same.reasons)

    def test_10_5_and_10_6_missing_endpoint_values(self):
        for missing in (0, 3):
            gaps = {t: g for t, g in self.GAPS.items() if t != missing}
            r = self.read(gaps=gaps)
            self.assertEqual(r.reasons, frozenset([MISSING_DATA, UNSIGNED]))
            self.assertIsNone(r.value)                    # Unsigned is not numerical zero
        r = self.read(gaps={})
        self.assertEqual(r.reasons, frozenset([MISSING_DATA, UNSIGNED]))
        self.assertNotIn(MALFORMED_DOMAIN, r.reasons)

    def test_10_5_missing_additional_quantity(self):
        r = self.read(normalizer=None)                    # the normalizer n is required
        self.assertEqual(r.reasons, frozenset([MISSING_DATA]))
        self.assertNotIn(UNSIGNED, r.reasons)             # the endpoint values are there

    def test_10_3_absent_is_not_inoperative(self):
        absent = self.read(a_supplied=False)
        self.assertEqual(absent.reasons, frozenset([ABSENT]))
        off = self.read(l1={0: 1, 1: 0, 2: 1, 3: 1})
        self.assertEqual(off.reasons, frozenset([INOPERATIVE]))
        # With A absent, an L1 record of zeros does not make the reading Inoperative.
        both = self.read(a_supplied=False, l1={0: 0, 1: 0, 2: 0, 3: 0})
        self.assertEqual(both.reasons, frozenset([ABSENT]))

    def test_4_4_and_10_4_the_earlier_endpoint_is_inside_the_validity_check(self):
        at_early = self.read(l1={0: 0, 1: 1, 2: 1, 3: 1})     # L1 = 0 at t' only
        self.assertEqual(at_early.reasons, frozenset([INOPERATIVE]))
        self.assertIsNone(at_early.value)

    def test_10_4_failure_anywhere_in_the_closed_span(self):
        for moment in (0, 1, 2, 3):
            l1 = dict(self.ALL_ON)
            l1[moment] = 0
            self.assertEqual(self.read(l1=l1).reasons, frozenset([INOPERATIVE]))

    def test_10_4_failure_outside_the_closed_span_does_not_matter(self):
        l1 = {-1: 0, 0: 1, 1: 1, 2: 1, 3: 1, 4: 0}            # off before t' and after t
        r = self.read(l1=l1)
        self.assertTrue(r.evaluable)
        r = self.read(t_early=1, t_late=2, l1={0: 0, 1: 1, 2: 1, 3: 0})
        self.assertTrue(r.evaluable)
        self.assertEqual(r.value, 0)

    def test_10_4_inoperative_is_not_a_reading_of_zero(self):
        # Equal endpoint gaps, so the difference is numerically zero, and L1 = 0 inside.
        r = self.read(t_early=1, t_late=2, l1={0: 1, 1: 0, 2: 1, 3: 1})
        self.assertIsNone(r.value)
        self.assertEqual(r.reasons, frozenset([INOPERATIVE]))

    def test_10_2_item_4_operativity_is_checked_only_when_the_reading_requires_it(self):
        l1 = {0: 0, 1: 0, 2: 0, 3: 0}
        self.assertEqual(self.read(l1=l1).reasons, frozenset([INOPERATIVE]))
        self.assertTrue(self.read(l1=l1, requires_operativity=False).evaluable)

    def test_10_5_missing_operativity_record_at_an_endpoint(self):
        r = self.read(l1={1: 1, 2: 1, 3: 1})                  # nothing recorded at t' = 0
        self.assertEqual(r.reasons, frozenset([MISSING_DATA]))

    def test_10_8_every_reason_is_reported_and_none_is_ranked(self):
        r = mm.evaluate_r_g(False, 3, 3, {}, {}, None)
        self.assertEqual(r.reasons, frozenset([ABSENT, MALFORMED_DOMAIN, MISSING_DATA,
                                               UNSIGNED]))
        r = self.read(gaps={0: F(1)}, l1={0: 1, 1: 0, 2: 1, 3: 1})
        self.assertEqual(r.reasons, frozenset([INOPERATIVE, MISSING_DATA, UNSIGNED]))
        r = self.read(t_early=3, t_late=0, gaps={})
        self.assertEqual(r.reasons, frozenset([MALFORMED_DOMAIN, MISSING_DATA, UNSIGNED]))

    def test_10_8_no_value_is_invented_when_a_reason_applies(self):
        for r in (self.read(a_supplied=False), self.read(t_early=2, t_late=1),
                  self.read(gaps={}), self.read(l1={0: 0, 1: 1, 2: 1, 3: 1})):
            self.assertIsNone(r.value)
            self.assertTrue(r.reasons)
        with self.assertRaises(AssertionError):
            Reading(None, ())                                 # neither a value nor a reason
        with self.assertRaises(AssertionError):
            Reading(F(0), [ABSENT])                           # both

    def test_moments_need_only_an_order(self):
        # Rational moments work the same way. Canon fixes an order, not a clock (state 1.1).
        gaps = {F(1, 3): F(3, 4), F(1, 2): F(1, 10)}
        l1 = {F(1, 3): 1, F(2, 5): 1, F(1, 2): 1}
        r = mm.evaluate_r_g(True, F(1, 3), F(1, 2), gaps, l1, N)
        self.assertEqual(r.value, N(F(3, 4) - F(1, 10)))
        l1[F(2, 5)] = 0                                       # strictly between t' and t
        r = mm.evaluate_r_g(True, F(1, 3), F(1, 2), gaps, l1, N)
        self.assertEqual(r.reasons, frozenset([INOPERATIVE]))

    def test_invalid_inputs_are_rejected_not_classified(self):
        with self.assertRaises(InvalidInputError):            # moments with no order
            mm.evaluate_r_g(True, "early", 3, self.GAPS, self.ALL_ON, N)
        with self.assertRaises(InvalidInputError):            # L1 outside {0, 1}
            self.read(l1={0: 1, 1: 2, 2: 1, 3: 1})
        with self.assertRaises(InvalidInputError):
            self.read(l1={0: 1, 1: F(1, 2), 2: 1, 3: 1})


class TestInstantaneousReading(unittest.TestCase):
    """measurement 4.4, 6.2, 9.2, 10.1: a single instance, no window."""

    def test_10_1_an_instantaneous_quantity_needs_no_window(self):
        g = mm.gap_over_pi(mm.ENVELOPE)                       # L3_geom = G at one instance
        r = mm.evaluate_instant(True, g, l1_now=1, requires_operativity=True)
        self.assertEqual(r.value, F(2, 3))

    def test_absent_and_missing(self):
        self.assertEqual(mm.evaluate_instant(False, F(1), 1, True).reasons,
                         frozenset([ABSENT]))
        self.assertEqual(mm.evaluate_instant(True, None, 1, True).reasons,
                         frozenset([MISSING_DATA]))           # for example, no drawing rule
        self.assertEqual(mm.evaluate_instant(False, None, 1, True).reasons,
                         frozenset([ABSENT, MISSING_DATA]))

    def test_a_valid_zero_at_one_instance(self):
        r = mm.evaluate_instant(True, mm.gap_over_pi(mm.CONE), 1, True)
        self.assertEqual(r.value, 0)
        self.assertEqual(r.reasons, frozenset())

    def test_open_point_v_product_at_l1_zero(self):
        # With L1 = 0 the candidate L2_ext is 0, so V_product = L2_ext × G is numerically 0.
        # Whether that is a valid zero or an Inoperative reading depends on whether the
        # candidate requires operativity, which canon leaves to the candidate (10.2 item 4).
        # Both outcomes are shown. Neither is asserted to be the canonical one.
        l1 = 0
        l2 = mm.check_l2_ext(l1, 0)
        v = mm.v_product(l2, mm.gap_over_pi(mm.ENVELOPE))
        self.assertEqual(v, 0)
        if_required = mm.evaluate_instant(True, v, l1, requires_operativity=True)
        if_not_required = mm.evaluate_instant(True, v, l1, requires_operativity=False)
        self.assertEqual(if_required.reasons, frozenset([INOPERATIVE]))
        self.assertIsNone(if_required.value)
        self.assertEqual(if_not_required.value, 0)

    def test_invalid_l1(self):
        with self.assertRaises(InvalidInputError):
            mm.evaluate_instant(True, F(1), 2, True)


if __name__ == "__main__":
    unittest.main()
