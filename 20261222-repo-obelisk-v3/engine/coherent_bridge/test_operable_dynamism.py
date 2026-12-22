"""Adopted operable D: declared Q*, running-generator L3, live canon D (R-046)."""
from __future__ import annotations

import math
import unittest

import numpy as np

from engine.coherent_bridge.obelisk_system import ObeliskSystem, SmoothCell
from engine.coherent_bridge.l3_mpc import motion_factor


def _cells():
    return [
        SmoothCell(a=a, b=b, theta=2.0 * math.pi * j / m)
        for _, a, b, m in (("T", 0.76, 0.54, 3), ("M", 0.58, 0.32, 6), ("B", 0.38, 0.10, 9))
        for j in range(m)
    ]


class OperableDynamism(unittest.TestCase):
    def test_without_capacity_l2_underspecified(self):
        s = ObeliskSystem("A", _cells(), orders=(14, 10, 28), roughness_scale="none")
        out = s.readout()
        self.assertEqual(out["working"]["status"], "awaiting_declared_capacity")
        self.assertIsNone(out["D"]["value"])
        self.assertEqual(out["L2"]["validity"], "Underspecified")

    def test_declared_capacity_unlocks_live_canon_d(self):
        s = ObeliskSystem(
            "A", _cells(), orders=(14, 10, 28), roughness_scale="none", excitation_capacity=2.0
        )
        evals, vecs = np.linalg.eigh(s.L)
        v = (vecs[:, 0] + 1j * vecs[:, 1]) / math.sqrt(2.0)
        s.set_pure_state(v, eta=1.0)
        s.evolve(0.05, H=s.L)
        out = s.readout()
        self.assertEqual(out["L2"]["validity"], "Valid")
        self.assertAlmostEqual(out["L2"]["value"], 0.5, places=10)
        self.assertEqual(out["L3"]["validity"], "Valid")
        self.assertIsNotNone(out["L3"]["value"])
        self.assertEqual(out["D"]["validity"], "Valid")
        self.assertAlmostEqual(
            out["D"]["value"], out["L2"]["value"] * (1.0 - out["L3"]["value"]), places=10
        )
        # working alias matches canon slots
        self.assertAlmostEqual(out["working"]["D"], out["D"]["value"], places=12)

    def test_motion_tracks_running_generator_not_idle_roughness(self):
        s = ObeliskSystem(
            "A", _cells()[:6], orders=(12, 8, 24), roughness_scale="none", excitation_capacity=1.0
        )
        evals, vecs = np.linalg.eigh(s.L)
        v0 = vecs[:, 0]
        s.set_pure_state(v0, eta=1.0)
        s.evolve(0.0, H=s.L)
        self.assertAlmostEqual(motion_factor(s.rho, s._running_H), 0.0, places=8)

        rng = np.random.default_rng(0)
        R = rng.normal(size=(s.dim, s.dim)) + 1j * rng.normal(size=(s.dim, s.dim))
        H_alt = s.Pi @ (0.5 * (R + R.conj().T)) @ s.Pi
        s.evolve(0.0, H=H_alt)
        factors = s.readout()["L3_factors"]
        self.assertGreater(float(factors["motion"]), 0.2)
        self.assertEqual(factors["generator_basis"], "running_H")
        self.assertEqual(factors["status"], "adopted")

    def test_rest_forces_d_zero_and_l3_unvalued(self):
        s = ObeliskSystem(
            "A", _cells()[:3], orders=(10, 8, 20), roughness_scale="none", excitation_capacity=1.0
        )
        s.mean[:] = 0.0
        s.P_cl[:] = 0.0
        s.eta = 0.0
        s.rho[:] = 0.0
        out = s.readout()
        self.assertEqual(out["D"]["value"], 0.0)
        self.assertEqual(out["L2"]["value"], 0.0)
        self.assertIsNone(out["L3"]["value"])

    def test_rejected_evolution_preserves_running_hamiltonian(self):
        s = ObeliskSystem(
            "A", _cells()[:3], orders=(10, 8, 20), roughness_scale="none", excitation_capacity=1.0
        )
        s.set_pure_state(np.ones(s.dim), eta=1.0)
        s.evolve(0.02, H=np.diag(np.arange(s.dim)))
        motion = s.readout()["L3_factors"]["motion"]
        self.assertGreater(motion, 0.2)
        with self.assertRaises(ValueError):
            s.evolve(float("nan"), H=np.zeros((s.dim, s.dim)))
        self.assertEqual(s.readout()["L3_factors"]["motion"], motion)
        resumed = ObeliskSystem.from_state_dict(s.state_dict())
        readout = resumed.readout()
        self.assertEqual(resumed.excitation_capacity, s.excitation_capacity)
        self.assertAlmostEqual(readout["L3_factors"]["motion"], motion, places=12)
        self.assertAlmostEqual(readout["D"]["value"], s.readout()["D"]["value"], places=12)

    def test_readout_motion_is_unchanged_by_energy_offset_before_projection(self):
        s = ObeliskSystem(
            "A", _cells()[:3], orders=(10, 8, 20), roughness_scale="none", excitation_capacity=1.0
        )
        h = np.diag(np.arange(s.dim))
        motions = []
        for offset in (0.0, 2.0e12):
            s.set_pure_state(np.ones(s.dim), eta=1.0)
            s.evolve(0.0, H=h + offset * np.eye(s.dim))
            motions.append(s.readout()["L3_factors"]["motion"])
        self.assertGreater(motions[0], 0.2)
        self.assertAlmostEqual(motions[0], motions[1], places=12)

    def test_inactive_energy_does_not_set_motion_resolution(self):
        s = ObeliskSystem(
            "A", [SmoothCell(a=0.5, b=0.5, theta=0.0), *_cells()[:2]],
            orders=(10, 8, 20), roughness_scale="none", excitation_capacity=1.0,
        )
        self.assertEqual(s.state_rank, 2)
        s.set_pure_state(np.array([0.0, 1.0, 1.0]), eta=1.0)
        s.evolve(0.0, H=np.diag([1.0e12, 0.0, 1.0]))
        self.assertAlmostEqual(s.readout()["L3_factors"]["motion"], 0.5, places=6)

    def test_fragmented_footprint_scores_below_contiguous_arc(self):
        """Regression: do not evolve away the prepared footprint before reading D."""
        s = ObeliskSystem(
            "A", _cells(), orders=(18, 14, 36), roughness_scale="none", excitation_capacity=1.0
        )
        contig = s.native_port(9) + s.native_port(10) + s.native_port(11)
        sep = s.native_port(9) + s.native_port(12) + s.native_port(15)

        s.set_pure_state(contig, eta=1.0)
        s.evolve(0.0, H=s.L)
        d_contig = float(s.readout()["D"]["value"])

        s.set_pure_state(sep, eta=1.0)
        s.evolve(0.0, H=s.L)
        d_sep = float(s.readout()["D"]["value"])
        conn_sep = float(s.readout()["L3_factors"]["connectivity"])

        self.assertGreater(d_contig, 0.4)
        self.assertLess(d_sep, 0.05)
        self.assertLess(conn_sep, 0.15)
        self.assertGreater(d_contig / max(d_sep, 1e-12), 10.0)


if __name__ == "__main__":
    unittest.main()
