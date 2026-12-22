"""Tests for ConstitutiveCoherentMixture (common-z mixture + ConstitutiveMemorySystem)."""
from __future__ import annotations

import math
import unittest

try:
    import numpy as np
    HAS_NUMPY = True
except ImportError:
    HAS_NUMPY = False

if HAS_NUMPY:
    from engine.coherent_bridge.constitutive_memory import ConstitutiveMemorySystem
    from engine.coherent_bridge.constitutive_mixture import ConstitutiveCoherentMixture
    from engine.coherent_bridge.finite_mixture import FiniteCoherentMixture
    from engine.coherent_bridge.obelisk_system import ProcessNoise, real_rep
    from engine.coherent_bridge.smooth_profiles import SmoothCell


@unittest.skipUnless(HAS_NUMPY, "NumPy/SciPy required for ConstitutiveCoherentMixture tests")
class ConstitutiveMixtureTests(unittest.TestCase):
    ORD = (14, 10, 24)

    def _constitutive(self, n: int = 4, z0: float = -1.0, R_bg=None) -> ConstitutiveMemorySystem:
        cells = [SmoothCell(0.66, 0.28, 2.0 * math.pi * k / n) for k in range(n)]
        return ConstitutiveMemorySystem(
            "A", cells, [(0, 1)], k0=1.8, alpha=0.8, z0=z0, R_bg=R_bg, orders=self.ORD, roughness_scale="none"
        )

    def test_finite_mixture_guard_stays_intact(self) -> None:
        cm = self._constitutive(4)
        with self.assertRaises(TypeError):
            FiniteCoherentMixture(cm, [1.0], [cm.mean], [cm.P_cl])

    def test_k1_matches_constitutive_memory_system_exactly(self) -> None:
        cm_ref = self._constitutive(4, z0=-0.6)
        H = cm_ref.build_hamiltonian(poly_coeffs=(0.05, 0.2), residual_mode="antisymmetric")
        pn = ProcessNoise.distributed(0.05)
        m0 = cm_ref.Pi @ np.array([0.8 + 0.2j, 0.5 - 0.1j, -0.2, 0.1])
        P0 = 0.08 * real_rep(cm_ref.Pi.astype(complex))
        cm_ref.set_gaussian_state(m0, P0)

        cc = ConstitutiveCoherentMixture(self._constitutive(4, z0=-0.6), [1.0], [m0], [P0])
        b0 = cm_ref.native_port(0)
        for step_idx in range(6):
            cm_ref.step(0.1, H=H, process_noise=pn)
            res = cc.step(0.1, H=H, process_noise=pn)
            self.assertLess(res["mean_sync_error"], 1e-12)
            self.assertLess(res["cov_sync_error"], 1e-12)
            if step_idx % 2 == 1:
                y = 0.3 * step_idx - 0.4
                cm_ref.classical_port_observe(b0, y_obs=y, obs_var=0.1)
                cc.classical_observe(b0, y_obs=y, obs_var=0.1)
            self.assertLess(float(np.linalg.norm(cc.z - cm_ref.z)), 1e-12)
            self.assertLess(float(np.linalg.norm(cc.aggregate_moments()["mean"] - cm_ref.mean)), 1e-12)
            self.assertLess(float(np.linalg.norm(cc.aggregate_moments()["P_cl"] - cm_ref.P_cl)), 1e-12)

    def test_small_k_between_component_covariance_drives_z_and_weights_stay_invariant_on_step(self) -> None:
        # Two opposite atoms (+a, -a) with m_bar = 0 and P_within = 0: only P_between != 0!
        # R_agg = 1/2 (+a)(+a)^H + 1/2 (-a)(-a)^H = a a^H must drive z upward, while weights stay [0.5, 0.5].
        cm = self._constitutive(4, z0=-0.8)
        b0, b1 = cm.native_port(0), cm.native_port(1)
        a_vec = 2.5 * (b0 + b1) / np.linalg.norm(b0 + b1)
        P_zero = np.zeros((8, 8))
        cc = ConstitutiveCoherentMixture(cm, [0.5, 0.5], [a_vec, -a_vec], [P_zero, P_zero], labels=["+", "-"])
        H = cm.build_hamiltonian(poly_coeffs=(0.0, 0.15), residual_mode="antisymmetric")
        pn = ProcessNoise.distributed(0.02)

        # Control starting at m_bar = 0 without P_between (would fall toward -1.0)
        cm_mean_only = self._constitutive(4, z0=-0.8)
        cm_mean_only.set_gaussian_state(np.zeros(4), P_zero)

        z_init = float(cc.z[0])
        for _ in range(5):
            st = cc.step(0.05, H=H, process_noise=pn)
            cm_mean_only.step(0.05, H=H, process_noise=pn)
            self.assertLess(st["mean_sync_error"], 1e-11)
            self.assertLess(st["cov_sync_error"], 1e-11)
            self.assertLess(float(np.max(np.abs(cc.weights - np.array([0.5, 0.5])))), 1e-13)
        self.assertGreater(float(cc.z[0]), z_init + 0.05)
        self.assertLess(float(cm_mean_only.z[0]), z_init)

        # Observation consistent with '+' shifts weights toward '+' and syncs constitutive workspace
        obs = cc.classical_observe(b0, y_obs=float(np.real(np.vdot(b0, a_vec))), obs_var=0.05)
        self.assertGreater(float(obs["weights_after"][0]), 0.5)
        self.assertLess(float(np.linalg.norm(cc.aggregate_moments()["mean"] - cc.constitutive.mean)), 1e-12)

    def test_k2_likelihood_passive_observe_and_refine_cells(self) -> None:
        cm = self._constitutive(4, z0=-0.5)
        b0 = cm.native_port(0)
        # Set predictive means -2 and +2 with obs_var=0.25 and zero P_cl -> NLL ~ 8.226 (not ~1.642)
        m_pos = 2.0 * b0 / float(np.real(np.vdot(b0, b0)))
        P_zero = np.zeros((8, 8))
        cc = ConstitutiveCoherentMixture(cm, [0.5, 0.5], [-m_pos, m_pos], [P_zero, P_zero])
        obs = cc.classical_observe(b0, y_obs=0.0, obs_var=0.25)
        self.assertGreater(-float(obs["log_predictive"]), 8.0)

        # Passive observe + refine_cells preserve sync and z
        p_obs = cc.passive_observe(b0, y_obs=0.1, zeta=0.2, obs_var=0.05)
        self.assertTrue(math.isfinite(float(p_obs["log_predictive"])))
        self.assertLess(float(np.linalg.norm(cc.aggregate_moments()["mean"] - cc.constitutive.mean)), 1e-12)
        new_cells = [SmoothCell(0.70, 0.30, 2.0 * math.pi * k / 4 + 0.1) for k in range(4)]
        cc_ref, tr = cc.refine_cells(new_cells, pair_map=[(0, 1)])
        self.assertIn("constitutive_transfer", tr)
        self.assertLess(float(np.linalg.norm(cc_ref.z - cc.z)), 1e-12)
        self.assertLess(float(np.linalg.norm(cc_ref.aggregate_moments()["mean"] - cc_ref.constitutive.mean)), 1e-12)


if __name__ == "__main__":
    unittest.main()
