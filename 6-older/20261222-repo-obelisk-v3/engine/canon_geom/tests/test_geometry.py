"""Checks of canon/geometry.md sections 1 to 6.4 against the definitions in canon_model.py.

These are finite checks on exact rational grids and named edge cases. They are evidence, not
proof. The order and algebra statements are proved in math/lean/Obelisk/Geometry.lean.

Run from the repository root:

    PYTHONPATH=math/py /usr/bin/python3 -m unittest discover -s math/py/canon -v
"""

import math
import unittest
from fractions import Fraction as F

from obelisk_canon import canon_model as cm
from obelisk_canon.canon_model import InvalidCoordinateError, OutOfDomainError, Point

STEP = F(1, 8)
RADII = cm.frange(0, 2, STEP)            # 0 .. 2, so sites with r > 1 are included
HEIGHTS = cm.frange(F(-1, 2), F(3, 2), STEP)  # below the base and above the apex included
THETAS = [0, F(1), 3.0]
GRID = [Point(r, t, h) for r in RADII for h in HEIGHTS for t in THETAS]
SITES = [p for p in GRID if cm.is_exterior_site(p)]
CELLS = [p for p in GRID if cm.is_cell(p)]
NEAR_APEX_HEIGHTS = [1 - F(1, 10 ** k) for k in range(1, 13)]


class TestInvalidCoordinates(unittest.TestCase):
    """geometry 1.2. These inputs are not coordinate triples; they are rejected outright."""

    def test_negative_radius_is_invalid(self):
        with self.assertRaises(InvalidCoordinateError):
            Point(F(-1, 100), 0, F(1, 2))

    def test_angle_outside_half_open_range_is_invalid(self):
        for theta in (-0.001, cm.TWO_PI, 7):
            with self.assertRaises(InvalidCoordinateError):
                Point(F(1, 2), theta, F(1, 2))

    def test_non_finite_and_non_numeric_values_are_invalid(self):
        for bad in (float("nan"), float("inf"), float("-inf"), "1", None, True, 1j):
            for args in ((bad, 0, 0), (1, bad, 0), (1, 0, bad)):
                with self.assertRaises(InvalidCoordinateError):
                    Point(*args)

    def test_edges_of_the_coordinate_ranges_are_valid(self):
        Point(0, 0, 0)                               # r = 0 and theta = 0 are allowed
        just_below = 6.283185307179585               # the largest double below 2*pi
        self.assertLess(just_below, cm.TWO_PI)
        Point(1, just_below, 0)

    def test_any_finite_height_is_a_valid_coordinate(self):
        # Outside the cone, but not invalid: the ambient coordinates can write it (1.2).
        for h in (F(-3), F(5, 4), 100):
            p = Point(F(1, 2), 0, h)
            self.assertFalse(cm.in_cone(p))
            self.assertFalse(cm.is_exterior_site(p))
            self.assertFalse(cm.is_cell(p))

    def test_points_are_immutable(self):
        p = Point(1, 0, 0)
        with self.assertRaises(AttributeError):
            p.r = 2


class TestCone(unittest.TestCase):
    """geometry 2."""

    def test_2_1_apex_depth(self):
        for h in HEIGHTS:
            self.assertEqual(cm.D(h), 1 - h)

    def test_2_2_named_parts(self):
        rim, apex, centre = Point(1, 0, 0), Point(0, 0, 1), Point(0, 0, 0)
        self.assertTrue(cm.on_base_rim(rim) and cm.on_conical_surface(rim)
                        and cm.on_base(rim))
        self.assertTrue(cm.is_apex(apex) and cm.on_conical_surface(apex)
                        and cm.on_centerline(apex))
        self.assertTrue(cm.on_centerline(centre) and cm.on_base(centre))
        self.assertFalse(cm.on_conical_surface(centre))

    def test_2_3_apex_is_the_only_point_of_the_cone_at_height_one(self):
        at_top = [p for p in GRID if p.h == 1 and cm.in_cone(p)]
        self.assertTrue(at_top)
        for p in at_top:
            self.assertEqual(p.r, 0)
            self.assertTrue(cm.is_apex(p))

    def test_2_4_surface_is_the_segment_r_plus_h_equals_one_at_45_degrees(self):
        surface = [p for p in GRID if cm.on_conical_surface(p)]
        self.assertTrue(surface)
        for p in surface:
            self.assertEqual(p.r + p.h, 1)
        run, rise = 1 - 0, 1 - 0   # from the rim (r, h) = (1, 0) to the apex (0, 1)
        self.assertEqual(run, rise)
        self.assertAlmostEqual(math.degrees(math.atan2(rise, run)), 45.0, places=12)

    def test_2_5_theta_is_not_unique_on_the_centerline(self):
        for h in (0, F(1, 2), 1):
            locations = {cm.to_xyz(Point(0, t, h)) for t in (0, 1, 2.5, 6)}
            self.assertEqual(len(locations), 1)
        # Off the centerline, different angles are different locations.
        self.assertGreater(cm.distance(Point(F(1, 2), 0, 0), Point(F(1, 2), 1, 0)), 0.1)

    def test_outside_the_cone(self):
        for p in (Point(F(1, 2), 0, F(3, 4)),      # r > 1 - h
                  Point(F(1, 8), 0, F(-1, 8)),     # below the base
                  Point(0, 0, F(9, 8)),            # above the apex
                  Point(F(1, 8), 0, 1)):           # at apex level, off the centerline
            self.assertFalse(cm.in_cone(p))


class TestExteriorSites(unittest.TestCase):
    """geometry 3."""

    def test_3_1_boundary_r_equals_one_minus_h_is_allowed(self):
        for h in cm.frange(0, F(7, 8), STEP):
            self.assertTrue(cm.is_exterior_site(Point(1 - h, 0, h)))

    def test_3_1_no_exterior_site_at_or_above_apex_level_or_below_the_base(self):
        for r in RADII:
            for h in (F(-1, 8), 1, F(9, 8)):
                self.assertFalse(cm.is_exterior_site(Point(r, 0, h)))

    def test_3_2_exterior_sites_are_off_the_centerline(self):
        self.assertTrue(SITES)
        for p in SITES:
            self.assertGreater(cm.D(p.h), 0)
            self.assertGreater(p.r, 0)
            self.assertFalse(cm.on_centerline(p))

    def test_3_3_below_the_apex_a_point_is_interior_or_an_exterior_site_never_both(self):
        for p in GRID:
            if 0 <= p.h < 1:
                self.assertNotEqual(cm.is_interior(p), cm.is_exterior_site(p))
            else:
                self.assertFalse(cm.is_interior(p) or cm.is_exterior_site(p))

    def test_3_3_section_4_is_not_stated_for_interior_points(self):
        p = Point(F(1, 4), 0, F(1, 4))
        self.assertTrue(cm.is_interior(p))
        self.assertFalse(cm.is_cell(p))
        for f in (cm.radial_setpoint, cm.vertical_setpoint,
                  cm.satisfies_two_setpoint_admissibility, cm.departure):
            with self.assertRaises(OutOfDomainError):
                f(p)


class TestAdmissibility(unittest.TestCase):
    """geometry 4."""

    def test_grid_is_not_vacuous(self):
        self.assertGreater(len(CELLS), 50)
        self.assertGreater(len(SITES) - len(CELLS), 50)   # exterior sites that are not cells

    def test_4_1_setpoints_keep_the_site_angle(self):
        for p in SITES:
            pr, pv = cm.radial_setpoint(p), cm.vertical_setpoint(p)
            self.assertEqual((pr.theta, pr.h), (p.theta, p.h))
            self.assertEqual((pv.r, pv.theta), (p.r, p.theta))

    def test_4_3_step_1_radial_setpoint_is_always_valid_and_on_the_surface(self):
        for p in SITES:
            pr = cm.radial_setpoint(p)
            self.assertTrue(cm.is_valid_setpoint(pr))
            self.assertTrue(cm.on_conical_surface(pr))

    def test_4_3_step_2_vertical_setpoint_is_valid_exactly_when_r_at_most_one(self):
        for p in SITES:
            pv = cm.vertical_setpoint(p)
            self.assertEqual(cm.is_valid_setpoint(pv), p.r <= 1)
            if cm.is_valid_setpoint(pv):
                self.assertTrue(cm.on_conical_surface(pv))

    def test_4_3_radial_admissibility_bound(self):
        for p in SITES:
            self.assertEqual(cm.satisfies_two_setpoint_admissibility(p),
                             1 - p.h <= p.r <= 1)
            if cm.satisfies_two_setpoint_admissibility(p):
                self.assertTrue(0 < p.r <= 1)

    def test_4_3_site_beyond_unit_radius_is_a_valid_input_that_fails_admissibility(self):
        p = Point(F(3, 2), 0, F(1, 2))
        self.assertTrue(cm.is_exterior_site(p))          # a candidate location (1.2, 3.1)
        pv = cm.vertical_setpoint(p)                     # a coordinate triple ...
        self.assertEqual(pv, Point(F(3, 2), 0, F(-1, 2)))
        self.assertFalse(cm.is_valid_setpoint(pv))       # ... below the base, so not valid
        self.assertFalse(cm.satisfies_two_setpoint_admissibility(p))
        self.assertFalse(cm.is_cell(p))

    def test_4_4_cell_domain_explicit_form(self):
        for p in GRID:
            self.assertEqual(cm.is_cell(p), 0 <= p.h < 1 and 1 - p.h <= p.r <= 1)
            if p.r > 1:
                self.assertFalse(cm.is_cell(p))

    def test_4_5_equal_arm_lengths(self):
        for p in CELLS:
            pr, pv = cm.radial_setpoint(p), cm.vertical_setpoint(p)
            d = p.r + p.h - 1
            self.assertGreaterEqual(d, 0)
            self.assertEqual(p.r - pr.r, d)      # along the radial direction
            self.assertEqual(p.h - pv.h, d)      # parallel to the centerline
            self.assertAlmostEqual(cm.distance(p, pr), float(d), places=12)
            self.assertAlmostEqual(cm.distance(p, pv), float(d), places=12)

    def test_4_5_arms_are_perpendicular_when_their_length_is_positive(self):
        checked = 0
        for p in CELLS:
            if p.r + p.h - 1 > 0:
                x, xr, xv = (cm.to_xyz(q) for q in
                             (p, cm.radial_setpoint(p), cm.vertical_setpoint(p)))
                dot = sum((a - b) * (a - c) for a, b, c in zip(x, xr, xv))
                self.assertAlmostEqual(dot, 0.0, places=12)
                checked += 1
        self.assertGreater(checked, 20)

    def test_4_5_zero_length_arms_reduce_to_the_site(self):
        for p in CELLS:
            if p.r + p.h - 1 == 0:
                self.assertEqual(cm.radial_setpoint(p), p)
                self.assertEqual(cm.vertical_setpoint(p), p)

    def test_4_6_departure(self):
        for p in CELLS:
            self.assertEqual(cm.departure(p), p.r - cm.D(p.h))
            self.assertEqual(cm.departure(p), p.r - (1 - p.h))

    def test_4_6_departure_is_defined_for_cells_only(self):
        for p in (Point(F(3, 2), 0, F(1, 2)),    # exterior site, not a cell
                  Point(F(1, 4), 0, F(1, 4)),    # interior point
                  Point(0, 0, 1),                # the apex
                  Point(1, 0, 1),                # apex level, r = 1
                  Point(1, 0, F(-1, 8))):        # below the base
            with self.assertRaises(OutOfDomainError):
                cm.departure(p)
        # The boundary case d = 0 is in the domain and returns a value.
        self.assertEqual(cm.departure(Point(F(1, 2), 0, F(1, 2))), 0)


class TestConsequences(unittest.TestCase):
    """geometry 5."""

    def test_5_1_departure_bound(self):
        for p in CELLS:
            self.assertTrue(0 <= cm.departure(p) <= p.h)

    def test_5_2_base_closure(self):
        base_cells = [p for p in CELLS if p.h == 0]
        self.assertEqual({p.r for p in base_cells}, {1})
        for p in base_cells:
            self.assertEqual(cm.departure(p), 0)
            self.assertTrue(cm.on_base_rim(p))

    def test_5_3_unit_radius_envelope(self):
        for p in GRID:
            in_envelope = (0 <= p.h < 1 and 0 <= p.r <= 1) or cm.is_apex(p)
            self.assertEqual(cm.in_cone(p) or cm.is_cell(p), in_envelope)
            if cm.in_cone(p) and cm.is_cell(p):          # shared only on the surface
                self.assertTrue(cm.on_conical_surface(p))
        at_top = [p for p in GRID if p.h == 1 and (cm.in_cone(p) or cm.is_cell(p))]
        self.assertTrue(all(cm.is_apex(p) for p in at_top))


class TestEdgeCases(unittest.TestCase):
    """geometry 6.1 to 6.4."""

    def test_6_1_base(self):
        for t in THETAS:
            p = Point(1, t, 0)
            self.assertTrue(cm.is_cell(p))
            self.assertEqual(cm.departure(p), 0)
            self.assertEqual(cm.radial_setpoint(p), p)
            self.assertEqual(cm.vertical_setpoint(p), p)
        self.assertFalse(cm.is_cell(Point(F(7, 8), 0, 0)))    # interior of the base
        self.assertFalse(cm.is_cell(Point(F(9, 8), 0, 0)))    # beyond the rim

    def test_6_2_no_cell_at_height_one(self):
        for r in RADII:
            p = Point(r, 0, 1)
            self.assertFalse(cm.is_exterior_site(p))
            self.assertFalse(cm.is_cell(p))

    def test_6_2_bands_approaching_apex_level(self):
        for h in NEAR_APEX_HEIGHTS:
            self.assertTrue(cm.D(h) > 0)
            self.assertTrue(cm.is_cell(Point(1 - h, 0, h)))            # lower end of the band
            self.assertTrue(cm.is_cell(Point(1, 0, h)))                # upper end
            self.assertFalse(cm.is_cell(Point((1 - h) / 2, 0, h)))     # inside the cone
            self.assertFalse(cm.is_cell(Point(0, 0, h)))               # r = 0 is in no band
            self.assertLess(cm.departure(Point(1, 0, h)), 1)           # d <= h < 1

    def test_6_2_fixed_radius_as_height_approaches_one(self):
        r = F(3, 4)
        self.assertFalse(cm.is_cell(Point(r, 0, 1 - r - F(1, 100))))   # just below the band
        apex = Point(0, 0, 1)
        previous = None
        for h in NEAR_APEX_HEIGHTS:
            p = Point(r, 0, h)
            self.assertTrue(cm.is_cell(p))
            self.assertEqual(cm.vertical_setpoint(p), Point(r, 0, 1 - r))   # does not move
            self.assertEqual(cm.departure(p), r + h - 1)
            gap = cm.distance(cm.radial_setpoint(p), apex)
            self.assertAlmostEqual(gap, math.sqrt(2) * float(1 - h), places=12)
            if previous is not None:
                self.assertLess(gap, previous)
            previous = gap
        self.assertLess(previous, 1e-11)                               # P_r approaches A
        self.assertAlmostEqual(float(cm.departure(Point(r, 0, NEAR_APEX_HEIGHTS[-1]))),
                               float(r), places=11)                    # d approaches r

    def test_6_2_along_the_surface_towards_the_apex(self):
        apex = Point(0, 0, 1)
        for h in NEAR_APEX_HEIGHTS:
            p = Point(1 - h, 0, h)
            self.assertEqual(cm.radial_setpoint(p), p)
            self.assertEqual(cm.vertical_setpoint(p), p)
            self.assertEqual(cm.departure(p), 0)
        self.assertLess(cm.distance(Point(1 - NEAR_APEX_HEIGHTS[-1], 0,
                                          NEAR_APEX_HEIGHTS[-1]), apex), 1e-11)

    def test_6_3_outer_bound(self):
        for h in cm.frange(0, F(7, 8), STEP) + NEAR_APEX_HEIGHTS:
            p = Point(1, 0, h)
            self.assertTrue(cm.is_cell(p))
            self.assertEqual(cm.vertical_setpoint(p), Point(1, 0, 0))
            self.assertTrue(cm.on_base_rim(cm.vertical_setpoint(p)))
            self.assertEqual(cm.radial_setpoint(p), Point(1 - h, 0, h))
            self.assertEqual(cm.departure(p), h)
        for p in CELLS:                                  # the largest departure at a height
            self.assertEqual(cm.departure(p) == p.h, p.r == 1)

    def test_6_4_on_the_conical_surface(self):
        for h in cm.frange(0, F(7, 8), STEP) + NEAR_APEX_HEIGHTS:
            p = Point(1 - h, 0, h)
            self.assertTrue(cm.is_cell(p))
            self.assertTrue(cm.in_cone(p))               # shared by C and the cell domain
            self.assertEqual(cm.departure(p), 0)
            self.assertEqual(cm.radial_setpoint(p), p)
            self.assertEqual(cm.vertical_setpoint(p), p)


if __name__ == "__main__":
    unittest.main()
