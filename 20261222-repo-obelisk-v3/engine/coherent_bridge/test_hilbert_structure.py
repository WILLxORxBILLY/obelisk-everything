"""Unit tests for Hilbert-space structure, cell overlap, joint 45 deg angle, and soft-prior risk.

Verifies the operator and statistical identities documented in
theory/lenses/hilbert-space-and-cell-configuration.md (from chatgpt:6b02fffa Turns 154 & 158).
"""
from __future__ import annotations

import math
import unittest

try:
    import numpy as np
    HAS_NUMPY = True
except ImportError:
    HAS_NUMPY = False


def soft_prior_risk(alpha: float, d: int, D: int, E_perp: float, tau_sq: float) -> float:
    """Exact calibration risk R(alpha) = d*tau^2 + (1-alpha)^2 * E_perp + alpha^2 * (D-d)*tau^2."""
    return d * tau_sq + ((1.0 - alpha) ** 2) * E_perp + (alpha ** 2) * (D - d) * tau_sq


class HilbertStructureStdlibTests(unittest.TestCase):
    """Pure-stdlib checks that always run under python3 tools/check.py."""

    def test_two_cell_gram_spectrum_and_profile_angle(self) -> None:
        for gamma in (-0.6, 0.0, 0.35, 0.9, 1.0):
            lam_plus = 1.0 + gamma
            lam_minus = 1.0 - gamma
            # Trace = 2, determinant = 1 - gamma^2
            self.assertAlmostEqual(lam_plus + lam_minus, 2.0, places=14)
            self.assertAlmostEqual(lam_plus * lam_minus, 1.0 - gamma * gamma, places=14)
            theta = math.acos(gamma)
            if gamma == 0.0:
                self.assertAlmostEqual(theta, math.pi / 2.0, places=14)
            if gamma == 1.0:
                self.assertAlmostEqual(lam_minus, 0.0, places=14)

    def test_soft_prior_bias_variance_crossover_and_optimal_shrinkage(self) -> None:
        D = 528
        d = 8
        tau_sq = 0.002  # sigma^2 / n
        threshold = (D - d) * tau_sq

        # Hard prior (alpha=0) beats unrestricted (alpha=1) iff E_perp < (D-d)*tau^2
        r_full = soft_prior_risk(1.0, d, D, 0.5 * threshold, tau_sq)
        r_hard_below = soft_prior_risk(0.0, d, D, 0.5 * threshold, tau_sq)
        r_hard_equal = soft_prior_risk(0.0, d, D, threshold, tau_sq)
        r_hard_above = soft_prior_risk(0.0, d, D, 1.5 * threshold, tau_sq)

        self.assertLess(r_hard_below, r_full)
        self.assertAlmostEqual(r_hard_equal, r_full, places=14)
        self.assertGreater(r_hard_above, r_full)

        # Optimal soft shrinkage strictly beats both endpoints whenever E_perp > 0 and D > d
        for E_perp in (0.1 * threshold, threshold, 3.0 * threshold):
            alpha_star = E_perp / (E_perp + (D - d) * tau_sq)
            self.assertGreater(alpha_star, 0.0)
            self.assertLess(alpha_star, 1.0)
            r_opt = soft_prior_risk(alpha_star, d, D, E_perp, tau_sq)
            self.assertLess(r_opt, soft_prior_risk(0.0, d, D, E_perp, tau_sq))
            self.assertLess(r_opt, soft_prior_risk(1.0, d, D, E_perp, tau_sq))
            # Check stationarity dR/dalpha = 0 at alpha_star
            deriv = -2.0 * (1.0 - alpha_star) * E_perp + 2.0 * alpha_star * (D - d) * tau_sq
            self.assertAlmostEqual(deriv, 0.0, places=14)


@unittest.skipUnless(HAS_NUMPY, "NumPy required for matrix Hilbert-space checks")
class HilbertStructureNumpyTests(unittest.TestCase):
    """Floating-point checks (< 1e-13) of operator identities from chatgpt:6b02fffa."""

    @staticmethod
    def _polar_factors(B: "np.ndarray", tol: float = 1e-12):
        G = B.conj().T @ B
        evals, evecs = np.linalg.eigh(G)
        evals = np.clip(evals, 0.0, None)
        pos = evals > tol
        S = (evecs * np.sqrt(evals)) @ evecs.conj().T
        inv_sqrt = np.where(pos, 1.0 / np.sqrt(np.where(pos, evals, 1.0)), 0.0)
        G_pinv_sqrt = (evecs * inv_sqrt) @ evecs.conj().T
        Q = B @ G_pinv_sqrt
        Pi_cell = (evecs * pos.astype(float)) @ evecs.conj().T
        return G, S, Q, Pi_cell

    def test_native_G_weighted_isometry_and_decoding_vs_readout(self) -> None:
        rng = np.random.default_rng(20261122)
        # Non-orthogonal normalized real profiles (n=24 interior points, m=5 cells)
        raw = rng.normal(size=(24, 5))
        # Induce substantial overlap so G != I
        raw[:, 1] += 0.7 * raw[:, 0]
        raw[:, 2] += 0.5 * raw[:, 1]
        B = raw / np.linalg.norm(raw, axis=0, keepdims=True)

        G, S, Q, Pi_cell = self._polar_factors(B)
        self.assertTrue(np.allclose(Q.conj().T @ Q, np.eye(5), atol=1e-13))
        self.assertTrue(np.allclose(B, Q @ S, atol=1e-13))

        # Native G-weighted inner product <c, d>_G = c^H G d equals <Bc, Bd>
        c = rng.normal(size=5) + 1j * rng.normal(size=5)
        d = rng.normal(size=5) + 1j * rng.normal(size=5)
        inner_field = np.vdot(B @ c, B @ d)
        inner_G = np.vdot(c, G @ d)
        self.assertAlmostEqual(abs(inner_field - inner_G), 0.0, places=13)

        # Whitened coordinate a = S c satisfies Q a = B c and ||a|| = ||B c||
        a = S @ c
        x = B @ c
        self.assertTrue(np.allclose(Q @ a, x, atol=1e-13))
        self.assertAlmostEqual(np.linalg.norm(a), np.linalg.norm(x), places=13)

        # Exact decoding Q^H x = a vs native profile readout B^H x = S a
        decoded = Q.conj().T @ x
        readout = B.conj().T @ x
        self.assertTrue(np.allclose(decoded, a, atol=1e-13))
        self.assertTrue(np.allclose(readout, S @ a, atol=1e-13))
        self.assertGreater(np.linalg.norm(decoded - readout), 1e-2)

    def test_joint_hilbert_45_degree_sector_angle_full_and_singular_G(self) -> None:
        rng = np.random.default_rng(77)
        # Case 1: full-rank G; Case 2: rank-deficient G (col 3 = col 0 + 0.5 col 1)
        B_full = rng.normal(size=(16, 4))
        B_sing = B_full.copy()
        B_sing[:, 3] = B_sing[:, 0] + 0.5 * B_sing[:, 1]

        for B in (B_full, B_sing):
            _, _, Q, Pi_cell = self._polar_factors(B)
            a_raw = rng.normal(size=4) + 1j * rng.normal(size=4)
            a = Pi_cell @ a_raw  # project onto supp(G)
            x = Q @ a
            z = np.concatenate([x, a])

            norm_x = np.linalg.norm(x)
            norm_a = np.linalg.norm(a)
            norm_z = np.linalg.norm(z)
            self.assertAlmostEqual(norm_x, norm_a, places=13)
            self.assertAlmostEqual(norm_z, math.sqrt(2.0) * norm_a, places=13)

            angle_interior = math.acos(norm_x / norm_z)
            angle_exterior = math.acos(norm_a / norm_z)
            self.assertAlmostEqual(angle_interior, math.pi / 4.0, places=13)
            self.assertAlmostEqual(angle_exterior, math.pi / 4.0, places=13)

    def test_coupled_reciprocal_update_and_calibrated_sensor_FQ(self) -> None:
        rng = np.random.default_rng(99)
        B = rng.normal(size=(20, 4))
        B = B / np.linalg.norm(B, axis=0, keepdims=True)
        G, S, Q, _ = self._polar_factors(B)

        # Reciprocal observer update: delta_x = Q (eta S M^T v) = eta B M^T v
        M = np.array([[1.0, 0.0, 0.0, 0.0], [0.0, 0.0, 1.0, 0.0]])  # observe cells 0 and 2
        R = np.diag([0.2, 0.3])
        eta = 0.75
        a_minus = rng.normal(size=4) + 1j * rng.normal(size=4)
        y_obs = np.array([1.2, -0.4])

        y_hat = M @ np.real(S @ a_minus)
        nu = y_obs - y_hat
        v = np.linalg.solve(R + eta * (M @ G @ M.T), nu)
        da = eta * (S @ M.T @ v)
        dx_via_Q = Q @ da
        dx_via_B = eta * (B @ M.T @ v)
        self.assertTrue(np.allclose(dx_via_Q, dx_via_B, atol=1e-13))

        # Calibrated physical sensor F: retained-state operator is F Q, adjoint is (F Q)^H
        F = rng.normal(size=(3, 20))
        a_state = rng.normal(size=4) + 1j * rng.normal(size=4)
        x_state = Q @ a_state
        self.assertTrue(np.allclose(F @ x_state, (F @ Q) @ a_state, atol=1e-13))
        # Adjoint projected into represented subspace V equals Q (F Q)^H = P_V F^H
        P_V = Q @ Q.conj().T
        self.assertTrue(np.allclose(Q @ (F @ Q).conj().T, P_V @ F.conj().T, atol=1e-13))


if __name__ == "__main__":
    unittest.main()
