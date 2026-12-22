"""Checks of canon/geometry.md 6.5, the meridional swap, against canon_model.py.

Items 1, 2 and the algebra of items 3, 5 and 6 are proved in math/lean/Obelisk/Swap.lean.
This file repeats them on exact grids and also covers what the Lean slice does not reach:
the apex limit (item 3), the failed extension on the centerline (item 4), area (item 5), and
the three-dimensional statements and volumes (item 6). These are finite numerical checks.
They are evidence, not proof.

Run from the repository root:

    PYTHONPATH=math/py /usr/bin/python3 -m unittest discover -s math/py/canon -v
"""

import math
import unittest
from fractions import Fraction as F

from obelisk_canon import canon_model as cm
from obelisk_canon.canon_model import OutOfDomainError, Point

N = 16
STEP = F(1, N)
VALUES = cm.frange(0, 1, STEP)          # closed under x -> 1 - x, so the grid maps to itself
THETAS = [0, F(1), 3.0, 6.0]
GRID = [Point(r, t, h) for r in VALUES for h in VALUES for t in THETAS]
E_OPEN = [p for p in GRID if cm.in_E_open(p)]
I_OPEN = [p for p in GRID if cm.in_I_open(p)]
GAMMA0 = [p for p in GRID if cm.in_Gamma0(p)]
APEX = Point(0, 0, 1)


def sq_dist_to_apex(p):
    """Squared Euclidean distance to the apex, exact. It does not depend on theta."""
    return p.r ** 2 + (1 - p.h) ** 2


# --- exact integration of polynomials in h over [0, 1] -----------------------------------


def poly_mul(a, b):
    out = [F(0)] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            out[i + j] += F(x) * F(y)
    return out


def poly_sub(a, b):
    n = max(len(a), len(b))
    a, b = list(a) + [0] * (n - len(a)), list(b) + [0] * (n - len(b))
    return [F(x) - F(y) for x, y in zip(a, b)]


def integrate_0_1(p):
    return sum(F(c) / (k + 1) for k, c in enumerate(p))


ONE = [1]
ONE_MINUS_H = [1, -1]
H = [0, 1]


def volume_over_pi(inner, outer):
    """Volume / pi of {0 <= h <= 1, inner(h) <= r <= outer(h), all theta}.

    With volume element r dr dtheta dh, the r and theta integrals give pi*(outer² - inner²).
    """
    return integrate_0_1(poly_sub(poly_mul(outer, outer), poly_mul(inner, inner)))


def riemann_volume_over_pi(member, n=64):
    """Midpoint sum of 2 r dr dh over [0, 1]², with exact rational midpoints.

    `member(r, h)` returns 1 inside, 0 outside and 1/2 on the line r + h = 1, where the
    midpoint cell is cut in half by the conical surface.
    """
    total = F(0)
    for i in range(n):
        r = F(2 * i + 1, 2 * n)
        for j in range(n):
            h = F(2 * j + 1, 2 * n)
            total += member(r, h) * 2 * r
    return total / (n * n)


class TestDomains(unittest.TestCase):
    """The three domains of 6.5 and the canonical domains they are cut from."""

    def test_grid_is_not_vacuous(self):
        self.assertGreater(len(E_OPEN), 100)
        self.assertGreater(len(I_OPEN), 100)
        self.assertGreater(len(GAMMA0), 10)

    def test_domains_are_pairwise_disjoint(self):
        for p in GRID:
            self.assertLessEqual(cm.in_E_open(p) + cm.in_I_open(p) + cm.in_Gamma0(p), 1)

    def test_E_open_is_the_cell_domain_without_the_surface(self):
        for p in GRID:
            self.assertEqual(cm.in_E_open(p), cm.is_cell(p) and not cm.on_conical_surface(p))

    def test_I_open_is_the_interior_without_the_centerline(self):
        for p in GRID:
            self.assertEqual(cm.in_I_open(p), cm.is_interior(p) and p.r != 0)

    def test_Gamma0_is_the_surface_below_the_apex(self):
        for p in GRID:
            self.assertEqual(cm.in_Gamma0(p), cm.on_conical_surface(p) and not cm.is_apex(p))

    def test_boundary_members(self):
        self.assertTrue(cm.in_E_open(Point(1, 0, 0)) is False)       # the rim is on Γ₀
        self.assertTrue(cm.in_Gamma0(Point(1, 0, 0)))
        self.assertTrue(cm.in_E_open(Point(1, 0, F(1, 2))))          # r = 1 is in E°
        self.assertTrue(cm.in_I_open(Point(F(1, 2), 0, 0)))          # h = 0 is in I°
        self.assertFalse(cm.in_I_open(Point(0, 0, F(1, 2))))         # the centerline is not


class TestItem1Bijection(unittest.TestCase):

    def test_swap_sends_E_open_into_I_open_and_back(self):
        for p in E_OPEN:
            self.assertTrue(cm.in_I_open(cm.swap(p)))
        for p in I_OPEN:
            self.assertTrue(cm.in_E_open(cm.swap(p)))

    def test_swap_is_its_own_inverse(self):
        for p in E_OPEN + I_OPEN + GAMMA0:
            self.assertEqual(cm.swap(cm.swap(p)), p)

    def test_images_are_the_whole_of_the_other_domain(self):
        self.assertEqual({cm.swap(p) for p in E_OPEN}, set(I_OPEN))
        self.assertEqual({cm.swap(p) for p in I_OPEN}, set(E_OPEN))
        self.assertEqual(len(E_OPEN), len(I_OPEN))

    def test_swap_keeps_theta_and_exchanges_r_with_D(self):
        for p in E_OPEN + I_OPEN:
            q = cm.swap(p)
            self.assertEqual(q.theta, p.theta)
            self.assertEqual((q.r, cm.D(q.h)), (cm.D(p.h), p.r))
            self.assertGreater(p.r, 0)                  # theta is unique on both domains

    def test_edges_of_the_domains(self):
        # r = 1 in E° goes to h = 0 in I°; h = 0 in I° goes to r = 1 in E°.
        self.assertEqual(cm.swap(Point(1, 0, F(1, 4))), Point(F(3, 4), 0, 0))
        self.assertEqual(cm.swap(Point(F(3, 4), 0, 0)), Point(1, 0, F(1, 4)))
        # Just off the interface on either side.
        e = F(1, 10 ** 9)
        p = Point(F(1, 2) + e, 0, F(1, 2))
        self.assertTrue(cm.in_E_open(p))
        self.assertEqual(cm.swap(p), Point(F(1, 2), 0, F(1, 2) - e))
        self.assertTrue(cm.in_I_open(cm.swap(p)))


class TestItem2FixedInterface(unittest.TestCase):

    def test_swap_fixes_every_point_of_Gamma0(self):
        for p in GAMMA0:
            self.assertEqual(cm.swap(p), p)

    def test_no_other_grid_point_of_the_domains_is_fixed(self):
        for p in E_OPEN + I_OPEN:
            self.assertNotEqual(cm.swap(p), p)


class TestItem3Apex(unittest.TestCase):

    def test_distance_to_the_apex_is_preserved_exactly(self):
        for p in E_OPEN + I_OPEN + GAMMA0:
            self.assertEqual(sq_dist_to_apex(cm.swap(p)), sq_dist_to_apex(p))

    def test_images_approach_the_apex_whatever_the_angle(self):
        for k in range(1, 13):
            e = F(1, 10 ** k)
            for t in THETAS:
                from_E = Point(2 * e, t, 1 - e)       # 1 - h = e < r = 2e <= 1
                from_I = Point(e / 2, t, 1 - e)       # 0 < r = e/2 < 1 - h = e
                from_G = Point(e, t, 1 - e)           # r = 1 - h
                self.assertTrue(cm.in_E_open(from_E) and cm.in_I_open(from_I)
                                and cm.in_Gamma0(from_G))
                for p in (from_E, from_I, from_G):
                    source, image = cm.distance(p, APEX), cm.distance(cm.swap(p), APEX)
                    self.assertAlmostEqual(image, source, delta=1e-15 + 1e-12 * source)
                    self.assertLess(image, 3 * float(e))

    def test_the_apex_itself_is_outside_the_three_domains(self):
        self.assertFalse(cm.in_E_open(APEX) or cm.in_I_open(APEX) or cm.in_Gamma0(APEX))
        with self.assertRaises(OutOfDomainError):
            cm.swap(APEX)
        # The formula sends apex coordinates to apex coordinates, which is the extension.
        self.assertEqual(cm.swap_formula(0, 1), (0, 1))


class TestItem4Centerline(unittest.TestCase):

    def test_centerline_points_are_outside_the_domain_of_the_swap(self):
        for h in cm.frange(0, F(15, 16), STEP):
            p = Point(0, 0, h)
            self.assertFalse(cm.in_E_open(p) or cm.in_I_open(p) or cm.in_Gamma0(p))
            with self.assertRaises(OutOfDomainError):
                cm.swap(p)

    def test_the_formula_would_leave_both_domains(self):
        for h in cm.frange(0, F(15, 16), STEP):
            r2, h2 = cm.swap_formula(0, h)
            self.assertGreater(r2, 0)
            self.assertEqual(h2, 1)
            q = Point(r2, 0, h2)
            self.assertFalse(cm.is_cell(q))
            self.assertFalse(cm.is_interior(q))

    def test_no_continuous_extension_below_the_apex(self):
        # Sources at two angles close in on one centerline point. Their images stay apart.
        t1, t2 = 0, 3.0
        chord = 2 * abs(math.sin((t2 - t1) / 2))
        for h in (0, F(1, 4), F(3, 4)):
            for k in range(1, 13):
                e = F(1, 10 ** k)
                p1, p2 = Point(e, t1, h), Point(e, t2, h)
                self.assertTrue(cm.in_I_open(p1) and cm.in_I_open(p2))
                self.assertAlmostEqual(cm.distance(p1, p2), float(e) * chord, places=12)
                self.assertAlmostEqual(cm.distance(cm.swap(p1), cm.swap(p2)),
                                       float(1 - h) * chord, places=12)
            self.assertLess(cm.distance(p1, p2), 1e-11)
            self.assertGreater(cm.distance(cm.swap(p1), cm.swap(p2)), 0.49)

    def test_contrast_at_the_apex_the_images_do_come_together(self):
        t1, t2 = 0, 3.0
        e = F(1, 10 ** 12)
        p1, p2 = Point(e / 2, t1, 1 - e), Point(e / 2, t2, 1 - e)
        self.assertLess(cm.distance(cm.swap(p1), cm.swap(p2)), 1e-11)


class TestItem5MeridionalPlane(unittest.TestCase):

    M = ((0, -1), (-1, 0))      # linear part of (r, h) -> (1 - h, 1 - r)

    def test_formula_is_the_affine_map_with_this_linear_part(self):
        (a, b), (c, d) = self.M
        for p in E_OPEN + I_OPEN + GAMMA0:
            q = cm.swap(p)
            self.assertEqual((q.r, q.h), (a * p.r + b * p.h + 1, c * p.r + d * p.h + 1))

    def test_determinant_is_minus_one(self):
        (a, b), (c, d) = self.M
        self.assertEqual(a * d - b * c, -1)
        self.assertEqual(abs(a * d - b * c), 1)

    def test_linear_part_is_orthogonal(self):
        (a, b), (c, d) = self.M
        self.assertEqual(((a * a + c * c, a * b + c * d), (a * b + c * d, b * b + d * d)),
                         ((1, 0), (0, 1)))

    def test_it_is_the_reflection_across_r_plus_h_equals_one(self):
        for p in E_OPEN + I_OPEN + GAMMA0:
            q = cm.swap(p)
            s = p.r + p.h - 1
            self.assertEqual((q.r, q.h), (p.r - s, p.h - s))        # p - (r+h-1)(1,1)
            self.assertEqual((p.r + q.r) / 2 + (p.h + q.h) / 2, 1)  # midpoint on the mirror
            self.assertEqual(q.r - p.r, q.h - p.h)                  # along the normal (1,1)

    def test_meridional_distances_are_preserved_exactly(self):
        pts = [p for p in E_OPEN + I_OPEN + GAMMA0 if p.theta == 0][::7]
        for p in pts:
            for q in pts:
                sp, sq = cm.swap(p), cm.swap(q)
                self.assertEqual((sp.r - sq.r) ** 2 + (sp.h - sq.h) ** 2,
                                 (p.r - q.r) ** 2 + (p.h - q.h) ** 2)

    def test_orientation_reverses_and_unsigned_area_is_preserved(self):
        def signed_area(a, b, c):
            return ((b.r - a.r) * (c.h - a.h) - (c.r - a.r) * (b.h - a.h)) / 2

        tri = (Point(F(3, 4), 0, F(1, 2)), Point(1, 0, F(1, 2)), Point(1, 0, F(7, 8)))
        self.assertTrue(all(cm.in_E_open(p) for p in tri))
        before = signed_area(*tri)
        after = signed_area(*(cm.swap(p) for p in tri))
        self.assertNotEqual(before, 0)
        self.assertEqual(after, -before)


class TestItem6ThreeDimensions(unittest.TestCase):

    def test_volume_factor_is_strictly_between_zero_and_one_on_E_open(self):
        for p in E_OPEN:
            j = (1 - p.h) / p.r
            self.assertTrue(0 < j < 1)
        for p in I_OPEN:                                 # and above one on I°
            self.assertGreater((1 - p.h) / p.r, 1)
        for p in GAMMA0:                                 # and exactly one on Γ₀
            self.assertEqual((1 - p.h) / p.r, 1)

    def test_not_a_three_dimensional_isometry(self):
        # Two points at the same (r, h) and different angles. Their distance is scaled by
        # (1 - h)/r, which is not 1 off the interface.
        for r, h in ((F(3, 4), F(1, 2)), (1, F(1, 4)), (F(1, 4), F(1, 4))):
            p, q = Point(r, 0, h), Point(r, 1.0, h)
            before = cm.distance(p, q)
            after = cm.distance(cm.swap(p), cm.swap(q))
            self.assertAlmostEqual(after / before, float((1 - h) / r), places=12)
            self.assertNotAlmostEqual(after, before, places=3)
        # On the interface the two agree.
        p, q = Point(F(1, 2), 0, F(1, 2)), Point(F(1, 2), 1.0, F(1, 2))
        self.assertAlmostEqual(cm.distance(cm.swap(p), cm.swap(q)), cm.distance(p, q),
                               places=12)

    def test_volumes_exact(self):
        self.assertEqual(volume_over_pi([0], ONE_MINUS_H), F(1, 3))          # vol(C) = π/3
        self.assertEqual(volume_over_pi(ONE_MINUS_H, ONE), F(2, 3))          # cells: 2π/3
        self.assertEqual(volume_over_pi([0], ONE), F(1))                     # envelope: π
        # ∫ over E° of J_3D: 2π ∫₀¹ (1 - h)·(1 - (1 - h)) dh = π/3, the volume of I°.
        j_integral = 2 * integrate_0_1(poly_mul(ONE_MINUS_H, H))
        self.assertEqual(j_integral, F(1, 3))
        self.assertEqual(j_integral, volume_over_pi([0], ONE_MINUS_H))
        # The swap does not preserve volume: E° and its image I° have different volumes.
        self.assertNotEqual(volume_over_pi(ONE_MINUS_H, ONE), volume_over_pi([0], ONE_MINUS_H))

    def test_volumes_by_an_independent_midpoint_sum(self):
        def weight(inside):
            def member(r, h):
                if r + h == 1:
                    return F(1, 2)
                return 1 if inside(Point(r, 0, h)) else 0
            return member

        cone = riemann_volume_over_pi(weight(cm.in_cone))
        cells = riemann_volume_over_pi(weight(cm.is_cell))
        self.assertAlmostEqual(float(cone), 1 / 3, delta=1e-3)
        self.assertAlmostEqual(float(cells), 2 / 3, delta=1e-3)
        self.assertEqual(cone + cells, 1)                # together they fill the envelope

    def test_swap_is_not_defined_beyond_the_unit_radius(self):
        p = Point(F(3, 2), 0, F(1, 2))                   # an exterior site, not a cell
        self.assertTrue(cm.is_exterior_site(p))
        self.assertFalse(cm.in_E_open(p) or cm.in_I_open(p) or cm.in_Gamma0(p))
        with self.assertRaises(OutOfDomainError):
            cm.swap(p)
        self.assertLess(cm.swap_formula(p.r, p.h)[1], 0)  # the formula would go below h = 0

    def test_swap_is_not_defined_outside_the_height_range(self):
        for p in (Point(F(1, 2), 0, F(-1, 8)), Point(F(1, 2), 0, 1), Point(F(1, 2), 0, F(9, 8))):
            with self.assertRaises(OutOfDomainError):
                cm.swap(p)


if __name__ == "__main__":
    unittest.main()
