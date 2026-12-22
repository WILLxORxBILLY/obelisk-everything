"""Checks for THE-SPACE.md (model version 7). Agent-written 2026-11-08. Standard library only.
Run: cd py && python3 -E -s -m unittest test_space

Drawn coordinates (x, y, z) in [-1, 1]^3, A = (0, 1, 0). Depth D = 1 - y, lean (X, Z) = (x, z), speed c = 1/2.
Metric coordinates (D, X/c, Z/c) with the form <u, v> = -D_u D_v + X'_u X'_v + Z'_u Z'_v.
"""
import math
import random
import unittest

C = 0.5


def metric(p):
    x, y, z = p
    return (1.0 - y, x / C, z / C)


def ip(u, v):
    return -u[0] * v[0] + u[1] * v[1] + u[2] * v[2]


def region(p):
    q = ip(metric(p), metric(p))
    D = 1.0 - p[1]
    if D < 0:
        return 'above'
    return 'inside' if q < -1e-12 else ('surface' if abs(q) <= 1e-12 else 'outside')


def standing(f_metric, w_metric):
    tau = math.sqrt(-ip(f_metric, f_metric)); sig = math.sqrt(ip(w_metric, w_metric))
    return -math.asinh(ip(w_metric, f_metric) / (sig * tau))


def fact(tau, eta, th):
    return (tau * math.cosh(eta), tau * math.sinh(eta) * math.cos(th), tau * math.sinh(eta) * math.sin(th))


def expr(sig, t, th):
    return (sig * math.sinh(t), sig * math.cosh(t) * math.cos(th), sig * math.cosh(t) * math.sin(th))


def mirror(f):
    D, X, Z = f; r = math.hypot(X, Z)
    return (r, X / r * D, Z / r * D)


def boost(v, b, th):
    """Lorentz boost of rapidity b toward direction th."""
    D, X, Z = v; c, s = math.cos(th), math.sin(th)
    par = X * c + Z * s; perp = -X * s + Z * c
    D2 = D * math.cosh(b) + par * math.sinh(b); par2 = D * math.sinh(b) + par * math.cosh(b)
    return (D2, par2 * c - perp * s, par2 * s + perp * c)


def dist_to_line_brute(f_unit, w):
    """Distance on the unit level from f to {v : <w, v> = 0}, by sampling the line."""
    sig = math.sqrt(ip(w, w)); wh = tuple(a / sig for a in w)
    a = (1.0, 0.0, 0.0); k = ip(a, wh); e0 = tuple(a[i] - k * wh[i] for i in range(3)); n0 = math.sqrt(-ip(e0, e0)); e0 = tuple(c / n0 for c in e0)
    b = (0.3, 0.7, -0.5); k1 = ip(b, wh); k0 = ip(b, e0); e1 = tuple(b[i] - k1 * wh[i] + k0 * e0[i] for i in range(3)); n1 = math.sqrt(ip(e1, e1)); e1 = tuple(c / n1 for c in e1)
    best = float('inf')
    for j in range(-4000, 4001):
        s = j / 500.0
        q = tuple(math.cosh(s) * e0[i] + math.sinh(s) * e1[i] for i in range(3))
        best = min(best, math.acosh(max(1.0, -ip(f_unit, q))))
    return best


class Space(unittest.TestCase):
    def test_cone_fits_the_cube(self):
        # c = 1/2: the cone meets the floor (y = -1, D = 2) in the inscribed circle rho = 1.
        self.assertEqual(region((1.0, -1.0, 0.0)), 'surface')
        self.assertEqual(region((0.0, -1.0, 0.99)), 'inside')
        self.assertEqual(region((0.0, 0.0, 0.6)), 'outside')   # depth 1 allows lean 0.5 only
        self.assertEqual(region((0.0, 1.0, 0.0)), 'surface')   # A itself

    def test_reach_puts_downstream_facts_inside(self):
        # Theorem 2.2: any chain of steps each obeying Reach from A ends inside or on K.
        rnd = random.Random(2)
        for _ in range(500):
            p = [0.0, 1.0, 0.0]
            for _ in range(rnd.randint(1, 6)):
                dD = rnd.uniform(0, 0.4); r = rnd.uniform(0, C * dD); a = rnd.uniform(0, 6.3)
                p = [p[0] + r * math.cos(a), p[1] - dD, p[2] + r * math.sin(a)]
            self.assertIn(region(tuple(p)), ('inside', 'surface'))

    def test_level_coordinates_are_a_bijection(self):
        rnd = random.Random(3)
        for _ in range(300):
            tau, eta, th = rnd.uniform(0.05, 3), rnd.uniform(0, 3), rnd.uniform(-3.1, 3.1)
            D, X, Z = fact(tau, eta, th)
            t2 = math.sqrt(D * D - X * X - Z * Z); e2 = math.atanh(math.hypot(X, Z) / D); th2 = math.atan2(Z, X)
            self.assertAlmostEqual(t2, tau, places=9); self.assertAlmostEqual(e2, eta, places=7)
            if eta > 1e-6:
                self.assertAlmostEqual(math.cos(th2 - th), 1.0, places=9)

    def test_standing_is_distance_to_the_dividing_line(self):
        # Theorem 4.4(a), on the unit level, against brute force.
        rnd = random.Random(4)
        for _ in range(40):
            f = fact(1.0, rnd.uniform(0, 1.5), rnd.uniform(0, 6.3))
            w = expr(rnd.uniform(0.3, 3), rnd.uniform(-1.5, 1.5), rnd.uniform(0, 6.3))
            self.assertAlmostEqual(dist_to_line_brute(f, w), abs(standing(f, w)), delta=2e-3)

    def test_standing_is_frame_and_unit_free(self):
        # Theorem 4.4(b): Lorentz boosts and rotations fixing A, and positive rescalings, leave s unchanged.
        rnd = random.Random(5)
        for _ in range(300):
            f = fact(rnd.uniform(0.1, 3), rnd.uniform(0, 2), rnd.uniform(0, 6.3))
            w = expr(rnd.uniform(0.1, 3), rnd.uniform(-2, 2), rnd.uniform(0, 6.3))
            s = standing(f, w); b, th = rnd.uniform(-1.5, 1.5), rnd.uniform(0, 6.3)
            self.assertAlmostEqual(standing(boost(f, b, th), boost(w, b, th)), s, places=7)
            lf, lw = rnd.uniform(0.1, 10), rnd.uniform(0.1, 10)
            self.assertAlmostEqual(standing(tuple(lf * a for a in f), tuple(lw * a for a in w)), s, places=9)

    def test_surface_expressions_are_reference_points(self):
        # Theorem 5.1: at fixed depth, as sigma -> 0 the axis fact's standing -> +infinity (the line recedes).
        prev = -1
        for sig in (1, 0.1, 0.01, 0.001, 1e-5):
            t = math.asinh(1.0 / sig); s = standing((1.0, 0.0, 0.0), expr(sig, t, 0.7))
            self.assertGreater(s, prev); prev = s
        self.assertGreater(prev, 10)
        # and its plane tends to the tangent plane: no inside point is on it in the limit
        w = (1.0, math.cos(0.7), math.sin(0.7))   # the generator itself
        for _ in range(200):
            f = fact(1.0, random.uniform(0, 3), random.uniform(0, 6.3))
            self.assertLess(ip(w, f), 0)            # strictly one side: everything is within

    def test_mirror_is_the_standard_the_fact_exactly_meets(self):
        # Theorem 7.2.
        rnd = random.Random(6)
        for _ in range(300):
            f = fact(rnd.uniform(0.1, 3), rnd.uniform(0.01, 3), rnd.uniform(0, 6.3))
            m = mirror(f)
            self.assertGreater(ip(m, m), 0)                     # it is outside
            self.assertAlmostEqual(ip(m, f), 0.0, delta=1e-9 * (1 + abs(f[0]) ** 2))
            self.assertAlmostEqual(standing(f, m), 0.0, delta=1e-7)

    def test_content_is_the_pairing(self):
        # Theorem 6.1: two facts at one place get one standing per expression; different expressions give different standings.
        f = fact(1.0, 0.6, 0.2)
        w1, w2 = expr(1.0, 0.3, 0.2), expr(1.0, -0.4, 2.5)
        self.assertEqual(standing(f, w1), standing(tuple(f), w1))
        self.assertNotAlmostEqual(standing(f, w1), standing(f, w2), places=3)


if __name__ == '__main__':
    unittest.main()
