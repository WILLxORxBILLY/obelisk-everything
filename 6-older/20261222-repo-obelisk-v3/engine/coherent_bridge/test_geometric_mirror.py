"""The amplitude mirror does not act as an involution on the current mode space.

The quadrature integrates the interior cone r ≤ D = 1 − h (weight sum π/3). Swapping
r and D lands in the exterior, which this inner product does not contain. Zero extension
of an interior field therefore has mirror image orthogonal to every represented field.
Using the profile formula outside the cone and pulling it back is a different embedding,
and the resulting coefficient map is not an involutive isometry.
"""
from __future__ import annotations

import math
import unittest

try:
    import numpy as np
    HAS_NUMPY = True
except ImportError:
    HAS_NUMPY = False

if HAS_NUMPY:
    from engine.coherent_bridge.obelisk_system import ObeliskSystem
    from engine.coherent_bridge.smooth_profiles import SmoothCell, profile_and_gradient

ORDERS = (12, 8, 16)


def _system():
    cells = [
        SmoothCell(0.60, 0.30, 0.0),
        SmoothCell(0.60, 0.30, 0.9),
        SmoothCell(0.45, 0.15, 2.6),
        SmoothCell(0.80, 0.20, 4.2),
    ]
    return ObeliskSystem("A", cells, orders=ORDERS, roughness_scale="none")


@unittest.skipUnless(HAS_NUMPY, "NumPy required")
class GeometricMirrorTests(unittest.TestCase):
    def test_interior_quadrature_sends_the_mirror_outside_the_represented_domain(self) -> None:
        system = _system()
        self.assertEqual(system.n_interior, 0)
        self.assertTrue(np.allclose(system.J, np.eye(system.dim)))
        x, y, z = system.points.T
        radius = np.hypot(x, y)
        depth = 1.0 - z
        self.assertLessEqual(float((radius - depth).max()), 1e-8)
        self.assertAlmostEqual(float(system.weights.sum()), math.pi / 3.0, places=10)
        theta = np.arctan2(y, x)
        swapped_radius = depth
        swapped_depth = radius
        self.assertGreater(float((swapped_radius - swapped_depth).min()), 0.0)

    def test_analytic_pullback_is_not_an_involutive_isometry(self) -> None:
        system = _system()
        x, y, z = system.points.T
        radius = np.hypot(x, y)
        depth = 1.0 - z
        theta = np.arctan2(y, x)
        swapped = np.stack((
            depth * np.cos(theta),
            depth * np.sin(theta),
            1.0 - radius,
        ), axis=-1)
        columns = []
        mirrored = []
        factor = np.sqrt(depth / np.maximum(radius, 1e-15))
        for cell, norm in zip(system.cells, system.ops.norms):
            here = profile_and_gradient(system.points, cell)[0] / norm
            there = profile_and_gradient(swapped, cell)[0] / norm
            columns.append(here)
            mirrored.append(factor * there)
        basis = np.column_stack(columns)
        image = np.column_stack(mirrored)
        weighted = system.weights[:, None]
        gram = (basis * weighted).T @ basis
        cross = (basis * weighted).T @ image
        coeff = np.linalg.pinv(gram) @ cross
        residual = image - basis @ coeff
        mirror_energy = float(np.sum(system.weights * np.sum(image * image, axis=1)))
        left_out = float(np.sum(system.weights * np.sum(residual * residual, axis=1)))
        self.assertGreater(left_out / mirror_energy, 0.01)
        self.assertGreater(float(np.linalg.norm(coeff @ coeff - np.eye(system.dim))), 0.1)
        whitened = gram @ coeff
        # M† M = I in the G inner product would say cross† G⁺ cross = G, i.e. coeff† gram coeff = gram.
        self.assertGreater(float(np.linalg.norm(coeff.T @ gram @ coeff - gram)), 0.1)
        self.assertGreater(float(np.linalg.norm(whitened)), 0.0)


if __name__ == "__main__":
    unittest.main()
