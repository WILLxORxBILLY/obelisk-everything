"""Three exact curves for the fringe witness of information backflow.

The optimized interferometric visibility of a qubit is ``2|ρ₀₁|``. Under pure
dephasing that equals ``V(0) exp(-∫ κ)``, and its derivative is positive exactly
where the spectral rate ``κ`` is negative. A commuting preparation has no fringe.
A Hahn echo restores a fringe while every physical rate stays nonnegative, so
that restoration is not the witness.

Run from the repository root:
``PYTHONPATH=. python3 -m unittest engine.checks_2031.check_fringe_backflow``
"""

from __future__ import annotations

import math
import unittest

from engine.quantum.bridge import cell_to_bloch


def optimized_visibility(x: float, y: float) -> float:
    """Maximum of ``|Tr(U ρ)|`` over path-exchange unitaries. Equals ``2|ρ₀₁|``."""
    return math.hypot(x, y)


def locked_visibility(x: float, y: float, phi: float) -> float:
    """``|Tr(U(φ) ρ)|`` at one fixed phase. Not the witness."""
    return abs(x * math.cos(phi) - y * math.sin(phi))


def ohmic_rate(t: float, s: float, alpha: float = 1.0, omega_c: float = 1.0) -> float:
    """Zero-temperature Ohmic-like coherence decay rate.

    ``κ(t) = α ω_c Γ(s) (1+(ω_c t)²)^{-s/2} sin(s arctan(ω_c t))``.
    The Lindblad rate in ``ρ̇₀₁ = -2 λ ρ₀₁`` is ``λ = κ/2``.
    """
    if t < 0.0:
        raise ValueError("t must be nonnegative")
    if t == 0.0:
        return 0.0
    theta = math.atan(omega_c * t)
    envelope = (1.0 + (omega_c * t) ** 2) ** (-0.5 * s)
    return alpha * omega_c * math.gamma(s) * envelope * math.sin(s * theta)


def ohmic_exponent_s1(t: float, alpha: float = 1.0, omega_c: float = 1.0) -> float:
    """``∫₀ᵗ κ`` for ``s = 1``. Equals ``(α ω_c / 2) log(1+(ω_c t)²)``."""
    return 0.5 * alpha * omega_c * math.log1p((omega_c * t) ** 2)


def ohmic_exponent_s3(t: float, alpha: float = 1.0, omega_c: float = 1.0) -> float:
    """``∫₀ᵗ κ`` for ``s = 3`` and the normalization above.

    With ``u = 1+(ω_c t)²`` the integral is ``α ω_c (1 + 1/u - 2/u²)``.
    """
    u = 1.0 + (omega_c * t) ** 2
    return alpha * omega_c * (1.0 + 1.0 / u - 2.0 / u**2)


def gaussian_coherence(t: float, sigma: float) -> float:
    """Ensemble fringe of static frequency disorder, no pulse."""
    return math.exp(-0.5 * (sigma * t) ** 2)


def echo_coherence(t: float, tau: float, sigma: float) -> float:
    """Same disorder after a π pulse at ``tau``. Full revival at ``t = 2 tau``."""
    if t < 0.0:
        raise ValueError("t must be nonnegative")
    if t <= tau:
        return gaussian_coherence(t, sigma)
    return gaussian_coherence(t - 2.0 * tau, sigma)


def gaussian_lindblad_rate(t: float, sigma: float) -> float:
    """Nonnegative GKLS rate of the uncontrolled Gaussian fringe.

    The coherence is ``exp(-σ² t² / 2)``, so the decay rate is ``κ = σ² t``
    and the Lindblad rate in ``ρ̇₀₁ = -2 λ ρ₀₁`` is ``λ = κ/2 = σ² t / 2``.
    """
    return 0.5 * (sigma**2) * t


def _mi_from_joint(pairs):
    """``I(R;Q)`` in bits from a list of ``(r, q, p)`` atoms."""
    pr = {}
    pq = {}
    for r, q, p in pairs:
        pr[r] = pr.get(r, 0.0) + p
        pq[q] = pq.get(q, 0.0) + p

    def h(dist):
        total = 0.0
        for p in dist.values():
            if p > 0.0:
                total -= p * math.log2(p)
        return total

    joint = sum(-p * math.log2(p) for _, _, p in pairs if p > 0.0)
    return h(pr) + h(pq) - joint


class OptimizedVisibility(unittest.TestCase):
    def test_closed_form_matches_phase_grid(self):
        samples = [(0.3, -0.4), (1.0, 0.0), (0.0, 0.2), (-0.5, 0.5), (0.0, 0.0)]
        for x, y in samples:
            exact = optimized_visibility(x, y)
            phi = math.atan2(-y, x)
            self.assertAlmostEqual(locked_visibility(x, y, phi), exact, places=12)
            grid = max(locked_visibility(x, y, 2.0 * math.pi * k / 720.0) for k in range(720))
            self.assertLessEqual(grid, exact + 1e-12)
            self.assertLess(exact - grid, 1e-5)

    def test_global_phase_does_not_move_the_optimum(self):
        radius = 0.7
        values = []
        for turn in range(12):
            phi = turn * math.pi / 6.0
            values.append(optimized_visibility(radius * math.cos(phi), radius * math.sin(phi)))
        self.assertTrue(all(abs(v - radius) < 1e-12 for v in values))
        locked = [locked_visibility(radius, 0.0, phi) for phi in (0.0, 0.4, 1.2)]
        self.assertGreater(max(locked) - min(locked), 0.2)

    def test_population_shift_is_invisible(self):
        fringe = optimized_visibility(0.4, -0.2)
        self.assertAlmostEqual(fringe, math.hypot(0.4, 0.2), places=12)

    def test_cell_transverse_radius_is_the_fringe(self):
        state = cell_to_bloch(0.9, 1.1, 0.25)
        departure = 0.9 + 0.25 - 1.0
        depth = 1.0 - 0.25
        expected = math.sqrt(departure * (0.9 + depth))
        self.assertAlmostEqual(optimized_visibility(state.x, state.y), expected, places=12)
        self.assertGreater(expected, 0.0)


class OhmicFringe(unittest.TestCase):
    def test_s1_exponent_and_strict_decay(self):
        for t in (0.0, 0.5, 1.0, 3.0):
            self.assertAlmostEqual(ohmic_rate(t, 1.0), 1.0 * t / (1.0 + t * t), places=12)
            self.assertGreaterEqual(ohmic_rate(t, 1.0), 0.0)
            self.assertAlmostEqual(ohmic_exponent_s1(t), 0.5 * math.log1p(t * t), places=12)
        self.assertLess(math.exp(-ohmic_exponent_s1(1.0)), 1.0)
        self.assertAlmostEqual(math.exp(-ohmic_exponent_s1(1.0)), 1.0 / math.sqrt(2.0), places=12)

    def test_s3_rate_changes_sign_at_sqrt3_and_the_fringe_rises(self):
        star = math.sqrt(3.0)
        self.assertAlmostEqual(ohmic_rate(star, 3.0), 0.0, places=12)
        self.assertGreater(ohmic_rate(1.0, 3.0), 0.0)
        self.assertLess(ohmic_rate(2.0, 3.0), 0.0)
        self.assertAlmostEqual(ohmic_exponent_s3(0.0), 0.0, places=12)
        self.assertAlmostEqual(ohmic_exponent_s3(star), 1.125, places=12)
        self.assertAlmostEqual(ohmic_exponent_s3(1e6), 1.0, delta=1e-9)
        dip = math.exp(-ohmic_exponent_s3(star))
        plateau = math.exp(-1.0)
        self.assertAlmostEqual(dip, math.exp(-1.125), places=12)
        self.assertLess(dip, plateau)
        self.assertAlmostEqual(plateau - dip, math.exp(-1.0) - math.exp(-1.125), places=12)

    def test_quadrature_matches_both_closed_exponents(self):
        def integrate(s, t, steps=20000):
            if t == 0.0:
                return 0.0
            h = t / steps
            total = 0.5 * (ohmic_rate(0.0, s) + ohmic_rate(t, s))
            for i in range(1, steps):
                total += ohmic_rate(i * h, s)
            return total * h

        for t in (0.3, 1.0, math.sqrt(3.0), 4.0):
            self.assertAlmostEqual(integrate(1.0, t), ohmic_exponent_s1(t), places=6)
            self.assertAlmostEqual(integrate(3.0, t), ohmic_exponent_s3(t), places=6)


class EchoIsNotTheWitness(unittest.TestCase):
    def test_uncontrolled_gaussian_rate_never_goes_negative(self):
        sigma = 1.0
        for t in (0.0, 0.5, 1.0, 2.0, 5.0):
            self.assertGreaterEqual(gaussian_lindblad_rate(t, sigma), 0.0)
            earlier = gaussian_coherence(t, sigma)
            later = gaussian_coherence(t + 0.25, sigma)
            self.assertLessEqual(later, earlier + 1e-15)

    def test_echo_fully_revives_while_the_rate_stays_nonnegative(self):
        sigma = 1.0
        tau = 1.0
        self.assertAlmostEqual(echo_coherence(2.0 * tau, tau, sigma), 1.0, places=12)
        self.assertAlmostEqual(gaussian_coherence(2.0 * tau, sigma), math.exp(-2.0), places=12)
        self.assertLess(echo_coherence(tau, tau, sigma), 1.0)
        self.assertGreater(echo_coherence(1.5, tau, sigma), echo_coherence(tau, tau, sigma))
        self.assertGreater(gaussian_lindblad_rate(1.5, sigma), 0.0)


class CommutingRevivalIsFringeless(unittest.TestCase):
    def test_inert_register_explains_the_bit_and_the_fringe_stays_zero(self):
        # (R, Q) atoms. F is a perfect copy of R and is never used as a fringe.
        t0 = _mi_from_joint([(0, 0, 0.5), (1, 1, 0.5)])
        t1 = _mi_from_joint([(0, 0, 0.25), (0, 1, 0.25), (1, 0, 0.25), (1, 1, 0.25)])
        t2 = t0
        self.assertAlmostEqual(t0, 1.0, places=12)
        self.assertAlmostEqual(t1, 0.0, places=12)
        self.assertAlmostEqual(t2, 1.0, places=12)
        # Conditional on F = R the system bit carries nothing at the revival.
        given_f = _mi_from_joint([(0, 0, 1.0)])
        self.assertAlmostEqual(given_f, 0.0, places=12)
        self.assertEqual(optimized_visibility(0.0, 0.0), 0.0)


if __name__ == "__main__":
    unittest.main()
