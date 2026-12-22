"""Tests for the candidate constitutive-memory layer (N1, mediated-relations Part 3)."""
from __future__ import annotations

import math
import unittest

try:
    import numpy as np
    HAS_NUMPY = True
except ImportError:
    HAS_NUMPY = False

if HAS_NUMPY:
    from engine.coherent_bridge.constitutive_memory import (
        BARRIER_FORCE,
        ConstitutiveMemorySystem,
        closed_form_read,
        retention_floor,
        run_write_return_read,
    )
    from engine.coherent_bridge.l3_mpc import motion_factor
    from engine.coherent_bridge.obelisk_system import ProcessNoise, real_rep
    from engine.coherent_bridge.smooth_profiles import SmoothCell

ORDERS = (16, 12, 32)
K0 = 1.8


def _cells():
    # Two overlapping native ports (cells 0 and 1, gamma ~ 0.26) plus two other cells.
    return [
        SmoothCell(0.60, 0.30, 0.0),
        SmoothCell(0.60, 0.30, 0.9),
        SmoothCell(0.45, 0.15, 2.6),
        SmoothCell(0.80, 0.20, 4.2),
    ]


def _system(**kw):
    return ConstitutiveMemorySystem("Constitutive axiom A", _cells(), [(0, 1)], k0=K0, orders=ORDERS, **kw)


@unittest.skipUnless(HAS_NUMPY, "NumPy/SciPy required")
class ConstitutiveStructureTests(unittest.TestCase):
    def test_dynamism_tracks_constitutive_hamiltonian(self) -> None:
        for freeze in (False, True):
            with self.subTest(freeze=freeze):
                s = _system(excitation_capacity=1.0)
                s.set_pure_state(np.ones(s.dim), eta=1.0)
                h = np.diag(np.arange(s.dim))
                s.step(0.02, H=h, freeze=freeze)
                expected = motion_factor(s.rho, s.Pi @ h @ s.Pi)
                self.assertGreater(expected, 0.2)
                self.assertAlmostEqual(s.readout()["L3_factors"]["motion"], expected, places=12)
                s.step(0.0, H=h + 2e12 * np.eye(s.dim), freeze=freeze)
                self.assertAlmostEqual(s.readout()["L3_factors"]["motion"], expected, places=12)

                for no_h in (None, np.zeros_like(h)):
                    s.step(0.02, H=h, freeze=freeze)
                    s.step(0.02, H=no_h, freeze=freeze)
                    readout = s.readout()
                    self.assertEqual(readout["L3_factors"]["motion"], 0.0)
                    self.assertEqual(readout["D"]["value"], 0.0)

    def test_checkpoint_preserves_passive_motion_basis(self) -> None:
        s = _system(excitation_capacity=1.0)
        s.set_pure_state(np.ones(s.dim), eta=1.0)
        s.step(0.02, H=np.diag(np.arange(s.dim)))
        s.step(0.02, H=None)
        self.assertEqual(s.readout()["L3_factors"]["motion"], 0.0)
        saved = s.state_dict()
        resumed = type(s).from_state_dict(saved)
        self.assertEqual(resumed.excitation_capacity, s.excitation_capacity)
        after = resumed.readout()
        self.assertEqual(after["L3_factors"]["motion"], 0.0)
        self.assertEqual(after["D"], s.readout()["D"])
        self.assertEqual(after["D"]["value"], 0.0)
        np.testing.assert_allclose(resumed.mean, s.mean, atol=1e-12)
        old = dict(saved, construction=dict(saved["construction"]))
        del old["running_H"]
        del old["construction"]["excitation_capacity"]
        legacy = type(s).from_state_dict(old)
        self.assertIsNone(legacy.excitation_capacity)
        np.testing.assert_allclose(legacy.mean, s.mean, atol=1e-12)
        for malformed in ({"re": [[0.0]], "im": [[0.0]]}, dict(saved["running_H"], im=0.0)):
            with self.subTest(malformed=malformed):
                bad = dict(saved, running_H=malformed)
                with self.assertRaisesRegex(ValueError, "saved running_H"):
                    type(s).from_state_dict(bad)

    def test_potential_gradient_generator_and_stability(self) -> None:
        s = _system()
        n = s.n_cells
        self.assertGreater(s.kappa, 0.0)
        self.assertAlmostEqual(s.gammas[0], float(s.G[0, 1] / math.sqrt(s.G[0, 0] * s.G[1, 1])), places=12)
        rng = np.random.default_rng(1)
        s.set_gaussian_state(rng.normal(size=n) + 1j * rng.normal(size=n), 0.1 * np.eye(2 * n))
        for z in (-1.3, -0.4, 0.2, 1.1):
            s.z = np.array([z])
            K = s.generator()
            self.assertLess(float(np.linalg.norm(K - K.conj().T)), 1e-14)
            ev = np.linalg.eigvalsh(s.Pi @ K @ s.Pi + 10.0 * (np.eye(n) - s.Pi))
            self.assertGreaterEqual(float(ev.min()), s.kappa - 1e-12)  # K(z) >= kappa on supp(G)
            h = 1e-6
            s.z = np.array([z + h]); fp = s.potential()
            s.z = np.array([z - h]); fm = s.potential()
            force = s.constitutive_force(np.array([z]), s.R)[0]
            self.assertAlmostEqual(-(fp - fm) / (2.0 * h), force, places=6)  # z' = -dF/dz
        with self.assertRaises(ValueError):
            ConstitutiveMemorySystem("A", _cells(), [(0, 1)], k0=1.2, orders=ORDERS)

    def test_activity_silence_and_phase_sensitivity_of_the_write(self) -> None:
        s = _system()
        n = s.n_cells
        be, bf = s.ports[0]
        g = s.gammas[0]
        zero_p = np.zeros((2 * n, 2 * n))
        # Port f carries no activity: the coactivity write vanishes exactly (R-026 counterpart, derived)
        s.set_gaussian_state(1.3 * (be - g * bf), zero_p)
        self.assertLess(abs(float(np.real(np.vdot(bf, s.R @ bf)))), 1e-14)
        self.assertLess(abs(s.coactivity()[0]), 1e-14)
        self.assertAlmostEqual(s.constitutive_force(np.array([0.3]), s.R)[0], 0.3 - 0.027, places=12)
        # Quadrature offset q_f = i q_e: zero write; the global phase leaves the write unchanged
        coef = np.linalg.solve(np.array([[1.0, g], [g, 1.0]]), np.array([1.0, 1j]))
        s.set_gaussian_state(coef[0] * be + coef[1] * bf, zero_p)
        self.assertLess(abs(s.coactivity()[0]), 1e-14)
        coef = np.linalg.solve(np.array([[1.0, g], [g, 1.0]]), np.array([0.8, 0.5]))
        m0 = coef[0] * be + coef[1] * bf
        s.set_gaussian_state(m0, zero_p)
        c0 = s.coactivity()[0]
        self.assertAlmostEqual(c0, 0.4, places=12)
        s.set_gaussian_state(np.exp(0.7j) * m0, zero_p)
        self.assertAlmostEqual(s.coactivity()[0], c0, places=12)

    def test_dual_probe_identities_and_closed_form(self) -> None:
        s = _system()
        be, bf = s.ports[0]
        g = s.gammas[0]
        f = s.dual_probe(0, 0.5)
        self.assertAlmostEqual(complex(np.vdot(be, f)), 0.5, places=13)
        self.assertAlmostEqual(abs(complex(np.vdot(bf, f))), 0.0, places=13)
        self.assertAlmostEqual(float(np.real(np.vdot(f, f))), 0.25 / (1.0 - g * g), places=12)
        # Frozen z, H = 0: the engine reproduces Theorem S2's closed form (z set directly ONLY to test math)
        for z in (1.0, -1.0):
            t = _system(z0=z)
            t.set_gaussian_state(np.zeros(t.n_cells), np.zeros((2 * t.n_cells, 2 * t.n_cells)))
            shot = t.read_shot(0, 0.5, 0.7, zeta=0.2, dt=0.02, freeze=True)
            expect = closed_form_read(g, K0, math.tanh(z), 0.5, 0.7, 0.2)
            self.assertAlmostEqual(shot["y_pred"], expect, places=11)


@unittest.skipUnless(HAS_NUMPY, "NumPy/SciPy required")
class ConstitutiveDynamicsTests(unittest.TestCase):
    def test_combined_evolution_contracts_for_noncommuting_hamiltonian(self) -> None:
        s = _system()
        n = s.n_cells
        rng = np.random.default_rng(3)
        X = rng.normal(size=(n, n)) + 1j * rng.normal(size=(n, n))
        H = 2.0 * (X + X.conj().T)
        s.z = np.array([0.8])
        self.assertGreater(float(np.linalg.norm(H @ s.generator() - s.generator() @ H)), 0.1)
        Y = rng.normal(size=(2 * n, 2 * n))
        s.set_gaussian_state(2.0 * (rng.normal(size=n) + 1j * rng.normal(size=n)), 0.3 * (Y @ Y.T))
        tr0 = float(np.real(np.trace(s.R)))
        dt = 0.02
        for k in range(1, 151):
            s.step(dt, H=H)
            bound = tr0 * math.exp(-2.0 * s.kappa * k * dt)
            self.assertLessEqual(float(np.real(np.trace(s.R))), bound * (1.0 + 1e-9))
            self.assertGreaterEqual(float(np.linalg.eigvalsh(s.V_phys).min()), 0.5 - 1e-12)
            self.assertLess(s.current_pairing_leakage(), 1e-12)
        self.assertLess(abs(float(s.z[0])), 2.0)

    def test_potential_is_lyapunov_only_claimed_without_hamiltonian(self) -> None:
        s = _system()
        n = s.n_cells
        rng = np.random.default_rng(4)
        s.set_gaussian_state(1.5 * (rng.normal(size=n) + 1j * rng.normal(size=n)), np.zeros((2 * n, 2 * n)))
        s.z = np.array([-0.3])
        values = []
        for _ in range(300):
            s.step(0.01)
            values.append(s.potential())
        self.assertTrue(np.all(np.diff(values) <= 1e-9))

    def test_write_moves_z_only_through_the_gradient_law(self) -> None:
        a = 1.2
        self.assertGreater(1.0 * a * a / math.cosh(1.0) ** 2 - BARRIER_FORCE, 0.0)  # A3 threshold met
        written = _system()
        written.set_gaussian_state(np.zeros(written.n_cells), np.zeros((8, 8)))
        written.evolve_for(6.0, 0.02, clamp=np.array([[a, a]]))
        self.assertGreater(float(written.z[0]), 0.0)
        self.assertTrue(np.allclose(written.port_amplitudes(), [[a, a]], atol=1e-12))  # clamp held
        self.assertGreater(written.constitutive_steps, 0)
        short = _system()
        short.set_gaussian_state(np.zeros(short.n_cells), np.zeros((8, 8)))
        short.evolve_for(0.25, 0.02, clamp=np.array([[a, a]]))
        short.return_to_reference(np.zeros(4), np.zeros((8, 8)), wait=6.0, dt=0.02)
        self.assertLess(float(short.z[0]), -0.99)  # a short hold is not a write (threshold event)
        frozen = _system()
        frozen.set_gaussian_state(np.zeros(frozen.n_cells), np.zeros((8, 8)))
        frozen.evolve_for(6.0, 0.02, clamp=np.array([[a, a]]), freeze=True)
        self.assertEqual(float(frozen.z[0]), -1.0)
        # Reverse write: an anticorrelated clamp writes +1 -> -1
        written.return_to_reference(np.zeros(4), np.zeros((8, 8)), wait=6.0, dt=0.02)
        self.assertGreater(float(written.z[0]), 0.99)
        written.evolve_for(6.0, 0.02, clamp=np.array([[a, -a]]))
        written.return_to_reference(np.zeros(4), np.zeros((8, 8)), wait=6.0, dt=0.02)
        self.assertLess(float(written.z[0]), -0.99)

    def test_mean_only_reset_is_insufficient_when_the_field_is_uncertain(self) -> None:
        s = _system()
        n = s.n_cells
        P0 = real_rep(0.1 * np.eye(n))
        s.set_gaussian_state(np.zeros(n), P0)
        s.evolve_for(6.0, 0.02, clamp=np.array([[1.2, 1.2]]))
        err = s.return_to_reference(np.zeros(n), P0, wait=0.0, dt=0.02)
        self.assertLess(err["mean_error"], 1e-14)
        self.assertGreater(err["cov_error"], 0.01)  # the mean returned, the field did not
        # Passive waiting cannot restore P0 > 0 either: loss only shrinks the covariance toward 0
        err2 = s.return_to_reference(np.zeros(n), P0, wait=4.0, dt=0.02)
        self.assertGreater(err2["cov_error"], 0.01)
        self.assertLess(err2["fluctuation_trace"], err["fluctuation_trace"])

    def test_retention_floor_is_a_uniform_bound(self) -> None:
        self.assertIsNone(retention_floor(1.0, BARRIER_FORCE))
        z_lo = retention_floor(1.0, 0.27)
        self.assertAlmostEqual(z_lo - z_lo ** 3, 0.27, places=12)
        # Adversarial constant forcing -Fbar from z = 1 never pushes z below z_lo (scalar ODE check)
        z, dt = 1.0, 0.001
        for _ in range(50000):
            z += dt * (z - z ** 3 - 0.27)
            self.assertGreaterEqual(z, z_lo - 1e-9)


@unittest.skipUnless(HAS_NUMPY, "NumPy/SciPy required")
class WriteReturnReadSequenceTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls) -> None:
        cls.rep = run_write_return_read(_cells(), (0, 1), k0=K0, n_shots=40, orders=ORDERS, monte_carlo=20000)

    def test_configuration_returns_with_its_uncertainty(self) -> None:
        r = self.rep
        for arm in ("written", "reference", "control", "control_ref"):
            self.assertLess(r["return_error_after_write"][arm]["total"], 1e-14)
            self.assertEqual(r["return_error_after_write"][arm]["cov_error"], 0.0)
            self.assertLess(r["max_return_error_during_reads"][arm], 1e-14)
        self.assertGreater(r["z_after_write"]["written"], 1.0)
        self.assertAlmostEqual(r["z_at_read_start"]["written"], 1.0, delta=1e-3)
        self.assertEqual(r["z_at_read_start"]["reference"], -1.0)
        self.assertTrue(r["potential_monotone_during_settle"])

    def test_common_probe_separates_and_controls_do_not(self) -> None:
        r = self.rep
        self.assertGreater(r["per_shot_mean"]["written_first"], 0.0)
        self.assertLess(r["per_shot_mean"]["reference_first"], 0.0)
        self.assertGreater(r["per_shot_separation_first"], 0.15)
        self.assertEqual(r["control_contrast_max"], 0.0)  # frozen coupling + full return: no contrast
        # A retained field offset (no return) does produce a contrast, and its return check fails
        self.assertGreater(r["artifact_contrast_first"], 0.05)
        self.assertGreater(r["artifact_return_error"]["mean_error"], 0.1)
        self.assertLess(r["residual_field_bound"], 1e-14)
        # Engine vs mathematical prediction: the frozen arm matches S2 exactly; the live arm is close
        self.assertAlmostEqual(r["per_shot_mean"]["control_first"],
                               r["prediction_frozen_closed_form"]["reference"], places=11)
        self.assertAlmostEqual(r["per_shot_mean"]["written_first"],
                               r["prediction_frozen_closed_form"]["written"], delta=1e-3)

    def test_stored_distinction_survives_the_read_budget(self) -> None:
        r = self.rep
        z_lo = r["retention_floor_prediction"]
        self.assertIsNotNone(z_lo)
        self.assertGreaterEqual(r["z_written_min_during_reads"], z_lo)
        self.assertGreater(r["z_written_min_during_reads"], 0.99)
        self.assertLess(r["z_reference_max_during_reads"], -0.99)
        self.assertAlmostEqual(r["per_shot_separation_last"], r["per_shot_separation_first"], delta=1e-3)
        self.assertAlmostEqual(r["total_probe_energy"], 40 * r["probe_energy_per_shot"], places=10)
        self.assertLess(abs(r["monte_carlo_sequence_error"] - r["engine_gaussian_sequence_error"]), 0.01)
        # The closed-form prediction (frozen z, H = 0) and the engine-derived error agree closely
        self.assertIsNotNone(r["closed_form_sequence_error"])
        self.assertLess(abs(r["closed_form_sequence_error"] - r["engine_gaussian_sequence_error"]), 0.01)
        self.assertGreater(r["total_drive_energy_written"], r["total_probe_energy"])

    def test_sequence_with_noncommuting_bridge_hamiltonian(self) -> None:
        r = run_write_return_read(_cells(), (0, 1), k0=K0, n_shots=8, orders=ORDERS, hamiltonian_scale=0.5,
                                  monte_carlo=1000)
        self.assertIsNone(r["potential_monotone_during_settle"])  # Lyapunov claim not used with H != 0
        self.assertIsNone(r["closed_form_sequence_error"])  # no closed form with H != 0
        self.assertEqual(r["control_contrast_max"], 0.0)
        self.assertGreater(r["per_shot_separation_first"], 0.15)
        self.assertLess(r["max_return_error_during_reads"]["written"], 1e-14)
        self.assertGreater(r["z_written_min_during_reads"], 0.99)


@unittest.skipUnless(HAS_NUMPY, "NumPy/SciPy required")
class ConstitutiveTransferAndValidationTests(unittest.TestCase):
    def _written(self):
        s = _system()
        s.set_gaussian_state(np.zeros(4), np.zeros((8, 8)))
        s.evolve_for(3.0, 0.02, clamp=np.array([[1.2, 1.2]], dtype=complex))
        return s

    def test_refine_and_adapt_carry_the_written_relationship(self) -> None:
        s = self._written()
        self.assertGreater(float(s.z[0]), 0.0)  # written
        z_written = s.z.copy()
        refined, info = s.refine_cells(_cells() + [SmoothCell(0.70, 0.10, 1.7)],
                                       new_weights=[1.0] * 5)
        self.assertIsInstance(refined, ConstitutiveMemorySystem)
        self.assertTrue(np.array_equal(refined.z, z_written))
        self.assertEqual([(p.e, p.f) for p in refined.pairs], [(0, 1)])
        self.assertAlmostEqual(float(refined.gammas[0]), float(s.gammas[0]), places=10)
        self.assertEqual(refined.k0, s.k0)
        self.assertEqual(refined.telemetry.adaptations, 1)
        adapted, _ = s.adapt()
        self.assertIsInstance(adapted, ConstitutiveMemorySystem)
        self.assertTrue(np.array_equal(adapted.z, z_written))
        # the carried relationship still changes the response: same probe, written vs fresh
        fresh = _system()
        for sys_ in (adapted, fresh):
            sys_.set_gaussian_state(np.zeros(4), np.zeros((8, 8)))
        y_w = adapted.read_shot(0, 0.5, 0.7, 0.2, 0.02, freeze=True)["y_pred"]
        y_r = fresh.read_shot(0, 0.5, 0.7, 0.2, 0.02, freeze=True)["y_pred"]
        self.assertGreater(abs(y_w - y_r), 1e-3)

    def test_pairs_follow_places_not_indices(self) -> None:
        s = self._written()
        reordered = [_cells()[k] for k in (3, 1, 2, 0)]
        target, _ = s.refine_cells(reordered, new_weights=[1.0] * 4)
        self.assertEqual([(p.e, p.f) for p in target.pairs], [(3, 1)])
        with self.assertRaisesRegex(ValueError, "pair_map"):  # a duplicated place is ambiguous
            s.refine_cells(_cells() + [_cells()[0]], new_weights=[1.0] * 5)
        with self.assertRaisesRegex(ValueError, "pair_map"):  # a missing place cannot carry the memory
            s.refine_cells(_cells()[1:], new_weights=[1.0] * 3)
        dup, _ = s.refine_cells(_cells() + [_cells()[0]], new_weights=[1.0] * 5, pair_map=[(4, 1)])
        self.assertEqual([(p.e, p.f) for p in dup.pairs], [(4, 1)])
        self.assertTrue(np.array_equal(dup.z, s.z))

    def test_stability_bound_uses_the_coupling_magnitude(self) -> None:
        with self.assertRaises(ValueError):
            _system(alpha=-5.0)  # |g| <= |alpha|: a negative alpha must not pass the bound
        self.assertIsNone(retention_floor(-1.0, 10.0))

    def test_shared_port_clamp(self) -> None:
        s = ConstitutiveMemorySystem("A", _cells(), [(0, 1), (1, 2)], k0=6.0, orders=ORDERS)
        s.set_gaussian_state(np.zeros(4), np.zeros((8, 8)))
        f = s.clamp_correction(np.array([[1.0, 0.5], [0.5, -0.3]], dtype=complex))
        s.drive(f)
        amps = s.port_amplitudes()
        self.assertLess(float(np.max(np.abs(amps - np.array([[1.0, 0.5], [0.5, -0.3]])))), 1e-10)
        with self.assertRaisesRegex(ValueError, "conflicting"):
            s.clamp_correction(np.array([[1.0, 0.5], [0.7, -0.3]], dtype=complex))

    def test_drive_impulse_is_step_size_consistent(self) -> None:
        totals = {}
        for dt in (0.02, 0.01):
            s = _system()
            s.set_gaussian_state(np.zeros(4), np.zeros((8, 8)))
            s.evolve_for(1.0, dt, clamp=np.array([[1.0, 1.0]], dtype=complex))
            totals[dt] = (s.drive_impulse, s.drive_energy)
        self.assertLess(abs(totals[0.01][0] - totals[0.02][0]) / totals[0.02][0], 0.05)
        self.assertLess(totals[0.01][1], totals[0.02][1])  # sum ||f||^2 shrinks with dt

    def test_shared_process_noise_uses_constitutive_loss_K(self) -> None:
        # With process noise and freeze=True, steady P_cl must match Lyapunov under K(z) + iH (not gamma*I).
        s = _system(z0=0.8)
        H = s.build_hamiltonian(poly_coeffs=(0.0, 0.3), residual_mode="antisymmetric")
        pn = ProcessNoise.distributed(0.06)
        P_expected = s.stationary_covariance(H, process_noise=pn, K_loss=s.generator())
        s.set_gaussian_state(np.zeros(4), np.zeros((8, 8)))
        s.evolve_for(8.0, 0.05, H=H, freeze=True, process_noise=pn)
        self.assertLess(float(np.linalg.norm(s.P_cl - P_expected)), 1e-6)
        self.assertGreaterEqual(float(np.linalg.eigvalsh(s.V_phys).min()), 0.5 - 1e-12)

    def test_r_bg_none_and_zero_preserve_original_and_match_potential_gradient(self) -> None:
        s_none = _system(z0=-0.4)
        s_zero = ConstitutiveMemorySystem(
            "A", _cells(), [(0, 1)], k0=K0, alpha=1.0, z0=-0.4, R_bg=np.zeros((4, 4)), orders=ORDERS
        )
        s_none.drive(s_none.dual_probe(0, 0.9))
        s_zero.drive(s_zero.dual_probe(0, 0.9))
        self.assertLess(float(np.linalg.norm(s_none.constitutive_force(s_none.z, s_none.R) - s_zero.constitutive_force(s_zero.z, s_zero.R))), 1e-13)
        self.assertAlmostEqual(s_none.potential(), s_zero.potential(), places=13)

        # With nonzero R_bg, -dF_ref/dz matches constitutive_force(z, R) exactly.
        rng = np.random.default_rng(7)
        B = rng.normal(size=(4, 4))
        R_bg = B @ B.T * 0.15
        s_bg = ConstitutiveMemorySystem(
            "A", _cells(), [(0, 1)], k0=K0, alpha=1.0, z0=-0.35, R_bg=R_bg, orders=ORDERS
        )
        s_bg.drive(s_bg.dual_probe(0, 0.8))
        eps_z = 1e-6
        z_base = s_bg.z.copy()
        s_bg.z = z_base + eps_z
        f_plus = s_bg.potential()
        s_bg.z = z_base - eps_z
        f_minus = s_bg.potential()
        s_bg.z = z_base
        num_force = -(f_plus - f_minus) / (2.0 * eps_z)
        ana_force = float(s_bg.constitutive_force(s_bg.z, s_bg.R)[0])
        self.assertAlmostEqual(ana_force, num_force, places=8)

        # R_bg must NOT alter physical state R, activations, or classical/passive port readouts.
        s_bg2 = ConstitutiveMemorySystem(
            "A", _cells(), [(0, 1)], k0=K0, alpha=1.0, z0=-0.4, R_bg=R_bg, orders=ORDERS
        )
        s_bg2.drive(s_bg2.dual_probe(0, 0.9))
        self.assertLess(float(np.linalg.norm(s_bg2.R - s_none.R)), 1e-13)
        self.assertLess(
            float(np.linalg.norm(s_bg2.activation()["intensities"] - s_none.activation()["intensities"])),
            1e-13,
        )
        self.assertAlmostEqual(s_bg2.port_intensity(s_bg2.native_port(0)), s_none.port_intensity(s_none.native_port(0)), places=13)
        self.assertAlmostEqual(
            s_bg2.predict_classical_port_reading(s_bg2.native_port(0), obs_var=0.1)["y_pred"],
            s_none.predict_classical_port_reading(s_none.native_port(0), obs_var=0.1)["y_pred"],
            places=13,
        )

    def test_r_bg_cancels_steady_noise_bias_while_retaining_genuine_coactivation(self) -> None:
        pn = ProcessNoise.distributed(1.5)
        H = _system().build_hamiltonian(poly_coeffs=(0.0, 0.25), residual_mode="antisymmetric")
        # Compute stationary covariance at z0 = -1.0 (resting well).
        s_probe = _system(z0=-1.0)
        P_bg = s_probe.stationary_covariance(H, process_noise=pn, K_loss=s_probe.generator())
        s_probe.set_gaussian_state(np.zeros(4), P_bg)
        R_bg = s_probe.R.copy()

        # Without R_bg, steady covariance drives z away from -1.0 even at m = 0.
        s_total = _system(z0=-1.0)
        s_total.set_gaussian_state(np.zeros(4), P_bg)
        s_total.evolve_for(2.0, 0.05, H=H, process_noise=pn)
        self.assertGreater(float(s_total.z[0]) - (-1.0), 5e-3)

        # With R_bg = R_inf, excess coactivity at baseline is ~0, so z stays at the -1.0 well.
        s_excess = ConstitutiveMemorySystem(
            "A", _cells(), [(0, 1)], k0=K0, alpha=1.0, z0=-1.0, R_bg=R_bg, orders=ORDERS
        )
        s_excess.set_gaussian_state(np.zeros(4), P_bg)
        s_excess.evolve_for(2.0, 0.05, H=H, process_noise=pn)
        self.assertLess(abs(float(s_excess.z[0]) - (-1.0)), 1e-11)

        # Genuine additional coactivation still writes z > 0 and retains it afterward.
        s_excess.evolve_for(5.0, 0.05, H=H, clamp=np.array([[1.5, 1.5]], dtype=complex), process_noise=pn)
        self.assertGreater(float(s_excess.z[0]), 0.3)
        s_excess.return_to_reference(np.zeros(4), P_bg, wait=4.0, dt=0.05, H=H, process_noise=pn)
        self.assertGreater(float(s_excess.z[0]), 0.5)

        # Transfer preserves R_bg
        reordered = [_cells()[k] for k in (3, 1, 2, 0)]
        transferred, _ = s_excess.refine_cells(reordered, new_weights=[1.0] * 4)
        self.assertIsNotNone(transferred.R_bg)


@unittest.skipUnless(HAS_NUMPY, "NumPy/SciPy required")
class EvolveForDurationTests(unittest.TestCase):
    def _elapsed(self, duration, dt):
        s = _system()
        s.set_gaussian_state(np.array([1.0, 0.5, 0.2, 0.1], dtype=complex), 0.1 * np.eye(8))
        dts = []
        orig = s.step
        s.step = lambda d, **kw: (dts.append(d), orig(d, **kw))[1]
        s.evolve_for(duration, dt)
        return sum(dts), dts

    def test_elapsed_time_equals_duration(self) -> None:
        for duration, dt in ((0.25, 0.1), (0.7, 0.02), (1.0, 0.3), (0.05, 0.1), (6.0, 0.02), (3.0, 0.05)):
            total, dts = self._elapsed(duration, dt)
            self.assertAlmostEqual(total, duration, places=12, msg=str((duration, dt)))
            self.assertTrue(all(0.0 < d <= dt * (1 + 1e-12) for d in dts))
        total, dts = self._elapsed(6.0, 0.02)
        self.assertEqual(len(dts), 300)  # exact multiples keep the historical step count and size

    def test_zero_duration_does_nothing_and_bad_arguments_raise(self) -> None:
        s = _system()
        s.set_gaussian_state(np.array([1.0, 0.5, 0.2, 0.1], dtype=complex), 0.1 * np.eye(8))
        m, P, z, steps, drive = s.mean.copy(), s.P_cl.copy(), s.z.copy(), s.constitutive_steps, s.drive_energy
        s.evolve_for(0.0, 0.1, clamp=np.array([[2.0, 2.0]], dtype=complex))
        self.assertTrue(np.array_equal(m, s.mean) and np.array_equal(P, s.P_cl) and np.array_equal(z, s.z))
        self.assertEqual((steps, drive), (s.constitutive_steps, s.drive_energy))
        for dur, dt in ((-1.0, 0.1), (float("nan"), 0.1), (float("inf"), 0.1), (1.0, 0.0), (1.0, -0.1),
                        (1.0, float("nan")), (1.0, float("inf"))):
            with self.assertRaises(ValueError, msg=str((dur, dt))):
                s.evolve_for(dur, dt)
        self.assertTrue(np.array_equal(m, s.mean) and np.array_equal(z, s.z))


if __name__ == "__main__":
    unittest.main()
