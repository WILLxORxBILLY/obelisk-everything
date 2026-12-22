"""Checks of canon/fields.md 2.1, 2.2, 2.4, 2.6 and 3.1 to 3.3.

The order and algebra statements are proved in math/lean/Obelisk/Fields.lean and
math/lean/Obelisk/Contraction.lean. This file repeats them on exact grids and adds what the
Lean slice does not reach: the limits of fields 2.2 item 3 and fields 3.3 as sequences in
Euclidean distance, and fields 2.6 item 2 in its quotient form r <= 1/c. These are finite
numerical checks. They are evidence, not proof.

Run from the repository root:

    PYTHONPATH=math/py /usr/bin/python3 -m unittest discover -s math/py/canon -v
"""

import unittest
from fractions import Fraction as F

from obelisk_canon import canon_model as cm
from obelisk_canon import scale_model as sm
from obelisk_canon.canon_model import OutOfDomainError, Point
from obelisk_canon.scale_model import InvalidParameterError

STEP = F(1, 8)
RADII = cm.frange(0, 3, STEP)                    # includes exterior sites with r > 1
HEIGHTS = cm.frange(F(-1, 4), F(5, 4), STEP)
THETAS = [0, 2.5]
GRID = [Point(r, t, h) for r in RADII for h in HEIGHTS for t in THETAS]
CELLS = [p for p in GRID if cm.is_cell(p)]
SITES = [p for p in GRID if cm.is_exterior_site(p)]
INTERIOR = [p for p in GRID if cm.is_interior(p)]
APEX = Point(0, 0, 1)
FACTORS = [F(1, 8), F(1, 3), F(1, 2), F(7, 8), F(1)]


class TestSharedBoundary(unittest.TestCase):
    """fields 2.1, 2.2, 2.4."""

    def test_2_1_gamma_is_the_conical_surface_with_the_apex(self):
        for p in GRID:
            self.assertEqual(sm.in_Gamma(p), cm.on_conical_surface(p))
        self.assertTrue(sm.in_Gamma(APEX))
        self.assertTrue(sm.in_Gamma(Point(1, 0, 0)))             # the base rim

    def test_2_2_item_1_cone_is_the_disjoint_union_of_interior_and_gamma(self):
        for p in GRID:
            self.assertEqual(cm.in_cone(p), cm.is_interior(p) or sm.in_Gamma(p))
            self.assertFalse(cm.is_interior(p) and sm.in_Gamma(p))

    def test_2_2_item_2_interior_and_cell_domain_do_not_meet(self):
        for p in GRID:
            self.assertFalse(cm.is_interior(p) and cm.is_cell(p))

    def test_2_2_item_2_cells_in_the_cone_are_gamma_below_the_apex_with_d_zero(self):
        shared = [p for p in GRID if cm.is_cell(p) and cm.in_cone(p)]
        self.assertGreater(len(shared), 10)
        for p in GRID:
            in_both = cm.is_cell(p) and cm.in_cone(p)
            self.assertEqual(in_both, sm.in_Gamma(p) and p.h < 1)
            if cm.is_cell(p):
                self.assertEqual(in_both, cm.departure(p) == 0)

    def test_2_2_item_3_every_point_of_gamma_below_the_apex_is_a_limit_of_interior_points(self):
        for h in (0, F(1, 4), F(7, 8)):
            target = Point(1 - h, 0, h)
            previous = None
            for k in range(1, 13):
                e = (1 - h) * F(1, 10 ** k)
                q = Point(1 - h - e, 0, h)
                self.assertTrue(cm.is_interior(q))
                gap = cm.distance(q, target)
                self.assertAlmostEqual(gap, float(e), places=12)
                if previous is not None:
                    self.assertLess(gap, previous)
                previous = gap
            self.assertLess(previous, 1e-11)

    def test_2_2_item_3_and_2_4_the_apex_is_in_neither_domain_and_a_limit_of_both(self):
        self.assertFalse(cm.is_interior(APEX))
        self.assertFalse(cm.is_cell(APEX))
        self.assertTrue(sm.in_Gamma(APEX))
        for k in range(1, 13):
            e = F(1, 10 ** k)
            inner, cell = Point(0, 0, 1 - e), Point(e, 0, 1 - e)
            self.assertTrue(cm.is_interior(inner))
            self.assertTrue(cm.is_cell(cell))
            self.assertAlmostEqual(cm.distance(inner, APEX), float(e), places=12)
            self.assertAlmostEqual(cm.distance(cell, APEX), 2 ** 0.5 * float(e), places=12)

    def test_2_2_item_4_no_interior_point_near_a_cell_with_positive_departure(self):
        checked = 0
        for p in CELLS:
            d = cm.departure(p)
            if d > 0:
                for q in INTERIOR:
                    if q.theta == p.theta:
                        # an interior point is at least d away in |Δr| + |Δh|
                        self.assertGreaterEqual(abs(q.r - p.r) + abs(q.h - p.h), d)
                        checked += 1
        self.assertGreater(checked, 1000)

    def test_2_2_item_4_no_cell_near_an_interior_point(self):
        checked = 0
        for p in INTERIOR:
            margin = 1 - p.h - p.r
            self.assertGreater(margin, 0)
            for q in CELLS:
                if q.theta == p.theta:
                    self.assertGreaterEqual(abs(q.r - p.r) + abs(q.h - p.h), margin)
                    checked += 1
        self.assertGreater(checked, 1000)

    def test_2_2_item_4_the_margin_is_zero_on_gamma(self):
        # On Γ the two domains touch: a cell with d = 0 has interior points arbitrarily near.
        p = Point(F(1, 2), 0, F(1, 2))
        self.assertEqual(cm.departure(p), 0)
        self.assertTrue(cm.is_interior(Point(F(1, 2) - F(1, 10 ** 9), 0, F(1, 2))))


class TestContractionOfDomains(unittest.TestCase):
    """fields 2.6."""

    def test_item_1_gamma_interior_and_cells_are_carried_into_themselves(self):
        for c in FACTORS:
            for p in GRID:
                q = sm.contract(c, p)
                if sm.in_Gamma(p):
                    self.assertTrue(sm.in_Gamma(q))
                if cm.is_interior(p):
                    self.assertTrue(cm.is_interior(q))
                if cm.is_cell(p):
                    self.assertTrue(cm.is_cell(q))

    def test_item_2_image_of_an_exterior_site_is_a_cell_exactly_when_r_at_most_one_over_c(self):
        seen_true = seen_false = 0
        for c in FACTORS:
            for p in SITES:
                is_cell_image = cm.is_cell(sm.contract(c, p))
                self.assertEqual(is_cell_image, p.r <= 1 / c)
                self.assertEqual(is_cell_image, c * p.r <= 1)
                seen_true += is_cell_image
                seen_false += not is_cell_image
        self.assertGreater(seen_true, 100)
        self.assertGreater(seen_false, 100)

    def test_item_2_the_stated_example(self):
        p = Point(F(3, 2), 0, F(1, 2))
        self.assertTrue(cm.is_exterior_site(p))
        self.assertFalse(cm.is_cell(p))
        q = sm.contract(F(1, 2), p)
        self.assertEqual(q, Point(F(3, 4), 0, F(3, 4)))
        self.assertTrue(cm.is_cell(q))

    def test_item_2_boundary_r_exactly_one_over_c(self):
        for c in (F(1, 8), F(1, 3), F(1, 2), F(7, 8)):
            for h in (0, F(1, 2), F(7, 8)):
                on = Point(1 / c, 0, h)                         # r = 1/c: image has r' = 1
                just_over = Point(1 / c + F(1, 10 ** 9), 0, h)
                self.assertTrue(cm.is_exterior_site(on))
                self.assertEqual(sm.contract(c, on).r, 1)
                self.assertTrue(cm.is_cell(sm.contract(c, on)))
                self.assertFalse(cm.is_cell(sm.contract(c, just_over)))
                self.assertFalse(cm.is_cell(on))                # the source is not a cell

    def test_not_a_self_symmetry_of_the_cell_domain(self):
        # Some non-cells have cell images, and for c < 1 no cell with r > c is an image of a
        # cell.
        for c in (F(1, 8), F(1, 2), F(7, 8)):
            images = {sm.contract(c, p) for p in CELLS}
            self.assertTrue(all(q.r <= c for q in images))
            outer = Point(1, 0, F(1, 2))
            self.assertTrue(cm.is_cell(outer))
            self.assertNotIn(outer, images)
            noncell_sources = [p for p in SITES if not cm.is_cell(p)
                               and cm.is_cell(sm.contract(c, p))]
            self.assertTrue(noncell_sources)

    def test_inverse_map_need_not_take_a_cell_to_a_cell(self):
        # The cell (1, θ, 1/2) is the image under T_{1/2} of (2, θ, 0), which is not a cell.
        c = F(1, 2)
        source = Point(2, 0, 0)
        self.assertEqual(sm.contract(c, source), Point(1, 0, F(1, 2)))
        self.assertTrue(cm.is_exterior_site(source))
        self.assertFalse(cm.is_cell(source))

    def test_c_equal_one_is_the_boundary_case(self):
        for p in GRID:
            self.assertEqual(sm.contract(1, p), p)
        for p in SITES:                                         # the criterion reads r <= 1
            self.assertEqual(cm.is_cell(sm.contract(1, p)), p.r <= 1)

    def test_invalid_factors_are_rejected(self):
        p = Point(F(1, 2), 0, F(1, 2))
        for bad in (0, F(-1, 2), F(9, 8), 2, float("nan"), float("inf"), "1/2", None, True):
            with self.assertRaises(InvalidParameterError):
                sm.contract(bad, p)


class TestPairing(unittest.TestCase):
    """fields 3.1 to 3.3."""

    def test_3_1_definition(self):
        for p in CELLS:
            a, b = sm.pair(p)
            self.assertEqual(a, cm.radial_setpoint(p).h)       # height of P_r
            self.assertEqual(b, cm.vertical_setpoint(p).h)     # height of P_v

    def test_3_2_item_1_bijection_onto_the_range(self):
        pairs = set()
        for p in CELLS:
            a, b = sm.pair(p)
            self.assertTrue(sm.in_pair_range(a, b))
            self.assertEqual(sm.from_pair(a, b, p.theta), p)
            pairs.add((a, b, p.theta))
        self.assertEqual(len(pairs), len(CELLS))                # one-to-one
        values = cm.frange(0, F(7, 8), STEP)
        expected = {(a, b, t) for a in values for b in values if b <= a for t in THETAS}
        self.assertEqual(pairs, expected)                       # onto, on the grid

    def test_3_2_item_1_inverse_lands_in_the_cell_domain(self):
        values = cm.frange(0, F(15, 16), F(1, 16))
        for a in values:
            for b in values:
                if sm.in_pair_range(a, b):
                    p = sm.from_pair(a, b, 0)
                    self.assertTrue(cm.is_cell(p))
                    self.assertEqual(sm.pair(p), (a, b))

    def test_3_2_item_2_setpoints_are_on_gamma_at_heights_a_and_b(self):
        for p in CELLS:
            a, b = sm.pair(p)
            self.assertEqual(cm.radial_setpoint(p), Point(1 - a, p.theta, a))
            self.assertEqual(cm.vertical_setpoint(p), Point(1 - b, p.theta, b))
            self.assertTrue(sm.in_Gamma(cm.radial_setpoint(p)))
            self.assertTrue(sm.in_Gamma(cm.vertical_setpoint(p)))

    def test_3_2_items_3_and_4_departure_is_a_minus_b(self):
        for p in CELLS:
            a, b = sm.pair(p)
            self.assertEqual(cm.departure(p), a - b)
            self.assertEqual(a == b, cm.departure(p) == 0)
            if a == b:
                self.assertTrue(sm.in_Gamma(p))
                self.assertEqual(cm.radial_setpoint(p), p)
                self.assertEqual(cm.vertical_setpoint(p), p)

    def test_3_3_ends(self):
        for p in CELLS:
            a, b = sm.pair(p)
            self.assertEqual(b == 0, p.r == 1)
            if b == 0:
                self.assertTrue(cm.on_base_rim(cm.vertical_setpoint(p)))
            if a == 0:
                self.assertEqual(b, 0)
                self.assertEqual(p, Point(1, p.theta, 0))
            self.assertLess(a, 1)
            self.assertLess(b, 1)
            self.assertFalse(cm.is_apex(cm.radial_setpoint(p)))
            self.assertFalse(cm.is_apex(cm.vertical_setpoint(p)))

    def test_3_3_a_approaches_one_while_b_stays(self):
        b = F(1, 4)
        for k in range(1, 13):
            a = 1 - F(1, 10 ** k)
            p = sm.from_pair(a, b, 0)
            self.assertTrue(cm.is_cell(p))
            self.assertEqual(sm.pair(p)[1], b)
            self.assertNotEqual(cm.radial_setpoint(p), APEX)
            self.assertAlmostEqual(cm.distance(cm.radial_setpoint(p), APEX),
                                   2 ** 0.5 * float(1 - a), places=12)

    def test_pair_is_defined_for_cells_only(self):
        for p in (Point(F(3, 2), 0, F(1, 2)),       # exterior site with r > 1
                  Point(F(1, 4), 0, F(1, 4)),       # interior point
                  APEX,
                  Point(1, 0, F(-1, 8))):           # below the base
            with self.assertRaises(OutOfDomainError):
                sm.pair(p)

    def test_inverse_is_defined_on_the_range_only(self):
        for a, b in ((F(1, 4), F(1, 2)),            # b > a
                     (1, F(1, 2)),                  # a = 1
                     (F(1, 2), F(-1, 8)),           # b < 0
                     (F(9, 8), 0)):                 # a > 1
            self.assertFalse(sm.in_pair_range(a, b))
            with self.assertRaises(OutOfDomainError):
                sm.from_pair(a, b, 0)
        # Boundary cases, in the range: the diagonal, b = 0, and a = b = 0.
        self.assertEqual(sm.from_pair(F(1, 2), F(1, 2), 0), Point(F(1, 2), 0, F(1, 2)))
        self.assertEqual(sm.from_pair(F(1, 2), 0, 0), Point(1, 0, F(1, 2)))
        self.assertEqual(sm.from_pair(0, 0, 0), Point(1, 0, 0))


if __name__ == "__main__":
    unittest.main()
