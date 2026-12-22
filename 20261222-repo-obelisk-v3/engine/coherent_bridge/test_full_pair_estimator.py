"""Focused checks for the full-pair likelihood. The Monte Carlo table is lab/full_pair_estimator."""
from __future__ import annotations

import math
import unittest

import numpy as np

from engine.coherent_bridge.coactivity_acquisition import (
    estimate_contrast_from_ports,
    estimate_full_pair,
    estimate_single_port_power,
)
from lab.full_pair_estimator.compare import BRACKET, TRUE_G, fisher_per_reading, fixtures, run_trial


class FullPairEstimatorTests(unittest.TestCase):
    def test_population_moments_recover_the_true_coupling(self) -> None:
        levels, e, f = fixtures()["three-mode"]
        plus = (e + f) / math.sqrt(2.0)
        minus = (e - f) / math.sqrt(2.0)
        from engine.coherent_bridge import coactivity_overhead as co
        from lab.full_pair_estimator.compare import NU, _variance, _q_of

        vp, vm = _variance(levels, e, f, plus), _variance(levels, e, f, minus)
        n = 1
        # One synthetic squared sum equal to the population variance: the likelihood's critical point.
        fit = estimate_full_pair(
            np.array([math.sqrt(vp(TRUE_G))]), np.array([math.sqrt(vm(TRUE_G))]),
            variance_plus=vp, variance_minus=vm, bracket=BRACKET)
        self.assertFalse(fit.failed)
        self.assertAlmostEqual(fit.g_hat, TRUE_G, places=3)
        self.assertEqual(fit.n_physical, 2 * n)
        self.assertEqual(fit.n_calibration, 0)
        q = _q_of(levels, e, f)
        contrast = estimate_contrast_from_ports(
            np.array([math.sqrt(vp(TRUE_G))]), np.array([math.sqrt(vm(TRUE_G))]),
            q_of=q, bracket=BRACKET)
        self.assertAlmostEqual(contrast.g_hat, TRUE_G, places=3)
        # The same two numbers: the contrast fit does not get a third series.
        self.assertEqual(contrast.u_sum, fit.u_sum)
        self.assertEqual(contrast.v_sum, fit.v_sum)

    def test_two_level_total_adds_little_and_three_mode_total_adds_fisher(self) -> None:
        two = fisher_per_reading(*fixtures()["two-level"], TRUE_G)
        three = fisher_per_reading(*fixtures()["three-mode"], TRUE_G)
        self.assertAlmostEqual(two["full_pair"] / two["contrast"], 1.0, delta=0.15)
        self.assertGreater(three["full_pair"], 1.7 * three["contrast"])
        self.assertGreater(two["best_at_0"], two["full_pair"])

    def test_identical_budget_and_a_signed_bracket(self) -> None:
        levels, e, f = fixtures()["two-level"]
        outcome = run_trial(levels, e, f, 64, np.random.default_rng(0))
        counts = {name: fit.n_physical for name, fit in outcome.items()}
        self.assertEqual(counts, {"contrast": 64, "full_pair": 64, "best_at_0": 64})
        for fit in outcome.values():
            self.assertEqual(fit.n_calibration, 0)
            self.assertGreaterEqual(fit.g_hat, BRACKET[0] - 1e-9)
            self.assertLessEqual(fit.g_hat, BRACKET[1] + 1e-9)

    def test_an_extreme_total_sits_on_the_bracket_edge(self) -> None:
        levels, e, f = fixtures()["two-level"]
        plus = (e + f) / math.sqrt(2.0)
        from lab.full_pair_estimator.compare import _variance

        vp = _variance(levels, e, f, plus)
        fit = estimate_single_port_power(
            np.full(8, 50.0), variance_of=vp, bracket=BRACKET, direction_name="best-at-0")
        self.assertTrue(fit.boundary or fit.failed)
        self.assertEqual(fit.n_physical, 8)
