# SPDX-License-Identifier: MIT
"""The sector rule, interior share and one-cell closed forms (obelisk.polar). Pure Python."""
import math
import unittest

from obelisk import polar
from obelisk.cells import Cell
from obelisk.geometry import Place, cone_volume


def cell_place(height, tan_tilt, azimuth=0.0):
    depth = 1.0 - height
    r = tan_tilt * depth
    return Place(r * math.cos(azimuth), r * math.sin(azimuth), height)


class ClosedFormTests(unittest.TestCase):
    def test_hand_checks_from_findings(self):
        # FINDINGS 11.6: Omega(5) = 0.4054; P' 0.0179; P'' 0.1230; Q' 0.0801. The hand check there
        # rounds arcsin(sqrt(26)/(5 sqrt(2))) to 0.8052; it is 0.80540, so Omega(5) = 0.40589.
        self.assertAlmostEqual(polar.tent_solid_angle(5.0), 0.40589, places=5)
        self.assertAlmostEqual(polar.sector_gap_one_cell(5.0, math.hypot(0.5, 0.1)), 0.0179, places=4)
        self.assertAlmostEqual(polar.sector_gap_one_cell(5.0, math.hypot(0.95, 0.19)), 0.1230, places=4)
        self.assertAlmostEqual(polar.sector_gap_one_cell(3.0, math.hypot(0.9, 0.3)), 0.0801, places=4)
        # FINDINGS 5: iota 0.1655, 0.2918, 0.3735.
        self.assertAlmostEqual(polar.interior_share_one_cell(1.8), 0.1655, places=4)
        self.assertAlmostEqual(polar.interior_share_one_cell(3.0), 0.2918, places=4)
        self.assertAlmostEqual(polar.interior_share_one_cell(5.0), 0.3735, places=4)
        # One-cell shadow = hull gap at P (h = 0, R = 3): FINDINGS 11.6 fan/hull 0.5325.
        self.assertAlmostEqual(polar.shadow_gap_one_cell(0.0, 3.0), 0.5325, places=4)

    def test_limits(self):
        self.assertEqual(polar.tent_solid_angle(1.0), 0.0)
        self.assertAlmostEqual(polar.tent_solid_angle(1e9), math.pi * (math.sqrt(2.0) - 1.0) / 2.0, places=6)
        self.assertEqual(polar.interior_share_one_cell(1.0), 0.0)
        self.assertAlmostEqual(polar.interior_share_one_cell(1e12), 0.5, places=9)
        self.assertEqual(polar.shadow_gap_one_cell(0.3, 1.0), 0.0)
        with self.assertRaises(ValueError):
            polar.sector_gap_one_cell(2.0, 1.5)  # beyond sqrt(2)

    def test_omega_forms_agree(self):
        # FINDINGS's form and the derivation's form sqrt(2) phi_t - 2 arcsin(sin(phi_t) / sqrt(2)).
        for big_r in (1.1, 1.8, 3.0, 5.0, 40.0):
            phi = math.acos(1.0 / big_r)
            other = math.sqrt(2.0) * phi - 2.0 * math.asin(math.sin(phi) / math.sqrt(2.0))
            self.assertAlmostEqual(polar.tent_solid_angle(big_r), other, places=12)


class NumericAgainstClosedFormTests(unittest.TestCase):
    def test_self_check(self):
        rows = polar.self_check()
        self.assertGreaterEqual(len(rows), 6)

    def test_sector_closed_form_domain_is_sqrt2(self):
        # Exact to rounding for s <= sqrt(2) (1 < s included); different beyond.
        for height, big_r in [(0.5, 1.8), (0.3, 1.0 / 0.7), (0.2, 1.1)]:
            place = cell_place(height, big_r)
            s = math.hypot(place.x, 1.0 - height)
            self.assertGreater(s, 1.0)
            self.assertLessEqual(s, math.sqrt(2.0))
            self.assertAlmostEqual(polar.sector_rule([place]).gap, polar.sector_gap_one_cell(big_r, s), places=12)
        place = cell_place(0.0, 1.2)
        s = math.hypot(1.2, 1.0)
        self.assertGreater(s ** 3 / 3.0 * polar.tent_solid_angle(1.2) - polar.sector_rule([place]).gap, 1e-3)

    def test_sector_beyond_sqrt2_converges(self):
        # s > sqrt(2) with h > 0: the curvature jump where the extent switches from base plane to ball is a breakpoint.
        for place in (Place(3.0, 0.0, 0.3), Place(1.4, 0.0, 0.2), Place(2.0, 0.5, 0.1)):
            default = polar.sector_gap_estimate([place])[0]
            fine = polar.sector_gap_estimate([place], n_sub=400)[0]
            self.assertAlmostEqual(default, fine, places=11)

    def test_interior_share_at_any_azimuth(self):
        for az in (0.0, 1.0, 3.0, 5.5):
            self.assertAlmostEqual(polar.interior_share([cell_place(0.6, 2.5, az)]),
                                   polar.interior_share_one_cell(2.5), places=12)

    def test_sector_beyond_closed_form_matches_monte_carlo(self):
        places = [Place(3.0, 0.0, 0.0), Place(-0.4, 1.0, 0.3)]
        value = polar.sector_rule(places).gap
        mc, err = polar.monte_carlo_gap(places, "sector", samples=20_000, seed=4)
        self.assertLess(abs(value - mc), 4.0 * err + 0.005, (value, mc, err))

    def test_shadow_closed_form_matches_monte_carlo(self):
        for place in (Place(3.0, 0.0, 0.0), Place(0.9, 0.0, 0.5), Place(0.0, -1.2, 0.3)):
            closed = polar.shadow_gap_one_cell(place.height, place.axis_distance / (1.0 - place.height))
            mc, err = polar.monte_carlo_gap([place], "shadow", samples=20_000, seed=2)
            self.assertLess(abs(closed - mc), 4.0 * err + 0.003, (place, closed, mc, err))


class SectorRuleTests(unittest.TestCase):
    def test_empty_and_surface(self):
        self.assertEqual(polar.sector_rule([]).gap, 0.0)
        self.assertEqual(polar.sector_rule([]).volume, cone_volume())
        surface = [Place(0.7, 0.0, 0.3), Place(0.0, -0.5, 0.5), Place(1.0, 0.0, 0.0)]
        self.assertEqual(polar.sector_rule(surface).gap, 0.0)
        self.assertEqual(polar.interior_share(surface), 0.0)

    def test_bracket_contains_value(self):
        rule = polar.sector_rule([Place(1.0, 0.5, 0.2), Place(-0.3, 1.3, 0.6)])
        self.assertLessEqual(rule.lower, rule.volume)
        self.assertGreaterEqual(rule.upper, rule.volume)
        self.assertEqual(rule.discretisation_error, 0.0)

    def test_disjoint_wedges_add_and_overlaps_do_not(self):
        a, b = cell_place(0.7, 3.0, 0.0), cell_place(0.7, 3.0, math.pi)
        one = polar.sector_rule([a]).gap
        self.assertAlmostEqual(polar.sector_rule([a, b]).gap, 2.0 * one, places=12)  # FINDINGS 11.6: 0.0801 -> 0.1602
        self.assertAlmostEqual(polar.interior_share([a, b]), 2.0 * polar.interior_share([a]), places=12)
        self.assertAlmostEqual(polar.sector_rule([a, a]).gap, one, places=12)
        c = cell_place(0.7, 3.0, 0.5)
        self.assertLess(polar.sector_rule([a, c]).gap, 2.0 * one)

    def test_rotation_invariance(self):
        base = [Place(1.2, 0.0, 0.3), Place(-0.2, 1.1, 0.5)]
        angle = 0.7
        rotated = [Place(p.x * math.cos(angle) - p.y * math.sin(angle), p.x * math.sin(angle) + p.y * math.cos(angle), p.height)
                   for p in base]
        self.assertAlmostEqual(polar.sector_rule(base).gap, polar.sector_rule(rotated).gap, places=10)
        self.assertAlmostEqual(polar.interior_share(base), polar.interior_share(rotated), places=10)

    def test_union_contains_each_member(self):
        places = [Place(1.0, 0.5, 0.2), Place(-0.3, 1.3, 0.6), Place(0.2, -1.0, 0.0)]
        whole = polar.sector_rule(places).gap
        for p in places:
            self.assertLessEqual(polar.sector_rule([p]).gap, whole + 1e-12)


class PathTests(unittest.TestCase):
    """FINDINGS 8 and 11.8: the two paths the viewer also demonstrates."""

    def test_path_a_down_a_ray_from_a(self):
        alpha = math.radians(70.0)
        distances = [0.3 + 0.1 * k for k in range(10)]  # 0.3 .. 1.2
        iotas, sectors, shadows = [], [], []
        for s in distances:
            c = Cell.from_polar("x", alpha, 0.0, s)
            iotas.append(polar.interior_share([c.place()]))
            sectors.append(polar.sector_rule([c.place()]).gap)
            shadows.append(polar.shadow_gap_one_cell(c.height, c.tan_tilt))
        for value in iotas:
            self.assertAlmostEqual(value, iotas[0], places=12)  # interior share flat
        for s, g in zip(distances, sectors):
            self.assertAlmostEqual(g / s ** 3, sectors[0] / distances[0] ** 3, places=10)  # sector as s^3
        self.assertEqual(shadows, sorted(shadows))
        self.assertGreater(shadows[-1], shadows[0])  # shadow gap rising

    def test_path_b_tilt_at_fixed_distance(self):
        s = 0.9
        tilts = [math.radians(50.0 + 5.0 * k) for k in range(8)]  # 50 .. 85 degrees
        rows = []
        for a in tilts:
            c = Cell.from_polar("x", a, 0.0, s)
            rows.append((polar.interior_share([c.place()]), polar.sector_rule([c.place()]).gap,
                         polar.shadow_gap_one_cell(c.height, c.tan_tilt)))
        for k in range(3):
            series = [r[k] for r in rows]
            self.assertTrue(all(b > a for a, b in zip(series, series[1:])), (k, series))


class MembershipTests(unittest.TestCase):
    def test_shadow_membership(self):
        p = Place(3.0, 0.0, 0.0)
        self.assertTrue(polar.in_shadow_of(Place(2.0, 0.0, 0.0), p))
        self.assertTrue(polar.in_shadow_of(Place(1.5, 0.0, 0.3), p))
        self.assertFalse(polar.in_shadow_of(Place(0.5, 0.0, 0.9), p))  # P' is outside P's shadow
        self.assertFalse(polar.in_shadow_of(Place(-2.0, 0.0, 0.0), p))
        self.assertTrue(polar.in_shadow_of(p, p))

    def test_sector_membership(self):
        p = Place(0.95, 0.0, 0.81)
        self.assertTrue(polar.in_sector_of(Place(0.5, 0.0, 0.9), p))  # same A-ray, nearer
        self.assertFalse(polar.in_sector_of(Place(1.9, 0.0, 0.62), p))  # same A-ray, farther
        self.assertTrue(polar.in_sector_of(p, p))

    def test_fan_contains_cell_and_cone(self):
        c = Cell("x", 0.5, 1.0, 0.4)
        self.assertTrue(polar.in_fan_of(c.unit_direction(), c.place()))
        self.assertTrue(polar.in_fan_of((0.0, 0.0, 1.0), c.place()))
        self.assertFalse(polar.in_fan_of((math.cos(1.0 + math.pi), math.sin(1.0 + math.pi), 0.3), c.place()))


class NearSurfaceSolidAngleTests(unittest.TestCase):
    """Tracker #28: Omega(R) cancelled to a negative value near R = 1 (-9e-9 at R = 1 + 4e-16)."""

    def test_omega_is_non_negative_and_follows_its_leading_term(self):
        for e in (4.4e-16, 1e-14, 1e-12, 1e-10, 1e-8, 1e-6):
            big_r = 1.0 + e
            u = (big_r - 1.0) * (big_r + 1.0)
            omega = polar.tent_solid_angle(big_r)
            self.assertGreaterEqual(omega, 0.0, e)
            if e >= 1e-12:   # (sqrt 2 / 12) u^(3/2), relative error O(u)
                self.assertAlmostEqual(omega / (math.sqrt(2.0) / 12.0 * u ** 1.5), 1.0, delta=1e-5, msg=e)

    def test_omega_is_unchanged_away_from_the_surface(self):
        # Above OMEGA_STABLE_BELOW the original expression is used, bit for bit; just below it the
        # two forms agree to the original's accuracy there (relative 1.6e-13 at R = 1.1).
        def original(big_r):
            return (math.sqrt(2.0) * math.acos(1.0 / big_r)
                    + 2.0 * math.asin(math.sqrt(1.0 + big_r * big_r) / (math.sqrt(2.0) * big_r)) - math.pi)
        for big_r in (1.1, 1.5, 2.0, 5.0, 40.0):
            self.assertEqual(polar.tent_solid_angle(big_r), original(big_r))
        below = polar.OMEGA_STABLE_BELOW * (1.0 - 1e-12)
        self.assertAlmostEqual(polar.tent_solid_angle(below) / original(below), 1.0, delta=1e-12)



class NearSurfaceSeriesSpeedupTests(unittest.TestCase):
    """Tracker #34: the series' coefficients are built once instead of on every call. The sums must be
    bit-identical to the #28 formulation (the protocols compare runs bit for bit).

    A regression tripwire, not the evidence. Its 4 300 points catch any change that moves the last bit on a
    sizeable share of inputs, but they missed a one-ulp change to the u^4 coefficient that the bench caught on
    6 of 202 124 points (review F4). The evidence is the construction (same floats, same operations, same
    order) and the dense comparison in archive/records/runs/20261026-software-housekeeping (bench.py compare). And
    ``_omega_28`` reads ``polar._OMEGA_SERIES``, so it checks the derived tuple, not the series itself
    (NearSurfaceSolidAngleTests covers that).
    """

    @staticmethod
    def _e_28(big_r):   # tan_minus_angle's series as written under tracker #28
        u = (big_r - 1.0) * (big_r + 1.0)
        acc = 0.0
        for k in range(40, 0, -1):
            acc = acc * u + (1.0 if k % 2 else -1.0) / (2 * k + 1)
        return math.sqrt(u) * u * acc

    @staticmethod
    def _omega_28(big_r):   # tent_solid_angle's series as written under tracker #28
        u = (big_r - 1.0) * (big_r + 1.0)
        acc = 0.0
        for c in reversed(polar._OMEGA_SERIES):
            acc = acc * u + c
        return math.sqrt(2.0) * math.sqrt(u) * u * acc

    def test_series_values_are_bit_identical(self):
        points = [1.0 + 0.1 * k / 4000 for k in range(1, 4000)]
        points += [1.0 + 10.0 ** (-16.0 + 15.0 * k / 300) for k in range(300)]
        points.append(polar.OMEGA_STABLE_BELOW * (1.0 - 1e-15))
        for big_r in points:
            self.assertLess(big_r, polar.OMEGA_STABLE_BELOW)
            self.assertEqual(polar.tan_minus_angle(big_r), self._e_28(big_r), big_r)
            self.assertEqual(polar.tent_solid_angle(big_r), self._omega_28(big_r), big_r)

    def test_coefficients_are_the_series(self):
        self.assertEqual(len(polar._E_HORNER), polar._E_TERMS)
        self.assertEqual(polar._E_HORNER[-1], 1.0 / 3.0)
        self.assertEqual(polar._E_HORNER[-2], -1.0 / 5.0)
        self.assertEqual(polar._OMEGA_HORNER, tuple(reversed(polar._OMEGA_SERIES)))


if __name__ == "__main__":
    unittest.main()
