# SPDX-License-Identifier: MIT
"""Cells (theory/changes/TC-020): conversions, configurations, route bookkeeping. Pure Python."""
import math
import unittest

from obelisk.cells import Cell, Configuration, a_dominates, azimuth_difference, route, route_book
from obelisk.geometry import GeometryDomainError, Place, departure


class ConversionTests(unittest.TestCase):
    def test_findings_identities(self):
        # FINDINGS section 2: h = 1 - s cos(alpha), d = s (sin(alpha) - cos(alpha)), rho = tan(alpha) - 1.
        for h, az, d in [(0.5, 0.0, 0.4), (0.0, 1.0, 2.0), (0.9, -2.0, 0.4), (0.3, 3.0, 0.0), (0.99, 0.1, 5.0)]:
            c = Cell("c", h, az, d)
            a, s = c.tilt, c.distance
            self.assertAlmostEqual(1.0 - s * math.cos(a), h, places=12)
            self.assertAlmostEqual(s * (math.sin(a) - math.cos(a)), d, places=12)
            self.assertTrue(math.isclose(c.relative_departure, math.tan(a) - 1.0, rel_tol=1e-12, abs_tol=1e-12))
            self.assertAlmostEqual(c.tan_tilt, c.axis_distance / (1.0 - h), places=12)

    def test_worked_example_points(self):
        # FINDINGS section 5 and 11.6: P = (3, 0, 0), P' = (0.5, 0, 0.9), Q = (0.9, 0, 0.5).
        p = Cell.from_place("P", Place(3.0, 0.0, 0.0))
        self.assertAlmostEqual(math.degrees(p.tilt), 71.565, places=3)
        self.assertAlmostEqual(p.distance, math.sqrt(10.0), places=12)
        self.assertAlmostEqual(p.relative_departure, 2.0, places=12)
        p2 = Cell.from_place("P", Place(0.5, 0.0, 0.9))
        self.assertAlmostEqual(math.degrees(p2.tilt), 78.690, places=3)
        self.assertAlmostEqual(p2.distance, 0.5099, places=4)
        self.assertAlmostEqual(p2.relative_departure, 4.0, places=12)
        q = Cell.from_place("Q", Place(0.9, 0.0, 0.5))
        self.assertAlmostEqual(math.degrees(q.tilt), 60.945, places=3)
        self.assertAlmostEqual(q.departure, 0.4, places=12)

    def test_place_polar_round_trip(self):
        for h, az, d in [(0.5, 0.3, 0.4), (0.0, 4.0, 2.0), (0.9, 6.0, 0.4), (0.2, 1.0, 0.0)]:
            c = Cell("c", h, az, d)
            back = Cell.from_polar("c", c.tilt, c.azimuth, c.distance)
            self.assertAlmostEqual(back.height, h, places=12)
            self.assertAlmostEqual(back.departure, d, places=12)
            self.assertAlmostEqual(azimuth_difference(back.azimuth, az), 0.0, places=12)
            place = c.place()
            again = Cell.from_place("c", place)
            self.assertAlmostEqual(again.height, h, places=12)
            self.assertAlmostEqual(again.departure, d, places=12)
            self.assertAlmostEqual(departure(place), d, places=12)

    def test_from_a_and_pairing_convention(self):
        c = Cell("c", 0.5, 0.0, 0.4)
        self.assertEqual(c.from_a(), (0.9, 0.0, 0.5))
        u = c.unit_direction()
        self.assertAlmostEqual(math.hypot(*u), 1.0, places=12)

    def test_domain(self):
        bad = [
            lambda: Cell("c", 1.0, 0.0, 0.5),  # level with A: not an occupant (TC-020)
            lambda: Cell("c", 0.5, 0.0, -0.1),  # inside the cone
            lambda: Cell("c", -0.1, 0.0, 0.1),
            lambda: Cell("", 0.5, 0.0, 0.1),
            lambda: Cell("c", 0.5, math.nan, 0.1),
            lambda: Cell("c", 0.5, 0.0, 0.1, activation=1.5),
            lambda: Cell.from_polar("c", math.radians(40.0), 0.0, 0.5),  # inside the cone
            lambda: Cell.from_polar("c", math.pi / 2.0, 0.0, 0.5),  # level with A
            lambda: Cell.from_polar("c", math.radians(50.0), 0.0, 2.0),  # below the base plane
            lambda: Cell.from_place("c", Place(0.1, 0.0, 0.5)),
            lambda: Cell.from_place("c", Place(1.0, 0.0, 1.0)),
        ]
        for call in bad:
            with self.subTest(call=call), self.assertRaises(GeometryDomainError):
                call()

    def test_surface_cell_is_45_degrees(self):
        c = Cell("c", 0.4, 1.0, 0.0)
        self.assertAlmostEqual(c.tilt, math.pi / 4.0, places=12)
        self.assertEqual(c.tan_tilt, 1.0)

    def test_activation_is_carried_not_used(self):
        a = Cell("c", 0.5, 0.0, 0.4, activation=0.0)
        b = Cell("c", 0.5, 0.0, 0.4)
        self.assertEqual(a.place().x, b.place().x)
        self.assertEqual(a.activation, 0.0)


class ConfigurationTests(unittest.TestCase):
    def test_labels_order_and_duplicates(self):
        conf = Configuration([Cell("b", 0.5, 0.0, 0.1), Cell("a", 0.2, 1.0, 0.3)])
        self.assertEqual(conf.labels, ["a", "b"])
        self.assertEqual(len(conf.places()), 2)
        with self.assertRaises(GeometryDomainError):
            Configuration([Cell("a", 0.5, 0.0, 0.1), Cell("a", 0.2, 1.0, 0.3)])

    def test_from_places_keeps_old_api(self):
        places = [Place(1.2, 0.0, 0.3), Place(-0.2, 1.1, 0.5)]
        conf = Configuration.from_places(places)
        self.assertEqual(conf.labels, ["c1", "c2"])
        for p, q in zip(places, conf.places()):
            self.assertAlmostEqual(p.x, q.x, places=12)
            self.assertAlmostEqual(p.y, q.y, places=12)
            self.assertEqual(p.height, q.height)

    def test_labels_with_numbers_keep_numeric_order(self):
        places = [Place(1.0 + 0.01 * k, 0.0, 0.2) for k in range(12)]
        conf = Configuration.from_places(places)
        self.assertEqual(conf.labels[:3], ["c1", "c2", "c3"])
        self.assertEqual(conf.labels[-1], "c12")
        for p, q in zip(places, conf.places()):
            self.assertAlmostEqual(p.x, q.x, places=12)

    def test_presence_gate_is_explicit_and_off_by_default(self):
        conf = Configuration([Cell("a", 0.5, 0.0, 0.1, activation=0.0), Cell("b", 0.5, 2.0, 0.1, activation=0.5),
                              Cell("c", 0.5, 4.0, 0.1)])
        self.assertEqual(len(conf.places()), 3)  # D13 undecided: no gate unless asked
        self.assertEqual([c.label for c in conf.cells(presence_gate=0.04)], ["b", "c"])


class RouteBookkeepingTests(unittest.TestCase):
    base = Cell("x", 0.5, 0.0, 0.4)

    def test_departure_out_at_fixed_height(self):
        r = route("x", self.base, self.base.moved(departure=0.6))
        self.assertTrue(r.drew_out and r.tilt_rose and r.farther_from_a)
        self.assertFalse(r.turned or r.drew_in or r.tilt_fell or r.along_a_ray)
        self.assertTrue(r.a_dominated_out and not r.a_dominated_in)

    def test_motion_along_a_ray_changes_departure_not_tilt(self):
        new = self.base.moved_polar(distance=self.base.distance * 1.5)
        r = route("x", self.base, new)
        self.assertTrue(r.along_a_ray and r.drew_out and r.farther_from_a and r.fell)
        self.assertFalse(r.tilt_rose or r.tilt_fell or r.turned)

    def test_turn_keeps_identity(self):
        new = self.base.moved(azimuth=1.0)
        book = route_book(Configuration([self.base]), Configuration([new]))
        r = book.routes["x"]
        self.assertTrue(r.persists and r.turned)
        self.assertFalse(r.drew_in or r.drew_out or r.tilt_rose or r.tilt_fell)
        self.assertAlmostEqual(r.d_azimuth, 1.0, places=12)
        self.assertEqual(book.turned, ["x"])
        self.assertFalse(book.growth_event_departure or book.growth_event_tilt)

    def test_turn_across_zero_is_small(self):
        a = Cell("x", 0.5, 6.2, 0.4)
        b = a.moved(azimuth=0.1)
        self.assertAlmostEqual(route("x", a, b).d_azimuth, 0.1 + 2.0 * math.pi - 6.2, places=12)

    def test_senses_can_disagree(self):
        # FINDINGS 5: P -> P' raises tilt and lowers departure.
        p = Cell.from_place("x", Place(3.0, 0.0, 0.0))
        p2 = Cell.from_place("x", Place(0.5, 0.0, 0.9))
        r = route("x", p, p2)
        self.assertTrue(r.tilt_rose and r.drew_in and r.nearer_to_a and r.rose)
        book = route_book(Configuration([p]), Configuration([p2]))
        self.assertTrue(book.growth_event_tilt and book.shrink_event_departure)
        self.assertFalse(book.growth_event_departure or book.shrink_event_tilt)

    def test_rise_at_fixed_axis_distance(self):
        q = Cell.from_place("x", Place(0.9, 0.0, 0.5))
        q2 = Cell.from_place("x", Place(0.9, 0.0, 0.7))
        r = route("x", q, q2)
        self.assertTrue(r.rose and r.tilt_rose and r.drew_out)

    def test_appear_and_cease(self):
        a = Configuration([self.base])
        b = Configuration([Cell("y", 0.3, 1.0, 0.2)])
        book = route_book(a, b)
        self.assertEqual(book.appeared, ["y"])
        self.assertEqual(book.ceased, ["x"])
        self.assertTrue(book.growth_event_departure and book.shrink_event_departure)
        s = book.summary()
        self.assertEqual(s["appeared"], ["y"])
        self.assertTrue(s["growth_event"]["tilt"])

    def test_a_dominance(self):
        near = Cell("x", 0.8, 0.0, 0.2)
        far = near.moved_polar(distance=near.distance * 2.0)
        self.assertTrue(a_dominates(near, far))
        self.assertFalse(a_dominates(far, near))
        turned = far.moved(azimuth=2.5)
        self.assertFalse(a_dominates(near, turned))


if __name__ == "__main__":
    unittest.main()
