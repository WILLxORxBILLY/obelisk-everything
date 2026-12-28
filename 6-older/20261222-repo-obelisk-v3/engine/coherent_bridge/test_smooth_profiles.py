"""Tests for the smooth two-anchor native family ([R-034] peak rule, [R-008] d = 0 policy), its bulk
Gram/stiffness on genuine cone volume, and its behaviour near the apex. NumPy required."""
from __future__ import annotations

import math
import unittest

try:
    import numpy as np

    from engine.coherent_bridge.roughness import CANON, NativeCell, footprint_columns, native_operators
    from engine.coherent_bridge.roughness import pairing_generator, ring_cells, roughness
    from engine.coherent_bridge.smooth_profiles import (
        SmoothCell,
        cone_quadrature,
        conditioning,
        potential,
        profile_and_gradient,
        smooth_operators,
        smooth_ring,
    )

    HAS_NUMPY = True
except ImportError:
    HAS_NUMPY = False

# The bundle's own test cells (chatgpt:6b03190c reference run): two of the three height pairs are wide-span.
BUNDLE_PAIRS = [(0.42, 0.12), (0.68, 0.34), (0.88, 0.59)]
QUARTER = [0.0, math.pi / 2, math.pi, 3 * math.pi / 2]


@unittest.skipUnless(HAS_NUMPY, "NumPy required for smooth native profiles")
class SmoothProfileTests(unittest.TestCase):
    def test_anchors_are_the_only_global_maxima(self) -> None:
        rng = np.random.default_rng(1)
        pts, _ = cone_quadrature(24, 20, 48)
        for a, b in BUNDLE_PAIRS + [(0.95, 0.05)]:
            cell = SmoothCell(a, b, 0.4)
            anchors = cell.anchors()
            self.assertLess(float(np.max(np.abs(potential(anchors, cell)))), 1e-14)
            phi_anchor, _ = profile_and_gradient(anchors, cell)
            np.testing.assert_allclose(phi_anchor, 1.0, atol=1e-14)
            sample = np.vstack([pts, anchors[None, 0] + 0.05 * rng.normal(size=(200, 3)),
                                anchors[None, 1] + 0.05 * rng.normal(size=(200, 3))])
            phi, _ = profile_and_gradient(sample, cell)
            self.assertLessEqual(float(phi.max()), 1.0)
            near = np.min(np.linalg.norm(sample[:, None, :] - anchors[None, :, :], axis=-1), axis=1)
            self.assertTrue(np.all(phi[near > 1e-6] < 1.0))
            # The interior partner Phi(P) is where the inward width is set, not a peak.
            self.assertLess(float(profile_and_gradient(cell.partner()[None, :], cell)[0][0]), 1.0)

    def test_wide_span_cells_build_where_the_lobe_family_cannot(self) -> None:
        for a, b in BUNDLE_PAIRS:
            lobe_ok = NativeCell(a, b, 0.0).native_admissible
            self.assertEqual(lobe_ok, (1 - b) <= 2 * (1 - a))
        self.assertFalse(NativeCell(0.88, 0.59, 0.0).native_admissible)
        ops = smooth_operators([SmoothCell(0.88, 0.59, t) for t in QUARTER] + [SmoothCell(0.95, 0.05, 0.0)])
        self.assertTrue(np.all(ops.active))
        self.assertTrue(np.all(np.isfinite(ops.A)))
        np.testing.assert_allclose(np.diag(ops.G), 1.0, atol=1e-12)

    def test_continuous_through_the_centerline(self) -> None:
        cell = SmoothCell(0.88, 0.59, 0.3)  # its P_r lobe reaches across r = 0
        h = 0.85
        on_axis = np.array([[0.0, 0.0, h]])
        approach = np.array([[1e-9 * math.cos(t), 1e-9 * math.sin(t), h] for t in np.linspace(0, 6, 7)])
        v0 = profile_and_gradient(on_axis, cell)[0][0]
        self.assertGreater(v0, 1e-3)
        np.testing.assert_allclose(profile_and_gradient(approach, cell)[0], v0, rtol=1e-7)

    def test_gradient_matches_finite_differences(self) -> None:
        rng = np.random.default_rng(2)
        cell = SmoothCell(0.68, 0.34, 1.1)
        x = rng.uniform(-0.4, 0.4, size=(20, 3)) + np.array([0.0, 0.0, 0.5])
        _, grad = profile_and_gradient(x, cell)
        eps = 1e-6
        for k in range(3):
            e = np.zeros(3)
            e[k] = eps
            fd = (profile_and_gradient(x + e, cell)[0] - profile_and_gradient(x - e, cell)[0]) / (2 * eps)
            np.testing.assert_allclose(grad[:, k], fd, atol=1e-8)

    def test_quadrature_is_cone_volume_and_operators_converge(self) -> None:
        _, w = cone_quadrature()
        self.assertAlmostEqual(float(w.sum()), math.pi / 3, places=13)
        cells = [SmoothCell(a, b, t) for a, b in BUNDLE_PAIRS for t in QUARTER]
        lo = smooth_operators(cells, orders=(32, 24, 64))
        hi = smooth_operators(cells, orders=(48, 40, 96))
        self.assertLess(float(np.abs(lo.G - hi.G).max()), 1e-6)
        self.assertLess(float(np.abs(lo.A - hi.A).max() / np.abs(hi.A).max()), 1e-4)
        self.assertGreater(float(np.linalg.eigvalsh(hi.G).min()), 0.0)

    def test_coalesced_cell_is_silent_by_default(self) -> None:
        cells = [SmoothCell(0.5, 0.2, 0.0), SmoothCell(0.55, 0.55, 1.0)]
        silent = smooth_operators(cells, orders=(24, 20, 48))
        self.assertFalse(bool(silent.active[1]))
        self.assertIn("R-008", silent.reasons[1])
        self.assertEqual(float(np.abs(silent.G[1]).max()), 0.0)
        self.assertEqual(float(np.abs(silent.A[:, 1]).max()), 0.0)
        merged = smooth_operators(cells, orders=(24, 20, 48), coalesced_policy="merged")
        self.assertTrue(bool(merged.active[1]))
        self.assertAlmostEqual(float(merged.G[1, 1]), 1.0, places=12)

    def test_feeds_the_existing_bridge(self) -> None:
        ops = smooth_operators([SmoothCell(a, b, t) for a, b in BUNDLE_PAIRS for t in QUARTER], orders=(32, 24, 64))
        rough = roughness(ops.G, ops.A)
        self.assertEqual(rough["rank"], 12)
        self.assertGreaterEqual(float(np.linalg.eigvalsh(rough["L"]).min()), -1e-9)
        b = footprint_columns(ops.G)
        rng = np.random.default_rng(3)
        h = rng.normal(size=(12, 12)) + 1j * rng.normal(size=(12, 12))
        out = pairing_generator(b, 0.5 * (h + h.conj().T) + rough["L"] / np.median(np.diag(rough["L"])))
        self.assertLess(out["kw_err"], 1e-10)
        self.assertLess(out["rk_err"], 1e-10)

    def test_fixed_widths_break_apex_self_similarity(self) -> None:
        # Canon's contraction T_c maps (a, b) -> (1 - c(1 - a), 1 - c(1 - b)).
        conds = []
        for c in (1.0, 0.5, 0.25, 0.1):
            a, b = 1 - c * (1 - 0.42), 1 - c * (1 - 0.12)
            conds.append(conditioning(smooth_operators([SmoothCell(a, b, t) for t in QUARTER]).G)["cond"])
        self.assertTrue(all(x < y for x, y in zip(conds, conds[1:])))
        self.assertLess(conds[0], 1.5)
        self.assertGreater(conds[-1], 100.0)
        # The lobe family is exactly self-similar: same G at every scale away from the base.
        g_half = native_operators(ring_cells([(0.5 * 0.4, 0.5 * 0.7, 9)]), CANON).G
        g_tenth = native_operators(ring_cells([(0.1 * 0.4, 0.1 * 0.7, 9)]), CANON).G
        self.assertLess(float(np.abs(g_half - g_tenth).max()), 1e-12)

    def test_near_apex_span_keeps_what_angle_loses(self) -> None:
        a = 0.95
        narrow = conditioning(smooth_operators(smooth_ring(a, 0.9, 4)).G)["cond"]
        self.assertGreater(narrow, 100.0)
        for b in (0.05, 0.35, 0.65):
            self.assertLess(conditioning(smooth_operators(smooth_ring(a, b, 4)).G)["cond"], 20.0)
        mix = conditioning(smooth_operators([c for b in (0.05, 0.35, 0.65, 0.9) for c in smooth_ring(a, b, 4)]).G)
        ev = mix["eigvals"]
        self.assertGreater(ev[0], 5.0 * ev[1])  # one mode shared through the apex lobe
        self.assertEqual(int(np.sum(ev > 0.1)), 15)  # 14 more distinct modes, carried by the deep anchors


if __name__ == "__main__":
    unittest.main()
