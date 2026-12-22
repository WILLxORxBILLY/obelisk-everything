"""Executable counterexamples and contract checks for theory/lenses/l2-l3-realization-audit.md.

Each test names the section of the note it backs. They are minimal: the four-cell fixture of
test_constitutive_memory (cells 0 and 1 overlap, gamma = 0.257), orders (16, 12, 32).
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
    from engine.coherent_bridge.constitutive_memory import ConstitutiveMemorySystem, g_coupling, g_prime
    from engine.coherent_bridge.constitutive_mixture import ConstitutiveCoherentMixture
    from engine.coherent_bridge.finite_mixture import FiniteCoherentMixture
    from engine.coherent_bridge.obelisk_system import ObeliskSystem, ProcessNoise
    from engine.coherent_bridge.smooth_profiles import SmoothCell
    from engine.coherent_bridge.apex_engine import ApexReference
    from engine.learned_map.constitutive_trainer import (ConstitutivePortTrainer, ConstitutiveTrainerConfig,
                                                         multiscale_bulk_cells)
    from engine.learned_map.port_trainer import FixedNativeFieldBasis, PortStream

ORDERS = (16, 12, 32)
K0 = 1.8
NEW_CELL = (0.70, 0.10, 1.7)


def _cells():
    return [SmoothCell(0.60, 0.30, 0.0), SmoothCell(0.60, 0.30, 0.9),
            SmoothCell(0.45, 0.15, 2.6), SmoothCell(0.80, 0.20, 4.2)]


def _memory(port_basis="native", cells=None, **kw):
    return ConstitutiveMemorySystem("A", cells or _cells(), [(0, 1)], k0=K0, orders=ORDERS,
                                    port_basis=port_basis, **kw)


def _written(port_basis):
    s = _memory(port_basis)
    s.set_gaussian_state(np.zeros(4), np.zeros((8, 8)))
    s.evolve_for(3.0, 0.02, clamp=np.array([[1.2, 1.2]], dtype=complex))
    return s


def _depth_operator(s, kind="delta"):
    x, y, h = s.points.T
    r = np.hypot(x, y)
    f = 1.0 - h - r if kind == "delta" else np.log((1.0 - h) / r)
    return s.F.conj().T @ ((s.weights * f)[:, None] * s.F)


def _zero_effect_state(s):
    """Whitened coordinate 0 is zero: Tr(R E_0) = 0 (G is full rank here, so Pi = I)."""
    s.set_pure_state(np.array([0.0, 1.0, 0.6, -0.4], dtype=complex), eta=1.0)


@unittest.skipUnless(HAS_NUMPY, "NumPy/SciPy required")
class ActivationWriteAlignment(unittest.TestCase):
    """Note §1: which activity a write is silent for."""

    def test_native_memory_writes_from_an_r037_inactive_cell(self):
        s = _memory("native", z0=-0.4)
        _zero_effect_state(s)
        self.assertLess(abs(s.activation()["intensities"][0]), 1e-12)       # R-037: cell 0 inactive
        self.assertGreater(s.activities()[0, 0], 1e-3)                      # native footprint is lit
        field = s.force_decomposition()["field_induced"][0]
        self.assertGreater(abs(field), 0.05)                                # and it writes z

    def test_effect_memory_is_silent_at_zero_r037_activation(self):
        s = _memory("effect", z0=-0.4)
        _zero_effect_state(s)
        self.assertAlmostEqual(s.activities()[0, 0], s.activation()["intensities"][0], places=14)
        self.assertLess(abs(s.force_decomposition()["field_induced"][0]), 1e-14)
        rng = np.random.default_rng(3)
        for _ in range(20):                                                 # any R >= 0 with R u_0 = 0
            B = rng.normal(size=(4, 3)) + 1j * rng.normal(size=(4, 3))
            B[0, :] = 0.0
            R = B @ B.conj().T
            self.assertLess(abs(s.force_decomposition(R=R)["field_induced"][0]), 1e-13)

    def test_effect_ports_keep_the_declared_effect_weight(self):
        cells = _cells()[:3] + [_cells()[0]]       # a duplicated place: rank 3, Tr E_0 = Pi_00 = 1/2
        s = _memory("effect", cells=cells)
        self.assertAlmostEqual(float(s.Pi[0, 0]), 0.5, places=8)
        s.set_pure_state(np.array([1.0, 0.4, -0.2, 0.0], dtype=complex), eta=1.0)
        I0 = s.activation()["intensities"][0]
        self.assertAlmostEqual(s.activities()[0, 0], I0, places=12)          # exactly Tr(R E_0)
        normalized = s.port_intensity(s.cell_port(0))                     # cell_port drops the weight
        self.assertAlmostEqual(normalized, I0 / 0.5, places=10)
        self.assertGreater(abs(normalized - I0), 0.1)

    def test_two_active_cells_can_have_zero_coactivity(self):
        s = _memory("effect")
        s.set_pure_state(np.array([1.0, 1.0j, 0.0, 0.0]), eta=2.0)        # quadrature offset
        a = s.activities()[0]
        self.assertGreater(min(a), 0.9)
        self.assertLess(abs(s.coactivity()[0]), 1e-14)                     # silence is one-directional

    def test_dark_receiving_direction_still_receives_transport(self):
        s = _memory("effect")
        s.set_pure_state(np.array([0.0, 1.0, 0.0, 0.0]), eta=1.0)         # cell 0 dark, cell 1 lit
        ue, uf = s.ports[0]
        T = s.templates[0]
        Tm = T @ s.mean
        self.assertLess(abs(s.activities()[0, 0]), 1e-14)
        self.assertLess(abs(s.force_decomposition()["field_induced"][0]), 1e-14)  # no write of z
        self.assertGreater(float(np.linalg.norm(Tm)), 0.5)                 # T_p m != 0 ...
        self.assertLess(float(np.linalg.norm(Tm - ue * np.vdot(uf, s.mean))), 1e-14)  # ... it is u_e (u_f^H m)


@unittest.skipUnless(HAS_NUMPY, "NumPy/SciPy required")
class RelationshipTransfer(unittest.TestCase):
    """Note §1: a stored z belongs to a field-level pair (u_e, u_f); transfer must not change it silently."""

    def _same_relationship(self, s, t):
        rel = t.last_transfer_relationship
        self.assertTrue(rel["representation_only"])
        self.assertTrue(np.array_equal(t.z, s.z))
        self.assertAlmostEqual(rel["pairs"][0]["coactivity_after"], rel["pairs"][0]["coactivity_before"], places=10)
        self.assertEqual(t.reattachments, [])

    def test_permutation_is_representation_only_for_both_bases(self):
        for basis in ("native", "effect"):
            s = _written(basis)
            self.assertGreater(float(s.z[0]), 0.0)
            t, _ = s.refine_cells([_cells()[k] for k in (3, 1, 2, 0)], new_weights=[1.0] * 4)
            self._same_relationship(s, t)
            self.assertAlmostEqual(t.activities()[0, 1], s.activities()[0, 0], places=10)  # cell 0 is now index 3

    def test_native_relationship_survives_adding_a_cell_and_changing_weights(self):
        s = _written("native")
        t, info = s.refine_cells(_cells() + [SmoothCell(*NEW_CELL)], new_weights=[1.0] * 5)
        self.assertGreater(info["retained_fraction"], 1.0 - 1e-10)
        self._same_relationship(s, t)
        t2, _ = s.refine_cells(_cells(), new_weights=[1.0, 3.0, 0.5, 2.0])
        self._same_relationship(s, t2)

    def test_effect_memory_refuses_a_silent_change_of_measurement(self):
        s = _written("effect")
        with self.assertRaisesRegex(ValueError, "reattach_label"):
            s.refine_cells(_cells() + [SmoothCell(*NEW_CELL)], new_weights=[1.0] * 5)
        with self.assertRaisesRegex(ValueError, "reattach_label"):
            s.refine_cells(_cells(), new_weights=[1.0, 3.0, 0.5, 2.0])
        t, _ = s.refine_cells(_cells() + [SmoothCell(*NEW_CELL)], new_weights=[1.0] * 5,
                              reattach_label="add cell 4; z re-attached to the new layout's effects")
        self.assertFalse(t.last_transfer_relationship["representation_only"])
        self.assertEqual(len(t.reattachments), 1)
        self.assertGreater(t.reattachments[0]["mismatch"], 1e-3)
        self.assertTrue(np.array_equal(t.z, s.z))                          # z kept, meaning change logged

    def test_default_refine_weights_reset_declared_weights(self):
        s = _memory("effect", cell_weights=[1.0, 3.0, 0.5, 2.0])
        with self.assertRaisesRegex(ValueError, "reattach_label"):
            s.refine_cells([_cells()[k] for k in (3, 1, 2, 0)])           # default: uniform weights
        t, _ = s.refine_cells([_cells()[k] for k in (3, 1, 2, 0)], new_weights=[2.0, 3.0, 0.5, 1.0])
        self.assertTrue(t.last_transfer_relationship["representation_only"])


@unittest.skipUnless(HAS_NUMPY, "NumPy/SciPy required")
class FieldDepthAndCompleteState(unittest.TestCase):
    """Note §2: Tr(R D_delta) = 0 iff R = 0 is absence of field excitation, not of the complete state."""

    def test_field_depth_is_positive_on_every_field(self):
        s = ObeliskSystem("A", _cells(), orders=ORDERS)
        for kind in ("delta", "lambda"):
            self.assertGreater(float(np.linalg.eigvalsh(_depth_operator(s, kind)).min()), 0.1)

    def test_zero_field_depth_does_not_mean_no_complete_state(self):
        reads, depths = [], []
        for z0 in (+1.0, -1.0):
            s = _memory("native", z0=z0)
            s.set_gaussian_state(np.zeros(4), np.zeros((8, 8)))
            depths.append(float(np.real(np.trace(s.R @ _depth_operator(s)))))
            s.drive(s.dual_probe(0, 0.5))                                  # the same native preparation
            s.evolve_for(0.7, 0.02)
            reads.append(s.predict_port_reading(s.ports[0][1], zeta=0.2)["y_pred"])
        self.assertEqual(depths, [0.0, 0.0])
        self.assertGreater(abs(reads[0] - reads[1]), 1e-2)                # different complete states


@unittest.skipUnless(HAS_NUMPY, "NumPy/SciPy required")
class CenteredForceDecomposition(unittest.TestCase):
    """Note §3: reference drift (autonomous) is separated from field-induced writing."""

    def _systems(self):
        rng = np.random.default_rng(7)
        B = rng.normal(size=(4, 4))
        noise = ProcessNoise.distributed(0.3)
        return {"none": _memory("native"),
                "fixed_background": _memory("native", R_bg=0.15 * B @ B.T),
                "stationary_noise": _memory("native", noise_reference=noise)}

    def test_split_is_exact_and_only_the_field_part_sees_activity(self):
        rng = np.random.default_rng(11)
        for name, s in self._systems().items():
            b0 = s.ports[0][0]
            for z in (-1.3, -0.2, 0.7):
                zz = np.array([z])
                X = rng.normal(size=(4, 4)) + 1j * rng.normal(size=(4, 4))
                R = X @ X.conj().T
                d = s.force_decomposition(zz, R)
                self.assertLess(abs(d["total"][0] - d["autonomous"][0] - d["field_induced"][0]), 1e-12, name)
                d0 = s.force_decomposition(zz, np.zeros((4, 4)))
                self.assertAlmostEqual(d0["autonomous"][0], d["autonomous"][0], places=13)  # field-independent
                self.assertEqual(d0["field_induced"][0], 0.0)
                P = np.eye(4) - np.outer(b0, b0.conj())                     # native-dark endpoint 0
                self.assertLess(abs(s.force_decomposition(zz, P @ R @ P)["field_induced"][0]), 1e-12)
                h = 1e-6
                fd = -(s.autonomous_potential(zz + h) - s.autonomous_potential(zz - h)) / (2 * h)
                self.assertAlmostEqual(fd, d["autonomous"][0], places=6, msg=name)

    def test_empty_field_retention_is_a_declared_property_of_the_centering(self):
        sy = self._systems()
        for z in (-1.0, 1.0):
            zz = np.array([z])
            self.assertEqual(sy["none"].force_decomposition(zz, np.zeros((4, 4)))["autonomous"][0], 0.0)
            fb = sy["fixed_background"]
            expected = -g_prime(zz, 1.0)[0] * fb.coactivity(fb.R_bg)[0]
            self.assertAlmostEqual(fb.force_decomposition(zz, np.zeros((4, 4)))["autonomous"][0], expected, places=13)
            self.assertGreater(abs(expected), 1e-3)                        # drifts in an empty field
            st = sy["stationary_noise"]
            self.assertGreater(abs(st.force_decomposition(zz, np.zeros((4, 4)))["autonomous"][0]), 1e-4)
            C_inf = st.stationary_noise_covariance(z=zz)                   # its declared reference field
            self.assertLess(abs(st.constitutive_force(zz, C_inf)[0]), 1e-10)

    def test_empty_field_drift_is_reference_not_writing(self):
        fb = self._systems()["fixed_background"]
        fb.z = np.array([-1.0])
        fb.set_gaussian_state(np.zeros(4), np.zeros((8, 8)))
        for _ in range(40):
            self.assertEqual(fb.force_decomposition()["field_induced"][0], 0.0)
            fb.step(0.05)
        self.assertGreater(float(fb.z[0]) + 1.0, 0.02)                    # moved, by the reference alone


@unittest.skipUnless(HAS_NUMPY, "NumPy/SciPy required")
class DepartureMeasurements(unittest.TestCase):
    """Note §2: delta and lambda are distinct measurements; cell-frame departure is layout-relative."""

    def test_mirror_and_scaling_identities(self):
        s = ObeliskSystem("A", _cells(), orders=ORDERS)
        x, y, h = s.points.T
        r = np.hypot(x, y)
        delta, lam = 1.0 - h - r, np.log((1.0 - h) / r)
        a_m, b_m = 1.0 - r, h                       # Phi(q) as a cell: (r', h') = (1 - h, 1 - r)
        np.testing.assert_allclose(a_m - b_m, delta, atol=1e-14)                       # d(Phi q) = delta(q)
        np.testing.assert_allclose(np.log((1 - b_m) / (1 - a_m)), lam, atol=1e-12)     # Delta_s(Phi q) = lambda
        for c in (0.5, 0.1):                        # T_c(r, h) = (c r, 1 - c (1 - h))
            rc, hc = c * r, 1.0 - c * (1.0 - h)
            np.testing.assert_allclose(1.0 - hc - rc, c * delta, atol=1e-14)
            np.testing.assert_allclose(np.log((1.0 - hc) / rc), lam, atol=1e-12)
        self.assertLessEqual(float(delta.max()), 1.0)
        self.assertGreater(math.log(1.0 / 1e-6), 10.0)  # lambda at r = 1e-6, h = 0: unbounded near the axis

    def test_field_depth_is_layout_invariant_and_cell_frame_departure_is_not(self):
        s = ObeliskSystem("A", _cells(), orders=ORDERS)
        s.set_pure_state(np.array([1.0, 0.7, -0.3, 0.2]), eta=1.0)
        t, info = s.refine_cells(_cells() + [SmoothCell(*NEW_CELL)], new_weights=[1.0] * 5)
        self.assertGreater(info["retained_fraction"], 1.0 - 1e-10)
        for kind in ("delta", "lambda"):
            old = float(np.real(np.trace(s.R @ _depth_operator(s, kind))))
            new = float(np.real(np.trace(t.R @ _depth_operator(t, kind))))
            self.assertAlmostEqual(old, new, places=12)
        cell_old = float(np.dot(s.activation()["intensities"], s.departures))
        cell_new = float(np.dot(t.activation()["intensities"], t.departures))
        self.assertGreater(abs(cell_old - cell_new), 1e-3)

    def test_a_weight_taper_is_cancelled_by_normalization(self):
        cell = SmoothCell(0.5 + 5e-4, 0.5 - 5e-4, 0.0)                    # d = 1e-3
        for w in (1.0, cell.departure, 1e-9):
            s = ObeliskSystem("A", [cell], orders=ORDERS, cell_weights=[w])
            s.set_pure_state(np.array([1.0]), eta=1.0)
            self.assertAlmostEqual(s.activation()["intensities"][0], 1.0, places=12)   # full unit activation
            self.assertAlmostEqual(s.port_intensity(s.native_port(0)), 1.0, places=12)

    def test_smooth_family_has_full_states_at_vanishing_departure(self):
        s = ObeliskSystem("A", [SmoothCell(0.5 + 5e-10, 0.5 - 5e-10, 0.0)], orders=ORDERS)
        s.set_pure_state(np.array([1.0]), eta=1.0)
        self.assertEqual(s.eta, 1.0)
        self.assertLess(s.readout()["L3_candidates"]["mean_departure"], 2e-9)
        self.assertGreater(float(np.real(np.trace(s.rho @ _depth_operator(s)))), 0.08)  # the width floor


@unittest.skipUnless(HAS_NUMPY, "NumPy/SciPy required")
class AggregationAndA(unittest.TestCase):
    """Note §1 (A supplied, not operative) and §4 (aggregate versus componentwise)."""

    def test_axiom_string_reaches_no_computation(self):
        out = []
        for axiom in ("A one", "a different A"):
            s = ConstitutiveMemorySystem(axiom, _cells(), [(0, 1)], k0=K0, orders=ORDERS, z0=-0.4)
            s.set_pure_state(np.array([1.0, 0.7, -0.3, 0.2]), eta=1.0)
            s.evolve_for(2.0, 0.05)
            out.append((s.activation()["intensities"].copy(), s.z.copy()))
        self.assertTrue(np.array_equal(out[0][0], out[1][0]) and np.array_equal(out[0][1], out[1][1]))

    def test_split_branches_give_zero_pair_coactivity(self):
        s = _memory("native", z0=-0.4)
        b0, b1 = s.ports[0]
        w0 = np.array([1.0, 0.2, 0.5, -0.3], dtype=complex)
        w1 = np.array([0.1, 1.0, -0.4, 0.6], dtype=complex)
        m1, m2 = w0 - b1 * np.vdot(b1, w0), w1 - b0 * np.vdot(b0, w1)
        mix = ConstitutiveCoherentMixture(s, [0.5, 0.5], [m1, m2], [np.zeros((8, 8))] * 2)
        c = mix.constitutive
        self.assertGreater(float(c.activities()[0].min()), 0.3)
        self.assertLess(abs(c.coactivity()[0]), 1e-14)

    def test_componentwise_coherence_is_not_a_function_of_the_moments(self):
        base = ObeliskSystem("A", _cells(), orders=ORDERS)
        m = np.array([1.0, 0.5, -0.2, 0.3], dtype=complex)
        mix = FiniteCoherentMixture(base, [0.5, 0.5], [m, -m], [np.zeros((8, 8))] * 2)
        agg = mix.aggregate_moments()
        base.set_density_state(np.outer(m, m.conj()), eta=float(np.vdot(m, m).real))  # one phase-averaged law
        self.assertLess(float(np.max(np.abs(agg["R"] - base.R))), 1e-12)               # same R ...
        self.assertLess(float(np.linalg.norm(agg["mean"] - base.mean)), 1e-14)         # ... and same mean (0)
        v = base.cell_port(0)
        componentwise = sum(0.5 * abs(np.vdot(v, mk)) ** 2 for mk in (m, -m))
        self.assertGreater(componentwise, 0.5)        # the mixture law has coherent branches; the moments do not
        self.assertLess(abs(np.vdot(v, agg["mean"])) ** 2, 1e-28)


@unittest.skipUnless(HAS_NUMPY, "NumPy/SciPy required")
class OneDeclaredModelEverywhere(unittest.TestCase):
    """Note §1.3: the trainer fits and replays the same memory law the runtime would build."""

    PROV = "test fixture: sensitivity value of theory/dynamics/apex-reference-extension.md §5"

    def _basis(self, reference):
        return FixedNativeFieldBasis.from_system(ObeliskSystem(
            "A", multiscale_bulk_cells(4), cell_weights=[math.pi / 2] * 4, orders=(12, 8, 20),
            roughness_scale="none", reference=reference))

    def _trainer(self, basis, port_basis):
        cfg = ConstitutiveTrainerConfig(pairs=((0, 2),), port_basis=port_basis, min_coverage=0.5)
        if port_basis is None:                                           # an undeclared basis is never silent
            with self.assertWarnsRegex(UserWarning, "port_basis is undeclared"):
                return ConstitutivePortTrainer(basis, n_ports=1, config=cfg)
        return ConstitutivePortTrainer(basis, n_ports=1, config=cfg)

    def test_readout_reports_canon_l1_and_awaits_declared_qstar(self):
        ref = ApexReference(2.0, self.PROV, resolution=(2, 3), window=10)
        apex = self._basis(ref).system.readout()
        self.assertEqual((apex["L1"]["value"], apex["validity"]), (1, "Valid"))
        self.assertIsNone(apex["L2"]["value"])
        self.assertEqual(apex["L2"]["validity"], "Underspecified")   # Q* not declared (R-046)
        self.assertIsNone(apex["L3"]["value"])
        self.assertEqual(apex["L3"]["validity"], "Underspecified")   # primary L3 waits on valued L2
        self.assertIsNone(apex["D"]["value"])
        self.assertEqual(apex["D"]["validity"], "Underspecified")    # D needs declared Q*
        legacy = self._basis(None).system.readout()
        self.assertEqual((legacy["L1"]["value"], legacy["validity"]), (1, "Valid"))   # A is a label; alpha = inf
        self.assertIn("alpha = inf", legacy["L1"]["basis"])
        self.assertIn("eta", legacy["activity"])                    # raw amounts; L2 needs Q*

    def test_undeclared_basis_resolves_like_the_runtime(self):
        ref = ApexReference(2.0, self.PROV, resolution=(2, 3), window=10)
        for reference, expected in ((None, "native"), (ref, "effect")):
            basis = self._basis(reference)
            runtime = ConstitutiveMemorySystem("A", basis.system.cells, [(0, 2)], k0=2.0, orders=(12, 8, 20),
                                               cell_weights=[math.pi / 2] * 4, roughness_scale="none",
                                               reference=reference)
            tr = self._trainer(basis, None)
            self.assertEqual((runtime.port_basis, tr.port_basis), (expected, expected))
            self.assertEqual((runtime.port_basis_declared, tr.port_basis_declared), (False, False))
        pinned = self._trainer(self._basis(ref), "native")               # a historical pin overrides the apex default
        self.assertEqual((pinned.port_basis, pinned.port_basis_declared), ("native", True))

    def test_fit_and_replay_use_the_same_law_and_declaration(self):
        ref = ApexReference(2.0, self.PROV, resolution=(2, 3), window=10)
        basis = self._basis(ref)
        for port_basis, expected in ((None, "effect"), ("native", "native"), ("effect", "effect")):
            tr = self._trainer(basis, port_basis)
            th0 = tr.init_theta([basis.system.cells[1]], c0=0.05, c1=0.2, omega=0.0, kappa_slack=0.5, alpha=0.3,
                                z0=-0.6, noise_rates=0.05, obs_vars=0.1)
            stream = PortStream(dts=np.full(3, 0.2), observations=np.random.default_rng(3).normal(size=(3, 1)) * 0.4)
            rep = tr.verify_against_engine(th0, stream)
            engine = rep["engine"]                                       # K = 1 replays a single memory
            self.assertIsInstance(engine, ConstitutiveMemorySystem)
            self.assertEqual((engine.port_basis, tr.port_basis), (expected, expected))
            self.assertEqual(engine.port_basis_declared, tr.port_basis_declared)
            self.assertEqual(tr.port_basis_declared, port_basis is not None)
            self.assertLess(rep["nll_diff"], 1e-10)


if __name__ == "__main__":
    unittest.main()
