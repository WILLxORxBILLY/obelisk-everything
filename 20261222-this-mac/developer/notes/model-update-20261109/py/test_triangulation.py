"""Checks for R9 of notes/model-update-20261109/THE-THREAD-PROVED.md: the triangle of a cell in reality, A,
and its setpoint on the cone. Agent-written 2026-11-09. Standard library only. Metric coordinates, c = 1,
round cross-section. A point is (D, X, Z); A = (0, 0, 0)."""
import math
import random
import unittest


def mink(p, q):
    return -p[0] * q[0] + p[1] * q[1] + p[2] * q[2]


def sub(p, q):
    return (p[0] - q[0], p[1] - q[1], p[2] - q[2])


def lean(p):
    return math.hypot(p[1], p[2])


def setpoint(q):
    """The null projection of q onto A's cone in q's own direction: ((D + rho)/2) (1, u)."""
    d, r = q[0], lean(q)
    ux, uz = q[1] / r, q[2] / r
    lam = (d + r) / 2
    return (lam, lam * ux, lam * uz)


def area(p, q):
    """Euclidean area of the triangle (A, p, q)."""
    cx = p[1] * q[2] - p[2] * q[1]
    cy = p[2] * q[0] - p[0] * q[2]
    cz = p[0] * q[1] - p[1] * q[0]
    return 0.5 * math.sqrt(cx * cx + cy * cy + cz * cz)


def random_reality(rng):
    d = rng.uniform(0.0, 3.0)
    r = d + rng.uniform(1e-3, 3.0)
    a = rng.uniform(0, 2 * math.pi)
    return (d, r * math.cos(a), r * math.sin(a))


def boost_x(p, beta):
    """A Lorentz map fixing A: a boost mixing depth with X."""
    ch, sh = math.cosh(beta), math.sinh(beta)
    return (ch * p[0] + sh * p[1], sh * p[0] + ch * p[1], p[2])


class Triangle(unittest.TestCase):

    def test_R9a_the_setpoint_is_on_the_cone_and_joined_to_the_cell_by_light(self):
        rng = random.Random(21)
        for _ in range(5000):
            q = random_reality(rng)
            s = setpoint(q)
            self.assertAlmostEqual(mink(s, s), 0.0, places=9)           # on the cone
            self.assertAlmostEqual(mink(sub(s, q), sub(s, q)), 0.0, places=9)  # null leg
            self.assertGreater(s[0], q[0])                               # downstream of the cell

    def test_R9b_the_setpoint_is_the_first_point_of_the_order_the_cell_can_reach(self):
        rng = random.Random(22)
        for _ in range(300):
            q = random_reality(rng)
            s = setpoint(q)
            th_q = math.atan2(q[2], q[1])
            best = math.inf
            for k in range(720):
                th = 2 * math.pi * k / 720
                kv = (1.0, math.cos(th), math.sin(th))
                c = mink(q, kv)
                if c > 1e-12:
                    best = min(best, mink(q, q) / (2 * c))                # where q's light cone meets A's
            self.assertLessEqual(s[0], best + 1e-9)
            self.assertAlmostEqual(s[0], best, delta=1e-3 * (1 + best))

    def test_R9c_four_times_the_triangles_area_is_the_separation_squared(self):
        rng = random.Random(23)
        for _ in range(5000):
            q = random_reality(rng)
            self.assertAlmostEqual(4 * area(setpoint(q), q), mink(q, q), places=8)

    def test_R9c_pythagoras_on_both_sides(self):
        rng = random.Random(24)
        for _ in range(2000):
            q = random_reality(rng)                                      # reality: lean is the hypotenuse
            self.assertAlmostEqual(lean(q) ** 2, q[0] ** 2 + mink(q, q), places=9)
            d = rng.uniform(0.1, 3.0)
            r = rng.uniform(0.0, d * 0.999)
            f = (d, r, 0.0)                                              # the order: depth is the hypotenuse
            self.assertAlmostEqual(f[0] ** 2, lean(f) ** 2 + (-mink(f, f)), places=9)

    def test_R9c_the_area_does_not_depend_on_the_frame(self):
        rng = random.Random(25)
        for _ in range(2000):
            q = random_reality(rng)
            b = boost_x(q, rng.uniform(-1.5, 1.5))
            if not (b[0] >= 0 and lean(b) > b[0]):
                continue
            self.assertAlmostEqual(4 * area(setpoint(b), b), 4 * area(setpoint(q), q), places=7)

    def test_R9d_on_a_level_of_reality_gap_times_setpoint_depth_is_constant(self):
        for sigma in (0.5, 1.0, 2.0):
            for k in range(40):
                t = k / 4
                q = (sigma * math.sinh(t), sigma * math.cosh(t), 0.0)
                s = setpoint(q)
                gap = math.dist(q, s)                                    # cell to setpoint
                depth = math.dist((0.0, 0.0, 0.0), s)                     # A to setpoint, along the cone
                # exact identity; relative tolerance because gap is tiny and depth huge at large t
                self.assertLess(abs(gap * depth / (sigma ** 2 / 2) - 1), 1e-7)
                self.assertGreater(gap, 0.0)

    def test_R9e_the_cell_and_its_mirror_share_the_setpoint_and_the_triangle(self):
        rng = random.Random(26)
        for _ in range(2000):
            q = random_reality(rng)
            r = lean(q)
            m = (r, q[1] / r * q[0], q[2] / r * q[0])                    # swap depth and lean
            if lean(m) < 1e-9:
                continue
            for a, b in zip(setpoint(q), setpoint(m)):
                self.assertAlmostEqual(a, b, places=9)
            self.assertAlmostEqual(-mink(m, m), mink(q, q), places=9)    # tau of the mirror = sigma
            self.assertAlmostEqual(area(setpoint(m), m), area(setpoint(q), q), places=9)

    def test_R9f_the_window_closes_onto_the_setpoint_as_the_cell_nears_the_cone(self):
        d = 1.0
        prev = math.pi
        for r in (5.0, 2.0, 1.5, 1.1, 1.01, 1.001):
            alpha = math.acos(d / r)
            q = (d, r, 0.0)
            for sgn in (1, -1):
                kv = (1.0, math.cos(sgn * alpha), math.sin(sgn * alpha))
                self.assertAlmostEqual(mink(q, kv), 0.0, places=12)      # the window's edges
            self.assertLess(alpha, prev)
            prev = alpha
        self.assertLess(prev, 0.05)


if __name__ == "__main__":
    unittest.main()
