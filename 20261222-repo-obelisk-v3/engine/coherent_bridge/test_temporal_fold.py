"""Checks for theory/acquisition/temporal-fold.md."""
from __future__ import annotations

import math
import unittest

import numpy as np

from engine.coherent_bridge import temporal_fold as tf
from engine.coherent_bridge.coherent_port_sign import (
    _evolve,
    _mixture_bits,
    _poisson_tail,
    _project,
    _space,
    excitation_block,
    _sign_bits,
    parity_conjugate,
    passive_port_sign,
    quadrature_sign_law,
    settled_sigma_y,
    sigma_y_correlation,
    branch_correction_budget,
    oracle_reuse_boundary,
    reused_branch_correction,
    joint_quadrature_performance,
    joint_quadrature_ratio,
    preparation_budget,
    signed_quadrature_performance,
    signed_quadrature_ratio,
    two_reading_law,
    vacuum_cavity_sign,
    vacuum_signed_cdf,
    vacuum_signed_factor,
)
from engine.coherent_bridge.probability_fold import entropy_deficit
from engine.coherent_bridge.readout_diagnostics import engine_log_likelihood


class TemporalSignTests(unittest.TestCase):
    def test_one_reading_is_blind_and_the_quadrature_lag_is_odd(self) -> None:
        positive = tf.stationary_covariance(1.0, 0.2, 1.0)
        negative = tf.stationary_covariance(1.0, -0.2, 1.0)
        self.assertAlmostEqual(positive[0, 0].real, negative[0, 0].real, places=12)
        self.assertAlmostEqual(positive[0, 1].real, -negative[0, 1].real, places=12)

        later = dict(damping=1.0, mixing=1.0, zeta=0.5, delay=1.0, phase=math.pi / 2)
        plus = tf.temporal_regression(0.2, **later)
        minus = tf.temporal_regression(-0.2, **later)
        self.assertAlmostEqual(plus["variance_first"], minus["variance_first"], places=12)
        self.assertAlmostEqual(plus["kappa"], -minus["kappa"], places=12)
        self.assertAlmostEqual(plus["correlation"], -minus["correlation"], places=12)
        self.assertGreater(abs(plus["kappa"]), 1e-3)
        self.assertAlmostEqual(
            plus["plus_win_probability"],
            (1.0 + plus["correlation"]) / 2.0,
            places=12,
        )
        self.assertAlmostEqual(
            plus["plus_win_probability"] + minus["plus_win_probability"],
            1.0,
            places=12,
        )
        # Same instrument, in-phase second reading: the regression does not flip.
        same = dict(damping=1.0, mixing=1.0, zeta=0.5, delay=1.0, phase=0.0)
        self.assertAlmostEqual(
            tf.temporal_regression(0.2, **same)["kappa"],
            tf.temporal_regression(-0.2, **same)["kappa"],
            places=12,
        )

    def test_scores_observed_records_with_engine_likelihood_parity(self) -> None:
        pairs = np.array([[0.2, -1.1], [1.4, -0.7], [-0.6, 1.0]])
        for magnitude in (0.2, 0.4):
            score = tf.score_temporal_sign(pairs, magnitude)
            expected = engine_log_likelihood(pairs, magnitude) - engine_log_likelihood(pairs, -magnitude)
            self.assertAlmostEqual(score["log_odds_positive"], expected, places=12)
            self.assertGreater(score["posterior_positive"], 0.5)
            reflected = tf.score_temporal_sign(pairs * [1, -1], magnitude)
            self.assertAlmostEqual(reflected["posterior_positive"] + score["posterior_positive"], 1.0)
            self.assertEqual(score["homodyne_readings"], 6)
        for bad in ([], [[1.0, float("nan")]], [[1.0]], [[1.0, 2.0, 3.0]]):
            with self.assertRaises(ValueError):
                tf.score_temporal_sign(bad)
        for magnitude in (0.0, 1.0, float("inf")):
            with self.assertRaises(ValueError):
                tf.score_temporal_sign(pairs, magnitude)

    def test_without_the_mixing_reference_the_protocol_is_blind(self) -> None:
        blind = dict(damping=1.0, mixing=0.0, zeta=0.5, delay=1.0, phase=math.pi / 2)
        plus = tf.temporal_regression(0.2, **blind)
        minus = tf.temporal_regression(-0.2, **blind)
        self.assertAlmostEqual(plus["kappa"], 0.0, places=12)
        self.assertAlmostEqual(minus["kappa"], 0.0, places=12)
        self.assertAlmostEqual(plus["plus_win_probability"], 0.5, places=12)

    def test_witness_numbers_and_the_entropy_of_the_coin(self) -> None:
        # k = Ω = 1, g = ±0.2, ζ = 1/2, wait 1, second phase π/2.
        # Vacuum 1/2 and the first tap are included. The coin is a little off 1/2.
        reading = tf.temporal_regression(-0.2)
        self.assertAlmostEqual(reading["plus_win_probability"], 0.51844198, places=6)
        self.assertAlmostEqual(entropy_deficit(reading["correlation"]), entropy_deficit(-reading["correlation"]))
        self.assertGreater(entropy_deficit(reading["correlation"]), 0.0)
        kernel = (0.2 - 1j) ** 2
        self.assertAlmostEqual(kernel.imag, -2 * 0.2 * 1.0, places=12)
        self.assertTrue(np.isfinite(reading["variance_later"]))

    def test_coherent_cavity_puts_the_sign_in_one_reading(self) -> None:
        # Same tap as the fold: ζ = 1/2, phase π/2, vacuum 1/2.
        # g = ±1/5, first reading at t = 1, cavity kept for one more unit.
        # Photon cutoff 8. A coherent cavity makes the settled mean flip.
        # The lag slope does not.
        witness = dict(alpha=1.0, zeta=0.5, phase=math.pi / 2, time=1.0, delay=1.0, n_max=20)
        coherent = passive_port_sign(0.2, **witness)
        self.assertLess(coherent["mean_error"], 1e-8)
        self.assertGreater(abs(coherent["mean_plus"]), coherent["mean_error"])
        self.assertAlmostEqual(coherent["mean_plus"], 0.184550166394, places=9)
        self.assertAlmostEqual(coherent["mean_minus"], -coherent["mean_plus"], places=12)
        self.assertAlmostEqual(coherent["sign_bits"], 0.0348855, places=5)
        self.assertAlmostEqual(coherent["kappa_plus"], coherent["kappa_minus"], places=12)
        self.assertAlmostEqual(coherent["kappa_plus"], 0.275848090054, places=9)

        vacuum = passive_port_sign(0.2, **{**witness, "alpha": 0.0})
        self.assertAlmostEqual(vacuum["mean_plus"], 0.0, places=12)
        self.assertAlmostEqual(vacuum["mean_minus"], 0.0, places=12)
        self.assertAlmostEqual(vacuum["sign_bits"], 0.0, places=12)
        self.assertAlmostEqual(vacuum["kappa_plus"], vacuum["kappa_minus"], places=12)
        self.assertAlmostEqual(vacuum["kappa_plus"], 0.325727, places=5)

        in_phase = passive_port_sign(0.2, **{**witness, "phase": 0.0})
        self.assertAlmostEqual(in_phase["mean_plus"], 0.0, places=8)
        self.assertAlmostEqual(in_phase["sign_bits"], 0.0, places=8)

        basis, index, coupling = _space(6)
        values, vectors = np.linalg.eigh(coupling)
        state = np.zeros(len(index), dtype=complex)
        for n in range(6):
            state[index[(0, 1, n)]] = math.exp(-0.5) / math.sqrt(math.factorial(n))
        evolved = _evolve(state, 0.2, values, vectors)
        for a, b, n in basis:
            amplitude = evolved[index[(a, b, n)]]
            bright = (a, b) in ((0, 1), (1, 0))
            self.assertLess(abs(amplitude.imag if bright else amplitude.real), 1e-12)

    def test_vacuum_record_is_blind_and_the_second_reading_adds_bits(self) -> None:
        # Photon parity times conjugation fixes the vacuum and swaps σ_y outcomes.
        basis, index, coupling = _space(4)
        values, vectors = np.linalg.eigh(coupling)
        vacuum = np.zeros(len(index), dtype=complex)
        vacuum[index[(0, 1, 0)]] = 1.0
        evolved = _evolve(vacuum, 0.4, values, vectors)
        self.assertLess(np.linalg.norm(parity_conjugate(evolved, index) - evolved), 1e-12)
        plus = np.array([1.0, 1.0j]) / math.sqrt(2.0)
        minus = np.array([1.0, -1.0j]) / math.sqrt(2.0)
        _probability, posterior_plus = _project(evolved, index, plus)
        _probability, posterior_minus = _project(evolved, index, minus)
        mapped = parity_conjugate(posterior_plus, index)
        self.assertAlmostEqual(abs(np.vdot(posterior_minus, mapped)), 1.0, places=12)

        record = two_reading_law(0.2, alpha=0.0, delay=0.7, n_max=6)
        opposite = two_reading_law(-0.2, alpha=0.0, delay=0.7, n_max=6)
        for outcomes in record:
            flipped = (-outcomes[0], -outcomes[1])
            self.assertAlmostEqual(record[outcomes], record[flipped], places=12)
            self.assertAlmostEqual(record[outcomes], opposite[outcomes], places=12)

        # Phase 0 is real, so conjugation preserves the whole record.
        in_phase = two_reading_law(0.2, alpha=1.0, phase=0.0, n_max=12)
        in_phase_opposite = two_reading_law(-0.2, alpha=1.0, phase=0.0, n_max=12)
        for outcomes in in_phase:
            self.assertAlmostEqual(in_phase[outcomes], in_phase_opposite[outcomes], places=12)

        # Coherent phase π/2: the second reading is not redundant.
        law = two_reading_law(0.2, alpha=1.0, n_max=24)
        reflected = two_reading_law(-0.2, alpha=1.0, n_max=24)
        self.assertLess(_poisson_tail(1.0, 23), 1e-20)
        for outcomes in law:
            self.assertAlmostEqual(law[outcomes], reflected[(-outcomes[0], -outcomes[1])], places=12)
        self.assertAlmostEqual(law[(1, 1)], 0.643227287245, places=10)
        self.assertAlmostEqual(law[(1, -1)], 0.041322879148, places=10)
        self.assertAlmostEqual(law[(-1, 1)], 0.007910184576, places=10)
        self.assertAlmostEqual(law[(-1, -1)], 0.307539649030, places=10)
        one, pair = _mixture_bits(law, math.sqrt(0.5))
        self.assertAlmostEqual(one, 0.034885203508, places=10)
        self.assertAlmostEqual(pair, 0.047144553341, places=10)
        self.assertAlmostEqual(pair - one, 0.012259349833, places=10)

    def test_vacuum_sign_is_the_cavity_correlation(self) -> None:
        angle = 0.2
        coupling = np.array([[0, 0, 1], [0, 0, 1], [1, 1, 0]], dtype=complex)
        values, vectors = np.linalg.eigh(coupling)
        state = (vectors * np.exp(-1j * angle * values)) @ vectors.conj().T @ np.array([1, 0, 0], dtype=complex)
        phi = angle * math.sqrt(2.0)
        alpha = (1.0 + math.cos(phi)) / 2.0
        beta = (math.cos(phi) - 1.0) / 2.0
        gamma = -1j * math.sin(phi) / math.sqrt(2.0)
        self.assertLess(np.linalg.norm(state - np.array([alpha, beta, gamma])), 1e-12)
        photon = 1j * gamma
        correlation = (2.0 * alpha * photon) / math.sqrt(2.0)
        witness = vacuum_cavity_sign(angle)
        opposite = vacuum_cavity_sign(-angle)
        self.assertAlmostEqual(witness["correlation"], correlation.real, places=12)
        self.assertAlmostEqual(witness["correlation"], -opposite["correlation"], places=12)
        self.assertAlmostEqual(witness["agree"], 0.654329498739, places=12)
        self.assertAlmostEqual(witness["bits"], 0.069858102845, places=12)

        grid = np.linspace(0.0, 12.0, 100001)
        pref = math.pi ** -0.25
        ground = pref * np.exp(-0.5 * grid * grid)
        excited = pref * math.sqrt(2.0) * grid * np.exp(-0.5 * grid * grid)
        amplitude = (-1j / math.sqrt(2.0)) * alpha * ground + gamma / math.sqrt(2.0) * excited
        partner = beta / math.sqrt(2.0) * ground
        density = np.abs(amplitude) ** 2 + np.abs(partner) ** 2
        self.assertAlmostEqual(float(np.trapezoid(density, grid)), witness["agree"] / 2.0, places=8)

    def test_settled_mean_is_the_block_series(self) -> None:
        photons = 4
        angle = 0.37
        n_max = photons + 2
        basis = [(a, b, n) for n in range(n_max + 1) for a in (0, 1) for b in (0, 1)]
        index = {state: i for i, state in enumerate(basis)}
        coupling = np.zeros((len(basis), len(basis)), dtype=complex)
        for (a, b, n), column in index.items():
            if n >= 1:
                lowered = math.sqrt(n)
                if a == 0:
                    coupling[index[(1, b, n - 1)], column] += lowered
                if b == 0:
                    coupling[index[(a, 1, n - 1)], column] += lowered
            if n + 1 <= n_max:
                raised = math.sqrt(n + 1)
                if a == 1:
                    coupling[index[(0, b, n + 1)], column] += raised
                if b == 1:
                    coupling[index[(a, 0, n + 1)], column] += raised
        values, vectors = np.linalg.eigh(0.5 * (coupling + coupling.conj().T))
        state = np.zeros(len(basis), dtype=complex)
        state[index[(0, 1, photons)]] = 1.0
        evolved = (vectors * np.exp(-1j * angle * values)) @ vectors.conj().T @ state
        for key, amplitude in excitation_block(photons, angle).items():
            self.assertAlmostEqual(evolved[index[key]], amplitude, places=12)

        series = settled_sigma_y(1.0, 0.2)
        self.assertLess(series["remainder"], 1e-18)
        self.assertAlmostEqual(series["value"], 0.369100332788, places=12)
        self.assertAlmostEqual(series["value"], -settled_sigma_y(1.0, -0.2)["value"], places=12)
        self.assertAlmostEqual(series["value"] / 2.0, passive_port_sign(0.2)["mean_plus"], places=12)
        self.assertAlmostEqual(settled_sigma_y(1.0, 1e-6)["value"] / 1e-6, 2.0, places=6)
        self.assertEqual(settled_sigma_y(0.0, 0.2)["value"], 0.0)

        self.assertAlmostEqual(sigma_y_correlation(0.0, 0.2), vacuum_cavity_sign(0.2)["correlation"], places=12)
        self.assertAlmostEqual(sigma_y_correlation(1.0, 0.2), 0.771128315359, places=12)
        self.assertAlmostEqual(sigma_y_correlation(1.0, 0.2), -sigma_y_correlation(1.0, -0.2), places=12)

        bias = (1.0 + series["value"]) / 2.0
        self.assertAlmostEqual(1.0 + bias * math.log2(bias) + (1.0 - bias) * math.log2(1.0 - bias), 0.100635487264, places=12)
        self.assertAlmostEqual(passive_port_sign(0.2)["sign_bits"], _sign_bits(bias, math.sqrt(0.5)), places=8)

    def test_cavity_sign_still_adds_bits(self) -> None:
        vacuum = quadrature_sign_law(0.0, 0.2, order=2)
        coin = vacuum_cavity_sign(0.2)
        self.assertAlmostEqual(vacuum["plus_positive"], (coin["agree"]) / 2.0, places=12)
        self.assertAlmostEqual(vacuum["agree"], coin["agree"], places=12)
        self.assertAlmostEqual(vacuum["agree_bits"], coin["bits"], places=12)

        fine = quadrature_sign_law(1.0, 0.2, order=28)
        coarse = quadrature_sign_law(1.0, 0.2, order=20)
        for key in ("plus_positive", "plus_negative", "minus_positive", "minus_negative", "joint_bits"):
            self.assertAlmostEqual(fine[key], coarse[key], places=9)
        self.assertAlmostEqual(fine["qubit_positive"], (1.0 + settled_sigma_y(1.0, 0.2)["value"]) / 2.0, places=12)
        self.assertAlmostEqual(fine["plus_positive"], 0.677664662, places=9)
        self.assertAlmostEqual(fine["plus_negative"], 0.006885504, places=9)
        self.assertAlmostEqual(fine["minus_positive"], 0.295212306, places=9)
        self.assertAlmostEqual(fine["minus_negative"], 0.020237527, places=9)
        self.assertAlmostEqual(fine["agree"], 0.697902190, places=9)
        self.assertAlmostEqual(fine["qubit_bits"], 0.100635487, places=9)
        self.assertAlmostEqual(fine["joint_bits"], 0.116389055, places=9)
        self.assertAlmostEqual(fine["agree_bits"], 0.116159850, places=9)
        self.assertAlmostEqual(fine["joint_bits"] - fine["qubit_bits"], 0.015753568, places=9)

    def test_signed_quadrature_likelihood_beats_the_coin(self) -> None:
        constant, quadratic, linear = vacuum_signed_factor(0.2)
        outcomes = np.linspace(-2.0, 2.0, 9)
        gap = (constant + quadratic * outcomes**2 + linear * outcomes) - (
            constant + quadratic * outcomes**2 - linear * outcomes
        )
        self.assertTrue(np.allclose(gap, 2.0 * linear * outcomes))
        self.assertAlmostEqual(vacuum_signed_cdf(0.2, 0.0), 1.0 - vacuum_cavity_sign(0.2)["agree"], places=12)
        manual = np.log(
            (constant + quadratic * outcomes**2 + linear * outcomes)
            / (constant + quadratic * outcomes**2 - linear * outcomes)
        )
        self.assertTrue(np.allclose(signed_quadrature_ratio(0.0, 0.2, outcomes), manual))

        vacuum = signed_quadrature_performance(0.0, 0.2)
        self.assertAlmostEqual(vacuum["bits"], 0.107920239, places=8)
        self.assertAlmostEqual(vacuum["coin_bits"], 0.069858103, places=8)
        self.assertAlmostEqual(vacuum["error_1"], vacuum["coin_error_1"], places=12)
        self.assertLess(abs(vacuum["error_4"] - 0.211257), 0.000005)
        self.assertLess(abs(vacuum["error_16"] - 0.053827), 0.000010)
        self.assertAlmostEqual(vacuum["coin_error_4"], 0.275857, places=5)
        self.assertAlmostEqual(vacuum["coin_error_16"], 0.106341, places=5)

        coherent = signed_quadrature_performance(1.0, 0.2)
        self.assertAlmostEqual(coherent["bits"], 0.19750420, places=7)
        self.assertAlmostEqual(coherent["coin_bits"], 0.11615985, places=7)
        self.assertLess(abs(coherent["error_1"] - 0.294419), 0.000020)
        self.assertLess(abs(coherent["error_4"] - 0.13079), 0.00005)
        self.assertLess(abs(coherent["error_16"] - 0.012095), 0.000020)
        self.assertLess(coherent["error_16"], coherent["coin_error_16"])
        self.assertTrue(np.all(np.isfinite(signed_quadrature_ratio(1.0, 0.2, outcomes))))

    def test_joint_pair_likelihood_beats_the_product(self) -> None:
        signs = np.array([1.0, 1.0, -1.0, -1.0])
        quadratures = np.array([0.4, -1.2, 0.4, -1.2])
        pair = joint_quadrature_ratio(0.0, 0.2, signs, quadratures)
        product = signed_quadrature_ratio(0.0, 0.2, signs * quadratures)
        self.assertTrue(np.allclose(pair, product))

        vacuum = joint_quadrature_performance(0.0, 0.2)
        self.assertAlmostEqual(vacuum["bits"], vacuum["product_bits"], places=8)
        self.assertAlmostEqual(vacuum["error_16"], vacuum["product_error_16"], places=5)

        coherent = joint_quadrature_performance(1.0, 0.2)
        self.assertAlmostEqual(coherent["bits"], 0.20516620, places=7)
        self.assertAlmostEqual(coherent["product_bits"], 0.19750420, places=7)
        self.assertLess(abs(coherent["error_1"] - 0.28279694), 0.0000001)
        self.assertLess(abs(coherent["product_error_1"] - 0.294419), 0.000020)
        self.assertLess(abs(coherent["error_4"] - 0.12541), 0.00002)
        self.assertLess(abs(coherent["error_16"] - 0.010706), 0.000005)
        self.assertLess(abs(coherent["product_error_4"] - 0.13079), 0.00005)
        self.assertLess(abs(coherent["product_error_16"] - 0.012095), 0.000020)

    def test_calibration_cost_on_one_budget(self) -> None:
        report = preparation_budget()
        self.assertLess(report["ceiling_joint"], report["ceiling_product"])
        self.assertAlmostEqual(report["ceiling_joint"], 0.283349, places=5)
        self.assertAlmostEqual(report["at_512_joint"], 0.300123, places=5)
        self.assertAlmostEqual(report["at_512_product"], 0.311927, places=5)
        self.assertLess(report["at_512_joint"], report["at_512_product"])
        self.assertLess(abs(report["at_2048_joint"] - report["ceiling_joint"]), 0.006)
        self.assertGreater(report["short_joint"], report["short_product"] - report["short_joint_stderr"])
        self.assertLess(abs(report["long_joint"] - report["long_product"]), 0.02)

    def test_branch_correction_does_not_earn_its_cost(self) -> None:
        report = branch_correction_budget()
        self.assertLess(report["product_error_128"], 1e-10)
        self.assertLess(report["exact_joint_error_124"], report["product_error_128"])
        self.assertAlmostEqual(report["minimum_error"], 7.523102691940862e-7, places=12)
        self.assertGreater(report["minimum_error"], 100.0 * report["product_error_128"])
        self.assertGreater(report["wider_error"], report["product_error_128"])

    def test_reused_calibration_does_not_earn_the_correction(self) -> None:
        boundary = oracle_reuse_boundary()
        self.assertEqual(boundary["resolved"], 1.0)
        self.assertGreater(boundary["loss_margin"], 0.0)
        self.assertGreater(boundary["win_margin"], 1e-12)
        report = reused_branch_correction()
        self.assertEqual(report["calibration_shots"], 32.0)
        self.assertEqual(report["earned_any"], 0.0)
        self.assertLess(report["product_error"], 1e-10)
        for count in (1, 8, 16, 32):
            self.assertGreater(report[f"mean_{count}"], report["product_error"])
            self.assertGreater(report[f"high_{count}"], report[f"median_{count}"])
        self.assertGreater(report["median_32"], report["product_error"])
        self.assertLess(report["low_32"], report["product_error"])


if __name__ == "__main__":
    unittest.main()
