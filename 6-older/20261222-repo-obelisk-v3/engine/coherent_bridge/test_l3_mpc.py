"""Adopted L3 factors: motion, purity, connectivity (canon 3.4 / R-046)."""
from __future__ import annotations

import math
import unittest

import numpy as np

from engine.coherent_bridge.l3_mpc import (
    build_cylindrical_basis,
    build_poly_basis,
    connectivity_factor,
    l3_mpc_factors,
    motion_factor,
    purity_factor,
    spatial_density,
)
from engine.coherent_bridge.obelisk_system import ObeliskSystem, SmoothCell


def _ring_cells():
    rings = [("Top", 0.76, 0.54, 3), ("Mid", 0.58, 0.32, 6), ("Base", 0.38, 0.10, 9)]
    return [SmoothCell(a=a, b=b, theta=2.0 * math.pi * j / m) for _, a, b, m in rings for j in range(m)]


class L3MpcFactors(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.sys = ObeliskSystem(
            "A", _ring_cells(), orders=(18, 14, 36), roughness_scale="none", excitation_capacity=1.0
        )
        evals, vecs = np.linalg.eigh(cls.sys.L)
        cls.v0 = vecs[:, 0]
        cls.v_rot = (vecs[:, 1] + 1j * vecs[:, 2]) / math.sqrt(2.0)
        cls.cyl = build_cylindrical_basis(cls.sys.points)

    def _rho(self, v: np.ndarray) -> np.ndarray:
        v = np.asarray(v, dtype=complex)
        v = v / np.linalg.norm(v)
        return np.outer(v, v.conj())

    def test_stationary_eigenstate_has_zero_motion(self):
        rho = self._rho(self.v0)
        self.assertAlmostEqual(motion_factor(rho, self.sys.L), 0.0, places=10)
        self.assertAlmostEqual(purity_factor(rho), 1.0, places=10)

    def test_superposition_has_positive_motion(self):
        rho = self._rho(self.v0 + self.v_rot)
        self.assertGreater(motion_factor(rho, self.sys.L), 0.4)

    def test_connectivity_drops_for_separated_blobs(self):
        s = self.sys
        contig = s.native_port(9) + s.native_port(10) + s.native_port(11)
        sep = s.native_port(9) + s.native_port(12) + s.native_port(15)
        k_c = l3_mpc_factors(
            self._rho(contig), s.L, s.F, s.points, s.weights, basis=self.cyl
        )["connectivity"]
        k_s = l3_mpc_factors(
            self._rho(sep), s.L, s.F, s.points, s.weights, basis=self.cyl
        )["connectivity"]
        self.assertGreater(k_c, 0.7)
        self.assertLess(k_s, 0.15)
        self.assertGreater(k_c / max(k_s, 1e-12), 4.0)

    def test_single_blob_kappa_below_one_on_cone(self):
        s = self.sys
        blob = s.native_port(0)
        k = l3_mpc_factors(
            self._rho(blob), s.L, s.F, s.points, s.weights, basis=self.cyl
        )["connectivity"]
        self.assertLess(k, 1.0 - 1e-6)
        self.assertGreater(k, 0.7)

    def test_angular_galerkin_resolves_checkerboard_below_smooth(self):
        """Open (b) closure: cylindrical basis separates 18-cell +/− checkerboard from smooth fill."""
        s = self.sys
        chk = sum(((-1) ** k) * s.native_port(i) for k, i in enumerate(range(18)))
        sm = sum(s.native_port(i) for i in range(18))
        p_chk = spatial_density(s.F, self._rho(chk), s.weights)
        p_sm = spatial_density(s.F, self._rho(sm), s.weights)
        k_chk = connectivity_factor(s.points, s.weights, p_chk, basis=self.cyl)["kappa_conn"]
        k_sm = connectivity_factor(s.points, s.weights, p_sm, basis=self.cyl)["kappa_conn"]
        k_chk_poly = connectivity_factor(
            s.points, s.weights, p_chk, basis=build_poly_basis(s.points, 4)
        )["kappa_conn"]
        self.assertGreater(k_sm, 0.65)
        self.assertLess(k_chk, 0.55)
        self.assertGreater(k_sm - k_chk, 0.15)
        # Angular–radial space beats Cartesian monomials on the trench pattern.
        self.assertLess(k_chk, k_chk_poly - 0.05)

    def test_angular_modes_have_cartesian_derivatives_on_the_axis(self):
        points = np.array([[0.0, 0.0, 0.4], [1e-10, -1e-10, 0.4]])
        values, dx, dy, dz = build_cylindrical_basis(
            points, radial_degree=0, height_degree=0, angular_harmonics=2
        )
        np.testing.assert_allclose(values[0], [1, 0, 0, 0, 0])
        np.testing.assert_allclose(dx[0], [0, 1, 0, 0, 0])
        np.testing.assert_allclose(dy[0], [0, 0, 1, 0, 0])
        np.testing.assert_allclose(dz[0], np.zeros(5))
        np.testing.assert_allclose(dx[1], dx[0], atol=3e-10)
        np.testing.assert_allclose(dy[1], dy[0], atol=3e-10)

    def test_disconnected_support_keeps_the_second_zero_mode(self):
        # Two disjoint interior samples with a smooth transition in the zero-density gap.
        points = np.array([[-0.2, 0, 0.4], [-0.1, 0, 0.4], [0.1, 0, 0.4], [0.2, 0, 0.4]])
        values = np.column_stack([np.ones(4), np.sign(points[:, 0]), np.abs(points[:, 0])])
        dx = np.column_stack([np.zeros(4), np.zeros(4), np.sign(points[:, 0])])
        zero = np.zeros_like(values)
        result = connectivity_factor(points, np.ones(4), np.ones(4), basis=(values, dx, zero, zero))
        self.assertAlmostEqual(result["mu1"], 0.0, places=12)
        self.assertAlmostEqual(result["kappa_conn"], 0.0, places=12)

    def test_readout_reports_adopted_l3(self):
        s = self.sys
        s.set_pure_state(self.v0 + self.v_rot, eta=1.0)
        out = s.readout()
        factors = out["L3_factors"]
        self.assertEqual(factors["status"], "adopted")
        self.assertEqual(factors["generator_basis"], "running_H")
        for key in ("motion", "purity", "connectivity", "L3", "one_minus_L3", "C_H"):
            self.assertIn(key, factors)
        self.assertIsNotNone(out["L3"]["value"])
        self.assertEqual(out["L3"]["validity"], "Valid")
        self.assertAlmostEqual(out["L3"]["value"], factors["L3"], places=12)

    def test_motion_resolves_small_gap_inside_a_wider_spectrum(self):
        rho = np.zeros((3, 3), dtype=complex)
        rho[:2, :2] = 0.5
        self.assertAlmostEqual(motion_factor(rho, np.diag([0.0, 1e-6, 1.0])), 0.5, places=12)

    def test_motion_is_unchanged_by_an_energy_offset(self):
        rho = np.array([[0.5, 0.5], [0.5, 0.5]], dtype=complex)
        for bare in (np.diag([0.0, 1.0]), np.array([[0.0, 0.5j], [-0.5j, 0.0]])):
            m0 = motion_factor(rho, bare)
            self.assertAlmostEqual(m0, 0.5, places=12)
            for offset in (1.0e6, 2.0e12, -2.0e12):
                with self.subTest(bare=bare, offset=offset):
                    self.assertAlmostEqual(motion_factor(rho, bare + offset * np.eye(2)), m0, places=12)


if __name__ == "__main__":
    unittest.main()
