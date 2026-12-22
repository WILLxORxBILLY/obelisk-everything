"""Native path through the apex-enriched dynamics (apex_native.py). NumPy + SciPy.

Run: .venv/bin/python -m unittest engine.coherent_bridge.test_apex_native
"""
from __future__ import annotations

import math
import unittest

try:
    import numpy as np

    from engine.coherent_bridge.apex_native import EnrichedApexSystem
    from engine.coherent_bridge.apex_reference import apex_channel
    from engine.coherent_bridge.obelisk_system import ObeliskSystem, ProcessNoise
    from engine.coherent_bridge.smooth_profiles import smooth_ring
    HAVE = True
except ImportError:  # pragma: no cover
    HAVE = False

TAU = 2.0 * math.pi
BASE = [(0.92, 0.80, 0.0), (0.80, 0.55, 0.5), (0.60, 0.30, 0.0), (0.40, 0.15, 0.5)]
EXTRA = [(0.96, 0.90, 0.5), (0.88, 0.70, 0.0), (0.70, 0.42, 0.5)]
_CACHE = {}


def _layout(rings):
    key = tuple(rings)
    if key not in _CACHE:
        cells = []
        for a, b, o in rings:
            cells += smooth_ring(a, b, 8, offset=o * TAU / 8)
        _CACHE[key] = ObeliskSystem("A: declared test reference", cells, placement_source="declared")
    return _CACHE[key]


def _index(S):
    return {(c.a, c.b, round(c.theta, 6)): i for i, c in enumerate(S.cells)}


def _protocol(S, alpha, N, r1=0.45, r0=0.9, steps=2, dt=0.05):
    """Same physical preparation, ports, damping, noise and internal term on any layout containing BASE."""
    idx = _index(S)
    prep = idx[(0.92, 0.80, 0.0)]
    read = idx[(0.80, 0.55, round(0.5 * TAU / 8, 6))]
    core = [idx[(c.a, c.b, round(c.theta, 6))] for c in _layout(BASE).cells]
    E = EnrichedApexSystem(S, alpha, apex_channel(S, r1=r1, r0=r0), resolution_degree=N)
    V = E.lift_native_operator(0.3 * np.eye(len(core)), core)
    gen = E.generator(0.5, V=V, V_bound=10.0)
    noise = E.native_noise(0.05, core)
    E.prepare_native(prep, eta=1.0)
    for _ in range(steps):
        E.evolve(dt, gen, noise)
    return E, read


@unittest.skipUnless(HAVE, "NumPy and SciPy required")
class ApexNativeTests(unittest.TestCase):
    def test_cell_only_path_is_the_engine(self):
        """With no apex mode and no added direction the enriched path reproduces ObeliskSystem exactly."""
        S = _layout(BASE)
        E = EnrichedApexSystem(S, None, include_constant=False)
        self.assertEqual(E.dim, S.n_cells)
        j, k = 0, 9
        E.prepare_native(j)
        E.evolve(0.2, E.generator(0.5), E.native_noise(0.05))
        T = ObeliskSystem(S.axiom, list(S.cells), roughness_scale="none")
        T.set_pure_state(T.native_port(j), eta=1.0)
        T.evolve(0.2, H=T.L, gamma=0.5, process_noise=ProcessNoise.distributed(0.05))
        self.assertLess(float(np.max(np.abs(E.mean - T.mean))), 1e-10)
        self.assertLess(float(np.max(np.abs(E.P_cl - T.P_cl))), 1e-10)
        for ph in (0.0, math.pi / 2):
            a = E.predict_port_reading(k, phase=ph)
            b = T.predict_port_reading(T.native_port(k), 0.0, phase=ph)
            self.assertAlmostEqual(a["y_pred"], b["y_pred"], places=10)
            self.assertAlmostEqual(a["predictive_var"], b["predictive_var"], places=10)

    def test_ports_and_noise_lift_exactly_into_the_cell_block(self):
        E = EnrichedApexSystem(_layout(BASE), -2.0, resolution_degree=6)
        m = E.n_cells
        self.assertLess(float(np.max(np.abs(E.native_port(3)[m:]))), 1e-9)
        D = E.native_noise(0.05)
        self.assertLess(float(np.max(np.abs(D[m:, :]))), 1e-9)
        self.assertLess(E.orthonormality_defect, 1e-8)

    def test_preparation_is_native_not_apex_only(self):
        E = EnrichedApexSystem(_layout(BASE), -2.0, resolution_degree=6)
        E.prepare_native(0)
        self.assertLess(float(np.linalg.norm(E.mean[E.n_cells:])), 1e-9)
        self.assertLess(E.intensity_ledger()["non_cell_intensity"], 1e-16)

    def test_alpha_changes_a_native_reading_and_the_ledger_closes(self):
        S = _layout(BASE)
        Ea, read = _protocol(S, -2.0, 8)
        Eb, _ = _protocol(S, 2.0, 8)
        dy = Ea.predict_port_reading(read)["y_pred"] - Eb.predict_port_reading(read)["y_pred"]
        self.assertGreater(abs(dy), 0.1)
        for E in (Ea, Eb):
            led = E.intensity_ledger()
            self.assertLess(led["closure_defect"], 1e-12)
            self.assertGreater(led["non_cell_intensity"], 1e-3)  # reported, not folded into cells
            self.assertGreater(float(np.linalg.eigvalsh(E.P_cl).min()), -1e-10)

    def test_alpha_response_is_resolution_and_cutoff_stable(self):
        """The alpha-difference of the mean native reading (both quadratures) agrees across a refined layout
        and a changed auxiliary cutoff."""
        diffs = []
        for rings in (BASE, BASE + EXTRA):
            S = _layout(rings)
            for r1, r0 in ((0.45, 0.9), (0.2, 0.6)):
                Ea, read = _protocol(S, -2.0, 10, r1, r0)
                Eb, _ = _protocol(S, 2.0, 10, r1, r0)
                diffs.append([Ea.predict_port_reading(read, phase=ph)["y_pred"]
                              - Eb.predict_port_reading(read, phase=ph)["y_pred"] for ph in (0.0, math.pi / 2)])
        d = np.array(diffs)
        self.assertGreater(float(np.min(np.abs(d[:, 0]))), 0.02)
        self.assertLess(float(np.max(np.abs(d - d[0]))), 5e-3)

    def test_negative_mode_is_kept_and_damping_is_checked_on_the_whole_support(self):
        E = EnrichedApexSystem(_layout(BASE), -2.0, resolution_degree=6)
        self.assertLess(float(np.linalg.eigvalsh(E.H_alpha)[0]), -10.0)  # not clipped
        E.generator(0.5)  # gamma > 0 damping is fine although H_alpha has a negative eigenvalue
        bad = np.zeros((E.dim, E.dim))
        bad[-1, -1] = -1.0  # anti-damping in the apex direction only
        with self.assertRaises(ValueError):
            E.generator(0.5, K_extra=bad)

    def test_internal_term_bound_is_enforced_in_the_physical_metric(self):
        E = EnrichedApexSystem(_layout(BASE), -2.0, resolution_degree=6)
        V = E.lift_native_operator(0.3 * np.eye(E.n_cells))
        norm = float(np.linalg.norm(V, 2))
        E.generator(0.5, V=V, V_bound=norm * 1.01)
        with self.assertRaises(ValueError):
            E.generator(0.5, V=V, V_bound=norm * 0.5)


if __name__ == "__main__":
    unittest.main()
