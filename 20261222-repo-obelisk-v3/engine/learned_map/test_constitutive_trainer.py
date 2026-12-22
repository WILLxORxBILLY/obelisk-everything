"""Tests for ConstitutivePortTrainer (multi-scale cells, drive ports, z gradients, engine replay)."""
from __future__ import annotations

import inspect
import math
import unittest

try:
    import numpy as np
    HAS_NUMPY = True
except ImportError:
    HAS_NUMPY = False

if HAS_NUMPY:
    from engine.coherent_bridge.constitutive_memory import ConstitutiveMemorySystem
    from engine.coherent_bridge.obelisk_system import ApexReference, ObeliskSystem
    from engine.coherent_bridge.smooth_profiles import SmoothCell
    from engine.learned_map.constitutive_trainer import (
        ConstitutiveEpisode,
        ConstitutivePortTrainer,
        ConstitutiveTrainerConfig,
        multiscale_bulk_cells,
    )
    from engine.learned_map.port_trainer import FixedNativeFieldBasis, PortStream, project_candidate_cell


@unittest.skipUnless(HAS_NUMPY, "NumPy/SciPy required for ConstitutivePortTrainer tests")
class ConstitutivePortTrainerTests(unittest.TestCase):
    ORD = (14, 10, 24)

    def _basis(self, n: int = 6) -> FixedNativeFieldBasis:
        cells = multiscale_bulk_cells(n)
        s = ObeliskSystem("A", cells, cell_weights=[2.0 * math.pi / n] * n, orders=self.ORD, roughness_scale="none")
        return FixedNativeFieldBasis.from_system(s)

    def test_multiscale_cells_have_varied_depths_and_wide_span_cells(self) -> None:
        cells = multiscale_bulk_cells(9)
        self.assertGreater(len({round(c.a, 4) for c in cells}), 1)
        self.assertGreater(len({round(c.departure, 4) for c in cells}), 1)
        self.assertTrue(any(c.span > math.log(2.0) for c in cells))

    def test_constitutive_gradient_replay_and_retention_equilibria(self) -> None:
        basis = self._basis(6)
        cfg = ConstitutiveTrainerConfig(
            pairs=((0, 1), (2, 3)),
            port_basis="native",
            poly_degree=1,
            learn_calibration=True,
            learn_z0=True,
            min_coverage=0.75,
        )
        feats = np.array([[1.0, 0.0], [-0.5, 0.86]], dtype=float)
        trainer = ConstitutivePortTrainer(basis, n_ports=2, config=cfg, descriptor_features=feats, n_drive_ports=1)

        c0_init = basis.system.cells[0]
        c1_init = basis.system.cells[2]
        c_drv = basis.system.cells[1]
        th0 = trainer.init_theta(
            [c0_init, c1_init],
            initial_drive_cells=[c_drv],
            c0=0.05, c1=0.2, omega=0.1,
            kappa_slack=0.6, alpha=0.35, z0=(-0.8, -0.5),
            noise_rates=0.04, obs_vars=0.08, drive_gains=(1.2,),
        )
        # Generate a short causal stream with drives
        rng = np.random.default_rng(7)
        controls = np.zeros((10, 1), dtype=float)
        controls[1, 0] = 2.0
        controls[4, 0] = -1.5
        obs = rng.normal(scale=0.5, size=(10, 2))
        obs[3, 0] = np.nan
        stream = PortStream(dts=np.full(10, 0.2), observations=obs)

        # Replay parity with ConstitutiveMemorySystem
        rep = trainer.verify_against_engine(th0, stream, controls=controls)
        self.assertLess(rep["nll_diff"], 1e-10)
        self.assertLess(rep["z_diff"], 1e-12)
        self.assertGreater(rep["kappa"], 0.05)

        # Exact reverse-mode gradient vs central finite differences across every parameter (including z0, alpha, kappa, drive ports)
        loss, grad, _ = trainer.nll_and_grad(th0, stream, controls=controls, compute_grad=True)
        eps = 1e-6
        fd = np.zeros_like(th0)
        for k in range(th0.size):
            tp, tm = th0.copy(), th0.copy()
            tp[k] += eps
            tm[k] -= eps
            fd[k] = (
                trainer.nll_and_grad(tp, stream, controls=controls, compute_grad=False)[0]
                - trainer.nll_and_grad(tm, stream, controls=controls, compute_grad=False)[0]
            ) / (2.0 * eps)
        rel_err = float(np.max(np.abs(grad - fd) / np.maximum(1.0, np.abs(grad))))
        self.assertLess(rel_err, 5e-6, msg=f"constitutive gradient rel_err={rel_err}")

        # Unfreeze z changes z_trace vs frozen z
        _, info_free = trainer._forward_trajectory(th0, stream, controls=controls, freeze_z=False)
        _, info_frz = trainer._forward_trajectory(th0, stream, controls=controls, freeze_z=True)
        self.assertGreater(float(np.max(np.abs(info_free["z_trace"] - info_frz["z_trace"]))), 1e-2)

        # Equilibrium stability check reports valid coupled eigenvalues at solved fixed points
        eq = trainer.check_retention_equilibria(th0)
        self.assertEqual(len(eq), 2)
        for row in eq:
            self.assertLess(row["fixed_point_residual"], 1e-8)
            self.assertEqual(row["status"], "certified")

    def test_fit_independent_episodes_restarts_belief_and_memory(self) -> None:
        basis = self._basis(3)
        config = ConstitutiveTrainerConfig(
            pairs=((0, 1),), port_basis="native", validation_start="restart",
        )
        trainer = ConstitutivePortTrainer(basis, 1, config, n_drive_ports=1)
        theta = trainer.init_theta(
            [basis.system.cells[0]], initial_drive_cells=[basis.system.cells[1]],
        )
        first = ConstitutiveEpisode(
            PortStream(np.array([0.15, 0.15]), np.array([[0.7], [np.nan]])),
            np.array([[1.2], [0.0]]),
        )
        second = ConstitutiveEpisode(
            PortStream(np.array([0.15]), np.array([[-0.5]])),
            np.array([[-1.4]]),
        )
        fit = trainer.fit((first, second), theta, val_stream=(second,), maxiter=1)
        scores = []
        for episode, recorded in zip((first, second), fit["episode_results"]):
            _, _, independent = trainer.nll_and_grad(
                fit["theta"], episode.stream, controls=episode.controls, compute_grad=False,
            )
            scores.append(independent["nll"])
            self.assertAlmostEqual(recorded["nll"], independent["nll"], places=12)
            np.testing.assert_allclose(recorded["z_trace"], independent["z_trace"])
        self.assertAlmostEqual(fit["train_nll"], sum(scores), places=12)
        self.assertAlmostEqual(fit["val_nll"], scores[1], places=12)
        continued = trainer.nll_and_grad(
            fit["theta"], second.stream, controls=second.controls, compute_grad=False,
            initial_state=fit["episode_results"][0]["final_state"],
        )[2]
        self.assertGreater(abs(continued["nll"] - scores[1]), 1e-5)

    def test_fit_improves_continued_validation_nll(self) -> None:
        basis = self._basis(6)
        cfg = ConstitutiveTrainerConfig(
            pairs=((0, 1),),
            port_basis="native",
            poly_degree=1,
            learn_calibration=True,
            learn_z0=False,
            min_coverage=0.7,
        )
        trainer = ConstitutivePortTrainer(basis, n_ports=2, config=cfg)
        true_ports = [basis.system.cells[0], basis.system.cells[3]]
        th_true = trainer.init_theta(
            true_ports, c0=0.05, c1=0.18, omega=0.15, kappa_slack=0.7, alpha=0.4,
            noise_rates=0.05, obs_vars=0.06,
        )
        # Simulate causal observations from ConstitutiveMemorySystem
        rng = np.random.default_rng(13)
        T_all = 60
        dts = np.full(T_all, 0.2)
        # Generate via engine replay
        empty = PortStream(dts=dts, observations=np.full((T_all, 2), np.nan))
        rep = trainer.verify_against_engine(th_true, empty, fixed_z0=np.array([-0.8]))
        cm = rep["engine"]
        p_true = trainer.unpack(th_true, fixed_z0=np.array([-0.8]))
        cm.z = np.array([-0.8])
        cm.set_gaussian_state(np.zeros(cm.n_cells, dtype=complex),
                              cm.stationary_covariance(p_true["H"], process_noise=p_true["process_noise"], K_loss=cm.generator()))
        ports = [project_candidate_cell(basis, c)["b_m"].astype(complex) for c in true_ports]
        obs = np.zeros((T_all, 2))
        for t in range(T_all):
            cm.step(0.2, H=p_true["H"], process_noise=p_true["process_noise"])
            for e in range(2):
                pr = cm.predict_classical_port_reading(ports[e], obs_var=float(p_true["obs_vars"][e]))
                y = pr["y_pred"] + math.sqrt(pr["predictive_var"]) * float(rng.normal())
                cm.classical_port_observe(ports[e], y_obs=y, obs_var=float(p_true["obs_vars"][e]))
                obs[t, e] = y

        tr_stream = PortStream(dts=dts[:30], observations=obs[:30])
        va_stream = PortStream(dts=dts[30:40], observations=obs[30:40])
        # Disjoint held-out continuation after validation (never used for fitting or selection).
        te_stream = PortStream(dts=dts[40:], observations=obs[40:])
        th0 = trainer.init_theta(
            [basis.system.cells[1], basis.system.cells[4]],
            c0=0.0, c1=0.12, omega=0.0, kappa_slack=0.4, alpha=0.2,
            noise_rates=0.08, obs_vars=0.12,
        )
        init_val = trainer.validation_nll(th0, tr_stream, va_stream, fixed_z0=np.array([-0.8]))
        res = trainer.fit(tr_stream, th0, val_stream=va_stream, maxiter=15, fixed_z0=np.array([-0.8]))
        # theta0 is itself a validation-selection candidate, so val_nll <= init_val is only a
        # sanity check; the real claim is on the disjoint held-out test continuation below.
        self.assertLessEqual(res["val_nll"], init_val)
        fz = np.array([-0.8])

        def test_nll(theta):
            _, i_tr = trainer._forward_trajectory(theta, tr_stream, fixed_z0=fz, enforce_coverage=True)
            _, i_va = trainer._forward_trajectory(
                theta, va_stream, initial_state=i_tr["final_state"], fixed_z0=fz, enforce_coverage=True)
            _, i_te = trainer._forward_trajectory(
                theta, te_stream, initial_state=i_va["final_state"], fixed_z0=fz, enforce_coverage=True)
            return float(i_te["nll"])

        te0, te1 = test_nll(th0), test_nll(res["theta"])
        self.assertTrue(math.isfinite(te0) and math.isfinite(te1))
        self.assertLess(te1, te0)
        ver = trainer.verify_against_engine(res["theta"], tr_stream, fixed_z0=np.array([-0.8]))
        self.assertLess(ver["nll_diff"], 1e-10)

    def test_mixture_likelihood_vs_collapsed_gaussian(self) -> None:
        """Verify K=2 uses exact component log-likelihoods + logsumexp, not collapsed aggregate Gaussian."""
        basis = self._basis(6)
        cfg = ConstitutiveTrainerConfig(
            pairs=((0, 1),),
            port_basis="native",
            n_components=2,
            learn_calibration=True,
            learn_z0=False,
            min_coverage=0.5,
        )
        # Construct component means that produce predictive means -2 and +2 on port 0,
        # with predictive variance 0.25 each (by setting obs_var=0.25 and tiny process noise).
        c0 = basis.system.cells[0]
        b0 = project_candidate_cell(basis, c0)["b_m"]
        norm_b2 = float(np.dot(b0, b0))
        m_pos = np.concatenate([(2.0 * math.sqrt(2.0) / norm_b2) * b0, np.zeros(6, dtype=float)])
        trainer = ConstitutivePortTrainer(
            basis, n_ports=1, config=cfg, initial_component_means=[-m_pos, m_pos], initial_weights=[0.5, 0.5]
        )
        th = trainer.init_theta([c0], c0=0.0, c1=0.01, kappa_slack=0.5, alpha=0.0, noise_rates=1e-8, obs_vars=0.25)
        stream = PortStream(dts=np.array([0.0]), observations=np.array([[0.0]]))
        nll, _, info = trainer.nll_and_grad(th, stream, compute_grad=False)
        # 0.5*N(-2, 0.25) + 0.5*N(2, 0.25) at y=0 has NLL = -log(exp(-8)/sqrt(0.5*pi)) ~ 8.22579,
        # whereas the collapsed aggregate Gaussian N(0, 4.25) has NLL ~ 1.6423.
        expected_mix_nll = -math.log(math.exp(-0.5 * (4.0 / 0.25)) / math.sqrt(2.0 * math.pi * 0.25))
        self.assertAlmostEqual(nll, expected_mix_nll, places=3)
        self.assertGreater(nll, 8.0)
        rep = trainer.verify_against_engine(th, stream, fixed_z0=np.array([-1.0]))
        self.assertLess(rep["nll_diff"], 1e-10)

    def test_clock_and_sensor_order_invariance(self) -> None:
        """Elapsed time advances z once per bin; permuting simultaneous sensors preserves posterior & z."""
        basis = self._basis(6)
        cfg = ConstitutiveTrainerConfig(
            pairs=((0, 1), (2, 3)),
            port_basis="native",
            n_components=2,
            learn_calibration=True,
            learn_z0=True,
            min_coverage=0.5,
        )
        cells4 = [basis.system.cells[i] for i in (0, 2, 4, 5)]
        tr_a = ConstitutivePortTrainer(basis, n_ports=4, config=cfg)
        perm = [2, 0, 3, 1]
        tr_b = ConstitutivePortTrainer(
            basis, n_ports=4, config=cfg,
            initial_component_means=tr_a.initial_means_r, initial_weights=tr_a.w0,
        )
        ov = np.array([0.08, 0.12, 0.15, 0.20])
        sc = np.array([1.1, 0.9, 1.3, 0.8])
        of = np.array([0.1, -0.2, 0.05, 0.3])
        th_a = tr_a.init_theta(cells4, c0=0.05, c1=0.2, kappa_slack=0.5, alpha=0.35, z0=(-0.7, -0.4),
                               noise_rates=0.05, obs_vars=ov, scales=sc, offsets=of)
        th_b = tr_b.init_theta([cells4[i] for i in perm], c0=0.05, c1=0.2, kappa_slack=0.5, alpha=0.35, z0=(-0.7, -0.4),
                               noise_rates=0.05, obs_vars=ov[perm], scales=sc[perm], offsets=of[perm])
        rng = np.random.default_rng(19)
        obs = rng.normal(scale=0.6, size=(6, 4))
        obs[2, 1] = np.nan
        obs[4, 3] = np.nan
        dts = np.full(6, 0.25)
        nll_a, _, info_a = tr_a.nll_and_grad(th_a, PortStream(dts=dts, observations=obs), compute_grad=False)
        nll_b, _, info_b = tr_b.nll_and_grad(th_b, PortStream(dts=dts, observations=obs[:, perm]), compute_grad=False)
        self.assertLess(abs(nll_a - nll_b), 1e-11)
        self.assertLess(float(np.max(np.abs(info_a["z_trace"] - info_b["z_trace"]))), 1e-11)
        self.assertLess(float(np.max(np.abs(info_a["w_trace"] - info_b["w_trace"]))), 1e-11)

        # Number of observed channels in a bin must not advance z extra steps
        obs_1 = obs.copy()
        obs_1[:, 1:] = np.nan
        obs_all_nan = np.full_like(obs, np.nan)
        _, _, info_nan = tr_a.nll_and_grad(th_a, PortStream(dts=dts, observations=obs_all_nan), compute_grad=False)
        # At t=0 before conditioning, z_trace[0] only depends on elapsed dt[0] if observations are at t=0, wait:
        # at t=0, z advances once over dt[0], then sensors are assimilated with z fixed -> z_trace[0] is identical!
        self.assertLess(float(np.max(np.abs(info_a["z_trace"][0] - info_nan["z_trace"][0]))), 1e-12)

    def test_learned_bulk_and_mixture_gradients_and_replay(self) -> None:
        """Full central-FD gradient check with learn_bulk=True and n_components=2, plus ConstitutiveCoherentMixture replay."""
        basis = self._basis(4)
        cfg = ConstitutiveTrainerConfig(
            pairs=((0, 2),),
            port_basis="native",
            n_components=2,
            learn_bulk=True,
            learn_calibration=True,
            learn_z0=True,
            min_coverage=0.5,
        )
        trainer = ConstitutivePortTrainer(basis, n_ports=2, config=cfg)
        th0 = trainer.init_theta(
            [basis.system.cells[0], basis.system.cells[2]],
            c0=0.05, c1=0.2, omega=0.1, kappa_slack=0.5, alpha=0.3, z0=-0.6,
            noise_rates=0.05, obs_vars=0.1,
        )
        rng = np.random.default_rng(29)
        obs = rng.normal(scale=0.4, size=(5, 2))
        obs[2, 0] = np.nan
        stream = PortStream(dts=np.full(5, 0.2), observations=obs)

        rep = trainer.verify_against_engine(th0, stream)
        self.assertLess(rep["nll_diff"], 1e-10)
        self.assertLess(rep["z_diff"], 1e-12)
        self.assertLess(rep["w_diff"], 1e-12)
        self.assertEqual(rep["audit"]["placement_source"], "learned")

        _, grad, _ = trainer.nll_and_grad(th0, stream, compute_grad=True)
        eps = 1e-6
        fd = np.zeros_like(th0)
        for k in range(th0.size):
            tp, tm = th0.copy(), th0.copy()
            tp[k] += eps
            tm[k] -= eps
            fd[k] = (
                trainer.nll_and_grad(tp, stream, compute_grad=False)[0]
                - trainer.nll_and_grad(tm, stream, compute_grad=False)[0]
            ) / (2.0 * eps)
        rel_err = float(np.max(np.abs(grad - fd) / np.maximum(1.0, np.abs(grad))))
        self.assertLess(rel_err, 5e-5, msg=f"bulk+mixture gradient rel_err={rel_err}")

    def test_drive_port_noise_gradient_and_apex_replay(self) -> None:
        cells = multiscale_bulk_cells(3)
        system = ObeliskSystem(
            "A", cells, orders=self.ORD, roughness_scale="none",
            reference=ApexReference(-2.0, "trainer replay test", resolution=(1, 2), window=8, quadrature=(20, 18, 32)),
        )
        basis = FixedNativeFieldBasis.from_system(system)
        config = ConstitutiveTrainerConfig(
            pairs=((0, 1),), port_basis="effect", noise_mode="drive_ports",
            n_components=2,
        )
        trainer = ConstitutivePortTrainer(basis, n_ports=2, config=config, n_drive_ports=2)
        theta = trainer.init_theta(
            [cells[0], cells[2]], initial_drive_cells=[cells[1], cells[2]],
            noise_rates=[0.08, 0.13], z0=-0.5,
        )
        stream = PortStream(np.full(3, 0.2), np.array([[0.2, 0.3], [-0.1, 0.2], [0.1, -0.5]]))
        controls = np.array([[0.8, 0.0], [0.0, 0.0], [0.0, -0.6]])

        replay = trainer.verify_against_engine(theta, stream, controls=controls)
        self.assertLess(replay["nll_diff"], 1e-10)
        self.assertLess(replay["z_diff"], 1e-12)
        self.assertLess(replay["w_diff"], 1e-12)
        decoded = trainer.unpack(theta)
        _, gradient, info = trainer.nll_and_grad(theta, stream, controls=controls)
        np.testing.assert_allclose(decoded["B_in_proj"], np.column_stack(info["drive_ports"]))

        epsilon = 1e-6
        finite_difference = np.zeros_like(theta)
        for i in range(theta.size):
            plus, minus = theta.copy(), theta.copy()
            plus[i] += epsilon
            minus[i] -= epsilon
            upper = trainer.nll_and_grad(plus, stream, controls=controls, compute_grad=False)[0]
            lower = trainer.nll_and_grad(minus, stream, controls=controls, compute_grad=False)[0]
            finite_difference[i] = (upper - lower) / (2.0 * epsilon)
        np.testing.assert_allclose(gradient, finite_difference, atol=2e-5, rtol=1e-5)

    def test_r_bg_validation_rejects_non_hermitian_or_non_psd(self) -> None:
        with self.assertRaises(ValueError):
            ConstitutiveTrainerConfig(pairs=((0, 1),), R_bg=np.array([[1.0, 1.0], [0.0, 1.0]]))
        with self.assertRaises(ValueError):
            ConstitutiveTrainerConfig(pairs=((0, 1),), R_bg=np.diag([1.0, -0.1]))
        with self.assertRaises(ValueError):
            ConstitutiveTrainerConfig(pairs=((0, 1),), port_basis="invalid")

    def test_effect_port_basis_gradients_replay_and_retention(self) -> None:
        """Verify port_basis='effect' (Parseval R-037) matches ConstitutiveMemorySystem replay & FD gradients."""
        basis = self._basis(4)
        cfg = ConstitutiveTrainerConfig(
            pairs=((0, 2),),
            port_basis="effect",
            n_components=2,
            learn_bulk=True,
            learn_calibration=True,
            learn_z0=True,
            min_coverage=0.5,
        )
        trainer = ConstitutivePortTrainer(basis, n_ports=2, config=cfg)
        th0 = trainer.init_theta(
            [basis.system.cells[0], basis.system.cells[2]],
            c0=0.05, c1=0.2, omega=0.1, kappa_slack=0.5, alpha=0.35, z0=-0.6,
            noise_rates=0.05, obs_vars=0.1,
        )
        rng = np.random.default_rng(31)
        obs = rng.normal(scale=0.4, size=(4, 2))
        stream = PortStream(dts=np.full(4, 0.2), observations=obs)
        rep = trainer.verify_against_engine(th0, stream)
        self.assertLess(rep["nll_diff"], 1e-10)
        self.assertLess(rep["z_diff"], 1e-12)
        self.assertEqual(rep["engine"].constitutive.port_basis, "effect")

        _, grad, _ = trainer.nll_and_grad(th0, stream, compute_grad=True)
        eps = 1e-6
        fd = np.zeros_like(th0)
        for k in range(th0.size):
            tp, tm = th0.copy(), th0.copy()
            tp[k] += eps
            tm[k] -= eps
            fd[k] = (
                trainer.nll_and_grad(tp, stream, compute_grad=False)[0]
                - trainer.nll_and_grad(tm, stream, compute_grad=False)[0]
            ) / (2.0 * eps)
        rel_err = float(np.max(np.abs(grad - fd) / np.maximum(1.0, np.abs(grad))))
        self.assertLess(rel_err, 5e-5, msg=f"effect-basis gradient rel_err={rel_err}")

        eq = trainer.check_retention_equilibria(th0)
        self.assertEqual(len(eq), 2)
        for row in eq:
            self.assertLess(row["fixed_point_residual"], 1e-8)
            self.assertEqual(row["status"], "certified")


if __name__ == "__main__":
    unittest.main()
