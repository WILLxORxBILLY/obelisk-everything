"""Full angular interior resolution for the apex native path (apex_resolved.py). NumPy + SciPy.

Run: .venv/bin/python -m unittest engine.coherent_bridge.test_apex_resolved
"""
from __future__ import annotations

import math
import unittest

try:
    import numpy as np
    from scipy.linalg import expm

    from engine.coherent_bridge.apex_native import EnrichedApexSystem
    from engine.coherent_bridge.apex_reference import apex_channel
    from engine.coherent_bridge.apex_resolved import ResolvedNativeSystem, observables, resolved_matrices
    from engine.coherent_bridge.example_apex_resolved import BASE, EXTRA, RETAINED, cells_of, protocol
    from engine.coherent_bridge.obelisk_system import ObeliskSystem, real_rep
    HAVE = True
except ImportError:  # pragma: no cover
    HAVE = False

TAU = 2.0 * math.pi


def _err(x, y, cols):
    return float(np.max(np.abs(np.asarray(x)[:, cols] - np.asarray(y)[:, cols])))


@unittest.skipUnless(HAVE, "NumPy and SciPy required")
class ApexResolvedTests(unittest.TestCase):
    def test_gram_is_an_exact_quadrature_gram_and_the_flux_is_exact(self):
        mats = resolved_matrices(cells_of(BASE), 4, 6)
        lam = np.linalg.eigvalsh(mats["G"])
        self.assertGreater(float(lam.min()), -1e-12 * float(lam.max()))
        self.assertAlmostEqual(mats["flux"], -1.0, places=12)
        self.assertAlmostEqual(float(mats["G"][-1, -1]), 1.0, places=12)
        self.assertLess(float(np.max(np.abs(np.diag(mats["G"])[: mats["n_cells"]] - 1.0))), 1e-12)

    def test_closed_form_propagation_matches_van_loan(self):
        mats = resolved_matrices(cells_of(BASE), 1, 3)
        S = ResolvedNativeSystem(mats, -2.0)
        core = list(range(8))
        V, D = S.operator(core, 0.3), S.operator(core, 0.05)
        (m_t, C_t), = S.propagate(0, 0.5, V, D, [0.3])
        gen = 0.5 * np.eye(S.H.shape[0]) + 1j * (S.H + V)
        X = expm(-0.3 * gen)
        Fr, Dr = real_rep(-gen), real_rep(D.astype(complex))
        d = Fr.shape[0]
        blk = np.zeros((2 * d, 2 * d))
        blk[:d, :d], blk[:d, d:], blk[d:, d:] = -Fr * 0.3, Dr * 0.3, Fr.T * 0.3
        em = expm(blk)
        Q = em[d:, d:].T @ em[:d, d:]
        self.assertLess(float(np.max(np.abs(X @ S.port(0) - m_t))), 1e-10)
        self.assertLess(float(np.max(np.abs(real_rep(C_t) - 0.5 * (Q + Q.T)))), 1e-10)

    def test_axisymmetric_limit_reproduces_the_committed_native_contrast(self):
        """M = 0 is apex_native's axisymmetric resolution; the alpha-contrast of the mean reading agrees
        (different cell quadratures, so to 5e-3)."""
        a, b, c, _ = protocol(BASE, 0, 8)
        sysm = ObeliskSystem("A", cells_of(BASE))
        idx = {(x.a, x.b, round(x.theta, 6)): i for i, x in enumerate(sysm.cells)}
        prep, read = idx[(0.92, 0.80, 0.0)], idx[(0.80, 0.55, round(0.5 * TAU / 8, 6))]
        ys = []
        for alpha in (-2.0, 2.0):
            E = EnrichedApexSystem(sysm, alpha, apex_channel(sysm), resolution_degree=8)
            gen = E.generator(0.5, V=E.lift_native_operator(0.3 * np.eye(32)), V_bound=10.0)
            E.prepare_native(prep)
            for _ in range(8):
                E.evolve(0.05, gen, E.native_noise(0.05))
            ys.append(E.mean @ E.native_port(read).conj())
        self.assertLess(abs((ys[0] - ys[1]) - (c[-1, 0] + 1j * c[-1, 1])), 5e-3)

    def test_angular_sectors_remove_the_layout_drift(self):
        """Axisymmetric resolution only (M = 0): absolute intensity and coactivities differ across layouts by
        more than 1e-2. With the angular sectors at the retained representation (M, N) = (8, 12) they agree to
        3e-3, contrasts included (observed 1.3e-3)."""
        a0, _, _, _ = protocol(BASE, 0, 8)
        b0, _, _, _ = protocol(BASE + EXTRA, 0, 8)
        self.assertGreater(_err(a0, b0, slice(3, 8)), 1e-2)
        ra = protocol(BASE, *RETAINED)
        rb = protocol(BASE + EXTRA, *RETAINED)
        for k in range(3):
            self.assertLess(_err(ra[k], rb[k], slice(0, 8)), 3e-3)

    def test_rank_tolerance_stability_and_positivity(self):
        r12 = protocol(BASE, 6, 8, rank_tol=1e-12)
        rall = protocol(BASE, 6, 8, rank_tol=1e-300)  # keep every positive eigenvalue
        for k in range(3):
            self.assertLess(_err(r12[k], rall[k], slice(0, 8)), 5e-3)
        for diag in (r12[3], rall[3]):
            for d in diag.values():
                self.assertGreater(d["C_min"], -1e-12)
                self.assertGreater(d["g_retained"], 1.0 - 1e-8)
                self.assertGreaterEqual(d["noncell"], -1e-12)


if __name__ == "__main__":
    unittest.main()
