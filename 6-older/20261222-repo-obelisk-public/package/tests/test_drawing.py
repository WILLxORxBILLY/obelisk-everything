# SPDX-License-Identifier: MIT
"""Tests for the drawing rules (obelisk.drawing): shadow and sector, hull as a reference.

Skipped when the optional extra ``worlds`` (numpy, scipy) is not installed.
"""
import math
import unittest

try:
    import numpy  # noqa: F401
    import scipy  # noqa: F401
    HAVE_WORLDS = True
except ImportError:  # pragma: no cover
    HAVE_WORLDS = False

from obelisk.geometry import Place, cone_volume


@unittest.skipUnless(HAVE_WORLDS, "needs the 'worlds' extra")
class DrawingRuleTests(unittest.TestCase):
    def setUp(self):
        from obelisk import drawing

        self.drawing = drawing

    def test_empty_state_gives_zero_gap_under_both_rules(self):
        for rule in self.drawing.both_rules([]).values():
            self.assertEqual(rule.gap, 0.0)
            self.assertLess(rule.discretisation_error, 1e-4)
            self.assertAlmostEqual(rule.volume, cone_volume(), delta=1e-4)

    def test_zero_departure_gives_zero_gap(self):
        # RULES T29: under hull or shadow, every departure zero <=> gap zero.
        places = [Place(0.7, 0.0, 0.3), Place(0.0, -0.5, 0.5), Place(1.0, 0.0, 0.0)]
        for rule in self.drawing.both_rules(places).values():
            self.assertEqual(rule.gap, 0.0, rule)

    def test_single_expression_hull_equals_shadow(self):
        places = [Place(1.2, 0.0, 0.3)]
        rules = self.drawing.both_rules(places)
        self.assertAlmostEqual(rules["hull"].gap, rules["shadow"].gap, delta=2e-3)
        self.assertGreater(rules["hull"].gap, 0.05)

    def test_shadow_never_exceeds_hull(self):
        places = [Place(1.0, 0.5, 0.2), Place(-0.3, 1.3, 0.6), Place(0.2, -1.0, 0.0)]
        rules = self.drawing.both_rules(places)
        self.assertLessEqual(rules["shadow"].volume, rules["hull"].volume + 1e-3)
        self.assertLess(rules["shadow"].gap, rules["hull"].gap)

    def test_bracket_contains_value(self):
        places = [Place(1.0, 0.5, 0.2), Place(-0.3, 1.3, 0.6)]
        for rule in self.drawing.both_rules(places).values():
            self.assertLessEqual(rule.lower, rule.volume + 1e-12)
            self.assertGreaterEqual(rule.upper, rule.volume - 1e-12)

    def test_agrees_with_independent_monte_carlo(self):
        places = [Place(1.0, 0.5, 0.2), Place(-0.3, 1.3, 0.6), Place(0.2, -1.0, 0.0)]
        for name, rule in self.drawing.both_rules(places).items():
            value, error = self.drawing.monte_carlo_volume(places, name, samples=300_000, seed=3)
            self.assertLess(abs(value - rule.volume), 4.0 * error + 0.004, (name, value, error, rule))

    def test_moving_inward_shrinks_both_rules(self):
        far = [Place(1.2, 0.0, 0.3), Place(-0.2, 1.1, 0.5)]
        near = [Place(1.0, 0.0, 0.3), Place(-0.2, 0.9, 0.5)]
        for name in ("hull", "shadow"):
            self.assertGreater(
                self.drawing.both_rules(far)[name].gap, self.drawing.both_rules(near)[name].gap
            )

    def test_rotation_about_the_axis_keeps_volumes(self):
        base = [Place(1.2, 0.0, 0.3), Place(-0.2, 1.1, 0.5)]
        angle = 0.7
        rotated = [
            Place(p.x * math.cos(angle) - p.y * math.sin(angle), p.x * math.sin(angle) + p.y * math.cos(angle), p.height)
            for p in base
        ]
        for name in ("hull", "shadow"):
            self.assertAlmostEqual(
                self.drawing.both_rules(base)[name].gap, self.drawing.both_rules(rotated)[name].gap, delta=2e-3
            )

    def test_rejects_non_expression_places(self):
        with self.assertRaises(ValueError):
            self.drawing.hull_rule([Place(0.1, 0.0, 0.5)])  # inside the cone
        with self.assertRaises(ValueError):
            self.drawing.hull_rule([Place(0.5 - 1e-9, 0.0, 0.5)])  # inside by more than the tolerance

    def test_surface_place_from_polar_coordinates_is_accepted(self):
        # Regression: E-011 run r01 crashed on world 15 (seed 1015), record 5, content 1:
        # planted departure 0.0, ray (0.6130440958542234, 0.5839297396202885), recomputed
        # departure -5.55e-17 from cos/sin rounding.
        from obelisk.geometry import departure
        from obelisk.worlds import planted

        height, theta = 0.6130440958542234, 0.5839297396202885
        radius = 1.0 - height
        place = Place(radius * math.cos(theta), radius * math.sin(theta), height)
        self.assertLess(departure(place), 0.0)
        self.assertGreater(departure(place), -1e-12)
        self.assertEqual(self.drawing.hull_rule([place]).gap, 0.0)
        self.assertEqual(self.drawing.shadow_rule([place]).gap, 0.0)
        world = planted.generate(
            seed=1015, n_contents=5, n_windows=12, missing_l2_windows=(5,), inoperative_windows=(9,), contradictory_windows=(10,)
        )
        for record in range(world.n_records):
            self.drawing.both_rules(world.places(record))  # must not raise

    def test_self_check_against_one_cell_closed_forms(self):
        rows = self.drawing.self_check()
        self.assertEqual(len(rows), len(self.drawing.SELF_CHECK_PLACES))

    def test_all_rules_labels_the_hull_as_reference(self):
        rules = self.drawing.all_rules([Place(1.2, 0.0, 0.3)])
        self.assertEqual(set(rules), {"hull", "shadow", "sector"})
        self.assertIn("not an L3 candidate (D16)", self.drawing.RULE_STATUS["hull"])
        self.assertEqual(self.drawing.CANDIDATE_RULES, ("shadow", "sector"))
        self.assertNotIn("hull", self.drawing.all_rules([Place(1.2, 0.0, 0.3)], include_hull=False))

    def test_sector_agrees_with_independent_monte_carlo(self):
        places = [Place(1.0, 0.5, 0.2), Place(-0.3, 1.3, 0.6), Place(0.2, -1.0, 0.0)]
        rule = self.drawing.sector_rule(places)
        value, error = self.drawing.monte_carlo_volume(places, "sector", samples=300_000, seed=3)
        self.assertLess(abs(value - rule.volume), 4.0 * error + 0.004, (value, error, rule))

    def test_findings_move_under_all_rules(self):
        # FINDINGS 5 / 11.6: P -> P' lowers hull, shadow and sector gaps; P' -> P'' (out along the A-ray) raises all.
        p, p1, p2 = Place(3.0, 0.0, 0.0), Place(0.5, 0.0, 0.9), Place(0.95, 0.0, 0.81)
        rules = [self.drawing.all_rules([x]) for x in (p, p1, p2)]
        for name in ("hull", "shadow", "sector"):
            self.assertGreater(rules[0][name].gap, rules[1][name].gap, name)
            self.assertLess(rules[1][name].gap, rules[2][name].gap, name)


if __name__ == "__main__":
    unittest.main()
