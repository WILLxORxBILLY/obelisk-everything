"""Scale covariance of the apex response (theory/dynamics/scale-covariance-of-the-apex-response.md).

The witness is the s-wave of the spherical sector, which is the canon cone for rho <= 1.
Two independent constructions are checked: the exact radial roots, and the engine's renormalized
Galerkin form with the cutoff scaled in proportion to the sector.

Run: .venv/bin/python -m unittest engine.coherent_bridge.test_scale_covariance
"""
from __future__ import annotations

import math
import unittest

try:
    import numpy as np
    import scipy.linalg as sl
    import scipy.optimize as so
    from numpy.polynomial.legendre import legder, leggauss, legval

    from engine.coherent_bridge.apex_reference import OMEGA_45, renormalized_energy, singular_mode
    from engine.coherent_bridge.test_apex_reference import _sector_exact

    HAVE = True
except ImportError:  # pragma: no cover
    HAVE = False


def _roots(alpha: float, radius: float, kmax: float = 30.0):
    """Exact s-wave energies on the sector of radius ``radius``.

    Reduced radial function f = rho * psi, f'(0) = alpha * Omega * f(0), Neumann f'(radius) * radius = f(radius).
    Positive energies use f = k cos(k rho) + a sin(k rho). Negative energies use the hyperbolic analogue.
    """
    a = alpha * OMEGA_45
    radius = float(radius)

    def boundary(k: float, hyperbolic: bool) -> float:
        if hyperbolic:
            f = k * math.cosh(k * radius) + a * math.sinh(k * radius)
            fp = k * k * math.sinh(k * radius) + a * k * math.cosh(k * radius)
        else:
            f = k * math.cos(k * radius) + a * math.sin(k * radius)
            fp = -k * k * math.sin(k * radius) + a * k * math.cos(k * radius)
        return radius * fp - f

    def collect(hyperbolic: bool, sign: float):
        grid = np.linspace(1e-5, kmax, 120001)
        values = np.array([boundary(float(k), hyperbolic) for k in grid])
        found = []
        for i in np.where(values[:-1] * values[1:] < 0)[0]:
            lo, hi = float(grid[i]), float(grid[i + 1])
            if abs(boundary(lo, hyperbolic)) < 1e-9 or abs(boundary(hi, hyperbolic)) < 1e-9:
                continue
            root = so.brentq(lambda z: boundary(z, hyperbolic), lo, hi)
            found.append(sign * root * root)
        return found

    return sorted(collect(False, 1.0) + collect(True, -1.0))


def _galerkin(alpha: float, radius: float, n_poly: int = 12):
    """Engine renormalized form on polynomials in the scaled radius, plus g. Cutoff scales with the sector."""
    radius = float(radius)
    r1, r0 = 0.35 * radius, 0.70 * radius
    nodes, weights = leggauss(480)
    rho = 0.5 * (nodes + 1.0) * radius
    weights = 0.5 * weights * radius
    g, _, source = singular_mode(rho, r1, r0)
    eye = np.eye(n_poly)
    values = [legval(2 * rho / radius - 1.0, eye[k]) for k in range(n_poly)]
    derivs = [(2.0 / radius) * legval(2 * rho / radius - 1.0, legder(eye[k])) for k in range(n_poly)]
    mass = np.zeros((n_poly + 1, n_poly + 1))
    stiff = np.zeros_like(mass)
    for i in range(n_poly):
        for j in range(i, n_poly):
            mass[i, j] = mass[j, i] = OMEGA_45 * np.sum(weights * values[i] * values[j] * rho ** 2)
            stiff[i, j] = stiff[j, i] = OMEGA_45 * np.sum(weights * derivs[i] * derivs[j] * rho ** 2)
        mass[i, -1] = mass[-1, i] = OMEGA_45 * np.sum(weights * values[i] * g * rho ** 2)
        stiff[i, -1] = stiff[-1, i] = OMEGA_45 * np.sum(weights * values[i] * source * rho ** 2)
    mass[-1, -1] = OMEGA_45 * np.sum(weights * g * g * rho ** 2)
    stiff[-1, -1] = renormalized_energy(r1, r0) + float(alpha)
    energies, vectors = sl.eigh(stiff, mass)
    return energies, vectors, mass


def _friedrichs(radius: float, n_poly: int = 12):
    """H^1 Galerkin, no singular direction: the Friedrichs (alpha = infinity) s-wave."""
    radius = float(radius)
    nodes, weights = leggauss(480)
    rho = 0.5 * (nodes + 1.0) * radius
    weights = 0.5 * weights * radius
    eye = np.eye(n_poly)
    values = [legval(2 * rho / radius - 1.0, eye[k]) for k in range(n_poly)]
    derivs = [(2.0 / radius) * legval(2 * rho / radius - 1.0, legder(eye[k])) for k in range(n_poly)]
    mass = np.zeros((n_poly, n_poly))
    stiff = np.zeros_like(mass)
    for i in range(n_poly):
        for j in range(i, n_poly):
            mass[i, j] = mass[j, i] = OMEGA_45 * np.sum(weights * values[i] * values[j] * rho ** 2)
            stiff[i, j] = stiff[j, i] = OMEGA_45 * np.sum(weights * derivs[i] * derivs[j] * rho ** 2)
    return sl.eigh(stiff, mass) + (mass,)


def _kernel(energies, vectors, mass, coeff, times, gamma: float):
    """Normalized port kernel sum w_n exp(-(gamma + i E_n) t). vectors are mass-orthonormal."""
    coeff = np.asarray(coeff, float)
    amplitude = vectors.T @ mass @ coeff
    norm = math.sqrt(float(coeff @ mass @ coeff))
    amplitude = amplitude / norm
    out = []
    for t in times:
        out.append(complex(np.vdot(amplitude, amplitude * np.exp((-gamma - 1j * energies) * t))))
    return np.array(out)


@unittest.skipUnless(HAVE, "NumPy and SciPy required")
class ScaleCovarianceTests(unittest.TestCase):
    def test_unit_roots_agree_with_the_existing_solver(self):
        for alpha in (-2.0, 0.0, 1.0):
            mine = _roots(alpha, 1.0)[:4]
            theirs = _sector_exact(alpha)[:4]
            self.assertEqual(len(mine), 4)
            self.assertTrue(np.allclose(mine, theirs, rtol=0, atol=1e-8), (alpha, mine, theirs))
            self.assertLess(mine[0], 0.0)
            self.assertGreater(mine[1], 0.0)

    def test_similar_sector_scales_alpha_and_energy(self):
        """E(alpha, radius=1) / c^2 = E(alpha/c, radius=c), and not E(alpha, radius=c), for finite alpha."""
        for c in (0.5, 1.0 / 3.0):
            for alpha in (-2.0, 1.0):
                unit = np.array(_roots(alpha, 1.0)[:4])
                matched = np.array(_roots(alpha / c, c)[:4])
                frozen = np.array(_roots(alpha, c)[:4])
                self.assertTrue(np.allclose(unit / c ** 2, matched, rtol=0, atol=1e-8))
                self.assertGreater(abs(unit[0] / c ** 2 - frozen[0]) / abs(unit[0] / c ** 2), 0.2)
                # Not the same spectrum drawn on a faster clock: the eigenvalue ratios differ.
                self.assertGreater(abs(unit[1] / unit[0] - frozen[1] / frozen[0]), 0.2)
            zero = np.array(_roots(0.0, 1.0)[:4])
            self.assertTrue(np.allclose(zero / c ** 2, _roots(0.0, c)[:4], rtol=0, atol=1e-8))

    def test_engine_form_obeys_the_same_identity(self):
        c = 0.5
        unit, _, _ = _galerkin(-2.0, 1.0)
        matched, _, _ = _galerkin(-4.0, c)
        frozen, _, _ = _galerkin(-2.0, c)
        zero, _, _ = _galerkin(0.0, 1.0)
        zero_small, _, _ = _galerkin(0.0, c)
        friedrichs, _, _ = _friedrichs(1.0)
        friedrichs_small, _, _ = _friedrichs(c)
        self.assertTrue(np.allclose(unit[:6] / c ** 2, matched[:6], rtol=0, atol=1e-6))
        self.assertTrue(np.allclose(zero[:6] / c ** 2, zero_small[:6], rtol=0, atol=1e-6))
        self.assertTrue(np.allclose(friedrichs[:6] / c ** 2, friedrichs_small[:6], rtol=0, atol=1e-6))
        self.assertGreater(abs(unit[0] / c ** 2 - frozen[0]), 10.0)

    def test_three_port_kernels(self):
        c, alpha, gamma = 0.5, -2.0, 0.5
        times = np.array([0.0, 0.05, 0.2, 0.5])
        coeff = np.zeros(13)
        coeff[0] = 1.0  # constant trial port, written in the scaled radial coordinate
        unit = _kernel(*_galerkin(alpha, 1.0), coeff, times, gamma)
        matched = _kernel(*_galerkin(alpha / c, c), coeff, times * c ** 2, gamma / c ** 2)
        frozen = _kernel(*_galerkin(alpha, c), coeff, times * c ** 2, gamma / c ** 2)
        frozen_damping = _kernel(*_galerkin(alpha, c), coeff, times * c ** 2, gamma)
        self.assertLess(np.max(np.abs(unit - matched)), 1e-8)
        self.assertGreater(np.max(np.abs(unit - frozen)), 0.5)
        self.assertGreater(np.max(np.abs(unit - frozen_damping)), 0.5)

        zero_coeff = coeff.copy()
        zero_unit = _kernel(*_galerkin(0.0, 1.0), zero_coeff, times, gamma)
        zero_small = _kernel(*_galerkin(0.0, c), zero_coeff, times * c ** 2, gamma / c ** 2)
        self.assertLess(np.max(np.abs(zero_unit - zero_small)), 1e-8)

        excited = np.zeros(12)
        excited[1] = 1.0
        friedrichs_unit = _kernel(*_friedrichs(1.0), excited, times, gamma)
        friedrichs_small = _kernel(*_friedrichs(c), excited, times * c ** 2, gamma / c ** 2)
        self.assertLess(np.max(np.abs(friedrichs_unit - friedrichs_small)), 1e-8)

    def test_overlap_bridge_does_not_see_scale_or_alpha(self):
        """Normalized overlap of two radial bumps is invariant under the similarity and contains no alpha."""

        def overlap(radius: float) -> float:
            nodes, weights = leggauss(200)
            s = 0.5 * (nodes + 1.0)
            weights = 0.5 * weights
            rho = radius * s
            left = np.exp(-80.0 * (s - 0.35) ** 2)
            right = np.exp(-80.0 * (s - 0.62) ** 2)
            measure = OMEGA_45 * weights * rho ** 2 * radius

            def norm(fn):
                return math.sqrt(float(np.sum(measure * fn * fn)))

            return float(np.sum(measure * left * right)) / (norm(left) * norm(right))

        self.assertAlmostEqual(overlap(1.0), overlap(0.5), places=10)
        self.assertAlmostEqual(overlap(1.0), overlap(1.0 / 3.0), places=10)

    def test_stationary_noise_variance_is_invariant_only_when_sigma_scales(self):
        """One damped mode: variance sigma^2 / (2 gamma). Similarity sends gamma -> gamma/c^2 and sigma -> sigma/c."""
        gamma, sigma, c = 0.5, 0.2, 0.5
        original = sigma ** 2 / (2 * gamma)
        matched = (sigma / c) ** 2 / (2 * (gamma / c ** 2))
        sigma_frozen = sigma ** 2 / (2 * (gamma / c ** 2))
        self.assertAlmostEqual(matched, original)
        # Scaling the rate and freezing the noise amplitude multiplies the variance by c^2.
        self.assertAlmostEqual(sigma_frozen, original * c ** 2)


if __name__ == "__main__":
    unittest.main()
