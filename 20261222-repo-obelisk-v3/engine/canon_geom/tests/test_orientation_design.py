"""Unit tests for orientation design and half-circle contrast Parseval energy (pure Python stdlib)."""

import math
import unittest

from engine.canon_geom.obelisk_canon import orientation_design as od


class TestOrientationDesign(unittest.TestCase):
    def test_orthogonal_witness_vanishing(self) -> None:
        """Verify that the orthogonal pair {0, pi/2} completely misses the asymmetric witness."""
        eps = 0.2
        p_w = od.orthogonal_witness_density(eps)

        # Analytical contrast evaluations
        c0_exact = od.orthogonal_witness_analytical_contrast(0.0, eps)
        c_pi2_exact = od.orthogonal_witness_analytical_contrast(math.pi / 2.0, eps)
        c_pi4_exact = od.orthogonal_witness_analytical_contrast(math.pi / 4.0, eps)

        # cos(0) - cos(0) = 0
        self.assertAlmostEqual(c0_exact, 0.0, places=14)
        # cos(pi/2) - cos(3*pi/2) = 0 - 0 = 0
        self.assertAlmostEqual(c_pi2_exact, 0.0, places=14)
        # cos(pi/4) - cos(3*pi/4) = sqrt(2)/2 - (-sqrt(2)/2) = sqrt(2)
        expected_pi4 = (2.0 * eps / math.pi) * math.sqrt(2.0)
        self.assertAlmostEqual(c_pi4_exact, expected_pi4, places=14)
        self.assertGreater(c_pi4_exact, 0.17)

        # Numerical quadrature evaluations
        c0_num = od.half_circle_contrast(p_w, 0.0, n_steps=4000)
        c_pi2_num = od.half_circle_contrast(p_w, math.pi / 2.0, n_steps=4000)
        c_pi4_num = od.half_circle_contrast(p_w, math.pi / 4.0, n_steps=4000)

        self.assertAlmostEqual(c0_num, 0.0, places=6)
        self.assertAlmostEqual(c_pi2_num, 0.0, places=6)
        self.assertAlmostEqual(c_pi4_num, expected_pi4, places=5)

        # Orthogonal pair squared reading is exactly 0
        pair_reading = c0_num * c0_num + c_pi2_num * c_pi2_num
        self.assertAlmostEqual(pair_reading, 0.0, places=10)

    def test_antipodal_quadrupole_blindness(self) -> None:
        """Verify that any even-harmonic measure is identically blind to half-circle contrast."""
        eps = 0.7
        p_quad = od.quadrupole_density(eps)

        # Test at various orientation angles
        for theta in (0.0, math.pi / 6.0, math.pi / 4.0, math.pi / 3.0, math.pi / 2.0, 1.234):
            c_val = od.half_circle_contrast(p_quad, theta, n_steps=4000)
            self.assertAlmostEqual(c_val, 0.0, places=6)

        # Mean squared contrast energy must be zero (up to quadrature discretization)
        energy = od.mean_squared_contrast(p_quad, n_thetas=100, n_steps=1000)
        self.assertLess(energy, 1e-5)

    def test_antipodal_blindness_at_grid_boundaries_and_odd_sizes(self) -> None:
        """Cut boundaries must not manufacture contrast from an even density."""
        p_quad = od.quadrupole_density(0.7)
        for n_steps in (9, 10, 31, 32, 999, 1000, 4000):
            # These orientations put a cut boundary on the old full-circle grid.
            boundary_theta = 37.5 * math.tau / n_steps - math.pi / 2.0
            for theta in (boundary_theta, math.pi / 2.0, 1.234):
                with self.subTest(n_steps=n_steps, theta=theta):
                    self.assertAlmostEqual(
                        od.half_circle_contrast(p_quad, theta, n_steps),
                        0.0,
                        places=13,
                    )

    def test_rotated_odd_harmonic_contrast(self) -> None:
        """Paired quadrature preserves the signed odd-harmonic response."""
        eps, alpha = 0.3, 0.37
        for degree in (1, 3, 5):
            density = lambda phi: (1.0 + eps * math.cos(degree * (phi - alpha))) / math.tau
            for theta in (-0.4, 0.0, 1.234, math.pi / 2.0, 7.0):
                expected = (
                    2.0 * eps / (math.pi * degree)
                    * (-1) ** ((degree - 1) // 2)
                    * math.cos(degree * (theta - alpha))
                )
                for n_steps in (999, 1000):
                    with self.subTest(degree=degree, theta=theta, n_steps=n_steps):
                        self.assertAlmostEqual(
                            od.half_circle_contrast(density, theta, n_steps),
                            expected,
                            delta=2e-6,
                        )

    def test_quadrature_input_validation(self) -> None:
        density = od.quadrupole_density(0.7)
        for n_steps in (0, -1):
            with self.subTest(n_steps=n_steps), self.assertRaises(ValueError):
                od.half_circle_contrast(density, 0.0, n_steps)
        with self.assertRaises(TypeError):
            od.half_circle_contrast(density, 0.0, 2.5)
        for theta in (math.nan, math.inf, -math.inf):
            with self.subTest(theta=theta), self.assertRaises(ValueError):
                od.half_circle_contrast(density, theta)

    def test_parseval_odd_harmonic_energy_identity(self) -> None:
        """Verify numerical (1/pi) \\int_0^pi D^2 matches analytical (8/pi^2) \\sum |mu_hat(n)|^2 / n^2."""
        # 1. Pure dipole: p(phi) = (1 + eps * cos(phi)) / (2*pi)
        eps_dipole = 0.3
        p_dipole = lambda phi: (1.0 + eps_dipole * math.cos(phi)) / (2.0 * math.pi)

        # For dipole, a_1 = eps_dipole, b_1 = 0, others 0
        # Energy = (8/pi^2) * (eps^2 / 4) / 1^2 = 2 * eps^2 / pi^2
        expected_dipole_energy = od.parseval_odd_harmonic_energy([(1, eps_dipole, 0.0)])
        self.assertAlmostEqual(
            expected_dipole_energy, 2.0 * (eps_dipole**2) / (math.pi**2), places=14
        )

        num_dipole_energy = od.mean_squared_contrast(p_dipole, n_thetas=300, n_steps=2000)
        rel_err_dipole = abs(num_dipole_energy - expected_dipole_energy) / expected_dipole_energy
        self.assertLess(rel_err_dipole, 5e-3)

        # 2. Witness distribution: a_1 = eps, a_3 = 3*eps
        # mu_hat(1)^2 / 1^2 = (eps^2 / 4)
        # mu_hat(3)^2 / 3^2 = (9 * eps^2 / 4) / 9 = eps^2 / 4
        # Sum = eps^2 / 2
        # Energy = (8 / pi^2) * (eps^2 / 2) = 4 * eps^2 / pi^2
        eps_w = 0.2
        p_w = od.orthogonal_witness_density(eps_w)
        expected_witness_energy = od.parseval_odd_harmonic_energy([(1, eps_w, 0.0), (3, 3.0 * eps_w, 0.0)])
        self.assertAlmostEqual(expected_witness_energy, 4.0 * (eps_w**2) / (math.pi**2), places=14)

        num_witness_energy = od.mean_squared_contrast(p_w, n_thetas=300, n_steps=2000)
        rel_err_w = abs(num_witness_energy - expected_witness_energy) / expected_witness_energy
        self.assertLess(rel_err_w, 5e-3)

    def test_uniform_measure_contrast_zero(self) -> None:
        """Verify that the uniform measure produces zero contrast at all angles."""
        p_unif = lambda phi: 1.0 / (2.0 * math.pi)
        for theta in (0.0, 0.5, 1.0, 1.5):
            c = od.half_circle_contrast(p_unif, theta, n_steps=2000)
            self.assertAlmostEqual(c, 0.0, places=10)

    def test_admissibility_and_bounds(self) -> None:
        """Verify density admissibility validation."""
        with self.assertRaises(ValueError):
            od.orthogonal_witness_density(0.25)
        with self.assertRaises(ValueError):
            od.orthogonal_witness_density(-0.3)
        with self.assertRaises(ValueError):
            od.quadrupole_density(1.0)
        with self.assertRaises(ValueError):
            od.parseval_odd_harmonic_energy([(2, 1.0, 0.0)])


if __name__ == "__main__":
    unittest.main()
