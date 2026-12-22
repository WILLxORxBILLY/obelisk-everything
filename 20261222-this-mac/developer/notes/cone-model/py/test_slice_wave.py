"""Tests of the expression waves (SPEC "Version 7", revised; the accord and direction readout of "Version 8"). Run: python3 -E -s -m unittest -v test_slice_wave
Agent-written 2026-11-08."""
import cmath
import math
import unittest
import slice_wave as sw


class RadialSolver(unittest.TestCase):
    def test_norm_conserved_outside(self):
        for D, m in ((0.0, 0), (2.4, 0), (2.4, 3), (7.2, 10)):
            f = sw.outside_profile(D)
            n, h = 400, 10.0 / 400
            rho = [D + (j + 0.5) * h for j in range(n)]
            u0 = [math.exp(-(r - D - 0.6) ** 2 / 0.72) for r in rho]
            S = sw.RadialCN(f, D, D + 10, m, u0, n)
            n0 = S.weighted_norm()
            S.run_to(2.0)
            self.assertAlmostEqual(S.weighted_norm() / n0, 1.0, places=11)

    def test_reflecting_surface(self):
        """No flux through the cone's surface: the boundary face carries zero flux by construction, so the
        probability change of the first cells equals the flux through their outer face alone."""
        D = 2.4
        f = sw.outside_profile(D)
        n, h = 1000, 10.0 / 1000
        rho = [D + (j + 0.5) * h for j in range(n)]
        u0 = [math.exp(-(r - D - 0.6) ** 2 / 0.72) for r in rho]
        S = sw.RadialCN(f, D, D + 10, 0, u0, n)
        self.assertEqual(S.a[0], 0.0)
        S2 = sw.RadialCN(f, D, D + 10, 0, u0, n)
        k = 50
        before = sum(abs(x) ** 2 * S2.f[j] * h for j, x in enumerate(S2.u[:k]))
        uo = list(S2.u)
        S2.step()
        after = sum(abs(x) ** 2 * S2.f[j] * h for j, x in enumerate(S2.u[:k]))
        um = [(a + b) / 2 for a, b in zip(uo, S2.u)]
        face = f(D + k * h)
        flux = face * ((um[k] - um[k - 1]) / h * um[k - 1].conjugate()).imag
        # discrete continuity of Crank-Nicolson: d/ds (sum |u|^2 f h over the first k cells) = -f Im(conj(u) u_rho)
        # at face k, with u at the step's midpoint: the first cells gain or lose only through face k, none through
        # the surface
        self.assertNotEqual(flux, 0.0)
        self.assertAlmostEqual((after - before) / S2.dt, -flux, delta=1e-9 + 1e-6 * abs(flux))


class ExpressionWaves(unittest.TestCase):
    def test_mode_sum_reproduces_the_initial_packet(self):
        for D, delta0, th in ((2.4, 0.6, 0.0), (2.4, 0.693, 1.1), (0.5, 1.0, -2.5)):
            W = sw.ExpressionWave(D, delta0, th, n=400)
            self.assertGreaterEqual(W.capture, sw.CAPTURE_MIN)
            self.assertGreaterEqual(W.M, 24)
            f0 = W.f0
            scale = W.R[0] / math.exp(-(W.rho[0] - W.rho0) ** 2 / 0.72)
            worst = 0.0
            for j in range(0, 400, 7):
                for t in range(0, 360, 5):
                    theta = math.radians(t)
                    want = scale * math.exp(-(W.rho[j] - W.rho0) ** 2 / 0.72) * sw.angular_profile(theta - th, f0)
                    worst = max(worst, abs(W.psi(j, theta) - want))
            peak = scale
            self.assertLess(worst / peak, 1e-3)

    def test_norm_is_one_and_conserved(self):
        W = sw.ExpressionWave(2.4, 0.6, 0.3, n=300)
        self.assertAlmostEqual(W.readout()["norm"], 1.0, places=12)
        W.run_to(1.0)
        R = W.readout()
        self.assertAlmostEqual(R["norm"], 1.0, places=9)
        self.assertAlmostEqual(R["close"] + R["middling"] + R["far"], R["norm"], places=12)

    def test_modes_needed(self):
        self.assertEqual(sw.modes_needed(0.5), 24)
        self.assertEqual(sw.modes_needed(9.0), 75)
        self.assertEqual(sw.modes_needed(1e3), 255)

    def test_D_to_zero_matches_the_axis_released_hyperbolic_solver(self):
        """One m = 0 mode, the surface at D -> 0 (f = sinh rho, reflecting at a tiny radius), a packet at departure 0:
        the wave is the version 7 axis-released wave on the hyperbolic plane."""
        n = 500
        W = sw.ExpressionWave(1e-12, 0.0, 0.0, M=0, n=n)
        ref = sw.axis_wave_hyperbolic(0, n=n)
        self.assertAlmostEqual(W.capture, 1.0, places=9)
        for j in range(n):
            self.assertAlmostEqual(W.b[0] * W.solvers[0].u[j], ref.u[j], delta=1e-9)
        W.run_to(1.5)
        ref.run_to(1.5)
        worst = max(abs(W.b[0] * a - b) for a, b in zip(W.solvers[0].u, ref.u))
        self.assertLess(worst, 1e-8)

    def test_wall_flag(self):
        W = sw.ExpressionWave(0.0, 0.6, 0.0, n=250, gap=5.0)
        self.assertFalse(W.readout()["wall_flag"])
        W.run_to(6.0)
        self.assertTrue(W.readout()["wall_flag"])


class AccordAndDirection(unittest.TestCase):
    """SPEC Version 8 item 5."""

    def test_shares_sum_to_one(self):
        for D, d0, th, s in ((2.4, 0.6, 0.0, 0.0), (2.4, 0.6, 0.0, 0.8), (0.5, 1.0, 2.0, 0.5), (7.2, 0.6, -1.0, 0.3)):
            W = sw.ExpressionWave(D, d0, th, n=200)
            W.run_to(s)
            R = W.readout()
            self.assertAlmostEqual(R["close"] + R["middling"] + R["far"], 1.0, places=9)
            self.assertAlmostEqual(sum(R["quadrants"]), 1.0, places=9)
            self.assertTrue(0 < R["mean_accord"] <= 1)

    def test_packet_at_theta_0_and_departure_0_6(self):
        W = sw.ExpressionWave(2.4, 0.6, 0.0, n=400)
        R = W.readout()
        # E[c] about e^-0.6: the packet's radial spread (sigma = 0.6, cut at the surface, weighted by the growing room)
        # moves it; bound it by e^{-(0.6 +- 0.6)}
        self.assertGreater(R["mean_accord"], math.exp(-1.2))
        self.assertLess(R["mean_accord"], math.exp(0.0))
        self.assertAlmostEqual(R["mean_accord"], math.exp(-0.6), delta=0.15)
        q = R["quadrants"]
        self.assertAlmostEqual(q[0], q[3], places=9)          # symmetric about 0 degrees
        self.assertAlmostEqual(q[1], q[2], places=9)
        self.assertGreater(q[0] + q[3], 0.9)                  # it is centred on 0 degrees

    def test_quadrants_follow_the_direction(self):
        W = sw.ExpressionWave(2.4, 0.6, math.radians(135), n=200)
        q = W.readout()["quadrants"]
        self.assertEqual(max(range(4), key=lambda k: q[k]), 1)
        W2 = sw.ExpressionWave(2.4, 0.6, math.radians(-90), n=200)
        q2 = W2.readout()["quadrants"]
        self.assertAlmostEqual(q2[2], q2[3], places=9)        # symmetric about -90 degrees

    def test_ifft_against_direct_sum(self):
        X = [complex(math.sin(k), math.cos(3 * k)) for k in range(16)]
        got = sw.ifft(X)
        for l in range(16):
            want = sum(X[m] * cmath.exp(2j * math.pi * m * l / 16) for m in range(16))
            self.assertAlmostEqual(abs(got[l] - want), 0.0, places=10)


if __name__ == "__main__":
    unittest.main()
