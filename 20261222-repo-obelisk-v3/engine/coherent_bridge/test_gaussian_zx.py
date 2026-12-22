"""Unit tests for typed Gaussian string diagrams, CV-ZX rewriting, and O_A dead-write pruning."""
from __future__ import annotations

import math
import unittest

try:
    import numpy as np

    from engine.coherent_bridge.apex_engine import ApexReference
    from engine.coherent_bridge.gaussian_zx import (
        GaussianBox,
        WireType,
        evaluate_on_obelisk,
        full_gaussian_reduce,
        observable_subspace,
    )
    from engine.coherent_bridge.obelisk_system import ObeliskSystem
    from engine.coherent_bridge.smooth_profiles import smooth_ring
    HAVE = True
except ImportError:  # pragma: no cover
    HAVE = False


@unittest.skipUnless(HAVE, "NumPy and SciPy required")
class GaussianZXTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls) -> None:
        cells = list(smooth_ring(0.85, 0.60, 4) + smooth_ring(0.60, 0.30, 4, offset=0.4))
        ref = ApexReference(
            apex_alpha=-2.0,
            provenance="Gaussian ZX rewrite test fixture",
            resolution=(3, 5),
            cutoff=(0.45, 0.9),
            window=24,
        )
        cls.system = ObeliskSystem("Gaussian ZX reference A", cells, roughness_scale="none", reference=ref)

    def test_spider_and_tap_fusion_preserve_exact_homodyne_law_and_cut_evolve_calls(self) -> None:
        d = self.system.dim
        b0 = self.system.native_port(0)
        b4 = self.system.native_port(4)
        d1 = 1.3 * b0 - 0.6j * b4
        d2 = -0.4 * b0 + 1.1 * b4

        diag = (
            GaussianBox.displace(d1)
            >> GaussianBox.displace(np.zeros(d, dtype=complex))
            >> GaussianBox.displace(d2)
            >> GaussianBox.evolve(d, 0.07, gamma=0.10)
            >> GaussianBox.evolve(d, 0.0, gamma=0.20)
            >> GaussianBox.evolve(d, 0.09, gamma=0.25)
            >> GaussianBox.tap(b4, 0.64)
            >> GaussianBox.tap(b4, 1.0)
            >> GaussianBox.tap(b4, 0.75)
            >> GaussianBox.phase_shift(d, 0.30)
            >> GaussianBox.phase_shift(d, 0.15)
            >> GaussianBox.homodyne(b0, phase=0.20, zeta=0.35)
        )
        raw_out = evaluate_on_obelisk(diag, self.system)
        reduced, stats = full_gaussian_reduce(diag, system=self.system)
        red_out = evaluate_on_obelisk(reduced, self.system)

        self.assertEqual(raw_out["evolve_calls"], 2)
        self.assertEqual(red_out["evolve_calls"], 1)
        self.assertLess(len(reduced.boxes), len(diag.boxes))
        self.assertGreater(stats.total, 5)
        self.assertAlmostEqual(raw_out["y_mean"], red_out["y_mean"], places=12)
        self.assertAlmostEqual(raw_out["y_var"], red_out["y_var"], places=12)

        # Weyl phase from D(d2) D(d1) = exp(i Im(d2^H d1)) D(d1 + d2)
        expected_weyl = float(np.imag(np.vdot(d2, d1)))
        self.assertAlmostEqual(reduced.weyl_phase, expected_weyl, places=12)

    def test_observable_subspace_prunes_dead_writes_and_cuts_preparation_energy(self) -> None:
        d = self.system.dim
        b_read = self.system.native_port(0)
        q_term = GaussianBox.homodyne(b_read, phase=0.1, zeta=0.4)
        evolve_box = GaussianBox.evolve(d, 0.12, gamma=0.15)

        q_obs = observable_subspace(evolve_box.to_diagram(), (q_term,), self.system)
        self.assertEqual(q_obs.shape[1], 1)

        # Construct a write = visible component in O_A + orthogonal invisible component in O_A^perp
        rng = np.random.default_rng(7)
        raw_vec = self.system.Pi @ (rng.normal(size=d) + 1j * rng.normal(size=d))
        vis = q_obs @ (q_obs.conj().T @ raw_vec)
        dead = self.system.Pi @ (raw_vec - vis)
        self.assertGreater(float(np.linalg.norm(dead)), 1.0)

        full_write = vis + 2.5 * dead
        diag = GaussianBox.displace(full_write) >> evolve_box >> q_term
        reduced, stats = full_gaussian_reduce(diag, system=self.system)

        self.assertIn("dead_write_prune_O_A", stats.counts)
        self.assertLess(reduced.preparation_energy(), 0.25 * diag.preparation_energy())

        out_full = evaluate_on_obelisk(diag, self.system)
        out_pruned = evaluate_on_obelisk(reduced, self.system)
        self.assertAlmostEqual(out_full["y_mean"], out_pruned["y_mean"], places=12)
        self.assertAlmostEqual(out_full["y_var"], out_pruned["y_var"], places=12)

    def test_monoidal_tensor_product_and_type_checking(self) -> None:
        d = self.system.dim
        b0 = self.system.native_port(0)
        left = GaussianBox.displace(b0) >> GaussianBox.homodyne(b0, phase=0.0, zeta=0.5)
        right = GaussianBox.evolve(d, 0.05, gamma=0.1)
        par = left @ right
        self.assertEqual(par.dom, WireType.field(d) @ WireType.field(d))
        self.assertEqual(par.cod, WireType.homodyne(1) @ WireType.field(d))
        with self.assertRaises(TypeError):
            _ = left >> right


if __name__ == "__main__":
    unittest.main()
