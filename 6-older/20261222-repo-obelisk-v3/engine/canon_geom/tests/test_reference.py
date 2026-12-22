"""Checks of canon/reference.md 3.1, 3.4 to 3.7 and the example in 4.2.

The algebra and order of the contraction T_c are proved in
math/lean/Obelisk/Contraction.lean. This file repeats them with exact rationals and adds
what Lean core cannot state: everything about the logarithmic scale s. The checks of s use
floating point with stated tolerances. These are finite numerical checks. They are
evidence, not proof.

Run from the repository root:

    PYTHONPATH=math/py /usr/bin/python3 -m unittest discover -s math/py/canon -v
"""

import math
import unittest
from fractions import Fraction as F

from obelisk_canon import canon_model as cm
from obelisk_canon import scale_model as sm
from obelisk_canon.canon_model import OutOfDomainError, Point
from obelisk_canon.scale_model import InvalidParameterError

STEP = F(1, 8)
VALUES = cm.frange(0, 1, STEP)
GRID = [Point(r, t, h) for r in VALUES for h in VALUES for t in (0, 2.5)]
CONE = [p for p in GRID if cm.in_cone(p)]
CELLS = [p for p in GRID if cm.is_cell(p)]
APEX = Point(0, 0, 1)
FACTORS = [F(1, 8), F(1, 3), F(1, 2), F(7, 8), F(1)]
HEIGHTS_BELOW_ONE = cm.frange(0, F(15, 16), F(1, 16))


class TestHeight(unittest.TestCase):
    """reference 3.1."""

    def test_height_differences_are_lengths_on_the_centerline(self):
        for h1 in VALUES:
            for h2 in VALUES:
                self.assertAlmostEqual(cm.distance(Point(0, 0, h1), Point(0, 0, h2)),
                                       float(abs(h2 - h1)), places=12)
        self.assertAlmostEqual(cm.distance(Point(0, 0, 0), APEX), 1.0, places=12)
        self.assertAlmostEqual(cm.distance(Point(0, 0, 0), Point(1, 0, 0)), 1.0, places=12)


class TestScaleCoordinate(unittest.TestCase):
    """reference 3.4, 3.6 item 4, 3.7."""

    def test_3_4_definition_and_inverse_forms(self):
        for h in HEIGHTS_BELOW_ONE:
            s = sm.s(h)
            self.assertAlmostEqual(math.exp(-s), float(cm.D(h)), places=12)     # D = e^-s
            self.assertAlmostEqual(1 - math.exp(-s), float(h), places=12)       # h = 1 - e^-s
            self.assertAlmostEqual(s, -math.log1p(-float(h)), places=12)

    def test_3_4_another_base_multiplies_s_by_a_constant(self):
        for h in HEIGHTS_BELOW_ONE[1:]:
            s_base_2 = -math.log2(1 - h)
            self.assertAlmostEqual(s_base_2 / sm.s(h), 1 / math.log(2), places=12)

    def test_3_6_item_4_and_3_7_s_is_zero_at_the_base(self):
        self.assertEqual(sm.s(0), 0.0)
        self.assertEqual(cm.D(0), 1)

    def test_3_6_item_4_s_is_strictly_increasing(self):
        values = [sm.s(h) for h in cm.frange(0, F(999, 1000), F(1, 1000))]
        self.assertTrue(all(x < y for x, y in zip(values, values[1:])))

    def test_3_6_item_4_and_3_7_s_grows_without_bound_towards_the_apex(self):
        previous = 0.0
        for k in range(1, 301):
            h = 1 - F(1, 10 ** k)
            s = sm.s(h)
            self.assertAlmostEqual(s, k * math.log(10), places=9)
            self.assertGreater(s, previous)
            self.assertTrue(math.isfinite(s))          # finite at every height below 1
            previous = s
        self.assertGreater(previous, 690)

    def test_3_4_and_3_7_s_is_not_defined_at_or_above_the_apex_or_below_the_base(self):
        for h in (1, F(9, 8), F(-1, 8), 2):
            with self.assertRaises(OutOfDomainError):
                sm.s(h)

    def test_3_7_s_depends_on_height_alone(self):
        for p in GRID:
            if cm.is_cell(p) or (cm.in_cone(p) and not cm.is_apex(p)):
                self.assertTrue(math.isfinite(sm.s(p.h)))
        with self.assertRaises(OutOfDomainError):
            sm.s(APEX.h)                               # the apex point is at no finite s


class TestContraction(unittest.TestCase):
    """reference 3.5, 3.6 items 1, 2, 3 and 5."""

    def test_3_5_it_is_the_euclidean_scaling_by_c_about_the_apex(self):
        pts = [Point(F(1, 2), 0, F(1, 4)), Point(F(3, 4), 2.5, F(1, 2)), Point(1, 1.0, 0),
               Point(0, 0, F(1, 2)), Point(F(5, 4), 4.0, F(3, 4))]
        for c in FACTORS:
            for p in pts:
                self.assertAlmostEqual(cm.distance(sm.contract(c, p), APEX),
                                       float(c) * cm.distance(p, APEX), places=12)
                for q in pts:
                    self.assertAlmostEqual(
                        cm.distance(sm.contract(c, p), sm.contract(c, q)),
                        float(c) * cm.distance(p, q), places=12)

    def test_3_6_item_1_fixes_the_apex(self):
        for c in FACTORS:
            for theta in (0, 1.0, 6.0):
                image = sm.contract(c, Point(0, theta, 1))
                self.assertTrue(cm.is_apex(image))

    def test_3_6_item_1_maps_the_cone_into_the_part_with_h_at_least_one_minus_c(self):
        for c in FACTORS:
            for p in CONE:
                q = sm.contract(c, p)
                self.assertTrue(cm.in_cone(q))
                self.assertGreaterEqual(q.h, 1 - c)

    def test_3_6_item_1_onto_that_part(self):
        for c in FACTORS:
            for q in CONE:
                if q.h >= 1 - c:
                    source = Point(q.r / c, q.theta, 1 - (1 - q.h) / c)
                    self.assertTrue(cm.in_cone(source))
                    self.assertEqual(sm.contract(c, source), q)
        # A point of C below height 1 - c is not an image of a point of C.
        c = F(1, 2)
        low = Point(F(1, 4), 0, F(1, 4))
        self.assertTrue(cm.in_cone(low))
        self.assertFalse(cm.in_cone(Point(low.r / c, 0, 1 - (1 - low.h) / c)))

    def test_3_6_item_1_the_base_goes_to_height_one_minus_c(self):
        for c in FACTORS:
            for r in VALUES:
                self.assertEqual(sm.contract(c, Point(r, 0, 0)).h, 1 - c)

    def test_3_6_item_2_depth_is_multiplied_by_c_and_s_is_shifted(self):
        for c in FACTORS:
            for h in HEIGHTS_BELOW_ONE:
                h2 = sm.contract(c, Point(0, 0, h)).h
                self.assertLess(h2, 1)
                self.assertEqual(cm.D(h2), c * cm.D(h))                 # exact
                self.assertAlmostEqual(sm.s(h2), sm.s(h) - math.log(c), places=12)
            self.assertGreaterEqual(-math.log(c), 0)                    # the shift is >= 0

    def test_3_6_item_3_composition_and_additive_shifts(self):
        for c in FACTORS:
            for c2 in FACTORS:
                for p in (Point(F(3, 4), 0, F(1, 2)), Point(0, 0, 0), Point(F(5, 4), 1.0, F(1, 8))):
                    self.assertEqual(sm.contract(c, sm.contract(c2, p)),
                                     sm.contract(c * c2, p))
                self.assertAlmostEqual(-math.log(c * c2), -math.log(c) - math.log(c2),
                                       places=12)

    def test_3_6_item_5_cells(self):
        for c in FACTORS:
            for p in CELLS:
                q = sm.contract(c, p)
                self.assertTrue(cm.is_cell(q))
                self.assertTrue(1 - c <= q.h < 1)
                self.assertTrue(1 - q.h <= q.r <= c)
                self.assertEqual(cm.departure(q), c * cm.departure(p))

    def test_3_6_item_5_proper_subregion_for_c_below_one(self):
        for c in FACTORS[:-1]:
            images = {sm.contract(c, p) for p in CELLS}
            outer_cells = [p for p in CELLS if p.r == 1]
            self.assertTrue(outer_cells)
            for p in outer_cells:
                self.assertNotIn(p, images)
            self.assertTrue(all(q.r <= c < 1 for q in images))

    def test_c_equal_one_is_the_identity_with_zero_shift(self):
        for p in GRID:
            self.assertEqual(sm.contract(1, p), p)
        self.assertEqual(-math.log(1), 0.0)

    def test_small_c_collapses_towards_the_apex_without_reaching_it(self):
        p = Point(1, 0, 0)
        for k in range(1, 13):
            c = F(1, 10 ** k)
            q = sm.contract(c, p)
            self.assertTrue(cm.is_cell(q))
            self.assertFalse(cm.is_apex(q))
            self.assertAlmostEqual(cm.distance(q, APEX), float(c) * 2 ** 0.5, places=12)

    def test_centerline_points_stay_on_the_centerline(self):
        for c in FACTORS:
            for h in VALUES:
                self.assertTrue(cm.on_centerline(sm.contract(c, Point(0, 0, h))))

    def test_invalid_factors(self):
        for bad in (0, F(-1, 3), F(3, 2), float("inf"), float("nan"), None, "c", False):
            with self.assertRaises(InvalidParameterError):
                sm.contract(bad, APEX)
            with self.assertRaises(InvalidParameterError):
                sm.check_factor(bad)
        self.assertEqual(sm.check_factor(1), 1)                # the boundary c = 1 is valid
        self.assertEqual(sm.check_factor(F(1, 10 ** 30)), F(1, 10 ** 30))


class TestMarginalsDoNotDetermineTheJointLaw(unittest.TestCase):
    """reference 4.2, the example in its basis line."""

    INDEPENDENT = {(x, y): F(1, 4) for x in (0, 1) for y in (0, 1)}
    ALWAYS_EQUAL = {(0, 0): F(1, 2), (1, 1): F(1, 2), (0, 1): F(0), (1, 0): F(0)}

    @staticmethod
    def marginals(joint):
        first = {x: sum(p for (a, _), p in joint.items() if a == x) for x in (0, 1)}
        second = {y: sum(p for (_, b), p in joint.items() if b == y) for y in (0, 1)}
        return first, second

    def test_both_are_probability_laws(self):
        for joint in (self.INDEPENDENT, self.ALWAYS_EQUAL):
            self.assertEqual(sum(joint.values()), 1)
            self.assertTrue(all(p >= 0 for p in joint.values()))

    def test_same_fair_marginals(self):
        fair = {0: F(1, 2), 1: F(1, 2)}
        self.assertEqual(self.marginals(self.INDEPENDENT), (fair, fair))
        self.assertEqual(self.marginals(self.ALWAYS_EQUAL), (fair, fair))

    def test_different_joint_laws(self):
        self.assertNotEqual(self.INDEPENDENT, self.ALWAYS_EQUAL)
        self.assertEqual(self.INDEPENDENT[(0, 1)], F(1, 4))
        self.assertEqual(self.ALWAYS_EQUAL[(0, 1)], 0)


if __name__ == "__main__":
    unittest.main()
