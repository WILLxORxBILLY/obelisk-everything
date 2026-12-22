"""Focused sampler checks. Only the learned coordinates come from historical inputs."""
from __future__ import annotations

import json
import math
import unittest
from dataclasses import asdict
from pathlib import Path

import numpy as np

from engine.coherent_bridge.apex_engine import ApexReference
from engine.coherent_bridge.obelisk_system import ObeliskSystem
from engine.coherent_bridge.smooth_profiles import SmoothCell
from lab.pluto_reference.field_probes import make_probe_grid, probe_density


TOL = 2e-11
ROWS = [0, 17, 195, 223, 224, 951, 1330, 2305, 2687]


def installed(axiom, cells, placement_source="declared", weights=None):
    ref = ApexReference(0.0, "Declares p=0 for this sampler check; not fitted or inferred from text.",
                        resolution=(2, 4), cutoff=(0.45, 0.9), window=12, quadrature=(32, 24, 56))
    return ObeliskSystem(axiom, cells, orders=(12, 10, 28), reference=ref, roughness_scale="none",
                         placement_source=placement_source, cell_weights=weights)


def maxdiff(a, b):
    return float(np.max(np.abs(a - b)))


def record(check, **values):
    print("\n" + json.dumps({"check": check, **values}, sort_keys=True, allow_nan=False), flush=True)


class FieldProbeTests(unittest.TestCase):
    def test_physical_grid_and_wire_order(self):
        grid = make_probe_grid()
        self.assertEqual(grid.shape, (12, 8, 28))
        for table in (grid.native, grid.xyz):
            self.assertEqual(table.shape, (2688, 3))
            self.assertEqual(table.dtype, np.float64)
            self.assertTrue(table.flags.c_contiguous)
            self.assertFalse(table.flags.writeable)
            self.assertTrue(np.isfinite(table).all())
            self.assertEqual(len(np.unique(table, axis=0)), 2688)
        other = make_probe_grid()
        np.testing.assert_array_equal(grid.xyz, other.xyz)
        np.testing.assert_array_equal(grid.native, other.native)

        # Recover actual bins from *Cartesian* points, not from the grid builder's loops or canon predicates.
        x, y, z = grid.xyz.T
        r = np.hypot(x, y)
        theta = np.arctan2(y, x) % math.tau
        u = r / (1 - z)
        self.assertTrue(np.all((0 < z) & (z < 1) & (0 < r) & (r < 1 - z)))
        np.testing.assert_allclose(np.column_stack((r, theta, z)), grid.native, rtol=0, atol=2e-15)
        coords = np.column_stack((12 * z, 8 * u, 28 * theta / math.tau))
        bins = np.floor(coords).astype(int)
        np.testing.assert_allclose(coords - bins, 0.5, rtol=0, atol=1e-14)
        i, j, k = bins.T
        self.assertEqual([len(np.unique(v)) for v in (i, j, k)], [12, 8, 28])
        np.testing.assert_array_equal(224 * i + 28 * j + k, np.arange(2688))
        meta = json.loads(json.dumps(grid.metadata(), allow_nan=False))
        self.assertEqual((meta['shape'], meta['axes'], meta['order']),
                         ([12, 8, 28], ['height', 'radial_fraction', 'azimuth'], 'C'))
        self.assertEqual((meta['native_columns'], meta['xyz_columns'], meta['count']),
                         (['r', 'theta', 'h'], ['x', 'y', 'z'], 2688))
        self.assertIn('unweighted', meta['probe_measure'])
        self.assertEqual(set(meta['formulas']), {'h', 'u', 'theta', 'r', 'xyz'})
        record('geometry', unique_points=len(np.unique(grid.xyz, axis=0)), shape=meta['shape'],
               height_range=[float(z.min()), float(z.max())], minimum_radial_wall_clearance=float((1-z-r).min()))

    def test_complex_rectangular_contraction(self):
        # Complex Q is synthetic: the installed engine basis currently evaluates to real values.
        Q = np.array([[1, 2j, 1+1j], [1j, -1, 0.2], [1-1j, 2, 1j], [0, 0.3j, 2], [-1j, 0, 1]])
        a = np.array([0.7j, 1.2, 2-1j])
        b = np.array([1, 1j, 0.2])
        R = np.outer(a, a.conj()) + np.outer(b, b.conj())
        density = probe_density(Q, R)
        dense = (Q @ R @ Q.conj().T).diagonal().real
        np.testing.assert_allclose(density, dense, rtol=TOL, atol=TOL)
        np.testing.assert_allclose(density, abs(Q @ a)**2 + abs(Q @ b)**2, rtol=TOL, atol=TOL)
        self.assertGreater(maxdiff(density, (Q @ R @ Q.T).diagonal().real), 1e-6)
        self.assertGreater(maxdiff(density, probe_density(Q, np.diag(R.diagonal()))), 1e-6)
        self.assertEqual(density.shape, (5,))
        np.testing.assert_array_equal(probe_density(Q, np.zeros_like(R)), np.zeros(5))
        record('complex_algebra_fixture', Q_shape=list(Q.shape), max_abs_dense=maxdiff(density, dense))

    def test_invalid_inputs_and_legacy_basis_rejected(self):
        Q = np.array([[1., 2.], [3., 4.], [5., 6.]])
        for q, r in ((Q.T, np.eye(2)), (Q, np.ones((2, 1))), (Q, np.array([[1., 1.], [0., 1.]])),
                     (Q, np.eye(2) * np.nan), (Q * np.nan, np.eye(2)), (Q, -np.eye(2))):
            with self.subTest(q_shape=q.shape, r=r), self.assertRaises(ValueError):
                probe_density(q, r)
        legacy = ObeliskSystem('Synthetic legacy fixture', [SmoothCell(.6, .2)], orders=(6, 6, 12))
        with self.assertRaisesRegex(ValueError, 'ApexReference'):
            make_probe_grid().basis(legacy)

    def test_live_apex_observable_and_sampling_purity(self):
        cells = [SmoothCell(.78, .32, .2), SmoothCell(.54, .17, 1.85, azimuth_width=.23),
                 SmoothCell(.68, .19, 4.5, inward_ratio=.81), SmoothCell(.41, .41, 2.7)]
        s = installed('Synthetic asymmetric apex fixture', cells, weights=(1, .64, 1.44, 1.2))
        self.assertGreater(s.n_interior, 0)
        t = np.arange(1, s.dim + 1)
        mean = .35 * (np.cos(.39*t) + 1j*np.sin(.67*t)) / math.sqrt(s.dim)
        v = np.sin(.49 * np.arange(1, 2*s.dim + 1))
        s.set_gaussian_state(mean, .12*np.eye(2*s.dim) + .19*np.outer(v, v) / (v @ v))
        self.assertGreater(np.max(abs(s.R.imag)), 1e-6)
        self.assertGreater(abs(s.eta - 1.0), 1e-6)  # using rho would scale this field incorrectly

        saved, counters = s.state_dict(), asdict(s.telemetry)
        coeff = s.apex.coeff.copy()
        grid = make_probe_grid()
        Q = grid.basis(s)
        self.assertEqual(Q.shape, (2688, s.dim))
        self.assertFalse(Q.flags.writeable)
        np.testing.assert_allclose(Q[:, 3], 0, rtol=0, atol=TOL)  # silent coalesced cell
        np.testing.assert_array_equal(coeff, s.apex.coeff)
        self.assertEqual((s.state_dict(), asdict(s.telemetry)), (saved, counters))

        fields = []
        for step in (0, 1):
            if step:
                s.evolve(.04, gamma=.1)  # deliberate state change under H_A, not a sampling side effect
            saved, counters = s.state_dict(), asdict(s.telemetry)
            R = s.R.copy()
            density = probe_density(Q, R)
            np.testing.assert_array_equal(density, probe_density(Q, s.R))
            np.testing.assert_array_equal(R, s.R)
            self.assertEqual((s.state_dict(), asdict(s.telemetry)), (saved, counters))
            self.assertEqual(density.shape, (2688,))
            self.assertTrue(np.isfinite(density).all() and np.min(density) >= 0.)

            # Oracle 1: public engine read (it increments its own telemetry). Oracle 2: independently
            # recompute the nine rows and multiply a small dense matrix; never a 2688-by-2688 product.
            live = s.query_interior_field(grid.xyz)
            fresh = s.apex.values(grid.xyz[ROWS])
            dense = (fresh @ R @ fresh.conj().T).diagonal().real
            np.testing.assert_allclose(density, live['intensity'], rtol=TOL, atol=TOL)
            np.testing.assert_allclose(density[ROWS], dense, rtol=TOL, atol=TOL)
            self.assertEqual(s.telemetry.interior_queries, counters['interior_queries'] + 1)
            differences = dict(vs_mean_only=maxdiff(density, abs(live['amplitude'])**2),
                               vs_diagonal_only=maxdiff(density, probe_density(Q, np.diag(R.diagonal()))),
                               vs_cell_block_only=maxdiff(density, probe_density(Q[:, :s.n_cells],
                                                                                 R[:s.n_cells, :s.n_cells])))
            self.assertGreater(min(differences.values()), 1e-6)
            fields.append(density)
            record('live_mixed_fixture', step=step, Q_shape=list(Q.shape), eta=s.eta,
                   max_abs_engine=maxdiff(density, live['intensity']), max_abs_dense=maxdiff(density[ROWS], dense),
                   sampler_changed_state_or_telemetry=False, **differences)
        delta = maxdiff(*fields)
        self.assertGreater(delta, 1e-6)
        record('deliberate_apex_evolution', max_abs_point_change=delta)

    def test_frozen_pluto_placement_smoke(self):
        # Actual ordered learned coordinates; no replay, historical observations, or fit in this test.
        fit = json.loads(Path(__file__).with_name('placement.json').read_text(encoding='utf-8'))
        self.assertEqual(fit['schema'], 'pluto-lexical-placement/1')
        self.assertEqual(fit['axiom'], 'Pluto is the ninth planet')
        cells = [SmoothCell(c['a'], c['b'], c['theta']) for c in fit['cells']]
        s = installed(fit['axiom'], cells, placement_source='learned')
        self.assertGreater(s.n_interior, 0)
        s.set_density_state(s.P_c, eta=.5)  # stipulated phase-free mixture on the cell span, not an observation
        grid = make_probe_grid()
        Q = grid.basis(s)
        density = probe_density(Q, s.R)
        live = s.query_interior_field(grid.xyz)
        np.testing.assert_array_equal(live['amplitude'], np.zeros(len(Q)))
        np.testing.assert_allclose(density, live['intensity'], rtol=TOL, atol=TOL)
        self.assertGreater(np.ptp(density), 1e-6)
        record('frozen_pluto_placement_fixture_state', fit_sha256=fit['fit_sha256'], n_cells=s.n_cells,
               Q_shape=list(Q.shape), min_density=float(density.min()), max_density=float(density.max()),
               max_abs_engine=maxdiff(density, live['intensity']))


if __name__ == '__main__':
    unittest.main()
