"""Import and core-function tests for the legacy multi-geometry trainer learned_map.py. NumPy/SciPy required."""
from __future__ import annotations

import os
import unittest
from unittest import mock

try:
    import numpy as np

    from engine.learned_map import learned_map as LM

    HAS_NUMPY = True
except ImportError:
    HAS_NUMPY = False


@unittest.skipUnless(HAS_NUMPY, "NumPy/SciPy required for learned_map tests")
class LearnedMapImportTests(unittest.TestCase):
    def test_imports_without_obelisk_v2(self) -> None:
        # The module no longer imports surface_loop at load time.
        self.assertTrue(callable(LM.surface_loop))
        self.assertFalse(hasattr(LM, "SL"))

    def test_missing_v2_gives_a_clear_error(self) -> None:
        with mock.patch.dict(os.environ, {"OBELISK_V2_ROOT": "/nonexistent/obelisk-v2"}):
            with self.assertRaisesRegex(ImportError, "OBELISK_V2_ROOT"):
                LM.surface_loop()
            with self.assertRaisesRegex(ImportError, "OBELISK_V2_ROOT"):
                LM.Vol()
            with self.assertRaisesRegex(FileNotFoundError, "OBELISK_V2_ROOT"):
                LM.Umpire()

    def test_every_geometry_gives_a_finite_unit_diagonal_coupling(self) -> None:
        rng = np.random.default_rng(0)
        o = rng.normal(size=(6, 3))
        for geom in LM.GEOMS:
            C = LM.coupling(geom, o, 0.3)
            self.assertEqual(C.shape, (6, 6), geom)
            self.assertTrue(np.all(np.isfinite(C)), geom)
            self.assertTrue(np.allclose(np.diag(C), 1.0), geom)

    def test_cone_masks_respect_setpoint_heights(self) -> None:
        M = LM.cone_masks(np.array([0.0]), np.array([0.7]), np.array([0.3]))
        heights = np.broadcast_to(LM._H, (LM.RES, LM.RES)).ravel()[M[0]]
        self.assertGreater(heights.size, 0)
        self.assertTrue(np.all((heights >= 0.3) & (heights <= 0.7)))

    def test_sep_cmaes_minimizes_a_quadratic(self) -> None:
        (best, x), trace = LM.sep_cmaes(lambda p: float(np.sum((p - 1.5) ** 2)), np.zeros(4), 0.5, 600, seed=1)
        self.assertLess(best, 1e-3)
        self.assertTrue(np.allclose(x, 1.5, atol=0.05))
        self.assertLessEqual(trace[-1][0], 600)


if __name__ == "__main__":
    unittest.main()
