"""Tests for native cell profiles ([R-033], [R-034]), 3D overlap G and stiffness A, roughness L,
pairing-preserving K_H, and the L2 gate. NumPy required."""
from __future__ import annotations

import math
import unittest

try:
    import numpy as np

    from engine.coherent_bridge.reciprocal import ReciprocalObserver
    from engine.coherent_bridge.roughness import (
        CANON,
        Host,
        NativeCell,
        brute_force_pair,
        cone_host,
        footprint_columns,
        gate,
        meridional_amplitude,
        native_operators,
        pairing_generator,
        peak_report,
        ring_cells,
        roughness,
    )

    HAS_NUMPY = True
except ImportError:
    HAS_NUMPY = False

RINGS = [(0.30, 0.50, 7), (0.40, 0.60, 9), (0.50, 0.70, 11)]


@unittest.skipUnless(HAS_NUMPY, "NumPy required for native cell profiles")
class NativeProfileTests(unittest.TestCase):
    def test_peaks_sit_at_the_axle_ends_vertical_projections(self) -> None:
        for slope in (1.0, math.tan(math.radians(30)), math.tan(math.radians(60))):
            cell = NativeCell(a=0.7, b=0.45, theta=0.3)
            rep = peak_report(cell, slope)
            self.assertEqual(rep["at_radial_setpoint"], 1.0)
            self.assertEqual(rep["at_vertical_setpoint"], 1.0)
            self.assertLessEqual(rep["max"], 1.0 + 1e-15)
            self.assertEqual(rep["max_points_far_from_both_setpoints"], 0.0)
            self.assertEqual(rep["at_partner"], 0.0)  # Phi(P) is not a peak: the lobes vanish there
            self.assertEqual(rep["at_midpoint"], 0.0)

    def test_inward_extent_is_partner_distance(self) -> None:
        cell = NativeCell(a=0.7, b=0.45, theta=0.0)
        rr, dd = np.meshgrid(np.linspace(0, 1, 1601), np.linspace(0, 1, 1601), indexing="ij")
        psi = meridional_amplitude(cell, rr, dd)
        normal_depth = (dd - rr) / math.sqrt(2.0)  # distance from Gamma in the meridional plane
        reach = float(np.max(np.where(psi > 1e-9, normal_depth, 0.0)))
        self.assertAlmostEqual(reach, cell.departure / math.sqrt(2.0), places=3)

    def test_exact_integrals_match_independent_grid(self) -> None:
        c1, c2 = NativeCell(0.7, 0.5, 0.3, 0.6), NativeCell(0.6, 0.4, 0.8, 0.5)
        for host in (CANON, Host("cylinder_twin", 1.0)):
            ex = native_operators([c1, c2], host).mer
            bf = brute_force_pair(c1, c1, host, n_r=500, n_d=500, n_t=360)
            self.assertLess(abs(ex["mass"][0, 0] - bf["mass"]) / ex["mass"][0, 0], 0.02)
            self.assertLess(abs(ex["grad"][0, 0] - bf["grad"]) / ex["grad"][0, 0], 0.02)
            self.assertLess(abs(ex["inv"][0, 0] - bf["inv"]) / ex["inv"][0, 0], 0.02)

    def test_same_g_on_every_cone_and_the_twin_but_different_stiffness(self) -> None:
        cells = ring_cells(RINGS)
        base = native_operators(cells, CANON)
        for host in (cone_host(30), cone_host(60), Host("cylinder_twin", 1.0)):
            other = native_operators(cells, host)
            self.assertLess(float(np.max(np.abs(other.G - base.G))), 1e-12)
            rel = np.linalg.norm(other.A - base.A) / np.linalg.norm(base.A)
            self.assertGreater(rel, 0.1)

    def test_cone_angle_stiffness_decomposition(self) -> None:
        # N1: A_k = A_D + (A_r + A_theta) / k^2, so A_D = (k^2 A_k - A_1) / (k^2 - 1) is the same for every k
        cells = ring_cells(RINGS)
        a1 = native_operators(cells, CANON).A
        parts = []
        for deg in (20, 30, 60):
            k = math.tan(math.radians(deg))
            parts.append((k * k * native_operators(cells, cone_host(deg)).A - a1) / (k * k - 1.0))
        scale = float(np.max(np.abs(parts[0])))
        self.assertLess(float(np.max(np.abs(parts[1] - parts[0]))), 1e-12 * scale)
        self.assertLess(float(np.max(np.abs(parts[2] - parts[0]))), 1e-12 * scale)

    def test_ring_blocks_are_circulant(self) -> None:
        cells = ring_cells(RINGS)
        ops = native_operators(cells, CANON)
        start = 0
        for _, _, m in RINGS:
            for mat in (ops.G, ops.A):
                blk = mat[start:start + m, start:start + m]
                f = np.exp(-2j * np.pi * np.outer(np.arange(m), np.arange(m)) / m) / np.sqrt(m)
                diag = f @ blk @ f.conj().T
                off = diag - np.diag(np.diag(diag))
                self.assertLess(float(np.max(np.abs(off))), 1e-9 * float(np.max(np.abs(blk))))
            start += m

    def test_coalescence_and_limit(self) -> None:
        mid = 0.55
        coalesced = NativeCell(mid, mid, 0.0)
        ops = native_operators([coalesced, NativeCell(0.7, 0.5, 0.1)], CANON)
        self.assertFalse(ops.active[0])
        self.assertEqual(float(np.max(np.abs(ops.G[0]))), 0.0)
        self.assertIn("R-008", ops.reasons[0])
        norms, scaled = [], []
        for d in (0.08, 0.04, 0.02, 0.01):
            o = native_operators([NativeCell(mid + d / 2, mid - d / 2, 0.0, math.pi / 6)], CANON)
            norms.append(float(o.norms[0]))
            scaled.append(float(o.A[0, 0]) * d * d)
        self.assertLess(norms[-1], norms[0] / 6.0)  # unnormalized norm -> 0 (support shrinks to P)
        self.assertLess(abs(scaled[-1] - scaled[-2]) / scaled[-1], 0.01)  # normalized stiffness ~ c / d^2

    def test_inadmissible_cell_raises(self) -> None:
        with self.assertRaises(ValueError):
            native_operators([NativeCell(a=0.9, b=0.5, theta=0.0)], CANON)  # D_b = 0.5 > 2 D_a = 0.2

    def test_kh_pairing_dirichlet_and_gate_on_native_cells(self) -> None:
        cells = ring_cells(RINGS) + [NativeCell(0.55, 0.55, 0.2)]  # one coalesced cell
        ops = native_operators(cells, CANON)
        rough = roughness(ops.G, ops.A)
        lmat, s_mat = rough["L"], rough["S"]
        lam = np.linalg.eigvalsh(lmat[np.ix_(ops.active, ops.active)])
        scale = float(np.median(lam))
        h = 0.3 * s_mat + 0.7 * lmat / scale + 0.05 * (lmat / scale) @ (lmat / scale)
        b = footprint_columns(ops.G)
        res = pairing_generator(b, h)
        self.assertLess(res["kw_err"], 1e-8 * max(1.0, float(np.linalg.norm(h))))
        self.assertLess(res["rk_err"], 1e-8)
        # gradient energy of x = sum_i phi_i c_i is c^T A c = a^T L a with c = S^+ a on supp(G)
        rng = np.random.default_rng(3)
        a_vec = rough["Pi"] @ rng.normal(size=len(cells))
        c_vec = rough["S_pinv"] @ a_vec
        self.assertAlmostEqual(float(a_vec @ lmat @ a_vec), float(c_vec @ ops.A @ c_vec), delta=1e-8 * float(c_vec @ ops.A @ c_vec))
        # L2 gate: silent cells write nothing, and the coalesced cell is outside supp(G)
        alpha = np.ones(len(cells))
        alpha[[0, 9, 20]] = 0.0
        b_gate = gate(b, alpha)
        g_gate = b_gate.T @ b_gate
        obs = ReciprocalObserver(g_gate, eta=0.5, hamiltonian=h * np.outer(alpha > 0, alpha > 0))
        prior = rng.normal(size=len(cells)) + 1j * rng.normal(size=len(cells))
        out = obs.assimilate(prior, [0, 9, 20, 3, 15], [0.1, -0.2, 0.3, 0.4, -0.1], 0.2)
        write = obs.interior_write(b_gate, out["indices"], out["dual"])
        write_active_only = obs.interior_write(b_gate[:, [3, 15]], [0, 1], out["dual"][[3, 4]])
        self.assertLess(float(np.linalg.norm(write - write_active_only)), 1e-12)
        self.assertLess(float(np.max(np.abs(out["delta"][[0, 9, 20, len(cells) - 1]]))), 1e-12)


if __name__ == "__main__":
    unittest.main()
