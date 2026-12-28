"""End-to-end checks of the adopted apex realization of A (apex_engine.py through the whole engine).

Run: .venv/bin/python -m unittest engine.coherent_bridge.test_apex_engine
Fixture: two 4-cell rings, declared reference apex_alpha = -2 or +2 (the sensitivity values of
theory/dynamics/apex-reference-extension.md §5), resolution (3, 6), interior window 40 (state dim 48).
"""
from __future__ import annotations

import json
import math
import unittest

try:
    import numpy as np

    from engine.coherent_bridge.apex_engine import ApexReference
    from engine.coherent_bridge.apex_resolved import ResolvedNativeSystem, resolved_matrices
    from engine.coherent_bridge.constitutive_memory import ConstitutiveMemorySystem
    from engine.coherent_bridge.constitutive_mixture import ConstitutiveCoherentMixture
    from engine.coherent_bridge.obelisk_system import ObeliskSystem, ProcessNoise
    from engine.coherent_bridge.smooth_profiles import smooth_ring
    from engine.learned_map.constitutive_trainer import (ConstitutivePortTrainer, ConstitutiveTrainerConfig,
                                                         multiscale_bulk_cells)
    from engine.learned_map.port_trainer import FixedNativeFieldBasis, PortStream
    HAVE = True
except ImportError:  # pragma: no cover
    HAVE = False

PROV = "test fixture: sensitivity value of theory/dynamics/apex-reference-extension.md §5"


def _cells():
    return smooth_ring(0.85, 0.6, 4) + smooth_ring(0.6, 0.3, 4, offset=0.4)


def _ref(alpha=-2.0, window=40, resolution=(3, 6)):
    return ApexReference(alpha, PROV, resolution=resolution, window=window)


def _memory(alpha=-2.0, coupling=1.0, port_basis="effect", window=40, **kw):
    return ConstitutiveMemorySystem("A", _cells(), [(0, 4)], k0=2.5, memory_coupling=coupling, port_basis=port_basis,
                                    roughness_scale="none", reference=_ref(alpha, window), **kw)


def _native_prep(s):
    return s.J @ ((np.eye(8)[0] + np.eye(8)[4]) * 1.2)


@unittest.skipUnless(HAVE, "NumPy and SciPy required")
class ApexEngineTests(unittest.TestCase):
    # ------------------------------------------------------------------ configuration and A's contract

    def test_legacy_configuration_is_explicit_and_unchanged(self):
        L = ObeliskSystem("A", _cells())
        self.assertEqual(L.dim, L.n_cells)
        self.assertEqual(L.telemetry.a_realization, "legacy_cell_span")
        self.assertIsNone(L.a_status()["reference_declared"])
        self.assertEqual(L.a_status()["installed_condition"], "friedrichs_cell_span_compression")
        self.assertTrue(L.construction_audit(require_apex=True)["missing"])  # an axiom label alone does not qualify
        self.assertTrue(np.allclose(L.Pi, L.P_c))

    def test_reference_declaration_is_validated(self):
        with self.assertRaises(ValueError):
            ApexReference(-2.0, "")              # provenance required
        with self.assertRaises(ValueError):
            ApexReference(float("nan"), PROV)
        with self.assertRaises(ValueError):
            ObeliskSystem("A", _cells(), reference=_ref())  # roughness_scale must be fixed units
        with self.assertRaises(TypeError):
            ObeliskSystem("A", _cells(), roughness_scale="none", reference={"apex_alpha": -2.0})
        self.assertTrue(ApexReference(math.inf, PROV).friedrichs)

    def test_principal_operator_negative_mode_and_damping_are_separate(self):
        s = _memory()
        ev = np.linalg.eigvalsh(s.L)
        self.assertLess(ev[0], 0.0)                          # H_A's negative mode is kept, not clipped
        U = s._U_act
        K = U.conj().T @ s.generator() @ U
        self.assertGreaterEqual(float(np.linalg.eigvalsh(0.5 * (K + K.conj().T)).min()), s.kappa_full - 1e-12)
        s2 = _memory(k_perp=0.3)
        self.assertAlmostEqual(s2.kappa_full, 0.3)
        K2 = s2._U_act.conj().T @ s2.generator() @ s2._U_act
        self.assertGreaterEqual(float(np.linalg.eigvalsh(0.5 * (K2 + K2.conj().T)).min()), 0.3 - 1e-12)

    def test_residual_needs_a_declared_physical_bound(self):
        s = ObeliskSystem("A", _cells(), roughness_scale="none", reference=_ref())
        V = 0.3 * sum(np.outer(s.native_port(j), s.native_port(j).conj()) for j in range(8))
        with self.assertRaises(ValueError):
            s.build_hamiltonian(residual=V)
        with self.assertRaises(ValueError):
            s.build_hamiltonian(residual=V, residual_bound=0.1)
        s.build_hamiltonian(residual=V, residual_bound=float(np.linalg.norm(V, 2)) + 1e-9)

    # ------------------------------------------------------------------ embedding, ledger, activation/write

    def test_lifted_effects_ledger_and_instruments(self):
        s = ObeliskSystem("A", _cells(), roughness_scale="none", reference=_ref())
        self.assertTrue(np.allclose(sum(s.effects), s.P_c))                 # Parseval effects sum to P_c
        self.assertTrue(np.allclose(s.J.T @ s.J, np.eye(8)))
        s.set_pure_state(s.native_port(0))
        s.evolve(0.1, gamma=0.5, process_noise=ProcessNoise.distributed(0.05))
        act = s.activation()
        self.assertGreater(act["non_cell_fraction"], 0.05)                  # the interior directions are exercised
        self.assertAlmostEqual(float(act["intensities"].sum()) + act["non_cell_intensity"], s.eta, places=12)
        self.assertAlmostEqual(act["non_cell_fraction"], act["non_cell_intensity"] / s.eta, places=12)
        with self.assertRaises(ValueError):
            s.observe(np.full(8, 0.5))                                       # the noncell response must be declared
        with self.assertRaises(ValueError):
            s.predict_categorical(np.ones((2, 8)) * 0.5)
        p = s.predict_categorical(np.ones((1, 8)), q_given_noncell=np.zeros(1))
        self.assertAlmostEqual(float(p[0]), 1.0 - act["non_cell_fraction"], places=10)
        fired = s.fire_cell(outcome="interior")            # the declared non-cell outcome
        self.assertTrue(fired["interior"])
        self.assertLess(float(np.real(np.trace(s.P_c @ s.R))), 1e-12)
        with self.assertRaises(ValueError):
            s.fire_cell(outcome=s.n_cells + 1)

    def test_memory_basis_default_is_effect_for_the_apex_configuration(self):
        s = ConstitutiveMemorySystem("A", _cells(), [(0, 4)], k0=2.5, roughness_scale="none", reference=_ref())
        self.assertEqual(s.port_basis, "effect")
        self.assertFalse(s.port_basis_declared)
        legacy = ConstitutiveMemorySystem("A", _cells(), [(0, 4)], k0=2.5)
        self.assertEqual(legacy.port_basis, "native")
        self.assertEqual(_memory(port_basis="native").port_basis, "native")   # an explicit choice is kept

    def test_effect_activity_is_activation_and_silence_holds(self):
        s = _memory(port_basis="effect")
        s.set_pure_state(_native_prep(s))
        s.evolve(0.05, H=s.L, gamma=0.5)
        a = s.activities()[0]
        I = s.activation()["intensities"]
        self.assertAlmostEqual(a[0], I[0], places=12)
        self.assertAlmostEqual(a[1], I[4], places=12)
        # A state with zero activity at endpoint e: interior-only plus cells orthogonal to u_e
        y = np.zeros(s.dim, complex)
        y[s.n_cells:] = 1.0
        s.set_pure_state(y)
        self.assertLess(abs(s.activities()[0][0]), 1e-24)
        self.assertLess(abs(s.force_decomposition()["field_induced"][0]), 1e-12)

    # ------------------------------------------------------------------ the resolved reference

    def test_engine_recovers_the_resolved_reference(self):
        """window=None: the engine path (Van Loan, native ports, lifted residual and noise) equals the standalone
        resolved reference (closed-form propagation) on the same declared reference."""
        cells = _cells()
        s = ObeliskSystem("A", cells, roughness_scale="none", reference=_ref(window=None))
        mats = resolved_matrices(cells, 3, 6)
        R = ResolvedNativeSystem(mats, -2.0)
        Vr, Dr = R.operator(range(8), 0.3), R.operator(range(8), 0.05)
        Ve = 0.3 * sum(np.outer(s.native_port(j), s.native_port(j).conj()) for j in range(8))
        H = s.build_hamiltonian(residual=Ve, residual_bound=10.0)
        s.set_pure_state(s.native_port(0))
        ref_states = R.propagate(0, 0.5, Vr, Dr, [0.2])
        s.evolve(0.2, H=H, gamma=0.5, process_noise=ProcessNoise.distributed(0.05))
        m_r, C_r = ref_states[0]
        for j in (3, 5):
            b_e, b_r = s.native_port(j), R.port(j)
            self.assertAlmostEqual(complex(np.vdot(b_e, s.mean)), complex(b_r @ m_r), places=8)
            self.assertAlmostEqual(float(np.real(np.vdot(b_e, s.C @ b_e))), float(np.real(b_r @ C_r @ b_r)), places=8)

    def test_window_reduction_error_is_measured(self):
        """The declared state reduction (window) against the full resolved space on the same observables."""
        out = {}
        for w in (None, 40, 80):
            s = ObeliskSystem("A", _cells(), roughness_scale="none", reference=_ref(window=w))
            s.set_pure_state(s.native_port(0))
            s.evolve(0.2, H=s.L, gamma=0.5, process_noise=ProcessNoise.distributed(0.05))
            out[w] = np.array([[complex(np.vdot(s.native_port(j), s.mean)).real,
                                complex(np.vdot(s.native_port(j), s.mean)).imag,
                                float(np.real(np.vdot(s.native_port(j), s.R @ s.native_port(j))))] for j in range(8)])
        e40 = float(np.abs(out[40] - out[None]).max())
        e80 = float(np.abs(out[80] - out[None]).max())
        # Measured on this fixture (full space 205): 0.053 at window 40, 1.2e-3 at 80, 3.4e-4 at 110.
        self.assertLess(e80, 5e-3)
        self.assertLess(e80, e40)

    # ------------------------------------------------------------------ central end-to-end check

    def test_native_preparation_memory_and_readout_depend_on_the_declared_A(self):
        """Ordinary native preparation -> A-dependent resolved evolution with active memory -> native readout.
        Two declared apex_alpha values, everything else identical: the reading and z differ; memory is active
        (z moves) and the interior directions carry intensity."""
        res = {}
        for alpha in (-2.0, 2.0):
            s = _memory(alpha)
            s.set_pure_state(_native_prep(s))
            H = s.L * 0.05
            for _ in range(10):
                s.step(0.05, H=H, process_noise=ProcessNoise.distributed(0.02))
            r = s.predict_port_reading(s.native_port(5), 0.0)
            res[alpha] = (s.z.copy(), r["y_pred"], s.activation()["non_cell_fraction"])
            self.assertGreater(abs(float(s.z[0]) + 1.0), 1e-3)           # memory moved from the -1 well
            self.assertGreater(res[alpha][2], 0.05)
        self.assertGreater(abs(res[-2.0][1] - res[2.0][1]), 1e-3)
        self.assertGreater(abs(float(res[-2.0][0][0] - res[2.0][0][0])), 1e-5)

    def test_mixture_consistency_K1_and_K2(self):
        pn = ProcessNoise.distributed(0.02)
        M = _memory()
        m0 = _native_prep(M)
        mix = ConstitutiveCoherentMixture(M, [1.0], [m0], [np.zeros((2 * M.dim, 2 * M.dim))])
        S = _memory()
        S.set_gaussian_state(m0, np.zeros((2 * S.dim, 2 * S.dim)))
        H = S.L * 0.05
        for _ in range(5):
            mix.step(0.05, H=H, process_noise=pn)
            S.step(0.05, H=H, process_noise=pn)
        self.assertLess(abs(float(mix.z[0] - S.z[0])), 1e-12)
        self.assertLess(float(np.abs(mix.aggregate_moments()["P_cl"] - S.P_cl).max()), 1e-12)
        mix2 = ConstitutiveCoherentMixture(_memory(), [0.4, 0.6], [m0, -0.5 * m0], [np.zeros((2 * M.dim,) * 2)] * 2)
        for _ in range(3):
            r = mix2.step(0.05, H=H, process_noise=pn)
        self.assertLess(r["R_consistency_error"], 1e-12)
        self.assertLess(r["cov_sync_error"], 1e-12)
        agg = mix2.aggregate_moments()
        self.assertEqual(agg["mean"].shape, (M.dim,))       # the full enriched aggregate moment drives z
        self.assertTrue(mix2.construction_audit(require_apex=True)["uses_apex_dynamics"])

    def test_complete_state_continuation(self):
        pn = ProcessNoise.distributed(0.02)
        A = _memory()
        A.set_pure_state(_native_prep(A))
        H = A.L * 0.05
        for _ in range(3):
            A.step(0.05, H=H, process_noise=pn)
        B = ConstitutiveMemorySystem.from_state_dict(json.loads(json.dumps(A.state_dict())))
        for _ in range(4):
            A.step(0.05, H=H, process_noise=pn)
            B.step(0.05, H=H, process_noise=pn)
        self.assertLess(float(np.abs(A.mean - B.mean).max()), 1e-12)
        self.assertLess(float(np.abs(A.P_cl - B.P_cl).max()), 1e-12)
        self.assertEqual(float(A.z[0]), float(B.z[0]))
        self.assertEqual(B.reference, A.reference)
        bad = A.state_dict()
        bad["construction"]["reference_fingerprint"] = "0" * 64
        with self.assertRaises(ValueError):
            ConstitutiveMemorySystem.from_state_dict(bad)

    def test_tap_and_checkpoint_retain_phase_invisible_to_configuration(self):
        system = ObeliskSystem("A", _cells(), roughness_scale="none", reference=_ref(),
                               excitation_capacity=1.0)
        u = system.native_port(0).real
        v = system.native_port(4).real
        v -= u * (u @ v)
        v /= np.linalg.norm(v)
        configurations, observations, returns = [], [], []
        for sign in (-1, 1):
            system.set_pure_state((u + sign * 1j * v) / math.sqrt(2))
            # A scalar Hamiltonian leaves the preparation intact and sets a
            # motion basis distinct from the default Apex generator.
            system.evolve(0.01, H=np.zeros_like(system.L))
            observation = system.passive_port_observe(u, y_obs=0.0, zeta=0.5)
            observations.append(observation["log_likelihood"])
            configurations.append(system.predict_cell_probabilities())
            resumed = ObeliskSystem.from_state_dict(json.loads(json.dumps(system.state_dict())))
            self.assertEqual(resumed.excitation_capacity, system.excitation_capacity)
            before = system.readout()
            restored = resumed.readout()
            self.assertEqual(before["D"]["value"], 0.0)
            self.assertEqual(restored["D"], before["D"])
            self.assertEqual(restored["L3_factors"]["motion"], 0.0)
            system.evolve(0.2)
            resumed.evolve(0.2)
            self.assertTrue(resumed.construction_audit(require_apex=True)["uses_apex_dynamics"])
            np.testing.assert_allclose(resumed.mean, system.mean, atol=1e-12, rtol=0)
            forecast = resumed.predict_cell_probabilities()
            np.testing.assert_allclose(forecast, system.predict_cell_probabilities(), atol=1e-12, rtol=0)
            returns.append(forecast)
        self.assertAlmostEqual(*observations, places=12)
        np.testing.assert_allclose(*configurations, atol=1e-12, rtol=0)
        self.assertGreater(float(np.max(np.abs(returns[0] - returns[1]))), 0.06)

    # ------------------------------------------------------------------ transfers and refinement

    def test_refinement_keeps_A_and_guards_the_relationship(self):
        s = _memory(port_basis="native")
        s.set_pure_state(_native_prep(s))
        s.evolve(0.05, H=s.L, gamma=0.5)
        new_cells = _cells() + smooth_ring(0.72, 0.45, 4, offset=0.2)
        t, info = s.refine_cells(new_cells)
        self.assertEqual(t.reference, s.reference)                  # A is fixed through the transfer
        self.assertGreater(info["retained_fraction"], 0.99)
        self.assertGreaterEqual(info["contraction_defect_min"], -1e-8)
        self.assertTrue(t.last_transfer_relationship["representation_only"])
        self.assertEqual(float(t.z[0]), float(s.z[0]))
        self.assertTrue(t.port_basis_declared)                      # a transfer keeps the declaration status
        u = _memory(port_basis=None)                                # undeclared apex memory resolves to "effect"
        tu, _ = u.refine_cells(new_cells, reattach_label="declared re-attachment: refined layout effects")
        self.assertEqual((tu.port_basis, tu.port_basis_declared), ("effect", False))
        e = _memory(port_basis="effect")
        with self.assertRaises(ValueError):                         # effect vectors change: refuse silently
            e.refine_cells(new_cells)
        t2, _ = e.refine_cells(new_cells, reattach_label="declared re-attachment: refined layout effects")
        self.assertTrue(t2.reattachments)
        other = ConstitutiveMemorySystem("A", new_cells, [(0, 4)], k0=2.5, port_basis="native",
                                         roughness_scale="none", reference=_ref(2.0))
        from engine.coherent_bridge.apex_engine import interior_transfer
        with self.assertRaises(ValueError):                         # no transfer between different declared A
            interior_transfer(s.apex, other.apex)

    # ------------------------------------------------------------------ trainer

    def test_trainer_gradient_replay_and_A_outside_theta(self):
        ref = ApexReference(-2.0, PROV, resolution=(2, 4), window=16)
        cells = multiscale_bulk_cells(6)
        sysb = ObeliskSystem("A", cells, cell_weights=[2 * math.pi / 6] * 6, orders=(14, 10, 24),
                             roughness_scale="none", reference=ref)
        basis = FixedNativeFieldBasis.from_system(sysb)
        cfg = ConstitutiveTrainerConfig(pairs=((0, 1), (2, 3)), poly_degree=1, learn_calibration=True,
                                        learn_z0=True, min_coverage=0.75, port_basis="effect")
        tr = ConstitutivePortTrainer(basis, n_ports=2, config=cfg,
                                     descriptor_features=np.array([[1.0, 0.0], [-0.5, 0.86]]), n_drive_ports=1)
        th0 = tr.init_theta([cells[0], cells[2]], initial_drive_cells=[cells[1]], c0=0.05, c1=0.2, omega=0.1,
                            kappa_slack=0.6, alpha=0.35, z0=(-0.8, -0.5), noise_rates=0.04, obs_vars=0.08,
                            drive_gains=(1.2,))
        rng = np.random.default_rng(7)
        controls = np.zeros((8, 1))
        controls[1, 0] = 2.0
        obs = rng.normal(scale=0.5, size=(8, 2))
        stream = PortStream(dts=np.full(8, 0.2), observations=obs)
        rep = tr.verify_against_engine(th0, stream, controls=controls)
        self.assertLess(rep["nll_diff"], 1e-10)
        self.assertLess(rep["z_diff"], 1e-12)
        self.assertEqual(rep["engine"].reference, ref)
        _, grad, _ = tr.nll_and_grad(th0, stream, controls=controls, compute_grad=True)
        eps = 1e-6
        fd = np.zeros_like(th0)
        for k in range(th0.size):
            tp, tm = th0.copy(), th0.copy()
            tp[k] += eps
            tm[k] -= eps
            fd[k] = (tr.nll_and_grad(tp, stream, controls=controls, compute_grad=False)[0]
                     - tr.nll_and_grad(tm, stream, controls=controls, compute_grad=False)[0]) / (2 * eps)
        self.assertLess(float(np.max(np.abs(grad - fd) / np.maximum(1.0, np.abs(grad)))), 5e-6)
        self.assertNotIn("apex_alpha", tr.unpack(th0))
        self.assertEqual(basis.system.reference, ref)              # learning never touched the declared A
        for row in tr.check_retention_equilibria(th0):
            self.assertEqual(row["status"], "certified")

    def test_trainer_learned_bulk_rebuilds_the_interior_for_the_same_A(self):
        ref = ApexReference(2.0, PROV, resolution=(2, 3), window=10)
        basis = FixedNativeFieldBasis.from_system(ObeliskSystem(
            "A", multiscale_bulk_cells(4), cell_weights=[math.pi / 2] * 4, orders=(12, 8, 20),
            roughness_scale="none", reference=ref))
        cfg = ConstitutiveTrainerConfig(pairs=((0, 2),), port_basis="effect", learn_bulk=True, min_coverage=0.5)
        tr = ConstitutivePortTrainer(basis, n_ports=1, config=cfg)
        th0 = tr.init_theta([basis.system.cells[1]], c0=0.05, c1=0.2, omega=0.0, kappa_slack=0.5, alpha=0.3,
                            z0=-0.6, noise_rates=0.05, obs_vars=0.1)
        stream = PortStream(dts=np.full(3, 0.2), observations=np.random.default_rng(3).normal(size=(3, 1)) * 0.4)
        p = tr.unpack(th0)
        self.assertEqual(p["geom"]["basis"].system.reference, ref)
        rep = tr.verify_against_engine(th0, stream)
        self.assertLess(rep["nll_diff"], 1e-10)


if __name__ == "__main__":
    unittest.main()
