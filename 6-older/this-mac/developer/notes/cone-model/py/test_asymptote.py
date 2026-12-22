"""Numerical checks for FORMAL-MODEL §12: reality's levels share an asymptotic surface with the ordinal space.

Agent-written 2026-11-08 on Billy's order: "i want you to prove this now." Standard library only.
Run: cd py && python3 -E -s -m unittest test_asymptote

Setting (Premise L of §12): the inside of the cone is flat 2+1 Minkowski space with A at the origin,
depth D time-like, metric -dD^2 + dX^2 + dZ^2, so the 45-degree cone D = rho is A's light cone.
Reality's level at light-time tau from A: Sigma_tau = {D^2 - rho^2 = tau^2, D > 0}.
"""
import math
import random
import unittest


def level_point(tau, eta, theta):
    """The point of Sigma_tau at rapidity eta and direction theta: (D, X, Z)."""
    return (tau * math.cosh(eta), tau * math.sinh(eta) * math.cos(theta), tau * math.sinh(eta) * math.sin(theta))


def interval(p):
    """Minkowski square -D^2 + X^2 + Z^2 (negative inside the cone, zero on it)."""
    D, X, Z = p
    return -D * D + X * X + Z * Z


def boost_x(p, b):
    D, X, Z = p
    return (D * math.cosh(b) + X * math.sinh(b), D * math.sinh(b) + X * math.cosh(b), Z)


def rotate(p, a):
    D, X, Z = p
    return (D, X * math.cos(a) - Z * math.sin(a), X * math.sin(a) + Z * math.cos(a))


def induced_metric(tau, eta, theta, h=1e-6):
    """Induced metric of Sigma_tau in (eta, theta) from the Minkowski form, by central differences."""
    def d(f, i):
        a = [eta, theta]; b = [eta, theta]
        a[i] += h; b[i] -= h
        pa, pb = f(*a), f(*b)
        return [(x - y) / (2 * h) for x, y in zip(pa, pb)]
    f = lambda e, t: level_point(tau, e, t)
    ue, ut = d(f, 0), d(f, 1)
    ip = lambda u, v: -u[0] * v[0] + u[1] * v[1] + u[2] * v[2]
    return ip(ue, ue), ip(ue, ut), ip(ut, ut)


class Asymptote(unittest.TestCase):
    def test_levels_strictly_inside_never_on(self):
        # Theorem 12.2(a): every point of Sigma_tau (tau > 0) is strictly inside the cone.
        rnd = random.Random(1)
        for _ in range(2000):
            tau, eta, th = rnd.uniform(0.01, 5), rnd.uniform(0, 12), rnd.uniform(0, 2 * math.pi)
            p = level_point(tau, eta, th)
            rho = math.hypot(p[1], p[2])
            self.assertGreater(p[0], rho)
            # exact form of the gap: D - rho = tau e^{-eta} > 0 (cosh - sinh = e^{-eta})
            self.assertAlmostEqual((p[0] - rho) / (tau * math.exp(-eta)), 1.0, delta=1e-12 * math.exp(2 * eta) + 1e-9)
            if eta <= 6:  # beyond this, D^2 - rho^2 loses digits to cancellation in floating point
                self.assertAlmostEqual(interval(p) / tau ** 2, -1.0, places=6)

    def test_gap_closes(self):
        # Theorem 12.2(b): D - rho = tau^2 / (D + rho), which tends to 0 along the level.
        tau = 1.3
        prev = None
        for eta in [0.5 * k for k in range(1, 30)]:
            D, X, Z = level_point(tau, eta, 0.0)
            gap = D - X
            self.assertAlmostEqual(gap, tau * tau / (D + X), delta=1e-12 * max(1.0, D))
            if prev is not None:
                self.assertLess(gap, prev)
            prev = gap
        self.assertLess(prev, 1e-5)

    def test_level_is_hyperbolic_plane(self):
        # Theorem 12.2(c): the induced metric is tau^2 (d eta^2 + sinh^2 eta d theta^2): curvature -1/tau^2.
        for tau in (0.5, 1.0, 2.0):
            for eta in (0.3, 1.0, 2.5):
                gee, get, gtt = induced_metric(tau, eta, 0.7)
                self.assertAlmostEqual(gee, tau * tau, places=5)
                self.assertAlmostEqual(get, 0.0, places=5)
                self.assertAlmostEqual(gtt / (tau * math.sinh(eta)) ** 2, 1.0, places=5)

    def test_cap_area_is_the_count_law(self):
        # Corollary 12.4: the part of Sigma_tau with rapidity <= eta has area 2 pi tau^2 (cosh eta - 1).
        tau, eta_max, n = 1.7, 2.2, 20000
        area = 0.0
        for i in range(n):
            e = (i + 0.5) * eta_max / n
            area += 2 * math.pi * tau * math.sinh(e) * tau * (eta_max / n)
        self.assertAlmostEqual(area / (2 * math.pi * tau * tau * (math.cosh(eta_max) - 1)), 1.0, places=6)

    def test_rays_of_the_level_approach_the_null_rays(self):
        # Theorem 12.2(d): the level's geodesic from its lowest point in direction theta approaches the null
        # generator of the cone in the same direction: the Euclidean distance between them goes to 0.
        tau = 0.8
        for th in (0.0, 1.0, 2.5, 4.0):
            last = None
            for eta in (2, 4, 8, 12, 16):
                D, X, Z = level_point(tau, eta, th)
                rho = math.hypot(X, Z)
                # distance from (D, rho) to the line D = rho in the plane through the axis at angle th
                dist = abs(D - rho) / math.sqrt(2)
                self.assertAlmostEqual(math.atan2(Z, X) % (2 * math.pi), th % (2 * math.pi), places=9)
                if last is not None:
                    self.assertLess(dist, last)
                last = dist
            self.assertLess(last, 1e-6)

    def test_same_circle_at_infinity_in_the_conformal_picture(self):
        # Theorem 12.3: compactify by U = arctan(D - rho), V = arctan(D + rho). The cone is U = 0 and runs to
        # V = pi/2; every level Sigma_tau runs to (U, V) = (0, pi/2) in every direction: one shared circle.
        for tau in (0.1, 1.0, 10.0):
            for eta in (5, 10, 20):
                # exact null coordinates of the level point: u = D - rho = tau e^{-eta}, v = D + rho = tau e^{eta}
                u, v = tau * math.exp(-eta), tau * math.exp(eta)
                U, V = math.atan(u), math.atan(v)
                self.assertLessEqual(abs(U), u)                     # U -> 0 as eta -> infinity
                self.assertLessEqual(abs(V - math.pi / 2), (1.0 / v) * (1 + 1e-6))  # pi/2 - atan v = atan(1/v) <= 1/v
                self.assertAlmostEqual(u * v, tau * tau, places=9)  # the level is uv = tau^2 for every eta
        # the cone itself
        for v in (1e2, 1e4, 1e8):
            self.assertEqual(math.atan(0.0), 0.0)
            self.assertLess(abs(math.atan(v) - math.pi / 2), 1.0 / v)

    def test_order_preserving_maps_fix_the_cone_and_merge_the_levels(self):
        # Theorem 12.1: boosts and rotations about A carry each level to itself and the cone to itself;
        # dilations about A carry Sigma_tau to Sigma_{lambda tau} and the cone to itself.
        rnd = random.Random(7)
        for _ in range(500):
            tau, eta, th = rnd.uniform(0.1, 3), rnd.uniform(0, 4), rnd.uniform(0, 6.3)
            b, a, lam = rnd.uniform(-2, 2), rnd.uniform(0, 6.3), rnd.uniform(0.2, 5)
            p = level_point(tau, eta, th)
            q = rotate(boost_x(p, b), a)
            self.assertAlmostEqual(interval(q) / tau ** 2, -1.0, places=6)
            self.assertGreater(q[0], 0)
            r = tuple(lam * c for c in p)
            self.assertAlmostEqual(interval(r) / (lam * tau) ** 2, -1.0, places=6)
            n = (1.0, math.cos(th), math.sin(th))  # a null ray
            self.assertAlmostEqual(interval(rotate(boost_x(n, b), a)), 0.0, places=9)
            self.assertAlmostEqual(interval(tuple(lam * c for c in n)), 0.0, places=12)

    def test_conformal_rescaling_keeps_the_cone(self):
        # Lemma 12.0: under g' = Omega^2 g with Omega > 0 a vector is null for g' iff null for g, so every metric
        # in the conformal class (the ordinal space) has the same cone at A, and different levels.
        rnd = random.Random(3)
        for _ in range(500):
            v = (rnd.uniform(-3, 3), rnd.uniform(-3, 3), rnd.uniform(-3, 3))
            om2 = rnd.uniform(0.01, 100)
            self.assertEqual(interval(v) == 0, om2 * interval(v) == 0)
            self.assertEqual(interval(v) < 0, om2 * interval(v) < 0)


if __name__ == "__main__":
    unittest.main()
