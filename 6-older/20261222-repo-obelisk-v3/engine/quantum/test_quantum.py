"""Unit tests for Obelisk quantum lenses (pure Python 3.9 stdlib)."""
from __future__ import annotations

import math
import unittest

from engine.quantum.bridge import (
    BlochState,
    cell_to_bloch,
    coherence_ledger,
    det_hermitian,
    frustration_holonomy,
    mapping_a_to_b,
    orthogonal_reflection_chsh,
    scale_delta_s,
)
from engine.quantum.surface_code import build_planar_css_code


class QuantumBridgeTests(unittest.TestCase):
    def test_4d_hermitian_determinant_and_coherence_identity(self) -> None:
        for r, h, theta in [(0.7, 0.5, 0.4), (1.0, 0.8, 1.9), (0.6, 0.4, 0.0), (0.95, 0.9, 2.7)]:
            b = cell_to_bloch(r, theta, h)
            d_apex = 1.0 - h
            d_dep = r - d_apex
            self.assertAlmostEqual(b.radius, r, places=12)
            self.assertAlmostEqual(b.z, d_apex, places=12)
            # 4|rho_01|^2 = r^2 - D^2 = d * (r + D)
            self.assertAlmostEqual(b.transverse_sq, r * r - d_apex * d_apex, places=12)
            self.assertAlmostEqual(b.transverse_sq, d_dep * (r + d_apex), places=12)
            # PSD determinant at t = 1/2 with Pauli vector r/2: det(rho) = (1 - r^2) / 4 >= 0
            det_rho = det_hermitian(0.5, 0.5 * b.x, 0.5 * b.y, 0.5 * b.z)
            self.assertAlmostEqual(det_rho, 0.25 * (1.0 - r * r), places=12)
            self.assertGreaterEqual(det_rho, -1e-12)

    def test_mapping_a_to_b_preserves_norm_and_purity(self) -> None:
        s_a = cell_to_bloch(0.85, 0.3, 0.6)
        s_b = mapping_a_to_b(s_a, math.pi / 4.0)
        self.assertAlmostEqual(s_a.radius, s_b.radius, places=12)
        self.assertAlmostEqual(s_a.purity, s_b.purity, places=12)
        # Rotating by pi/4 twice is pi/2 (swaps x and z up to sign)
        s_90 = mapping_a_to_b(s_b, math.pi / 4.0)
        self.assertAlmostEqual(s_90.x, -s_a.z, places=12)
        self.assertAlmostEqual(s_90.z, s_a.x, places=12)

    def test_setpoint_1bit_coherence_ledger_and_scale_invariance(self) -> None:
        # On cone surface Gamma (d = 0): zero lost information, Delta_s = 0, J_3D = 1
        on_surface = coherence_ledger(0.4, 0.6)
        self.assertAlmostEqual(on_surface["departure"], 0.0, places=12)
        self.assertAlmostEqual(on_surface["i_lost_bits"], 0.0, places=12)
        self.assertAlmostEqual(on_surface["delta_s"], 0.0, places=12)
        self.assertAlmostEqual(on_surface["j_3d"], 1.0, places=12)

        # Near outer equator (r = 1, h -> 1-): lost info approaches 1 bit
        near_equator = coherence_ledger(1.0, 0.999999)
        self.assertGreater(near_equator["i_lost_bits"], 0.999)
        self.assertLessEqual(near_equator["i_lost_bits"], 1.0)

        # Scale invariance of Delta_s under apex contraction T_c: (r, 1-h) -> (c*r, c*(1-h))
        r, h = 0.8, 0.55
        ds0 = scale_delta_s(r, h)
        for c in (0.9, 0.5, 0.25):
            r_c = c * r
            h_c = 1.0 - c * (1.0 - h)
            self.assertAlmostEqual(scale_delta_s(r_c, h_c), ds0, places=12)

    def test_45_degree_orthogonal_reflection_chsh(self) -> None:
        res = orthogonal_reflection_chsh()
        self.assertAlmostEqual(res["s_chsh"], res["tsirelson_bound"], places=12)
        self.assertAlmostEqual(res["other_share1"], 0.0, places=12)

    def test_order3_frustration_holonomy_gauge_invariance(self) -> None:
        # Frustrated triangle (-1, +1, +1) -> chi = -1
        base = (-1, 1, 1)
        self.assertEqual(frustration_holonomy(base), -1)
        # All 8 local Z_2 vertex gauge transforms g in {+1, -1}^3 preserve chi
        for g0 in (-1, 1):
            for g1 in (-1, 1):
                for g2 in (-1, 1):
                    gauged = (base[0] * g0 * g1, base[1] * g1 * g2, base[2] * g2 * g0)
                    self.assertEqual(frustration_holonomy(gauged), -1)
        # Unfrustrated triangle (+1, -1, -1) -> chi = +1
        self.assertEqual(frustration_holonomy((1, -1, -1)), 1)


class PlanarCSSSurfaceCodeTests(unittest.TestCase):
    def test_css_commutation_parameters_and_logicals(self) -> None:
        for L in (2, 3, 4, 5):
            code = build_planar_css_code(L)
            self.assertEqual(code.n_qubits, L * L + (L - 1) * (L - 1))
            self.assertTrue(code.css_commutes(), f"H_X H_Z^T != 0 for L={L}")
            self.assertEqual(code.logical_qubits(), 1, f"k != 1 for L={L}")
            self.assertTrue(code.logical_operators_valid(), f"Invalid logicals for L={L}")
            self.assertEqual(code.weight_x, L)
            self.assertEqual(code.weight_z, L)


if __name__ == "__main__":
    unittest.main()
