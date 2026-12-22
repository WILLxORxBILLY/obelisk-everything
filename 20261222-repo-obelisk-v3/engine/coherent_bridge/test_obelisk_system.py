"""Unit tests for the unified ObeliskSystem engine class."""
from __future__ import annotations

import math
import unittest

try:
    import numpy as np
    HAS_NUMPY = True
except ImportError:
    HAS_NUMPY = False

if HAS_NUMPY:
    from engine.coherent_bridge.obelisk_system import ObeliskSystem, ProcessNoise, real_rep
    from engine.coherent_bridge.smooth_profiles import SmoothCell


@unittest.skipUnless(HAS_NUMPY, "NumPy/SciPy required for ObeliskSystem tests")
class ObeliskSystemTests(unittest.TestCase):
    def _sample_cells(self):
        # Includes wide-span near-apex cells (D_v > 2 D_r) AND a coalesced d=0 cell
        return [
            SmoothCell(a=0.90, b=0.20, theta=0.0),             # wide-span (Delta_s = log 8)
            SmoothCell(a=0.88, b=0.25, theta=math.pi / 2.0),   # wide-span
            SmoothCell(a=0.68, b=0.30, theta=math.pi),         # mid-span
            SmoothCell(a=0.45, b=0.15, theta=3.0 * math.pi / 2.0),  # lower cell
            SmoothCell(a=0.55, b=0.25, theta=0.7),             # starts unactivated (zero share of the state)
            SmoothCell(a=0.50, b=0.50, theta=1.2),             # coalesced d=0 (R-008 silent)
        ]

    def test_requires_nonempty_axiom(self) -> None:
        with self.assertRaises(ValueError):
            ObeliskSystem(axiom="   ", cells=[SmoothCell(0.6, 0.2, 0.0)], orders=(16, 12, 24))

    def test_full_construction_invariants_gate_evolution_and_interior_query(self) -> None:
        cells = self._sample_cells()
        sys = ObeliskSystem(
            axiom="Test operative axiom A",
            cells=cells,
            orders=(18, 14, 32),
        )

        # No caller-supplied activation gate exists (R-037)
        with self.assertRaises(TypeError):
            ObeliskSystem(axiom="A", cells=cells, orders=(18, 14, 32), alpha=[1.0] * 6)

        # Wide-span cells built; only the coalesced d=0 cell is structurally silent: rank 5
        self.assertGreaterEqual(sys.telemetry.wide_span_cells, 2)
        self.assertEqual(sys.rank, 5)
        self.assertEqual(sys.structural_mask[5], 0.0)

        # Before propagation/query/update/activation read, construction_audit must flag missing pieces
        pre_audit = sys.construction_audit()
        self.assertFalse(pre_audit["valid_obelisk_run"])
        self.assertEqual(len(pre_audit["missing"]), 5)

        # Set a complex pure state with eta = 2.5 that gives cell 4 no share of the state
        a0 = np.array([1.0 + 0.5j, -0.4 + 0.8j, 0.6 - 0.3j, 0.2 + 0.9j, 0.0, 9.0])
        sys.set_pure_state(a0, eta=2.5)
        self.assertAlmostEqual(abs(sys.amplitude[5]), 0.0, places=13)  # structural silence
        act0 = sys.activation()
        self.assertFalse(act0["active"][4])
        self.assertTrue(np.all(act0["active"][:4]))
        self.assertAlmostEqual(float(np.sum(act0["intensities"])), 2.5, places=12)

        # Balanced eta/2 trace split (TransportAndInstruments.lean)
        ro0 = sys.readout()
        self.assertAlmostEqual(ro0["pairing"]["interior_trace"], 1.25, places=12)
        self.assertAlmostEqual(ro0["pairing"]["exterior_trace"], 1.25, places=12)
        # Invariant: Omega = W rho W^H lies in the code, so leakage is identically 0.
        self.assertLess(ro0["pairing"]["leakage"], 1e-13, "roundoff of the pairing invariant")
        self.assertAlmostEqual(float(np.sum(ro0["activity"]["cell_probabilities"])), 1.0, places=12)
        self.assertAlmostEqual(ro0["activity"]["cell_probabilities"][4], 0.0, places=13)
        self.assertNotIn(4, list(ro0["activity"]["active_cells"]))
        self.assertAlmostEqual(ro0["activity"]["cell_probabilities"][5], 0.0, places=13)

        # Invariant of joint_generator, not an independent test of the identity:
        # the legacy block formula is built so that K_H W = W H, and the apex path
        # returns W H W^H. The bound is the roundoff of that definition.
        rng = np.random.default_rng(123)
        E_res = 0.05 * rng.normal(size=(sys.n_cells, sys.n_cells))
        H = sys.build_hamiltonian(poly_coeffs=(0.2, 1.0, 0.1), residual=E_res)
        K_H = sys.joint_generator(H)
        intertwine_err = float(np.linalg.norm(K_H @ sys.W - sys.W @ H))
        self.assertLess(intertwine_err, 1e-12, "roundoff of the K_H W = W H invariant")

        # An unactivated cell's reading writes nothing (R-026): cell 4 is returned as silent
        upd0 = sys.reciprocal_update(obs_indices=[0, 4], y_obs=[0.3, 5.0], eta_step=0.6, r_obs=0.05)
        self.assertEqual(list(upd0["silent"]), [4])
        self.assertEqual(list(upd0["written"]), [0])
        self.assertGreaterEqual(sys.telemetry.silent_writes_blocked, 1)

        # Coherent evolution preserves pairing and eta (gamma=0) and moves amplitude INTO cell 4:
        # the dynamics, not the caller, activate it (R-037)
        eta_pre = sys.eta
        sys.evolve(u=0.7, H=H, gamma=0.0)
        self.assertAlmostEqual(sys.eta, eta_pre, places=12)
        self.assertLess(sys.current_pairing_leakage(), 1e-12)
        self.assertTrue(sys.activation()["active"][4])
        eta_before = sys.eta

        # Reciprocal observer update preserves imaginary part identically (R2); cell 4 now writes
        imag_before = np.imag(sys.amplitude).copy()
        upd = sys.reciprocal_update(obs_indices=[0, 2, 4], y_obs=[0.4, -0.2, 0.1], eta_step=0.6, r_obs=0.05)
        self.assertEqual(upd["residual"].shape, (3,))
        self.assertEqual(len(upd["silent"]), 0)
        self.assertTrue(np.allclose(np.imag(sys.amplitude), imag_before, atol=1e-12))
        self.assertGreater(eta_before, 0.0)

        # Query 3D interior field AND exterior cell sites
        q_res = sys.query_interior_field(sys.points)
        integrated_intensity = float(np.dot(sys.weights, q_res["intensity"]))
        self.assertAlmostEqual(integrated_intensity, sys.eta, places=10)
        self.assertIsNotNone(q_res["amplitude"])

        ext = sys.query_exterior_cells()
        self.assertEqual(ext["sites_ab_theta"].shape, (6, 3))
        self.assertAlmostEqual(float(np.sum(ext["cell_intensities"])), sys.eta, places=12)

        # Check candidate vs canon labeling and validity in readout
        ro_final = sys.readout()
        self.assertEqual(ro_final["status"], "candidate-dynamics-over-canon-geometry")
        # Every run supplies A and has a fixed apex condition (here the legacy alpha = inf): L1 = 1 (R-040).
        # L2 and L3 have no chosen forms yet, so they carry no value.
        self.assertEqual(ro_final["validity"], "Valid")
        self.assertEqual(ro_final["L1"]["value"], 1)
        self.assertIsNone(ro_final["L2"]["value"])
        self.assertIsNone(ro_final["L3"]["value"])

        # After propagation + reciprocal update + interior & exterior queries, audit MUST PASS!
        # These cells are hand-laid, so they are declared: requiring learned placement must fail on that alone.
        declared = sys.construction_audit(require_learned_placement=True)
        self.assertFalse(declared["valid_obelisk_run"])
        self.assertEqual(declared["placement_source"], "declared")
        self.assertEqual(len(declared["missing"]), 1, msg=str(declared["missing"]))
        self.assertIn("placement_source='declared'", declared["missing"][0])
        post_audit = sys.construction_audit()
        self.assertTrue(post_audit["valid_obelisk_run"], msg=f"Missing: {post_audit['missing']}")
        self.assertGreater(post_audit["max_phase_imag_norm"], 0.1)

    def test_instrument_update_and_cross_overlap_adaptation(self) -> None:
        cells = self._sample_cells()[:4]
        sys = ObeliskSystem(axiom="Instrument & adaptation axiom A", cells=cells, orders=(18, 14, 32))
        sys.set_pure_state(np.array([1.0 + 0.3j, 0.5 - 0.7j, -0.4 + 0.6j, 0.2 + 0.1j]), eta=1.8)

        # Build a valid 2-branch Parseval instrument from the cell effects:
        # Branch 0 = {sqrt(E_0), sqrt(E_1)}, Branch 1 = {sqrt(E_2), sqrt(E_3)}
        def _psd_sqrt(mat):
            ev, vc = np.linalg.eigh(0.5 * (mat + mat.conj().T))
            ev = np.clip(ev, 0.0, None)
            return (vc * np.sqrt(ev)) @ vc.conj().T

        b0 = [_psd_sqrt(sys.effects[0]), _psd_sqrt(sys.effects[1])]
        b1 = [_psd_sqrt(sys.effects[2]), _psd_sqrt(sys.effects[3])]
        res = sys.apply_instrument(b0, all_branches_to_validate=[b0, b1])
        self.assertFalse(res["model_mismatch"])
        self.assertGreater(res["prob"], 0.0)
        self.assertLess(res["pairing_leakage"], 1e-12)

        # Self-adaptation retains 100% of state weight
        same_sys, same_info = sys.adapt()
        self.assertAlmostEqual(same_info["retained_weight"], 1.0, places=11)
        self.assertLess(same_info["lost_weight"], 1e-11)
        self.assertLess(same_info["new_pairing_leakage"], 1e-12)

        # Adapting profile width transfers state cleanly and logs explicit loss
        wider_cells = [
            SmoothCell(a=c.a, b=c.b, theta=c.theta, inward_floor=0.16) for c in cells
        ]
        new_sys, info = sys.adapt(new_cells=wider_cells)
        self.assertAlmostEqual(info["retained_weight"] + info["lost_weight"], 1.0, places=12)
        self.assertGreater(info["retained_weight"], 0.90)
        self.assertLess(info["new_pairing_leakage"], 1e-12)
        self.assertEqual(new_sys.telemetry.adaptations, 1)


    def test_born_rule_cell_firing_and_observation(self) -> None:
        cells = self._sample_cells()[:4]
        sys = ObeliskSystem(axiom="Firing axiom A", cells=cells, orders=(18, 14, 32))
        a = np.array([1.0 + 0.2j, 0.6 - 0.4j, 0.3 + 0.3j, 0.1j])
        sys.set_pure_state(a, eta=3.0)
        p = sys.activation()["probabilities"]

        # Born-rule firing frequencies match p_i = Tr(rho E_i)
        rng = np.random.default_rng(7)
        counts = np.zeros(4)
        for _ in range(4000):
            twin = ObeliskSystem.__new__(ObeliskSystem)
            twin.__dict__.update(sys.__dict__)
            twin.rho = sys.rho.copy()
            twin.telemetry = type(sys.telemetry)()
            counts[twin.fire_cell(rng=rng)["fired"]] += 1
        self.assertLess(float(np.max(np.abs(counts / 4000.0 - p))), 0.03)

        # Firing a recorded outcome conditions the state onto that cell; eta and pairing kept
        res = sys.fire_cell(outcome=2)
        self.assertAlmostEqual(res["prob"], p[2], places=12)
        post = sys.activation()
        self.assertAlmostEqual(post["probabilities"][2], 1.0, places=10)
        self.assertAlmostEqual(sys.eta, 3.0, places=12)
        self.assertLess(sys.current_pairing_leakage(), 1e-12)

        # Observation with likelihoods: p(y) = sum_i q_i p_i, posterior read from the state
        sys.set_pure_state(a, eta=3.0)
        q = np.array([0.9, 0.1, 0.5, 0.0])
        obs = sys.observe(q)
        self.assertAlmostEqual(obs["prob"], float(q @ p), places=12)
        post_p = obs["posterior"]["probabilities"]
        self.assertAlmostEqual(float(post_p.sum()), 1.0, places=12)
        self.assertAlmostEqual(post_p[3], 0.0, places=12)
        self.assertGreater(sys.telemetry.cell_firings, 0)


@unittest.skipUnless(HAS_NUMPY, "NumPy/SciPy required for ObeliskSystem tests")
class CoherentMixtureFieldTests(unittest.TestCase):
    """Gaussian coherent-mixture state (m, P_cl), passive ports, coherent writes, sqrt(w_j) weights.

    See theory/dynamics/coherent-mixture-field-architecture.md.
    """

    ORDERS = (16, 12, 32)

    def _cells(self):
        return [
            SmoothCell(a=0.90, b=0.20, theta=0.0),
            SmoothCell(a=0.88, b=0.25, theta=math.pi / 2.0),
            SmoothCell(a=0.68, b=0.30, theta=math.pi),
            SmoothCell(a=0.45, b=0.15, theta=3.0 * math.pi / 2.0),
        ]

    def _system(self):
        return ObeliskSystem(axiom="Coherent mixture axiom A", cells=self._cells(), orders=self.ORDERS)

    @staticmethod
    def _real_rep(mat):
        mr, mi = np.real(mat), np.imag(mat)
        return np.block([[mr, -mi], [mi, mr]])

    def test_vphys_stays_above_vacuum_after_repeated_observations_and_evolutions(self) -> None:
        sys = self._system()
        n = sys.n_cells
        m0 = np.array([0.8 + 0.3j, -0.5 + 0.4j, 0.2 - 0.6j, 0.4 + 0.1j])
        sys.set_gaussian_state(m0, 0.3 * np.eye(2 * n))
        H = sys.build_hamiltonian(poly_coeffs=(0.1, 1.0))
        trace0 = float(np.trace(sys.P_cl))
        rng = np.random.default_rng(2031)
        for step in range(30):
            sys.evolve(u=0.3, H=H, gamma=0.02)
            port = sys.native_port(step % n) if step % 2 else sys.cell_port(step % n)
            sys.passive_port_observe(port, y_obs=float(rng.normal()), zeta=0.2 + 0.6 * rng.random(),
                                     obs_var=0.05, phase=float(rng.uniform(0.0, 2.0 * math.pi)))
            self.assertGreaterEqual(float(np.linalg.eigvalsh(sys.V_phys).min()), 0.5 - 1e-12)
            self.assertGreaterEqual(float(np.linalg.eigvalsh(sys.P_cl).min()), -1e-12)
            self.assertLess(sys.current_pairing_leakage(), 1e-12)
        # Learning happened (classical uncertainty fell) while the vacuum floor stayed intact
        self.assertLess(float(np.trace(sys.P_cl)), 0.5 * trace0)
        # Real-quadrature readings make P_cl anisotropic (Z != 0); it is retained, not circularized
        self.assertGreater(float(np.linalg.norm(sys.Z)), 1e-4)
        self.assertLessEqual(sys.telemetry.max_vphys_violation, 1e-12)
        self.assertGreaterEqual(sys.readout()["field"]["V_phys_min_eig"], 0.5 - 1e-12)

        # Same m and R, different Z: the homodyne law differs, so the full P_cl is required
        c = 0.4
        e0 = np.zeros(2 * n)
        e0[0] = 1.0
        ew = np.zeros(2 * n)
        ew[n] = 1.0
        sys_u, sys_w = self._system(), self._system()
        sys_u.set_gaussian_state(np.zeros(n), 2.0 * c * np.outer(e0, e0))
        sys_w.set_gaussian_state(np.zeros(n), 2.0 * c * np.outer(ew, ew))
        self.assertTrue(np.allclose(sys_u.R, sys_w.R, atol=1e-14))
        port = np.eye(n)[0]
        r_u = sys_u.passive_port_observe(port, y_obs=0.0, zeta=0.5)
        r_w = sys_w.passive_port_observe(port, y_obs=0.0, zeta=0.5)
        self.assertAlmostEqual(r_u["predictive_var"], 0.5 + 0.5 * 2.0 * c, places=12)
        self.assertAlmostEqual(r_w["predictive_var"], 0.5, places=12)

    def test_exact_zero_update_and_disturbance_at_zero_port_intensity(self) -> None:
        sys = self._system()
        n = sys.n_cells
        b = sys.native_port(1)
        rng = np.random.default_rng(5)
        perp = np.eye(n) - np.outer(b, b.conj())
        m0 = perp @ (rng.normal(size=n) + 1j * rng.normal(size=n))
        perp_r = self._real_rep(perp)
        X = rng.normal(size=(2 * n, 2 * n))
        P0 = perp_r @ (X @ X.T) @ perp_r.T  # includes anomalous (non-circular) parts
        sys.set_gaussian_state(m0, P0)
        mean0, P_before, eta0 = sys.mean.copy(), sys.P_cl.copy(), sys.eta

        # I_e = 0 up to float rounding of the orthogonal construction (relative 1e-15 of eta)
        self.assertLess(sys.port_intensity(b, zeta=0.4), 1e-15 * eta0)
        res = sys.passive_port_observe(b, y_obs=3.7, zeta=0.4, obs_var=0.1, phase=0.9)
        self.assertLess(res["port_intensity"], 1e-15 * eta0)
        self.assertLess(float(np.linalg.norm(sys.mean - mean0)), 1e-13)
        self.assertLess(float(np.linalg.norm(sys.P_cl - P_before)), 1e-13)
        self.assertAlmostEqual(sys.eta, eta0, places=12)
        # The record's likelihood is the output vacuum's, independent of the retained field
        s = 0.5 + 0.1
        self.assertAlmostEqual(res["log_likelihood"], -0.5 * (math.log(2.0 * math.pi * s) + 3.7 ** 2 / s), places=12)

        # No cutoff: a tiny nonzero intensity gives a tiny nonzero, continuous update (linear in eps)
        deltas = []
        for eps in (1e-3, 1e-6):
            probe = self._system()
            probe.set_gaussian_state(m0 + eps * b, P0)
            deltas.append(probe.passive_port_observe(b, y_obs=3.7, zeta=0.4, obs_var=0.1, phase=0.9)["delta_mean_norm"])
        self.assertGreater(deltas[1], 0.0)
        self.assertAlmostEqual(deltas[1] / deltas[0], 1e-3, delta=1e-5)

        # An occupied port does respond
        live = self._system()
        live.set_gaussian_state(m0 + 0.5 * b, P0 + 0.2 * np.eye(2 * n))
        self.assertGreater(live.passive_port_observe(b, y_obs=3.7, zeta=0.4)["delta_mean_norm"], 1e-3)

    def test_sign_preserved_across_evolve_adapt_and_sequential_port_reads(self) -> None:
        from scipy.linalg import expm

        n = 4
        m0 = np.array([0.9 - 0.2j, -0.3 + 0.5j, 0.4 + 0.4j, -0.6 + 0.1j])
        P0 = 0.25 * np.eye(2 * n)
        sys_p, sys_m = self._system(), self._system()
        sys_p.set_gaussian_state(m0, P0)
        sys_m.set_gaussian_state(-m0, P0)
        H = sys_p.build_hamiltonian(poly_coeffs=(0.0, 1.0, 0.2))

        sys_p.evolve(u=0.4, H=H)
        sys_m.evolve(u=0.4, H=H)
        U = expm(-1j * 0.4 * H)
        self.assertTrue(np.allclose(sys_p.mean, sys_p.Pi @ U @ m0, atol=1e-12))

        reads = [(0, 0.7, 0.5, 0.0), (2, -0.4, 0.3, 1.1), (3, 1.2, 0.6, 2.0), (1, 0.1, 0.4, 0.3)]
        for k, y, z, ph in reads[:2]:
            sys_p.passive_port_observe(sys_p.native_port(k), y_obs=y, zeta=z, obs_var=0.02, phase=ph)
            sys_m.passive_port_observe(sys_m.native_port(k), y_obs=-y, zeta=z, obs_var=0.02, phase=ph)
            self.assertTrue(np.allclose(sys_m.mean, -sys_p.mean, atol=1e-12))
            self.assertTrue(np.allclose(sys_m.P_cl, sys_p.P_cl, atol=1e-12))

        wider = [SmoothCell(a=c.a, b=c.b, theta=c.theta, inward_floor=0.16) for c in self._cells()]
        ad_p, info_p = sys_p.adapt(new_cells=wider)
        ad_m, _ = sys_m.adapt(new_cells=wider)
        self.assertGreater(info_p["retained_weight"], 0.9)
        self.assertTrue(np.allclose(ad_m.mean, -ad_p.mean, atol=1e-12))
        self.assertTrue(np.allclose(ad_m.P_cl, ad_p.P_cl, atol=1e-12))
        self.assertGreater(float(np.linalg.norm(ad_p.mean)), 0.5)

        for k, y, z, ph in reads[2:]:
            ad_p.passive_port_observe(ad_p.native_port(k), y_obs=y, zeta=z, obs_var=0.02, phase=ph)
            ad_m.passive_port_observe(ad_m.native_port(k), y_obs=-y, zeta=z, obs_var=0.02, phase=ph)
        self.assertTrue(np.allclose(ad_m.mean, -ad_p.mean, atol=1e-12))
        # Signed predictions flip with the state, even though R is identical (mixed state, C != 0)
        self.assertTrue(np.allclose(ad_m.R, ad_p.R, atol=1e-12))
        ret_p = ad_p.query_exterior_cells()["native_return"]
        ret_m = ad_m.query_exterior_cells()["native_return"]
        self.assertTrue(np.allclose(ret_m, -ret_p, atol=1e-12))
        up_p = ad_p.reciprocal_update([0, 2], [0.0, 0.0], eta_step=0.5, r_obs=0.1)
        up_m = ad_m.reciprocal_update([0, 2], [0.0, 0.0], eta_step=0.5, r_obs=0.1)
        self.assertTrue(np.allclose(up_m["y_hat"], -up_p["y_hat"], atol=1e-12))
        self.assertGreater(float(np.linalg.norm(up_p["y_hat"])), 1e-3)

        # A density matrix alone carries no first moment: set_density_state invents none
        ad_p.set_density_state(ad_p.rho, eta=ad_p.eta)
        self.assertLess(float(np.linalg.norm(ad_p.mean)), 1e-15)

    def test_real_reading_routes_into_phase_through_rotated_covariance(self) -> None:
        sys = self._system()
        n = sys.n_cells
        m0 = np.array([0.6, -0.2, 0.3, 0.5], dtype=complex)
        sys.set_gaussian_state(m0, self._real_rep(0.3 * np.eye(n)))  # circular, real C: P_uw = 0
        port = sys.cell_port(0)
        sys.passive_port_observe(port, y_obs=1.5, zeta=0.5, obs_var=0.05, phase=0.0)
        self.assertLess(float(np.linalg.norm(np.imag(sys.mean))), 1e-14)
        self.assertLess(float(np.linalg.norm(sys.P_cl[:n, n:])), 1e-14)
        sys.evolve(u=0.8)  # default generator sqrt(G) rotates quadratures
        self.assertGreater(float(np.linalg.norm(sys.P_cl[:n, n:])), 1e-3)
        im_before = np.imag(sys.mean).copy()
        sys.passive_port_observe(port, y_obs=-1.0, zeta=0.5, obs_var=0.05, phase=0.0)
        self.assertGreater(float(np.linalg.norm(np.imag(sys.mean) - im_before)), 1e-4)

    def test_coherent_write_activity_identity_including_destructive_interference(self) -> None:
        sys = self._system()
        n = sys.n_cells
        m0 = np.array([0.7 + 0.2j, -0.4 + 0.3j, 0.1 - 0.5j, 0.3 + 0.0j])
        sys.set_gaussian_state(m0, 0.2 * np.eye(2 * n))
        P_before = sys.P_cl.copy()
        f = np.array([0.3 - 0.1j, 0.2 + 0.4j, -0.5 + 0.0j, 0.1 + 0.2j])
        expected = 2.0 * float(np.real(np.vdot(sys.mean, f))) + float(np.real(np.vdot(f, f)))
        res = sys.coherent_write(f)
        self.assertAlmostEqual(res["delta_eta"], expected, places=12)
        self.assertAlmostEqual(res["predicted_delta_eta"], expected, places=12)
        self.assertTrue(np.allclose(sys.P_cl, P_before, atol=1e-14))  # C' = C
        self.assertTrue(np.allclose(sys.mean, m0 + f, atol=1e-14))

        # Phase-opposed drive f = -m/2 lowers activity: delta eta = -3/4 |m|^2
        m_now = sys.mean.copy()
        res2 = sys.coherent_write(-0.5 * m_now)
        self.assertAlmostEqual(res2["delta_eta"], -0.75 * float(np.real(np.vdot(m_now, m_now))), places=12)
        self.assertLess(res2["delta_eta"], 0.0)
        ro = sys.readout()
        self.assertAlmostEqual(ro["pairing"]["interior_trace"], 0.5 * sys.eta, places=12)
        self.assertAlmostEqual(ro["pairing"]["exterior_trace"], 0.5 * sys.eta, places=12)
        self.assertLess(ro["pairing"]["leakage"], 1e-12)

    def test_continuum_refinement_is_stable_with_sqrt_weights(self) -> None:
        orders = (14, 10, 64)
        tops_w, tops_u = [], []
        for N in (12, 24, 48):
            ring = [SmoothCell(a=0.6, b=0.3, theta=2.0 * math.pi * j / N) for j in range(N)]
            weighted = ObeliskSystem(axiom="A", cells=ring, orders=orders,
                                     cell_weights=np.full(N, 2.0 * math.pi / N))
            plain = ObeliskSystem(axiom="A", cells=ring, orders=orders)
            tops_w.append(np.sort(np.linalg.eigvalsh(weighted.G))[::-1][:5])
            tops_u.append(float(np.linalg.eigvalsh(plain.G).max()))
        # Weighted leading spectrum converges under refinement; unweighted grows with sample count
        self.assertLess(float(np.max(np.abs(tops_w[2] - tops_w[1]) / tops_w[2])), 1e-6)
        self.assertLess(float(np.max(np.abs(tops_w[1] - tops_w[0]) / tops_w[1])), 1e-3)
        self.assertAlmostEqual(tops_u[2] / tops_u[1], 2.0, delta=0.05)

        # Splitting a region into two halves of weight 1/2 leaves the nonzero spectrum exactly unchanged
        c = [SmoothCell(0.6, 0.3, 0.0), SmoothCell(0.7, 0.2, 1.0), SmoothCell(0.5, 0.1, 2.5)]
        coarse = ObeliskSystem(axiom="A", cells=c, orders=(14, 10, 32))
        fine = ObeliskSystem(axiom="A", cells=[c[0], c[0]] + c[1:], orders=(14, 10, 32),
                             cell_weights=[0.5, 0.5, 1.0, 1.0])
        ev_c = np.sort(np.linalg.eigvalsh(coarse.G))
        ev_f = np.sort(np.linalg.eigvalsh(fine.G))
        self.assertEqual(fine.rank, coarse.rank)
        self.assertTrue(np.allclose(ev_f[-3:], ev_c, atol=1e-12))
        self.assertLess(abs(ev_f[0]), 1e-12)

        # Default weights are uniform and reproduce the unweighted construction
        self.assertTrue(np.array_equal(coarse.cell_weights, np.ones(3)))
        self.assertTrue(np.allclose(coarse.G, coarse.ops.G, atol=0.0))
        with self.assertRaises(ValueError):
            ObeliskSystem(axiom="A", cells=c, orders=(14, 10, 32), cell_weights=[1.0, -1.0, 1.0])

    def test_refine_cells_carries_mixture_across_resolutions(self) -> None:
        orders = (14, 10, 64)

        def ring(N, offset=0.0):
            return [SmoothCell(a=0.6, b=0.3, theta=offset + 2.0 * math.pi * j / N) for j in range(N)]

        def start(sign):
            s = ObeliskSystem(axiom="A", cells=ring(12), orders=orders, cell_weights=np.full(12, math.pi / 6.0))
            rng = np.random.default_rng(12)
            m0 = s.Pi @ (rng.normal(size=12) + 1j * rng.normal(size=12))
            X = rng.normal(size=(24, 24))
            s.set_gaussian_state(sign * m0, 0.05 * (X @ X.T))
            return s

        sys_p, sys_m = start(1.0), start(-1.0)
        for N in (24, 48):
            eta0 = sys_p.eta
            sys_p, info = sys_p.refine_cells(ring(N))
            sys_m, _ = sys_m.refine_cells(ring(N))
            self.assertEqual(sys_p.n_cells, N)
            self.assertTrue(np.allclose(sys_p.cell_weights, 2.0 * math.pi / N))  # total mass kept
            self.assertAlmostEqual(info["retained_trace"] + info["lost_trace"], eta0, places=10)
            self.assertAlmostEqual(info["eta_after"], info["retained_trace"], places=10)
            self.assertGreater(info["retained_fraction"], 0.999)  # nested refinement keeps the span
            self.assertGreaterEqual(info["V_phys_min_eig"], 0.5 - 1e-12)
            self.assertLess(info["new_pairing_leakage"], 1e-12)
            self.assertTrue(np.allclose(sys_m.mean, -sys_p.mean, atol=1e-12))
            self.assertTrue(np.allclose(sys_m.P_cl, sys_p.P_cl, atol=1e-12))

        # Coarsening onto a shifted 12-ring loses weight; the loss is reported, not renormalized away
        eta0 = sys_p.eta
        coarse, info = sys_p.refine_cells(ring(12, offset=math.pi / 12.0))
        self.assertGreater(info["lost_trace"], 1e-3)
        self.assertAlmostEqual(info["retained_trace"] + info["lost_trace"], eta0, places=10)
        self.assertGreaterEqual(float(np.linalg.eigvalsh(coarse.V_phys).min()), 0.5 - 1e-12)
        self.assertGreaterEqual(float(np.linalg.eigvalsh(coarse.P_cl).min()), -1e-12)

    def test_memory_kernel_reproduces_resolved_dynamics(self) -> None:
        from scipy.linalg import expm

        sys = self._system()
        H = sys.build_hamiltonian(poly_coeffs=(0.1, 1.0))
        dt = 0.002
        taus = np.arange(0.0, 2.0 + dt / 2.0, dt)
        mk = sys.memory_kernel([0, 2], taus, H=H)
        U_o, U_m = mk["basis_resolved"], mk["basis_unresolved"]
        self.assertEqual(U_o.shape[1] + U_m.shape[1], sys.rank)
        self.assertLess(float(np.linalg.norm(U_o.conj().T @ U_m)), 1e-12)
        self.assertLess(mk["pairing_intertwine_error"], 1e-12)

        # K(0) = V V^H and K(-tau) = K(tau)^H
        self.assertTrue(np.allclose(mk["kernel"][0], mk["V"] @ mk["V"].conj().T, atol=1e-14))
        back = sys.memory_kernel([0, 2], -taus[:50], H=H)["kernel"]
        self.assertTrue(np.allclose(back, np.conj(np.transpose(mk["kernel"][:50], (0, 2, 1))), atol=1e-13))

        # With z(0) = 0 the exact resolved trajectory satisfies x' = -i K_o x - int K(tau - s) x(s) ds
        x0 = U_o.conj().T @ np.array([1.0, 0.3j, -0.5, 0.2])
        xs = np.array([U_o.conj().T @ expm(-1j * t * H) @ U_o @ x0 for t in taus])
        for k in (200, 500, 999):
            x_dot = (xs[k + 1] - xs[k - 1]) / (2.0 * dt)
            vals = np.array([mk["kernel"][k - j] @ xs[j] for j in range(k + 1)])
            integral = dt * (vals.sum(axis=0) - 0.5 * (vals[0] + vals[-1]))
            rhs = -1j * mk["K_o"] @ xs[k] - integral
            self.assertLess(float(np.linalg.norm(x_dot - rhs)), 1e-5)
        # Without the memory term the same equation fails: the unresolved modes carry real memory
        k = 999
        self.assertGreater(float(np.linalg.norm((xs[k + 1] - xs[k - 1]) / (2.0 * dt) + 1j * mk["K_o"] @ xs[k])), 1e-2)

        # Everything resolved: no unresolved modes, zero kernel
        full = sys.memory_kernel(list(range(sys.n_cells)), taus[:5], H=H)
        self.assertEqual(full["basis_unresolved"].shape[1], 0)
        self.assertTrue(np.allclose(full["kernel"], 0.0))

        # A structurally silent (d = 0) cell has no logical direction to resolve
        with_silent = ObeliskSystem(axiom="A", cells=self._cells() + [SmoothCell(a=0.5, b=0.5, theta=1.2)],
                                    orders=self.ORDERS)
        with self.assertRaises(ValueError):
            with_silent.memory_kernel([4], taus[:5])


@unittest.skipUnless(HAS_NUMPY, "NumPy/SciPy required for ObeliskSystem tests")
class RoughnessScaleAndAntisymmetricResidualTests(unittest.TestCase):
    ORD = (16, 12, 32)

    def _ring(self, n: int, **kw):
        from engine.coherent_bridge.smooth_profiles import smooth_ring
        return ObeliskSystem("A", smooth_ring(0.6, 0.3, n), orders=self.ORD,
                             cell_weights=[2.0 * math.pi / n] * n, **kw)

    def test_low_mode_scale_is_refinement_stable_and_median_is_not(self) -> None:
        systems = [self._ring(n) for n in (12, 24, 48)]
        lows = [s.L_scale for s in systems]
        meds = [s.median_L for s in systems]
        self.assertTrue(all(s.roughness_scale == "low_mode" for s in systems))
        self.assertLess(abs(lows[1] - lows[0]) / lows[0], 1e-3)
        self.assertLess(abs(lows[2] - lows[1]) / lows[1], 1e-6)
        self.assertGreater(meds[1] / meds[0], 1.8)  # the legacy median grows with the cell count
        self.assertGreater(meds[2] / meds[1], 1.8)
        for s in systems:  # raw L stays available; L_norm = L / L_scale
            self.assertLess(float(np.linalg.norm(s.L_norm * s.L_scale - s.L)), 1e-9)
            self.assertAlmostEqual(s.low_mode_L, float(np.min(np.linalg.eigvalsh(s.L)[np.linalg.eigvalsh(s.L) > 1e-6])), places=9)

    def test_legacy_and_canon_unit_scales(self) -> None:
        med = self._ring(12, roughness_scale="median")
        self.assertEqual(med.L_scale, med.median_L)
        raw = self._ring(12, roughness_scale="none")
        self.assertEqual(raw.L_scale, 1.0)
        self.assertLess(float(np.linalg.norm(raw.L_norm - raw.L)), 1e-12)
        with self.assertRaises(ValueError):
            self._ring(12, roughness_scale="max")
        # the scale mode is carried through refinement
        fine, _ = med.refine_cells(med.cells)
        self.assertEqual(fine.roughness_scale, "median")

    def test_antisymmetric_residual_keeps_re_h_equal_to_f_of_l(self) -> None:
        s = self._ring(8)
        rng = np.random.default_rng(4)
        J = rng.normal(size=(8, 8))
        J = J - J.T
        coeffs = (0.2, 1.0, 0.1)
        f_l = s.build_hamiltonian(coeffs)
        H = s.build_hamiltonian(coeffs, residual=J, residual_mode="antisymmetric")
        self.assertLess(float(np.linalg.norm(H - H.conj().T)), 1e-13)
        self.assertLess(float(np.linalg.norm(np.real(H) - np.real(f_l))), 1e-13)
        self.assertLess(float(np.linalg.norm(np.imag(H) - s.Pi @ J @ s.Pi)), 1e-12)
        self.assertLess(float(np.linalg.norm(s.joint_generator(H) @ s.W - s.W @ H)), 1e-12)
        # a symmetric or complex residual is rejected, not projected
        with self.assertRaises(ValueError):
            s.build_hamiltonian(coeffs, residual=J + np.eye(8), residual_mode="antisymmetric")
        with self.assertRaises(ValueError):
            s.build_hamiltonian(coeffs, residual=1j * J, residual_mode="antisymmetric")
        with self.assertRaises(ValueError):
            s.build_hamiltonian(coeffs, residual=J, residual_mode="symmetric")
        # the legacy Hermitian mode is unchanged
        E = 0.05 * rng.normal(size=(8, 8))
        H_leg = s.build_hamiltonian(coeffs, residual=E)
        self.assertLess(float(np.linalg.norm(H_leg - (f_l + s.Pi @ (0.5 * (E + E.T)) @ s.Pi))), 1e-12)

    def test_pure_i_j_flow_is_real_and_never_routes_into_phase(self) -> None:
        s = self._ring(8)
        J = s.azimuthal_generator()
        H = s.build_hamiltonian((0.0,), theta_flow=0.7)
        self.assertLess(float(np.linalg.norm(H - 1j * 0.7 * J)), 1e-12)
        P0 = np.zeros((16, 16))
        P0[:8, :8] = np.diag(np.linspace(0.1, 1.0, 8))
        P0[8:, 8:] = P0[:8, :8]
        s.set_gaussian_state(s.Pi @ np.linspace(-1.0, 1.0, 8), s._Pi_real @ P0 @ s._Pi_real)
        s.evolve(0.9, H=H)
        self.assertLess(float(np.linalg.norm(np.imag(s.mean))), 1e-12)
        self.assertLess(float(np.linalg.norm(s.P_cl[8:, :8])), 1e-12)
        im0 = np.imag(s.mean).copy()
        s.passive_port_observe(s.native_port(0), y_obs=1.0, zeta=0.3)
        self.assertLess(float(np.linalg.norm(np.imag(s.mean) - im0)), 1e-12)

    def test_azimuthal_generator_is_geometric_rotation(self) -> None:
        from scipy.linalg import expm
        s = self._ring(12)
        J = s.azimuthal_generator()
        self.assertEqual(J.dtype, np.float64)
        self.assertLess(float(np.linalg.norm(J + J.T)), 1e-12)
        self.assertLess(s.azimuthal_symmetric_defect, 1e-5)  # quadrature integration by parts
        shift = np.roll(np.eye(12), 1, axis=0)  # the ring's rotation symmetry commutes with J_theta
        self.assertLess(float(np.linalg.norm(shift @ J @ shift.T - J)) / float(np.linalg.norm(J)), 1e-6)
        rotated = expm(-(2.0 * math.pi / 12.0) * J) @ s.native_port(0)
        self.assertGreater(abs(complex(np.vdot(s.native_port(1), rotated))), 0.95)  # +1 cell spacing
        # silent cells get zero columns; a mixed layout stays antisymmetric
        mixed = ObeliskSystem("A", [SmoothCell(0.9, 0.2, 0.0), SmoothCell(0.6, 0.3, 1.0),
                                    SmoothCell(0.5, 0.5, 2.0), SmoothCell(0.7, 0.1, 3.0)], orders=self.ORD)
        Jm = mixed.azimuthal_generator()
        self.assertLess(float(np.linalg.norm(Jm[:, 2])), 1e-14)
        self.assertLess(float(np.linalg.norm(Jm + Jm.T)), 1e-12)

    def test_fixed_reference_scale_and_input_validation(self) -> None:
        a = self._ring(12, roughness_scale=40.0)
        b = self._ring(24, roughness_scale=40.0)
        self.assertEqual(a.L_scale, 40.0)
        self.assertLess(float(np.linalg.norm(a.L_norm * 40.0 - a.L)), 1e-12)
        self.assertEqual(b.refine_cells(b.cells)[0].L_scale, 40.0)
        for bad in (0.0, -1.0, float("nan")):
            with self.assertRaises(ValueError):
                self._ring(12, roughness_scale=bad)
        with self.assertRaises(ValueError):  # a non-PSD "density" is rejected, not stored
            a.set_density_state(np.diag([1.0, -0.5] + [0.0] * 9 + [0.5]))
        self.assertEqual(a.telemetry.max_vphys_violation, 0.0)
        with self.assertRaises(ValueError):  # detector variance is validated on prediction as on reading
            a.predict_port_reading(a.native_port(0), 0.5, obs_var=-0.1)

    def test_azimuthal_flow_is_bounded_by_roughness(self) -> None:
        # ||J_theta a||^2 <= ||d_theta u||^2 <= int r^2 |grad u|^2 <= <a, L a> on the unit cone (r <= 1 - h).
        layouts = [None, [SmoothCell(0.9, 0.2, 0.0), SmoothCell(0.6, 0.3, 1.0),
                          SmoothCell(0.7, 0.1, 3.0), SmoothCell(0.8, 0.5, 4.0)]]
        for cells in layouts:
            s = self._ring(12) if cells is None else ObeliskSystem("A", cells, orders=self.ORD)
            J = s.azimuthal_generator()
            w, v = np.linalg.eigh(s.L)
            keep = w > 1e-8
            l_inv_half = (v[:, keep] / np.sqrt(w[keep])) @ v[:, keep].T
            self.assertLess(float(np.linalg.eigvalsh(l_inv_half @ J.T @ J @ l_inv_half).max()), 1.0)


@unittest.skipUnless(HAS_NUMPY, "NumPy/SciPy required for ObeliskSystem tests")
class ProcessNoiseAndClassicalObservationTests(unittest.TestCase):
    ORD = (16, 12, 32)

    def _ring(self, n: int, **kw) -> ObeliskSystem:
        w = 2.0 * math.pi / n
        cells = [SmoothCell(0.65, 0.30, 2.0 * math.pi * k / n) for k in range(n)]
        return ObeliskSystem("A", cells, cell_weights=[w] * n, orders=self.ORD, roughness_scale="none", **kw)

    def test_distributed_noise_matches_weighted_native_sources_and_refinement_trace(self) -> None:
        q = 0.08
        traces = []
        for n in (12, 24):
            s = self._ring(n)
            B_native = np.column_stack([s.native_port(j) for j in range(n)])
            d_dist = s.resolve_process_diffusion(ProcessNoise.distributed(q))
            d_srcs = s.resolve_process_diffusion(ProcessNoise.from_sources(B_native, q * s.cell_weights))
            self.assertLess(float(np.linalg.norm(d_dist - d_srcs)), 1e-12)
            # Trace of complex D = q Re(G) is q sum(w_j) = 2 pi q, invariant under refinement.
            traces.append(0.5 * float(np.trace(d_dist)))
        self.assertAlmostEqual(traces[0], 2.0 * math.pi * q, places=11)
        self.assertAlmostEqual(traces[1], 2.0 * math.pi * q, places=11)

    def test_van_loan_matches_fine_quadrature_and_lyapunov_steady_state(self) -> None:
        s = self._ring(8)
        H = s.build_hamiltonian(poly_coeffs=(0.1, 0.25), residual_mode="antisymmetric", theta_flow=0.3)
        gamma = 0.4
        pn = ProcessNoise.distributed(0.05)
        dt = 0.5

        s_vl = self._ring(8)
        s_vl.set_pure_state(s_vl.native_port(0), eta=1.0)
        s_vl.evolve(dt, H=H, gamma=gamma, process_noise=pn)

        # Fine midpoint quadrature for int_0^dt e^{F s} D e^{F^T s} ds
        n_sub = 400
        sub_dt = dt / n_sub
        gen = gamma * s.Pi.astype(complex) + 1j * H
        F_r = real_rep(-gen)
        D_r = s.resolve_process_diffusion(pn)
        from scipy.linalg import expm
        Q_num = np.zeros_like(D_r)
        for k in range(n_sub):
            t_mid = (k + 0.5) * sub_dt
            E = expm(F_r * t_mid)
            Q_num += (E @ D_r @ E.T) * sub_dt
        self.assertLess(float(np.linalg.norm(s_vl.P_cl - Q_num)), 1e-6)
        self.assertGreaterEqual(float(np.linalg.eigvalsh(s_vl.V_phys).min()), 0.5 - 1e-12)

        # Long run converges to stationary Lyapunov covariance, and F P + P F^T + D = 0
        P_inf = s.stationary_covariance(H, gamma=gamma, process_noise=pn)
        res = F_r @ P_inf + P_inf @ F_r.T + D_r
        self.assertLess(float(np.linalg.norm(res)), 1e-11)
        for _ in range(120):
            s_vl.evolve(0.25, H=H, gamma=gamma, process_noise=pn)
        self.assertLess(float(np.linalg.norm(s_vl.P_cl - P_inf)), 1e-8)

    def test_declared_source_keeps_orthogonal_port_dark_until_transported(self) -> None:
        # Two cells separated in angle with near-zero overlap; drive only port 0.
        cells = [
            SmoothCell(0.65, 0.30, 0.0),
            SmoothCell(0.65, 0.30, math.pi),
        ]
        s = ObeliskSystem("A", cells, orders=self.ORD, roughness_scale="none")
        b0 = s.native_port(0)
        # Build an exact orthogonal unit vector on supp(G) for the second port.
        b1_raw = s.Pi @ s.native_port(1)
        b1_orth = b1_raw - np.vdot(b0, b1_raw) * b0
        b1_orth = b1_orth / np.linalg.norm(b1_orth)
        pn = ProcessNoise.from_sources(b0[:, None], [0.2])

        # With H = 0, b1_orth stays completely dark under evolve + classical read
        s.set_pure_state(b0, eta=1.0)
        s.evolve(0.4, H=np.zeros((2, 2)), gamma=0.1, process_noise=pn)
        self.assertLess(s.port_intensity(b1_orth), 1e-14)
        obs_dark = s.classical_port_observe(b1_orth, y_obs=2.0, obs_var=0.25)
        self.assertLess(obs_dark["delta_mean_norm"], 1e-14)
        self.assertLess(obs_dark["delta_P_norm"], 1e-14)

        # With coupling H != 0, activity transports to b1_orth and future reads respond
        H_cpl = s.build_hamiltonian(poly_coeffs=(0.0, 0.5), residual_mode="antisymmetric")
        s.evolve(0.4, H=H_cpl, gamma=0.1, process_noise=pn)
        self.assertGreater(s.port_intensity(b1_orth), 1e-4)
        obs_live = s.classical_port_observe(b1_orth, y_obs=2.0, obs_var=0.25)
        self.assertGreater(obs_live["delta_mean_norm"], 1e-4)

    def test_process_noise_restores_observation_responsiveness_from_zero_covariance(self) -> None:
        pn = ProcessNoise.distributed(0.05)
        H = self._ring(6).build_hamiltonian(poly_coeffs=(0.0, 0.2), residual_mode="antisymmetric")
        means = []
        for y_val in (10.0, -10.0):
            s = self._ring(6)
            s.evolve(0.2, H=H, gamma=0.1, process_noise=pn)
            s.classical_port_observe(s.native_port(0), y_obs=y_val, obs_var=0.1)
            means.append(s.mean.copy())
        self.assertGreater(float(np.linalg.norm(means[0] - means[1])), 1e-1)

    def test_classical_observation_is_nondestructive_handles_missing_and_satisfies_audit(self) -> None:
        s = self._ring(6)
        H = s.build_hamiltonian(poly_coeffs=(0.0, 0.2), residual_mode="antisymmetric")
        pn = ProcessNoise.distributed(0.04)
        s.evolve(0.3, H=H, gamma=0.1, process_noise=pn)

        b = s.native_port(0)
        pred = s.predict_classical_port_reading(b, obs_var=0.1, phase=0.25, scale=2.0, offset=-0.5)
        # Missing readings (None or NaN) skip conditioning without touching state or telemetry.
        m_before = s.mean.copy()
        P_before = s.P_cl.copy()
        res_none = s.classical_port_observe(b, y_obs=None, obs_var=0.1, phase=0.25, scale=2.0, offset=-0.5)
        res_nan = s.classical_port_observe(b, y_obs=float("nan"), obs_var=0.1, phase=0.25, scale=2.0, offset=-0.5)
        self.assertTrue(res_none["missing"] and res_nan["missing"])
        self.assertEqual(float(np.linalg.norm(s.mean - m_before)), 0.0)
        self.assertEqual(float(np.linalg.norm(s.P_cl - P_before)), 0.0)

        # Observation at y_obs == y_pred leaves mean unchanged, shrinks P_cl, and does NOT contract m by T_e.
        res_cl = s.classical_port_observe(b, y_obs=pred["y_pred"], obs_var=0.1, phase=0.25, scale=2.0, offset=-0.5)
        self.assertFalse(res_cl["missing"])
        self.assertLess(float(np.linalg.norm(s.mean - m_before)), 1e-13)
        self.assertLess(res_cl["eta_after"], res_cl["eta_before"])  # covariance shrank without T_e drain on m
        # Compare vs passive_port_observe(zeta=0.2): passive attenuates m along b
        s_tap = self._ring(6)
        s_tap.evolve(0.3, H=H, gamma=0.1, process_noise=pn)
        pred_tap = s_tap.predict_port_reading(b, zeta=0.2, obs_var=0.1, phase=0.25)
        m_tap_before = s_tap.mean.copy()
        s_tap.passive_port_observe(b, y_obs=pred_tap["y_pred"], zeta=0.2, obs_var=0.1, phase=0.25)
        self.assertGreater(float(np.linalg.norm(s_tap.mean - m_tap_before)), 1e-2)

        # Full Obelisk telemetry validity passes with classical reads
        s.query_interior_field(np.array([[0.2, 0.0, 0.5]]))
        s.query_exterior_cells()
        audit = s.construction_audit()
        self.assertTrue(audit["valid_obelisk_run"], msg=str(audit["missing"]))
        self.assertEqual(audit["classical_port_reads"], 1)
        self.assertEqual(audit["process_noise_steps"], 1)

    def test_classical_observation_requires_obs_var_and_handles_explicit_noiseless(self) -> None:
        s = self._ring(6)
        b = s.native_port(0)
        with self.assertRaises(TypeError):
            s.predict_classical_port_reading(b)  # type: ignore[call-arg]
        with self.assertRaises(TypeError):
            s.classical_port_observe(b, 1.0)  # type: ignore[call-arg]
        for bad in (-0.1, float("nan"), float("inf")):
            with self.assertRaises(ValueError):
                s.predict_classical_port_reading(b, obs_var=bad)
            with self.assertRaises(ValueError):
                s.classical_port_observe(b, 1.0, obs_var=bad)
        # S = 0 on a known state (P_cl = 0) with obs_var = 0.0 is rejected explicitly.
        with self.assertRaises(ValueError):
            s.classical_port_observe(b, 1.0, obs_var=0.0)
        # Explicit obs_var = 0.0 succeeds when h P_cl h^T > 0 (no 1/2 optical vacuum floor).
        H = s.build_hamiltonian(poly_coeffs=(0.0, 0.2), residual_mode="antisymmetric")
        s.evolve(0.3, H=H, gamma=0.1, process_noise=ProcessNoise.distributed(0.05))
        pred_before = s.predict_classical_port_reading(b, obs_var=0.0)
        self.assertGreater(pred_before["predictive_var"], 0.0)
        self.assertLess(pred_before["predictive_var"], 0.5)
        s.classical_port_observe(b, y_obs=0.4, obs_var=0.0)
        pred_after = s.predict_classical_port_reading(b, obs_var=0.0)
        self.assertAlmostEqual(pred_after["y_pred"], 0.4, places=10)
        self.assertLess(pred_after["predictive_var"], 1e-12)


@unittest.skipUnless(HAS_NUMPY, "NumPy/SciPy required for ObeliskSystem tests")
class PlacementProvenanceTests(unittest.TestCase):
    def test_default_is_declared_and_only_known_labels_are_accepted(self) -> None:
        from engine.coherent_bridge.smooth_profiles import smooth_ring
        cells = smooth_ring(0.6, 0.3, 6)
        s = ObeliskSystem("A", cells, orders=(12, 10, 24))
        self.assertEqual(s.placement_source, "declared")
        self.assertEqual(s.construction_audit()["placement_source"], "declared")
        self.assertTrue(any("placement_source='declared'" in m
                            for m in s.construction_audit(require_learned_placement=True)["missing"]))
        learned = ObeliskSystem("A", cells, orders=(12, 10, 24), placement_source="learned")
        self.assertFalse(any("placement_source" in m
                             for m in learned.construction_audit(require_learned_placement=True)["missing"]))
        with self.assertRaises(ValueError):
            ObeliskSystem("A", cells, orders=(12, 10, 24), placement_source="learned_nll")


@unittest.skipUnless(HAS_NUMPY, "NumPy/SciPy required for ObeliskSystem tests")
class CylinderTwinOperatorTests(unittest.TestCase):
    def test_twin_keeps_G_and_J_theta_and_changes_only_the_stiffness(self) -> None:
        from engine.coherent_bridge.smooth_profiles import profile_and_gradient, smooth_ring
        n = 10
        cells = smooth_ring(0.62, 0.28, n) + smooth_ring(0.85, 0.5, 4, offset=0.4)
        s = ObeliskSystem("A", cells, orders=(16, 12, 32), cell_weights=[0.6] * len(cells),
                          roughness_scale="none")
        twin = s.cylinder_twin_operators(radius=1.0)
        # The same radial / depth / angular decomposition with the cone metric reproduces A exactly.
        pts = s.points
        x, y, depth = pts[:, 0], pts[:, 1], 1.0 - pts[:, 2]
        r = np.hypot(x, y)
        cols = []
        for i, c in enumerate(s.cells):
            _, g = profile_and_gradient(pts, c)
            g = g / s.ops.norms[i] * math.sqrt(s.cell_weights[i])
            cols.append(((x * g[:, 0] + y * g[:, 1]) / r, -g[:, 2], (x * g[:, 1] - y * g[:, 0]) / r))
        A_cone = sum(np.stack([c[k] for c in cols], 1).T @ (s.weights[:, None] * np.stack([c[k] for c in cols], 1))
                     for k in range(3))
        self.assertLess(float(np.linalg.norm(A_cone - s.A)) / float(np.linalg.norm(s.A)), 1e-12)
        # Twin: symmetric PSD stiffness that differs from the cone; L supported on supp(G); J_theta identical.
        A_cyl, L_cyl = twin["A_cyl"], twin["L_norm_cyl"]
        self.assertLess(float(np.linalg.norm(A_cyl - A_cyl.T)), 1e-12)
        self.assertGreater(float(np.min(np.linalg.eigvalsh(A_cyl))), -1e-10)
        self.assertGreater(float(np.linalg.norm(A_cyl - s.A)) / float(np.linalg.norm(s.A)), 0.1)
        Pi = np.real(s.Pi)
        self.assertLess(float(np.linalg.norm(Pi @ L_cyl @ Pi - L_cyl)), 1e-9 * float(np.linalg.norm(L_cyl)))
        self.assertEqual(float(twin["L_scale_cyl"]), 1.0)
        self.assertLess(float(np.linalg.norm(twin["J_theta_cyl"] - s.azimuthal_generator())), 1e-15)
        with self.assertRaises(ValueError):
            s.cylinder_twin_operators(radius=0.0)


@unittest.skipUnless(HAS_NUMPY, "NumPy/SciPy required for ObeliskSystem tests")
class ObeliskSystemInputValidationTests(unittest.TestCase):
    def _sys(self):
        cells = [SmoothCell(0.9, 0.2, 0.0), SmoothCell(0.88, 0.25, math.pi / 2.0),
                 SmoothCell(0.68, 0.30, math.pi), SmoothCell(0.45, 0.15, 3.0 * math.pi / 2.0)]
        s = ObeliskSystem(axiom="A", cells=cells, orders=(16, 12, 24))
        s.set_pure_state(np.array([1.0, 0.5 + 0.2j, -0.3, 0.4j]), eta=1.5)
        return s

    def _snap(self, s):
        return s.mean.copy(), s.P_cl.copy(), s.eta, s.telemetry.reciprocal_updates, s.telemetry.silent_writes_blocked

    def _same(self, s, snap):
        m, P, eta, ru, sw = snap
        self.assertTrue(np.array_equal(m, s.mean) and np.array_equal(P, s.P_cl))
        self.assertEqual((eta, ru, sw), (s.eta, s.telemetry.reciprocal_updates, s.telemetry.silent_writes_blocked))

    def test_reciprocal_update_rejects_bad_indices_and_readings_without_mutation(self) -> None:
        s = self._sys()
        snap = self._snap(s)
        for idx, y in (([0], [float("nan")]), ([0], [float("inf")]), ([-1], [0.3]), ([4], [0.3]),
                       ([0.5], [0.3]), ([True], [0.3]), ([0, 1], [0.3]), ([[0]], [[0.3]])):
            with self.assertRaises(ValueError, msg=str((idx, y))):
                s.reciprocal_update(idx, y)
            self._same(s, snap)
        with self.assertRaises(ValueError):
            s.reciprocal_update([0, 1], [0.3, float("nan")])
        self._same(s, snap)
        res = s.reciprocal_update([0, 1], [0.3, 0.2])
        self.assertEqual(s.telemetry.reciprocal_updates, 1)
        self.assertEqual(len(res["written"]) + len(res["silent"]), 2)
        self.assertEqual(s.reciprocal_update([], [])["delta_a_norm"], 0.0)

    def test_state_setters_reject_non_finite_and_bad_eta(self) -> None:
        s = self._sys()
        snap = self._snap(s)
        n = s.n_cells
        bad = float("nan")
        with self.assertRaises(ValueError):
            s.set_gaussian_state(np.full(n, bad, dtype=complex), np.eye(2 * n))
        with self.assertRaises(ValueError):
            s.set_gaussian_state(np.ones(n, dtype=complex), np.full((2 * n, 2 * n), float("inf")))
        with self.assertRaises(ValueError):
            s.set_pure_state(np.array([1.0, bad, 0.0, 0.0]))
        for eta in (-0.1, bad, float("inf")):
            with self.assertRaises(ValueError):
                s.set_pure_state(np.ones(n), eta=eta)
        with self.assertRaises(ValueError):
            s.set_density_state(np.full((n, n), bad), eta=1.0)
        for eta in (-1.0, 0.0, bad, float("inf")):
            with self.assertRaises(ValueError):
                s.set_density_state(np.eye(n) / n, eta=eta)
        self._same(s, snap)
        s.set_pure_state(np.ones(n), eta=0.0)  # eta = 0 stays allowed for the pure state
        self.assertEqual(s.eta, 0.0)

    def test_build_hamiltonian_rejects_non_finite(self) -> None:
        s = self._sys()
        n = s.n_cells
        with self.assertRaises(ValueError):
            s.build_hamiltonian(poly_coeffs=(0.0, float("nan")))
        with self.assertRaises(ValueError):
            s.build_hamiltonian(theta_flow=float("inf"))
        bad = np.eye(n)
        bad[0, 0] = float("nan")
        with self.assertRaises(ValueError):
            s.build_hamiltonian(residual=bad)
        self.assertTrue(np.all(np.isfinite(s.build_hamiltonian(poly_coeffs=(0.1, 1.0)))))

    def test_adapt_default_weights_carry_total_mass_and_empty_cells_rejected(self) -> None:
        cells = [SmoothCell(0.9, 0.2, 0.0), SmoothCell(0.6, 0.3, 1.0), SmoothCell(0.5, 0.2, 2.0)]
        s = ObeliskSystem(axiom="A", cells=cells, orders=(16, 12, 24), cell_weights=[2.0, 3.0, 5.0])
        s.set_pure_state(np.ones(3), eta=1.0)
        new_cells = cells[:2] + [SmoothCell(0.7, 0.2, 3.0), SmoothCell(0.55, 0.25, 4.0)]
        t, _ = s.adapt(new_cells)
        self.assertAlmostEqual(float(np.sum(t.cell_weights)), 10.0, places=12)
        self.assertTrue(np.allclose(t.cell_weights, 2.5))
        t2, _ = s.refine_cells(new_cells)
        self.assertTrue(np.allclose(t2.cell_weights, t.cell_weights))
        t3, _ = s.adapt(new_cells, new_cell_weights=[1.0, 1.0, 1.0, 1.0])
        self.assertTrue(np.allclose(t3.cell_weights, 1.0))
        for fn in (lambda: s.refine_cells([]), lambda: s.adapt([])):
            with self.assertRaises(ValueError):
                fn()

    def test_zero_likelihood_instrument_raises_and_leaves_state_untouched(self) -> None:
        s = self._sys()
        snap = self._snap(s)
        iu = s.telemetry.instrument_updates
        with self.assertRaises(ValueError):
            s.apply_instrument([np.zeros((s.n_cells, s.n_cells), dtype=complex)])
        with self.assertRaises(ValueError):
            s.observe(np.zeros(s.n_cells))
        self._same(s, snap)
        self.assertEqual(s.telemetry.instrument_updates, iu)

    def test_fire_cell_validates_outcome(self) -> None:
        s = self._sys()
        snap = self._snap(s)
        for bad in (-1, s.n_cells, 1.5, "0", True):
            with self.assertRaises(ValueError, msg=repr(bad)):
                s.fire_cell(outcome=bad)
        self._same(s, snap)
        self.assertEqual(s.telemetry.cell_firings, 0)
        s.fire_cell(outcome=np.int64(0))
        self.assertEqual(s.telemetry.cell_firings, 1)

    def test_unread_tap_is_counted_and_carried_through_adapt(self) -> None:
        s = self._sys()
        self.assertEqual(s.construction_audit()["unread_taps"], 0)
        s.apply_unread_tap(s.native_port(0), 0.5)
        s.apply_unread_tap(s.native_port(1), 0.7)
        self.assertEqual(s.construction_audit()["unread_taps"], 2)
        with self.assertRaises(ValueError):
            s.apply_unread_tap(s.native_port(0), 1.5)
        self.assertEqual(s.telemetry.unread_taps, 2)
        valid_before = s.construction_audit()["valid_obelisk_run"]
        t, _ = s.adapt()
        self.assertEqual(t.construction_audit()["unread_taps"], 2)
        self.assertEqual(valid_before, s.construction_audit()["valid_obelisk_run"])


if __name__ == "__main__":
    unittest.main()


@unittest.skipUnless(HAS_NUMPY, "NumPy/SciPy required for ObeliskSystem tests")
class NonFiniteInputTests(unittest.TestCase):
    def _sys(self):
        n = 6
        cells = [SmoothCell(0.65, 0.30, 2.0 * math.pi * k / n) for k in range(n)]
        s = ObeliskSystem("A", cells, cell_weights=[2.0 * math.pi / n] * n, orders=(16, 12, 32),
                          roughness_scale="none")
        s.set_gaussian_state(0.5 * np.ones(n, complex), 0.1 * np.eye(2 * n))
        return s

    def test_nonfinite_inputs_raise_and_leave_state_untouched(self) -> None:
        s = self._sys()
        b = s.native_port(0)
        bad_port = np.full(s.n_cells, np.nan, dtype=complex)
        calls = [
            lambda: s.classical_port_observe(bad_port, 0.3, 0.1),
            lambda: s.passive_port_observe(bad_port, 0.3, 0.5),
            lambda: s.passive_port_observe(b, 0.3, 0.5, phase=float("nan")),
            lambda: s.passive_port_observe(b, None, 0.5),
            lambda: s.apply_unread_tap(bad_port, 0.5),
            lambda: s.predict_port_reading(b, 0.5, phase=float("nan")),
            lambda: s.predict_classical_port_reading(bad_port, 0.1),
            lambda: s.evolve(float("nan")),
            lambda: s.evolve(0.1, gamma=float("inf")),
            lambda: s.coherent_write(bad_port),
        ]
        m, P = s.mean.copy(), s.P_cl.copy()
        for call in calls:
            with self.assertRaises(ValueError):
                call()
            self.assertTrue(np.array_equal(s.mean, m) and np.array_equal(s.P_cl, P))

    def test_process_noise_rejects_non_hermitian_and_non_symmetric(self) -> None:
        with self.assertRaises(ValueError):
            ProcessNoise.from_complex_diffusion(1j * np.ones((6, 6)))
        with self.assertRaises(ValueError):
            ProcessNoise.from_real_diffusion(np.triu(np.ones((12, 12))))
