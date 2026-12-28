"""Unit tests for the coherent polar bridge, non-invertible Ising symmetry, and Barandes indivisibility."""
from __future__ import annotations

import math
import unittest

from engine.coherent_bridge.bridge import (
    FourierRingBridge,
    barandes_two_cell_collision,
    check_ising_fusion_and_commutant_numpy,
    check_theorem6_and_gradient_separation,
    check_v3_cone_layouts_numpy,
    equal_area_pyramid_counts,
)

from engine.coherent_bridge.readout_diagnostics import bridge_collision

try:
    import numpy as _np  # noqa: F401
    HAS_NUMPY = True
except ImportError:
    HAS_NUMPY = False


class CoherentBridgeStdlibTests(unittest.TestCase):
    def test_barandes_two_cell_indivisible_collision(self) -> None:
        res = barandes_two_cell_collision()
        # Stage 0: orthogonal preparations (1, 0) and (0, 1)
        self.assertAlmostEqual(res.p_stage0_prep1[0], 1.0, places=12)
        self.assertAlmostEqual(res.p_stage0_prep1[1], 0.0, places=12)
        self.assertAlmostEqual(res.p_stage0_prep2[0], 0.0, places=12)
        self.assertAlmostEqual(res.p_stage0_prep2[1], 1.0, places=12)

        # Midpoint s_*: identical conditional cell probabilities (1/2, 1/2)
        self.assertAlmostEqual(res.p_mid_prep1[0], 0.5, places=12)
        self.assertAlmostEqual(res.p_mid_prep1[1], 0.5, places=12)
        self.assertAlmostEqual(res.p_mid_prep2[0], 0.5, places=12)
        self.assertAlmostEqual(res.p_mid_prep2[1], 0.5, places=12)

        # Midpoint s_*: identical 5-outcome distribution (1/6, 1/6, 1/6, 1/4, 1/4) across ALL patches & cells
        expected_5 = (1.0 / 6.0, 1.0 / 6.0, 1.0 / 6.0, 0.25, 0.25)
        for p1_val, p2_val, exp_val in zip(res.five_outcome_mid_prep1, res.five_outcome_mid_prep2, expected_5):
            self.assertAlmostEqual(p1_val, exp_val, places=12)
            self.assertAlmostEqual(p2_val, exp_val, places=12)

        # Final stage 2*s_*: full separation returns (0, 1) and (1, 0)
        self.assertAlmostEqual(res.p_final_prep1[0], 0.0, places=12)
        self.assertAlmostEqual(res.p_final_prep1[1], 1.0, places=12)
        self.assertAlmostEqual(res.p_final_prep2[0], 1.0, places=12)
        self.assertAlmostEqual(res.p_final_prep2[1], 0.0, places=12)

    def test_collision_readout_recovers_full_preparation_information(self) -> None:
        stages = bridge_collision()["stages"]
        self.assertAlmostEqual(stages["midpoint"]["total_variation"], 0.0, places=12)
        self.assertAlmostEqual(stages["midpoint"]["preparation_information_bits"], 0.0, places=12)
        self.assertAlmostEqual(stages["return"]["preparation_information_bits"], 0.715140365778243, places=12)
        for stage in stages.values():
            for law in stage["probabilities"]:
                self.assertAlmostEqual(sum(law), 1.0, places=12)

    def test_fourier_ring_conditioning_semigroup_and_quasilocality(self) -> None:
        ring = FourierRingBridge(32)
        self.assertAlmostEqual(ring.condition_number_g, 3.0, places=12)
        self.assertAlmostEqual(ring.condition_number_b, math.sqrt(3.0), places=12)

        # Semigroup step-splitting: evolving by s1 + s2 equals evolving by s1 then s2
        q0 = [complex(1.0 / math.sqrt(32.0), 0.0) for _ in range(32)]
        q_direct = ring.evolve_fourier(q0, 3.7)
        q_split = ring.evolve_fourier(ring.evolve_fourier(q0, 1.2), 2.5)
        for a, b in zip(q_direct, q_split):
            self.assertAlmostEqual(a.real, b.real, places=12)
            self.assertAlmostEqual(a.imag, b.imag, places=12)

        # Norm preservation under coordinated FFT cell phase layer
        phases = [0.1 * k for k in range(32)]
        q_rot = ring.apply_coordinated_cell_phases(q_direct, phases)
        norm_sq = sum(abs(x) ** 2 for x in q_rot)
        self.assertAlmostEqual(norm_sq, 1.0, places=12)

        # Quasi-locality: G^{-1/2} decays exponentially with ring distance
        row = ring.g_inv_sqrt_first_row()
        self.assertGreater(abs(row[0]), 1.0)
        self.assertLess(abs(row[4]), 2e-3)
        self.assertLess(abs(row[16]), 1e-9)

    def test_theorem5_pyramid_theorem6_cylinder_trap_and_gradient_escape(self) -> None:
        # Theorem 5: equal-area cells produce m(D) = floor(c * D^2), collapsing to m=1 (k=0 only) near apex
        pyramid = equal_area_pyramid_counts([0.20, 0.35, 0.60, 0.90], log_span_ell=0.25, cell_area=0.10)
        counts = [m_d for _, m_d, _ in pyramid]
        max_ks = [k_max for _, _, k_max in pyramid]
        # At D = 0.20 (near apex, c*D^2 < 2), only m=1 cell fits -> only k=0 harmonic survives!
        self.assertEqual(counts[0], 1)
        self.assertEqual(max_ks[0], 0)
        # Counts grow strictly as D^2 toward the base
        self.assertTrue(counts[0] < counts[1] < counts[2] < counts[3])

        # Theorem 6 & Mechanism B: flat angular-width overlaps match cylinder under u = D^2/2 to 1e-15,
        # while partner-anchored L^2(Omega) square-root density gradients break the cylinder equivalence!
        sep = check_theorem6_and_gradient_separation()
        self.assertLess(sep["thm6_cone_vs_cylinder_flat_err"], 1e-14)
        self.assertGreater(sep["gradient_cone_vs_cylinder_diff"], 0.04)

    @unittest.skipUnless(HAS_NUMPY, "NumPy required for 2D cone layout & matrix commutant checks")
    def test_v3_cone_layouts_and_noninvertible_ising_symmetry(self) -> None:
        cone_res = check_v3_cone_layouts_numpy()
        # 24-cell reference layout has full rank 24; 3-cell acceptance layout has rank 2 (1 dark mode)
        self.assertEqual(int(cone_res["reference_rank"]), 24)
        self.assertEqual(int(cone_res["acceptance_rank"]), 2)
        for prefix in ("reference", "acceptance"):
            self.assertLess(cone_res[f"{prefix}_b_eq_qs_err"], 1e-12)
            self.assertLess(cone_res[f"{prefix}_kw_eq_ws_err"], 1e-12)
            self.assertLess(cone_res[f"{prefix}_r2_eq_pi_err"], 1e-12)
            self.assertLess(cone_res[f"{prefix}_rk_comm_err"], 1e-12)
            self.assertLess(cone_res[f"{prefix}_ising_n2_err"], 1e-12)
            self.assertLess(cone_res[f"{prefix}_ising_neta_err"], 1e-12)
            self.assertLess(cone_res[f"{prefix}_ising_eta2_err"], 1e-12)

        sym_res = check_ising_fusion_and_commutant_numpy(16)
        self.assertLess(sym_res["ising_n2_err"], 1e-12)
        # R commutes with K_M and X_u, even though K does NOT commute with K_M or X_u!
        self.assertLess(sym_res["comm_r_km"], 1e-12)
        self.assertGreater(sym_res["comm_k_km"], 0.1)
        self.assertLess(sym_res["comm_r_xu"], 1e-12)
        self.assertGreater(sym_res["comm_k_xu"], 0.1)
        # Exterior-only update breaks R
        self.assertGreater(sym_res["comm_r_ext_only"], 0.5)


if __name__ == "__main__":
    unittest.main()
