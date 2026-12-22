"""Causality, masking and gradient checks for the repeated-probe comparison."""

import unittest

import numpy as np
from scipy.optimize import approx_fprime

from lab.hysteretic_relation.baselines import ControlledKalman, fit_controlled_kalman, fit_echo_state
from lab.hysteretic_relation.comparison import _encode
from lab.hysteretic_relation.episodes import RecordedProbe


class ProbeBaselineTests(unittest.TestCase):
    def setUp(self):
        self.record = (
            RecordedProbe(0, 1.0, np.array([[0.1, 0.2, 0.3, -0.4], [np.nan] * 4])),
            RecordedProbe(1, -1.0, np.array([[0.3, np.nan, -0.1, 0.1], [0.2, 0.3, 0.1, -0.3]])),
        )
        self.training = _encode((self.record, self.record[::-1]))

    def test_controlled_kalman_gradient_with_resets_and_missing_reads(self):
        model = fit_controlled_kalman(self.training, self.training, dim=3, maxiter=2, ridge=0.01, seed=7)
        _, gradient = model.loss_gradient(self.training, ridge=0.01)
        numerical = approx_fprime(
            model.theta, lambda theta: ControlledKalman(theta, 3).loss_gradient(self.training, ridge=0.01)[0], 1e-7,
        )
        np.testing.assert_allclose(gradient, numerical, atol=2e-4, rtol=5e-4)

    def test_prefix_scores_and_echo_state_predictions_are_causal(self):
        training = self.training
        echo = fit_echo_state(training, training, dim=4, seed=5, ridge_grid=(0.01, 0.1))
        kalman = fit_controlled_kalman(training, training, dim=4, maxiter=2, ridge=0.01, seed=5)
        later = self.record[1].readings.copy()
        later[0, 0] += 1.0
        changed = _encode(((self.record[0], RecordedProbe(1, -1.0, later)),))[0]
        original = training[0]
        for model in (echo, kalman):
            np.testing.assert_array_equal(model.nll_steps(original)[:2], model.nll_steps(changed)[:2])
            self.assertEqual(model.nll_steps(changed)[1], 0.0)
        np.testing.assert_array_equal(echo.features(original)[:3], echo.features(changed)[:3])

    def test_matched_records_check_visible_return_and_preserve_source_state(self):
        from lab.hysteretic_relation.record import record_matched_probes
        from lab.hysteretic_relation.source import Params, State, probe_response

        params = Params()
        starts = [State(h=-0.3), State(h=0.3)]
        schedule = [(0, 1.0), (1, -1.0)]
        receipt = record_matched_probes(starts, params, schedule, seeds=[2, 3], rest_tolerance=1e-6)
        np.testing.assert_array_equal(receipt.rest_spread, np.zeros(4))
        for start, episode, seed in zip(starts, receipt.episodes, [2, 3]):
            rng = np.random.default_rng(seed)
            state = start
            for probe, (drive, kick) in zip(episode, schedule):
                expected, state = probe_response(state, params, drive, kick, window=10, rng=rng)
                np.testing.assert_array_equal(probe.readings, expected)
        displaced = State(v=np.array([0.01, 0, 0, 0, 0, 0]))
        with self.assertRaisesRegex(ValueError, "sensor-return tolerance"):
            record_matched_probes([starts[0], displaced], params, schedule, seeds=[2, 3], rest_tolerance=1e-6)

    def test_reference_uses_posterior_preparation_weights_across_probes(self):
        from scipy.special import logsumexp
        from lab.hysteretic_relation.reference import BoucWenReference
        from lab.hysteretic_relation.source import Params, State, probe_response

        model = BoucWenReference(Params(), (State(h=-0.3), State(h=0.3)), noise_sd=0.1)
        full_log_likelihoods = []
        for state in model.initial_candidates:
            log_likelihood = 0.0
            for probe in self.record:
                expected, state = probe_response(
                    state, model.params, probe.drive, probe.amplitude, window=len(probe.readings),
                )
                observed = np.isfinite(probe.readings)
                residual = (probe.readings[observed] - expected[observed]) / model.noise_sd
                log_likelihood -= 0.5 * (residual @ residual + observed.sum() * np.log(2*np.pi*model.noise_sd**2))
            full_log_likelihoods.append(log_likelihood)
        steps = model.nll_steps(self.record)
        self.assertAlmostEqual(steps.sum(), np.log(2) - logsumexp(full_log_likelihoods), places=10)
        self.assertAlmostEqual(steps[1], 0.0, places=12)

    def test_adaptive_records_only_expose_completed_probes_and_pair_noise(self):
        from lab.hysteretic_relation.record import record_adaptive_probes, record_matched_probes
        from lab.hysteretic_relation.source import Params, State, probe_response

        params = Params()
        starts = [State(h=-0.3), State(h=0.3)]
        schedule = [(0, 1.0), (1, -1.0)]
        seen = []

        def policy(history):
            seen.append(len(history))
            if history:
                self.assertFalse(history[-1].readings.flags.writeable)
            return schedule[0] if not history else (0, -1.0)

        settings = dict(seeds=[21, 22], rest_tolerance=1e-6)
        fixed = record_matched_probes(starts, params, schedule, **settings)
        adaptive = record_adaptive_probes(starts, params, policy, budget=2, **settings)
        self.assertEqual(seen, [0, 1, 0, 1])
        for start, fixed_episode, adaptive_episode in zip(starts, fixed.episodes, adaptive.episodes):
            np.testing.assert_array_equal(adaptive_episode[0].readings, fixed_episode[0].readings)
            _, state = probe_response(start, params, 0, 1.0, window=10)
            fixed_mean, _ = probe_response(state, params, 1, -1.0, window=10)
            adaptive_mean, _ = probe_response(state, params, 0, -1.0, window=10)
            np.testing.assert_allclose(
                fixed_episode[1].readings - fixed_mean,
                adaptive_episode[1].readings - adaptive_mean,
                atol=1e-15, rtol=0,
            )

    def test_policy_reuses_integration_noise_and_detects_indistinguishable_prior(self):
        from lab.hysteretic_relation.policy import PreparationInformationPolicy
        from lab.hysteretic_relation.record import PROBE_CATALOG, record_adaptive_probes
        from lab.hysteretic_relation.reference import BoucWenReference
        from lab.hysteretic_relation.source import Params, State

        params = Params()
        starts = (State(h=-0.3), State(h=0.3))
        same = BoucWenReference(params, (starts[0], starts[0]), noise_sd=0.1)
        policy = PreparationInformationPolicy(same, seed=8, samples_per_preparation=64)
        np.testing.assert_allclose(list(policy.scores(()).values()), 0.0, atol=1e-14)
        policy = PreparationInformationPolicy(BoucWenReference(params, starts, noise_sd=0.1), seed=8)
        scores = policy.scores(())
        self.assertEqual(scores, policy.scores(()))
        self.assertEqual(set(scores), set(PROBE_CATALOG))
        self.assertGreater(max(scores.values()), 0.1)
        schedule = policy.fixed_schedule(2)
        self.assertEqual(schedule[0], policy(()))
        self.assertEqual(schedule, policy.fixed_schedule(2))
        self.assertTrue(all(action in PROBE_CATALOG for action in schedule))
        source_noise = np.random.default_rng(8).standard_normal(policy._noise(0).shape)
        self.assertFalse(np.array_equal(policy._noise(0), source_noise))
        receipt = record_adaptive_probes(
            starts, params, policy, budget=2, seeds=[12, 13], rest_tolerance=1e-6,
        )
        for episode in receipt.episodes:
            self.assertEqual((episode[0].drive, episode[0].amplitude), policy(()))
            self.assertEqual((episode[1].drive, episode[1].amplitude), policy(episode[:1]))
