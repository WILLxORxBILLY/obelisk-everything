# SPDX-License-Identifier: MIT
"""Defined geometry formulas and domain checks. No drawing rule."""
import math
import unittest

from obelisk.geometry import (
    GeometryDomainError,
    Place,
    cone_volume,
    departure,
    exterior_gap,
    is_expression_position,
    opposes,
    pairing_b,
    reference_cone_contains,
)
import obelisk.geometry as geometry


class GeometryTests(unittest.TestCase):
    def test_cone_volume_is_one_third_pi(self):
        self.assertEqual(cone_volume(), math.pi / 3)

    def test_departure_on_and_off_the_surface(self):
        self.assertEqual(departure(Place(1, 0, 0)), 0.0)
        self.assertEqual(departure(Place(0, 0, 0)), -1.0)
        self.assertTrue(math.isclose(departure(Place(1, 0, 0.5)), 0.5))

    def test_expression_positions_exclude_the_apex_and_the_interior(self):
        self.assertTrue(reference_cone_contains(Place(0, 0, 1)))
        self.assertFalse(is_expression_position(Place(0, 0, 1)))
        self.assertFalse(is_expression_position(Place(0, 0, 0)))
        self.assertTrue(is_expression_position(Place(1, 0, 0)))
        self.assertTrue(is_expression_position(Place(2, 0, 0)))
        self.assertFalse(reference_cone_contains(Place(1.1, 0, 0)))

    def test_pairing_and_opposition(self):
        expression = Place(3, 0, 0)
        opposite = Place(-1, 0, 0)
        same_side = Place(0.5, 0, 0)
        self.assertLess(pairing_b(opposite, expression), 0)
        self.assertTrue(opposes(opposite, expression))
        self.assertGreater(pairing_b(same_side, Place(1, 0, 0)), 0)
        self.assertFalse(opposes(same_side, Place(1, 0, 0)))
        self.assertEqual(pairing_b(Place(-1, 0, 0), Place(1, 0, 0)), 0.0)
        self.assertFalse(opposes(Place(-1, 0, 0), Place(1, 0, 0)))
        self.assertEqual(pairing_b(Place(0, 0, 1), Place(2, 0, 0)), 0.0)
        self.assertFalse(opposes(Place(0, 0, 1), Place(2, 0, 0)))

    def test_opposition_requires_a_cone_point_and_an_expression(self):
        with self.assertRaises(GeometryDomainError):
            opposes(Place(2, 0, 0), Place(2, 0, 0))

    def test_exterior_gap_subtracts_the_cone_volume(self):
        self.assertEqual(exterior_gap(cone_volume()), 0.0)
        self.assertTrue(math.isclose(exterior_gap(cone_volume() + 2), 2.0))

    def test_invalid_geometry_is_rejected(self):
        for call in (
            lambda: Place(0, 0, 1.2),
            lambda: Place(math.nan, 0, 0),
            lambda: exterior_gap(0),
            lambda: exterior_gap(math.inf),
        ):
            with self.subTest(call=call), self.assertRaises(GeometryDomainError):
                call()

    def test_module_does_not_offer_a_point_volume(self):
        self.assertFalse(hasattr(geometry, "residual_volume_from_points"))
        self.assertFalse(hasattr(geometry, "drawing_rule"))
        self.assertIn("exterior_gap", geometry.__all__)


if __name__ == "__main__":
    unittest.main()
