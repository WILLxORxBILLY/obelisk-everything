"""Unit tests for Petz monotone diffusion, Feller boundary classification, and exterior L1 obstruction.

Verifies:
1. Petz metric coefficients:
   - Universal radial coefficient A(r) = 1 / (4*(1 - r^2)).
   - Bures tangential coefficient B_f(r) = r^2 / 4 with f(t) = (1 + t) / 2.
2. Feller boundary classification:
   - Laplace-Beltrami: scale integral int^1 s'_LB(r) dr is finite (accessible boundary).
   - Lebesgue-reference: scale integral int^1 s'_Leb(r) dr diverges logarithmically,
     speed measure is finite, and the entrance integral int^1 (s(r) - s(r_0)) m'(r) dr
     is strictly finite (entrance boundary).
3. Nonnegative exterior L1 obstruction:
   - Nonnegativity forces mode dominance: |u_m| <= u_0 for all azimuthal harmonics m.
   - Neumann averaged radial profile A + B*log(r) diverges in L1([1, infty), r dr).
"""

from __future__ import annotations

import math
import unittest


def bures_tangential_b(r: float) -> float:
    """Bures tangential coefficient B(r) = r^2 / 4."""
    return (r ** 2) / 4.0


def petz_radial_a(r: float) -> float:
    """Universal Petz radial coefficient A(r) = 1 / (4 * (1 - r^2))."""
    return 1.0 / (4.0 * (1.0 - r ** 2))


def feller_scale_density_lb(r: float) -> float:
    """Laplace-Beltrami scale density s'_LB(r) = sqrt(A(r)) / B(r)."""
    sqrt_a = 1.0 / (2.0 * math.sqrt(1.0 - r ** 2))
    b = bures_tangential_b(r)
    return sqrt_a / b


def feller_scale_density_lebesgue(r: float) -> float:
    """Lebesgue-reference scale density s'_Leb(r) = 1 / (4 * r^2 * (1 - r^2))."""
    return 1.0 / (4.0 * (r ** 2) * (1.0 - r ** 2))


class TestPetzFellerBoundary(unittest.TestCase):
    def test_bures_tangential_formula(self):
        """Bures metric has operator monotone function f(t) = (1 + t)/2, giving B_f(r) = r^2 / 4."""
        for r in (0.1, 0.3, 0.5, 0.8, 0.99):
            t = (1.0 - r) / (1.0 + r)
            f_t = (1.0 + t) / 2.0
            expected_b = (r ** 2) / (4.0 * (1.0 + r) * f_t)
            self.assertAlmostEqual(bures_tangential_b(r), expected_b, places=12)

    def test_laplace_beltrami_scale_integral_finite(self):
        """Under Laplace-Beltrami diffusion, scale integral to r=1 is finite (accessible boundary)."""
        # Integral of 1 / (2 * sqrt(1 - r^2) * (r^2 / 4)) from 0.5 to 1
        # Near r -> 1, integrand ~ 1 / (sqrt(2*(1-r)) * (1/4)) ~ sqrt(2) / sqrt(1-r), which integrates to O(sqrt(1-r)).
        n_steps = 10000
        r_start = 0.5
        r_end = 1.0 - 1e-6
        dr = (r_end - r_start) / n_steps
        integral_val = sum(feller_scale_density_lb(r_start + (i + 0.5) * dr) * dr for i in range(n_steps))
        # The integral converges to a finite value approx 3.1 - 3.3
        self.assertTrue(2.5 < integral_val < 3.5)

    def test_lebesgue_reference_scale_integral_diverges(self):
        """Under Lebesgue-reference diffusion, scale integral diverges as -log(1 - r) / 8."""
        # Exact antiderivative of 1 / (4 r^2 (1 - r^2)) is:
        # s(r) = -1 / (4*r) + 1/8 * log((1 + r) / (1 - r))
        def exact_s(r: float) -> float:
            return -1.0 / (4.0 * r) + (1.0 / 8.0) * math.log((1.0 + r) / (1.0 - r))

        s_half = exact_s(0.5)
        s_1e3 = exact_s(1.0 - 1e-3) - s_half
        s_1e5 = exact_s(1.0 - 1e-5) - s_half
        s_1e7 = exact_s(1.0 - 1e-7) - s_half

        # Diverges to infinity
        self.assertGreater(s_1e5, s_1e3)
        self.assertGreater(s_1e7, s_1e5)
        # Difference between 1e-5 and 1e-3 approaches log(100) / 8 = 0.5756
        self.assertAlmostEqual(s_1e5 - s_1e3, math.log(100.0) / 8.0, places=3)
        self.assertAlmostEqual(s_1e7 - s_1e5, math.log(100.0) / 8.0, places=4)

    def test_lebesgue_entrance_integral_finite(self):
        """The scale excess int_{1/2}^1 (s(r) - s(1/2)) r^2 dr is finite."""
        # s(1) diverges. The integrand is the excess from r=1/2, comparable to
        # (-1/8) log(1-r) near the boundary, which is integrable.
        n_steps = 10000
        r_start = 0.5
        dr = (1.0 - r_start) / n_steps
        entrance_acc = 0.0
        for i in range(n_steps):
            r = r_start + (i + 0.5) * dr
            # Exact antiderivative of 1 / (4 r^2 (1 - r^2)) = 1/8 * log((1+r)/(1-r)) - 1/(4r)
            s_r = (1.0 / 8.0) * math.log((1.0 + r) / (1.0 - r)) - 1.0 / (4.0 * r)
            s_0 = (1.0 / 8.0) * math.log((1.0 + r_start) / (1.0 - r_start)) - 1.0 / (4.0 * r_start)
            # Speed measure m'(r) = r^2
            # Entrance test: (s(r) - s(0)) * m'(r)
            entrance_acc += (s_r - s_0) * (r ** 2) * dr

        # Entrance integral is strictly finite and positive
        self.assertTrue(0.1 < entrance_acc < 0.5)

    def test_fourier_mode_positivity_dominance(self):
        """For any nonnegative density, |u_m| <= u_0 identically."""
        # Test on various nonnegative test functions
        n_pts = 64
        dphi = 2.0 * math.pi / n_pts
        phis = [i * dphi for i in range(n_pts)]

        test_densities = [
            [1.0 + math.cos(p) for p in phis],
            [1.0 + 0.5 * math.cos(2 * p) + 0.3 * math.sin(3 * p) for p in phis],
            [math.exp(math.cos(p)) for p in phis],
            [1.0 if p < math.pi else 0.0 for p in phis],
        ]

        for u in test_densities:
            # u_0 is mean
            u0 = sum(u) / n_pts
            for m in range(1, 10):
                cos_coeff = sum(u[i] * math.cos(m * phis[i]) for i in range(n_pts)) / n_pts
                sin_coeff = sum(u[i] * math.sin(m * phis[i]) for i in range(n_pts)) / n_pts
                mod_m = math.hypot(cos_coeff, sin_coeff)
                self.assertLessEqual(mod_m, u0 + 1e-12)

    def test_exterior_neumann_harmonic_divergence(self):
        """The 2D radial harmonic function A + B*log(r) with nonnegative mass diverges quadratically in L1."""
        # int_1^R (A + B*log(r)) r dr = A/2*(R^2 - 1) + B*(R^2/2 * log(R) - (R^2 - 1)/4)
        def radial_l1_integral(A: float, B: float, R: float) -> float:
            return (A / 2.0) * (R ** 2 - 1.0) + B * ((R ** 2 / 2.0) * math.log(R) - (R ** 2 - 1.0) / 4.0)

        # For A=1, B=0: mass grows as R^2 / 2
        self.assertAlmostEqual(radial_l1_integral(1.0, 0.0, 10.0), 49.5)
        self.assertAlmostEqual(radial_l1_integral(1.0, 0.0, 100.0), 4999.5)

        # For A=0, B=1: mass grows as R^2 * log(R) / 2
        self.assertGreater(radial_l1_integral(0.0, 1.0, 100.0), 20000.0)


    def test_apex_flux_dissipation_divergence(self) -> None:
        """Nonzero net apex flux with bounded diffusivity forces infinite dissipation."""
        phi = 0.25
        k_max = 2.0
        prefactor = (phi ** 2) / (math.pi * k_max)
        for eps in (1e-2, 1e-3):
            upper = 1.0 - eps
            n = 20000
            dh = upper / n
            # Midpoint Riemann sum of 1 / (1 - h)^2 on [0, 1 - eps]
            riemann = sum(1.0 / ((1.0 - (i + 0.5) * dh) ** 2) for i in range(n)) * dh
            exact = 1.0 / eps - 1.0
            self.assertAlmostEqual(riemann, exact, delta=0.01 * exact)
            self.assertGreater(prefactor * riemann, 0.99 * prefactor * exact)
        self.assertGreater((1.0 / 1e-3 - 1.0), 9.0 * (1.0 / 1e-2 - 1.0))


if __name__ == "__main__":
    unittest.main()
