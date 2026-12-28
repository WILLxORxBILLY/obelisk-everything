"""Sum-and-difference coactivity acquisition, and the mirror's failure to act on the modes."""
from __future__ import annotations

import math
import unittest

try:
    import numpy as np
    from engine.coherent_bridge import noisy_memory as nm
    from engine.coherent_bridge.coactivity_acquisition import (
        CostLedger,
        FrozenSource,
        KnownModel,
        allocate,
        curve_is_strictly_monotone,
        draw_fixed_port,
        estimate_likelihood,
        homodyne_row,
        ideal_two_port_n_var,
        local_homodyne,
        optimal_n_var,
        run_second_moment,
        select_robust_port,
        source_at,
        three_port_reading_design,
        two_port_design,
        variance_curve,
    )
    from engine.coherent_bridge.constitutive_memory import g_coupling
    from engine.coherent_bridge.mode_mirror import mirror_on_active_modes
    from engine.coherent_bridge.obelisk_system import ProcessNoise, anomalous_covariance, complex_covariance
    from engine.coherent_bridge.test_noisy_memory import _H, _sys
    HAVE = True
except ImportError:
    HAVE = False


def _fixture():
    system = _sys()
    H = _H(system)
    rng = np.random.default_rng(11)
    drawn = rng.normal(size=(8, 8))
    noise = ProcessNoise.from_real_diffusion(0.05 * drawn @ drawn.T)
    coupling = float(g_coupling(np.array([0.4]), system.alpha)[0])
    template = system.templates[0].copy()
    pi = system.Pi.copy()
    ports = (system.ports[0][0].copy(), system.ports[0][1].copy())

    def K(g: float) -> np.ndarray:
        return system.k0 * pi.astype(complex) - float(g) * template

    def P(g: float) -> np.ndarray:
        return system.stationary_covariance(H, process_noise=noise, K_loss=K(g))

    def q_of(g: float) -> float:
        return float(0.5 * np.real(np.trace(template @ complex_covariance(P(g)))))

    def kappa(g: float) -> float:
        herm = 0.5 * (K(g) + K(g).conj().T)
        return float(np.linalg.eigvalsh(herm).min())

    model = KnownModel(system.k0, template, pi, H, noise, ports, P, q_of, kappa, (-1.0, 1.2))
    P_true = P(coupling)
    C = complex_covariance(P_true)
    energy = float(np.real(np.trace(C)))

    def intensity(direction: np.ndarray) -> float:
        b = direction / np.linalg.norm(direction)
        return float(np.real(np.vdot(b, C @ b)))

    source = FrozenSource(
        model, coupling, P_true, energy, 1.0 / kappa(coupling),
        lambda setting: model.variance(coupling, setting), intensity)
    system.set_gaussian_state(np.zeros(system.dim, dtype=complex), P_true)
    return system, model, source


@unittest.skipUnless(HAVE, "NumPy/SciPy required")
class SumDifferenceAcquisitionTests(unittest.TestCase):
    def test_population_identity_matches_the_instrument_and_the_ideal_variance(self) -> None:
        system, model, source = _fixture()
        be, bf = model.ports
        self.assertGreater(float(np.linalg.norm(anomalous_covariance(source.covariance))), 1e-3)
        for kind, nu in (("homodyne", 0.55), ("classical", 0.05)):
            design = two_port_design(be, bf, kind=kind, obs_var=0.05)
            moments = np.array([model.variance(source.coupling, s) for s in design.settings])
            q_hat = design.constant + np.array([s.coefficient for s in design.settings]) @ moments
            self.assertAlmostEqual(q_hat, model.q_of(source.coupling), places=10)
            # The row is the engine's homodyne row, not a private quadratic form.
            s0 = design.settings[0]
            pred = (system.predict_port_reading(s0.direction, zeta=0.0, phase=s0.phase, obs_var=0.05)
                    if kind == "homodyne" else
                    system.predict_classical_port_reading(s0.direction, 0.05, phase=s0.phase, scale=math.sqrt(2.0)))
            h = homodyne_row(s0.direction, s0.phase, kind, s0.zeta, s0.scale)
            self.assertAlmostEqual(float(h @ source.covariance @ h) + nu, pred["predictive_var"], places=10)
            Ie = float(np.real(np.vdot(be, complex_covariance(source.covariance) @ be)))
            If = float(np.real(np.vdot(bf, complex_covariance(source.covariance) @ bf)))
            got = optimal_n_var([s.coefficient for s in design.settings], moments)
            self.assertAlmostEqual(got, ideal_two_port_n_var(Ie, If, nu), places=9)
            three = three_port_reading_design(be, bf, kind=kind, obs_var=0.05)
            three_moments = np.array([model.variance(source.coupling, s) for s in three.settings])
            three_q = three.constant + np.array([s.coefficient for s in three.settings]) @ three_moments
            self.assertAlmostEqual(three_q, model.q_of(source.coupling), places=10)
        with self.assertRaisesRegex(ValueError, "degenerate"):
            two_port_design(be, be)

    def test_allocation_and_shot_counts_against_the_stated_predictions(self) -> None:
        _system, model, source = _fixture()
        be, bf = model.ports
        slope = nm.coactivity_slope(_system, source.coupling, model.process_noise, model.hamiltonian)["slope"]
        self.assertGreater(slope, 0.0)

        def shots(design, sigma_g: float) -> int:
            moments = [model.variance(source.coupling, s) for s in design.settings]
            nvar = optimal_n_var([s.coefficient for s in design.settings], moments)
            return math.ceil(nvar / (sigma_g * slope) ** 2)

        hom = shots(two_port_design(be, bf, kind="homodyne", obs_var=0.05), 0.05)
        classical = shots(two_port_design(be, bf, kind="classical", obs_var=0.05), 0.05)
        three = shots(three_port_reading_design(be, bf, kind="homodyne", obs_var=0.05), 0.05)
        # Predictions from the previous rounded fixture, checked rather than copied in.
        self.assertGreater(hom, 65_000)
        self.assertLess(hom, 75_000)
        self.assertGreater(classical, 3_000)
        self.assertLess(classical, 3_600)
        self.assertGreater(three, 300_000)
        self.assertGreater(three, 4 * hom)
        info = local_homodyne(model, source.coupling, nu=0.55)
        fisher_shots = math.ceil(1.0 / (info["fisher"] * 0.05 ** 2))
        self.assertLess(fisher_shots, hom / 2)
        grid = np.linspace(*model.bracket, 17)
        curve = variance_curve(model, info["port"], 0.55, grid)
        self.assertTrue(curve_is_strictly_monotone(curve))
        # A second phase of the same port is a different row; the selected port stays fixed.
        self.assertEqual(info["port"].shape, (model.pi.shape[0],))

    def test_estimator_uses_readings_and_a_pilot_and_covers_the_coupling(self) -> None:
        _system, model, source = _fixture()
        design = two_port_design(*model.ports, kind="homodyne", obs_var=0.05)
        # Scramble the live state. The source draws from the frozen law it already holds.
        _system.P_cl = np.eye(2 * _system.dim)
        rng = np.random.default_rng(5)
        errors = []
        covered = 0
        trials = 16
        total = 4000
        for _ in range(trials):
            est, ledger, _main = run_second_moment(source, design, total_shots=total,
                                                   pilot_per_series=4, rng=rng)
            errors.append(est.g_hat - source.coupling)
            covered += int(est.g_interval[0] <= source.coupling <= est.g_interval[1])
            self.assertEqual(ledger.n_preparations, total)
            self.assertEqual(ledger.n_readings, total)
            self.assertEqual(ledger.pilot_readings + ledger.main_readings, total)
            self.assertGreater(ledger.pilot_readings, 0)
            self.assertEqual(ledger.settling_time, 0.0)
            self.assertGreater(ledger.preparation_energy, 0.0)
            self.assertGreater(ledger.extracted_energy, 0.0)
            self.assertGreater(ledger.damping_time, 0.0)
            self.assertEqual(int(est.allocation.sum()), total - ledger.pilot_readings)
        errors = np.asarray(errors)
        self.assertLess(abs(float(errors.mean())), 0.15)
        # A floor on this sample. It does not validate the nominal 95% plug-in level.
        self.assertGreater(covered / trials, 0.75)
        # Same budget, three designs. The likelihood port is chosen from a pilot, then frozen.
        self._compare_designs(model, source)

    def _compare_designs(self, model, source) -> None:
        be, bf = model.ports
        rng = np.random.default_rng(9)
        budget = 800
        two_err, three_err, like_err, oracle_err = [], [], [], []
        like_cover = oracle_cover = 0
        trials = 8
        nu = 0.55
        for _ in range(trials):
            est, _, _ = run_second_moment(source, two_port_design(be, bf, obs_var=0.05),
                                          total_shots=budget, pilot_per_series=4, rng=rng)
            two_err.append(est.g_hat - source.coupling)
            est, _, _ = run_second_moment(source, three_port_reading_design(be, bf, obs_var=0.05),
                                          total_shots=budget, pilot_per_series=4, rng=rng)
            three_err.append(est.g_hat - source.coupling)
            # Pilot allocation is the two-port design on a counted subset; the port is then frozen.
            pilot_est, pilot_ledger, _ = run_second_moment(
                source, two_port_design(be, bf, obs_var=0.05), total_shots=80,
                pilot_per_series=4, rng=rng)
            chosen = local_homodyne(model, pilot_est.g_hat, nu)
            rest = budget - pilot_ledger.n_readings
            ledger_main_holder = pilot_ledger
            ys = draw_fixed_port(source, chosen["port"], nu, rest, rng, ledger_main_holder, pilot=False)
            like = estimate_likelihood(ys, model, chosen["port"], nu, direction_g=pilot_est.g_hat,
                                       oracle=False)
            like_err.append(like.g_hat - source.coupling)
            like_cover += int(like.g_interval[0] <= source.coupling <= like.g_interval[1])
            self.assertEqual(ledger_main_holder.n_readings, budget)
            oracle = local_homodyne(model, source.coupling, nu)
            hold = type(pilot_ledger)(damping_time=source.damping_time)
            ys = draw_fixed_port(source, oracle["port"], nu, budget, rng, hold, pilot=False)
            ora = estimate_likelihood(ys, model, oracle["port"], nu, direction_g=source.coupling,
                                      oracle=True)
            oracle_err.append(ora.g_hat - source.coupling)
            oracle_cover += int(ora.g_interval[0] <= source.coupling <= ora.g_interval[1])
            self.assertTrue(ora.oracle)
            self.assertFalse(like.oracle)
        def rmse(xs):
            return float(np.sqrt(np.mean(np.square(xs))))
        # At this budget the two-port design beats the three-port design. The oracle homodyne,
        # whose direction is computed at the true coupling and then frozen, beats the two-port.
        # A pilot of 80 shots saturates at the bracket, where that variance curve is flat, so the
        # pilot-selected likelihood does not inherit the oracle's advantage.
        self.assertLess(rmse(two_err), rmse(three_err))
        self.assertLess(rmse(oracle_err), rmse(two_err))
        self.assertLess(rmse(oracle_err), rmse(like_err))
        self.assertGreater(like_cover / trials, 0.5)
        self.assertGreater(oracle_cover / trials, 0.5)

    def test_confidence_set_port_improves_where_the_pilot_can_shrink(self) -> None:
        """Nominal intervals, equal total readings across the bracket, oracle held out."""
        from engine.coherent_bridge.coactivity_acquisition import (
            ROBUST_SET_WIDTH,
            Z_95,
            pilot_shots_for_half_width,
            run_confidence_set,
            select_robust_port,
            source_at,
            two_port_fisher,
        )
        _system, model, _source = _fixture()
        nu = 0.55
        self.assertIsNone(select_robust_port(model, model.bracket, nu, points=9))
        easy = select_robust_port(model, (0.85 - 0.36, 0.85 + 0.36), nu, points=7)
        hard = select_robust_port(model, (-0.4 - 0.36, -0.4 + 0.36), nu, points=7)
        self.assertIsNotNone(easy)
        self.assertIsNotNone(hard)
        self.assertGreater(easy["min_fisher"], 2.0 * easy["two_port_floor"])
        self.assertGreater(hard["min_fisher"], hard["two_port_floor"])
        half = ROBUST_SET_WIDTH / 2.0
        worst = min(two_port_fisher(model, g, nu) for g in (-0.9, -0.4, 0.0, 0.45, 0.85, 1.1))
        at_easy = two_port_fisher(model, 0.85, nu)
        # Width 0.72 is safe on the grid. Certifying it at the quiet end of the bracket
        # is the pilot's cost; near g = 0.85 the same width is cheap.
        self.assertGreater(pilot_shots_for_half_width(worst, half), 10_000)
        self.assertLess(pilot_shots_for_half_width(at_easy, half), 1_500)

        def summarize(errors):
            arr = np.asarray(errors, dtype=float)
            sq = arr * arr
            mse = float(sq.mean())
            rmse = math.sqrt(mse)
            se_mse = float(sq.std(ddof=1) / math.sqrt(len(sq))) if len(sq) > 1 else 0.0
            se_rmse = se_mse / (2.0 * rmse) if rmse > 0.0 else 0.0
            return rmse, se_rmse

        budget = 3000
        trials = 6
        # Equal total readings, pilot included. The nominal band is not treated as a 95% set.
        for index, coupling in enumerate((-0.8, -0.4, 0.0, 0.4, 0.85, 1.05)):
            rng = np.random.default_rng(20 + index)
            adaptive, fixed, oracle = [], [], []
            cover = 0
            port_uses = 0
            for _ in range(trials):
                src = source_at(model, coupling)
                est = run_confidence_set(src, budget, rng, batch=500)
                self.assertEqual(est.n_readings, budget)
                self.assertEqual(est.nominal_z, Z_95)
                self.assertIn("not a confidence set", est.interval_note)
                self.assertGreater(est.pilot_readings, 0)
                self.assertLessEqual(est.pilot_readings, budget // 2)
                adaptive.append(est.g_hat - coupling)
                cover += int(est.nominal_interval[0] <= coupling <= est.nominal_interval[1])
                port_uses += int(est.method == "robust-port")
                fixed_est, _, _ = run_second_moment(
                    src, two_port_design(*model.ports, obs_var=0.05),
                    total_shots=budget, pilot_per_series=4, rng=rng)
                fixed.append(fixed_est.g_hat - coupling)
                ora = local_homodyne(model, coupling, nu)
                hold = CostLedger(damping_time=src.damping_time)
                ys = draw_fixed_port(src, ora["port"], nu, budget, rng, hold, pilot=False)
                benchmark = estimate_likelihood(
                    ys, model, ora["port"], nu, direction_g=coupling, oracle=True)
                oracle.append(benchmark.g_hat - coupling)
                self.assertTrue(benchmark.oracle)
            a_rmse, a_se = summarize(adaptive)
            f_rmse, f_se = summarize(fixed)
            o_rmse, o_se = summarize(oracle)
            if coupling == 0.85:
                self.assertEqual(port_uses, trials)
                self.assertLess(a_rmse + a_se, f_rmse - f_se)
            if coupling == 1.05:
                self.assertEqual(port_uses, trials)
            if coupling <= -0.4:
                self.assertGreaterEqual(trials - port_uses, trials // 2)



@unittest.skipUnless(HAVE, "NumPy/SciPy required")
class ModeMirrorTests(unittest.TestCase):
    def test_zero_extension_is_not_an_involution_on_the_cone_modes(self) -> None:
        system, _model, _source = _fixture()
        report = mirror_on_active_modes(system)
        self.assertEqual(report.active_dimension, 4)
        self.assertAlmostEqual(report.cone_volume, math.pi / 3.0, places=12)
        self.assertEqual(report.fraction_of_points_in_cone, 1.0)
        self.assertEqual(report.fraction_of_mirrors_in_exterior, 1.0)
        self.assertEqual(report.zero_extension_norm, 0.0)
        self.assertGreater(report.formula_extension_residual, 0.1)
        self.assertGreater(report.formula_involution_defect, 0.1)
        self.assertFalse(report.has_unitary_involution)
        self.assertIn("undefined", report.parity_dimensions)
        counts = allocate([1.0, 2.0, 3.0, 4.0], 20)
        self.assertEqual(int(counts.sum()), 20)
        self.assertTrue(np.all(counts >= 1))


if __name__ == "__main__":
    unittest.main()
