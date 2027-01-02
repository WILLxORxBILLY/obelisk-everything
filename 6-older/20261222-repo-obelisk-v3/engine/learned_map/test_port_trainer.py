"""Tests for fixed-basis continuous native-port training (engine/learned_map/port_trainer.py)."""
from __future__ import annotations

import math
import unittest

try:
    import numpy as np
    HAS_NUMPY = True
except ImportError:
    HAS_NUMPY = False

if HAS_NUMPY:
    from engine.coherent_bridge.obelisk_system import ObeliskSystem, ProcessNoise
    from engine.coherent_bridge.smooth_profiles import SmoothCell
    from engine.learned_map.port_trainer import (
        AdmissibleBounds,
        FixedNativeFieldBasis,
        PortStream,
        PortTrainer,
        PortTrainerConfig,
        project_candidate_cell,
        project_candidate_with_grad,
    )


@unittest.skipUnless(HAS_NUMPY, "NumPy/SciPy required for PortTrainer tests")
class PortTrainerTests(unittest.TestCase):
    ORD = (14, 10, 24)

    def _bulk_system(self, n: int = 8, roughness_scale: object = "none") -> ObeliskSystem:
        w = 2.0 * math.pi / n
        cells = [SmoothCell(0.68, 0.28, 2.0 * math.pi * k / n) for k in range(n)]
        return ObeliskSystem(
            "A",
            cells,
            cell_weights=[w] * n,
            orders=self.ORD,
            roughness_scale=roughness_scale,
        )

    def test_requires_fixed_roughness_scale_and_recovers_sampled_ports(self) -> None:
        s_bad = self._bulk_system(8, roughness_scale="low_mode")
        with self.assertRaises(ValueError):
            FixedNativeFieldBasis.from_system(s_bad)

        s = self._bulk_system(8, roughness_scale="none")
        basis = FixedNativeFieldBasis.from_system(s)
        for j in (0, 3, 5):
            proj = project_candidate_cell(basis, s.cells[j], min_coverage=0.99)
            self.assertAlmostEqual(float(proj["coverage"]), 1.0, places=10)
            self.assertLess(float(proj["coverage_residual"]), 1e-10)
            self.assertLess(float(np.linalg.norm(proj["b_m"] - np.real(s.native_port(j)))), 1e-10)

        # Low-coverage cell near apex far outside ring support is rejected by min_coverage
        far_cell = SmoothCell(0.95, 0.85, 0.3)
        with self.assertRaises(ValueError):
            project_candidate_cell(basis, far_cell, min_coverage=0.95)

    def test_candidate_projection_analytic_gradient_matches_finite_difference(self) -> None:
        basis = FixedNativeFieldBasis.from_system(self._bulk_system(8))
        bounds = AdmissibleBounds()
        u0 = np.array([0.3, -0.4, 0.9], dtype=float)
        out = project_candidate_with_grad(basis, u0[0], u0[1], u0[2], bounds)
        eps = 1e-6
        for k in range(3):
            up = u0.copy()
            um = u0.copy()
            up[k] += eps
            um[k] -= eps
            op = project_candidate_with_grad(basis, up[0], up[1], up[2], bounds)
            om = project_candidate_with_grad(basis, um[0], um[1], um[2], bounds)
            fd_b = (op["b_m"] - om["b_m"]) / (2.0 * eps)
            fd_eps = (op["coverage_residual"] - om["coverage_residual"]) / (2.0 * eps)
            self.assertLess(float(np.linalg.norm(out["db_m_du"][:, k] - fd_b)), 1e-7)
            self.assertAlmostEqual(float(out["deps_sq_du"][k]), float(fd_eps), places=7)

    def _simulate_stream(
        self,
        basis: FixedNativeFieldBasis,
        true_cells: list[SmoothCell],
        T: int = 24,
        dt: float = 0.25,
        mode: str = "classical",
        missing_mask: np.ndarray | None = None,
        seed: int = 42,
    ) -> PortStream:
        rng = np.random.default_rng(seed)
        s = ObeliskSystem(
            "A",
            basis.system.cells,
            cell_weights=basis.system.cell_weights,
            orders=self.ORD,
            roughness_scale=basis.system.roughness_scale,
        )
        H = s.build_hamiltonian(poly_coeffs=(0.05, 0.22), residual_mode="antisymmetric", theta_flow=0.25)
        gamma = 0.35
        pn = ProcessNoise.distributed(0.06)
        P0 = s.stationary_covariance(H, gamma=gamma, process_noise=pn)
        # Start from the model's stationary law (mean 0, P_inf): the same declared prior the trainer uses.
        s.set_gaussian_state(np.zeros(s.n_cells, dtype=complex), P0)

        ports = [project_candidate_cell(basis, c)["b_m"].astype(complex) for c in true_cells]
        obs = np.full((T, len(ports)), np.nan, dtype=float)
        phases = np.zeros((T, len(ports)), dtype=float)
        for t in range(T):
            s.evolve(dt, H=H, gamma=gamma, process_noise=pn)
            for e, b_e in enumerate(ports):
                phases[t, e] = 0.15 * e
                if missing_mask is not None and missing_mask[t, e]:
                    continue
                if mode == "classical":
                    pred = s.predict_classical_port_reading(b_e, obs_var=0.05, phase=phases[t, e])
                    y = pred["y_pred"] + math.sqrt(pred["predictive_var"]) * float(rng.normal())
                    s.classical_port_observe(b_e, y_obs=y, obs_var=0.05, phase=phases[t, e])
                else:
                    pred = s.predict_port_reading(b_e, zeta=0.5, obs_var=0.04, phase=phases[t, e])
                    y = pred["y_pred"] + math.sqrt(pred["predictive_var"]) * float(rng.normal())
                    s.passive_port_observe(b_e, y_obs=y, zeta=0.5, obs_var=0.04, phase=phases[t, e])
                obs[t, e] = y
        return PortStream(dts=np.full(T, dt), observations=obs, phases=phases)

    @staticmethod
    def _split(stream: PortStream, t_split: int) -> tuple[PortStream, PortStream]:
        """Split one causal stream into training and its later continuation (validation)."""
        ph = stream.phases
        return (
            PortStream(stream.dts[:t_split], stream.observations[:t_split], None if ph is None else ph[:t_split]),
            PortStream(stream.dts[t_split:], stream.observations[t_split:], None if ph is None else ph[t_split:]),
        )

    def _assert_honest_audit(self, audit: dict) -> None:
        """The replay audit must report exactly what this trainer's likelihood does not invoke."""
        missing = list(audit["missing"])
        self.assertFalse(audit["valid_obelisk_run"])
        self.assertEqual(audit["interior_queries"], 0)
        self.assertEqual(audit["exterior_queries"], 0)
        # The bulk ring is hand-laid, so the replay is audited as declared placement (a fourth entry).
        self.assertEqual(audit["placement_source"], "declared")
        self.assertEqual(len(missing), 4, msg=str(missing))
        self.assertTrue(any("placement_source='declared'" in m for m in missing))
        self.assertTrue(any("interior field" in m for m in missing))
        self.assertTrue(any("exterior field" in m for m in missing))
        self.assertTrue(any("activation" in m for m in missing))
        self.assertGreater(audit["propagations"], 0)
        self.assertGreater(audit["process_noise_steps"], 0)
        self.assertGreater(audit["classical_port_reads"] + audit["passive_port_reads"], 0)

    def test_end_to_end_analytic_gradient_and_obelisk_replay_classical_and_passive(self) -> None:
        basis = FixedNativeFieldBasis.from_system(self._bulk_system(6))
        true_cells = [SmoothCell(0.65, 0.30, 0.2), SmoothCell(0.62, 0.27, 2.3)]
        missing = np.zeros((10, 2), dtype=bool)
        missing[3, 0] = True
        missing[6, 1] = True

        for mode in ("classical", "passive"):
            stream = self._simulate_stream(basis, true_cells, T=10, dt=0.25, mode=mode, missing_mask=missing)
            for cov_mode in ("stationary", "declared"):
                cfg = PortTrainerConfig(
                    observation_mode=mode,
                    poly_degree=2,
                    initial_cov_mode=cov_mode,
                    initial_P0=0.2 * np.eye(2 * basis.n_cells) if cov_mode == "declared" else None,
                    initial_mean=0.4 * (basis.Pi @ np.ones(basis.n_cells)) if cov_mode == "declared" else None,
                    zetas=(0.5, 0.5) if mode == "passive" else None,
                    learn_calibration=True,
                )
                trainer = PortTrainer(basis, n_ports=2, config=cfg)
                theta0 = trainer.init_theta(
                    [SmoothCell(0.60, 0.25, 0.4), SmoothCell(0.58, 0.22, 2.0)],
                    c0=0.08,
                    c1=0.18,
                    c2=-0.02,
                    omega=0.18,
                    gamma=0.32,
                    noise_rates=0.07,
                    obs_vars=0.08,
                    scales=(1.1, 0.9),
                    offsets=(0.05, -0.05),
                )
                # 1. Exact replay parity with ObeliskSystem
                replay = trainer.verify_against_obelisk_system(theta0, stream)
                self.assertLess(replay["nll_diff"], 1e-10)
                self._assert_honest_audit(replay["audit"])

                # 2. Exact end-to-end gradient vs central finite differences across every parameter
                loss, grad, _ = trainer.nll_and_grad(theta0, stream, compute_grad=True)
                self.assertTrue(math.isfinite(loss))
                # Central FD error is O(eps^2 f'''); one gradient entry is ~ -337, so eps = 1e-6 leaves a
                # 7e-6 truncation error (it falls as eps^2 to 2e-7 at eps = 1e-7).
                eps = 1e-7
                fd_grad = np.zeros_like(theta0)
                for k in range(theta0.size):
                    tp = theta0.copy()
                    tm = theta0.copy()
                    tp[k] += eps
                    tm[k] -= eps
                    lp, _, _ = trainer.nll_and_grad(tp, stream, compute_grad=False)
                    lm, _, _ = trainer.nll_and_grad(tm, stream, compute_grad=False)
                    fd_grad[k] = (lp - lm) / (2.0 * eps)
                rel_err = float(np.max(np.abs(grad - fd_grad) / np.maximum(1.0, np.abs(grad))))
                self.assertLess(rel_err, 5e-6, msg=f"mode={mode}, cov={cov_mode}, rel_err={rel_err}")

    def test_declared_sources_and_descriptor_placement_gradient_and_fit(self) -> None:
        basis = FixedNativeFieldBasis.from_system(self._bulk_system(6))
        true_cells = [SmoothCell(0.67, 0.28, 0.1), SmoothCell(0.66, 0.29, 2.1)]
        stream, val_stream = self._split(
            self._simulate_stream(basis, true_cells, T=44, dt=0.25, mode="classical", seed=9), 28
        )

        # Descriptor features (e.g. sensor angle coordinates -> smoothly mapped to cone cell coords, no dense bypass)
        feats = np.array([[1.0, 0.0], [-0.5, 0.86]], dtype=float)
        B_in = np.column_stack([basis.system.native_port(0), basis.system.native_port(2)])
        cfg = PortTrainerConfig(
            observation_mode="classical",
            poly_degree=1,
            initial_cov_mode="stationary",
            noise_mode="declared_sources",
            B_in=B_in,
            min_coverage=0.85,
            max_residual_target=0.10,
        )
        trainer = PortTrainer(basis, n_ports=2, config=cfg, descriptor_features=feats)
        theta0 = trainer.init_theta(
            # Starts must clear the declared coverage gate (min_coverage=0.85) on this 6-cell bulk.
            [SmoothCell(0.67, 0.28, 0.2), SmoothCell(0.67, 0.28, 1.9)],
            c0=0.0,
            c1=0.15,
            omega=0.0,
            gamma=0.25,
            noise_rates=(0.08, 0.08),
            obs_vars=0.1,
        )
        _, grad, _ = trainer.nll_and_grad(theta0, stream, compute_grad=True)
        eps = 1e-6
        fd = np.zeros_like(theta0)
        for k in range(theta0.size):
            tp, tm = theta0.copy(), theta0.copy()
            tp[k] += eps
            tm[k] -= eps
            fd[k] = (trainer.nll_and_grad(tp, stream, False)[0] - trainer.nll_and_grad(tm, stream, False)[0]) / (2 * eps)
        self.assertLess(float(np.max(np.abs(grad - fd))), 5e-6)

        res = trainer.fit(stream, theta0, val_stream=val_stream, maxiter=25)
        init_nll = trainer.nll_and_grad(theta0, stream, False)[0]
        self.assertLess(res["train_nll"], init_nll)
        self.assertTrue(res["coverage_ok"])
        replay = trainer.verify_against_obelisk_system(res["theta"], val_stream)
        self.assertEqual((replay["bulk_placement_source"], replay["port_placement_source"]), ("declared", "trainer_projected_ports"))
        self.assertLess(replay["nll_diff"], 1e-10)
        self._assert_honest_audit(replay["audit"])

    def test_direct_port_placement_improves_validation_nll(self) -> None:
        basis = FixedNativeFieldBasis.from_system(self._bulk_system(6))
        true_cells = [SmoothCell(0.68, 0.28, 0.0), SmoothCell(0.68, 0.28, 2.0 * math.pi / 3.0)]
        stream, val_stream = self._split(
            self._simulate_stream(basis, true_cells, T=92, dt=0.25, mode="classical", seed=11), 32
        )
        # Split the continuation again: validation (selection) and a disjoint held-out test stream.
        val_stream, test_stream = self._split(val_stream, 20)

        cfg = PortTrainerConfig(
            observation_mode="classical",
            poly_degree=1,
            initial_cov_mode="stationary",
            min_coverage=0.85,
            max_residual_target=0.10,
        )
        trainer = PortTrainer(basis, n_ports=2, config=cfg)
        theta0 = trainer.init_theta(
            # Starts must clear the declared coverage gate (min_coverage=0.85) on this 6-cell bulk.
            [SmoothCell(0.68, 0.28, 0.2), SmoothCell(0.68, 0.28, 1.9)],
            c0=0.0,
            c1=0.12,
            omega=0.1,
            gamma=0.25,
            noise_rates=0.08,
            obs_vars=0.12,
        )
        init_val = trainer.validation_nll(theta0, stream, val_stream)
        res = trainer.fit(stream, theta0, val_stream=val_stream, maxiter=35)
        # theta0 is itself a validation-selection candidate, so val_nll <= init_val is near-tautological;
        # the real out-of-selection claim is the disjoint held-out test continuation below.
        self.assertLessEqual(res["val_nll"], init_val)

        def test_nll(theta):
            _, _, i_tr = trainer.nll_and_grad(theta, stream, compute_grad=False)
            _, _, i_va = trainer.nll_and_grad(theta, val_stream, compute_grad=False, initial_state=i_tr["final_state"])
            _, _, i_te = trainer.nll_and_grad(
                theta, test_stream, compute_grad=False, initial_state=i_va["final_state"])
            return float(i_te["nll"])

        te0, te1 = test_nll(theta0), test_nll(res["theta"])
        self.assertTrue(math.isfinite(te0) and math.isfinite(te1))
        self.assertLess(te1, te0)
        self.assertTrue(res["coverage_ok"])
        self.assertEqual(res["selection"], "validation_nll")
        self.assertEqual(res["validation_start"], "continue")

        # The returned theta is the feasible iterate with the lowest continued-validation NLL.
        self.assertAlmostEqual(res["val_nll"], trainer.validation_nll(res["theta"], stream, val_stream), places=10)
        self.assertTrue(np.all(res["coverages"] >= cfg.min_coverage))

        # Continued validation starts from the end-of-training belief, not the prior.
        _, _, tr_info = trainer.nll_and_grad(res["theta"], stream, compute_grad=False)
        cont = trainer.nll_and_grad(res["theta"], val_stream, False, initial_state=tr_info["final_state"])[2]["nll"]
        restart = trainer.nll_and_grad(res["theta"], val_stream, False)[2]["nll"]
        self.assertAlmostEqual(res["val_nll"], cont, places=10)
        self.assertNotAlmostEqual(cont, restart, places=6)

        replay = trainer.verify_against_obelisk_system(res["theta"], val_stream)
        self.assertLess(replay["nll_diff"], 1e-10)
        self._assert_honest_audit(replay["audit"])

    def test_declared_initial_belief_and_coverage_gate(self) -> None:
        basis = FixedNativeFieldBasis.from_system(self._bulk_system(6))
        n2 = 2 * basis.n_cells
        # No silent initial belief: declared mode needs both pieces; stationary mode fixes mean 0.
        with self.assertRaises(ValueError):
            PortTrainerConfig(initial_cov_mode="declared", initial_P0=np.eye(n2))
        with self.assertRaises(ValueError):
            PortTrainerConfig(initial_cov_mode="declared", initial_mean=np.ones(basis.n_cells))
        with self.assertRaises(ValueError):
            PortTrainerConfig(initial_cov_mode="stationary", initial_mean=np.ones(basis.n_cells))
        with self.assertRaises(ValueError):
            PortTrainerConfig(min_coverage=0.9, max_residual_target=0.15)

        cfg = PortTrainerConfig(min_coverage=0.9, max_residual_target=0.05)
        trainer = PortTrainer(basis, n_ports=1, config=cfg)
        mu0, P0 = trainer.initial_belief(trainer.init_theta([SmoothCell(0.68, 0.28, 0.0)]))
        self.assertEqual(float(np.max(np.abs(mu0))), 0.0)
        self.assertGreater(float(np.trace(P0)), 0.0)

        # A port the bulk barely represents is refused for scoring, not normalized into a reliable port.
        far = trainer.init_theta([SmoothCell(0.94, 0.85, 0.3)])
        stream = PortStream(dts=np.full(4, 0.25), observations=np.zeros((4, 1)))
        cov = trainer.nll_and_grad(far, stream, False, enforce_coverage=False)[2]["coverages"][0]
        self.assertLess(cov, cfg.min_coverage)
        with self.assertRaises(ValueError):
            trainer.nll_and_grad(far, stream, compute_grad=False)
        with self.assertRaises(ValueError):
            trainer.verify_against_obelisk_system(far, stream)
        with self.assertRaises(ValueError):
            trainer.nll_and_grad(far, stream, compute_grad=True, initial_state=(mu0, P0))


if __name__ == "__main__":
    unittest.main()


@unittest.skipUnless(HAS_NUMPY, "NumPy/SciPy required for PortTrainer tests")
class PortTrainerInputValidationTests(unittest.TestCase):
    def _trainer(self):
        w = 2.0 * math.pi / 6
        cells = [SmoothCell(0.68, 0.28, 2.0 * math.pi * k / 6) for k in range(6)]
        s = ObeliskSystem("A", cells, cell_weights=[w] * 6, orders=(14, 10, 24), roughness_scale="none")
        return PortTrainer(FixedNativeFieldBasis.from_system(s), n_ports=2)

    def test_stream_and_init_inputs_are_rejected_not_repaired(self) -> None:
        tr = self._trainer()
        dts = np.full(4, 0.2)
        with self.assertRaises(ValueError):
            PortStream(dts, np.full((4, 2), np.inf))
        with self.assertRaises(ValueError):
            PortStream(dts, np.zeros((4, 2)), phases=np.zeros(4))
        with self.assertRaises(ValueError):
            PortStream(dts, np.zeros((4, 2)), drives=np.zeros((3, 6), complex))
        cells = [SmoothCell(0.68, 0.28, 0.1), SmoothCell(0.68, 0.28, 2.0)]
        th = tr.init_theta(cells)
        with self.assertRaises(ValueError):  # extra sensor column must not be dropped silently
            tr.nll_and_grad(th, PortStream(dts, np.zeros((4, 3))), compute_grad=False)
        with self.assertRaises(ValueError):  # nothing to fit
            tr.fit(PortStream(dts, np.full((4, 2), np.nan)), th)
        for kw in ({"gamma": -1.0}, {"noise_rates": -0.1}, {"obs_vars": 0.0}):
            with self.assertRaises(ValueError):
                tr.init_theta(cells, **kw)
        with self.assertRaises(ValueError):  # d = 0.01 < d_min would be relocated
            tr.init_theta([SmoothCell(0.5, 0.49, 0.3), cells[1]])
        with self.assertRaises(ValueError):
            tr.init_theta([SmoothCell(0.99, 0.2, 0.3), cells[1]])
        with self.assertRaises(ValueError):
            PortTrainerConfig(initial_cov_mode="declared", initial_mean=np.zeros(6, complex),
                              initial_P0=-np.eye(12))
