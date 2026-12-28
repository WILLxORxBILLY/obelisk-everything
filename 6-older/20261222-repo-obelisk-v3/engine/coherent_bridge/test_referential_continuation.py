"""Full-field versus two-mode checks for the adaptive zone-rule continuation."""
from __future__ import annotations

import unittest

try:
    import numpy as np

    from engine.coherent_bridge.finite_mixture import gaussian_logpdf
    from engine.coherent_bridge.referential_continuation import (
        TwoModeMixture,
        _posterior,
        choose_second_measurement,
        compare_at_extraction_cap,
        compare_fixed_and_adaptive,
        continuation_cost,
        measured_coupling,
        physical_homodyne,
        preparation_family,
        retained_factor,
    )
    HAVE = True
except ImportError:  # pragma: no cover
    HAVE = False


TAU = 0.15
GAMMA = 0.2
ZETA = 0.5


def _decide(reduced: TwoModeMixture, menu: dict, y1: float) -> str:
    first = menu["violation_signal"]
    pred = reduced.predict(first["coupling"], first["phase"], ZETA)
    posterior = _posterior(pred["weights"], pred["mean"], pred["var"], y1)
    retained = reduced.copy()
    retained.observe(first["coupling"], y1, first["phase"], ZETA)
    candidates = {}
    for name, item in menu.items():
        law = retained.predict(item["coupling"], item["phase"], ZETA)
        candidates[name] = (law["mean"], law["var"])
    return choose_second_measurement(posterior, candidates)


@unittest.skipUnless(HAVE, "NumPy and SciPy required")
class ContinuationTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.family = preparation_family(window=40)
        cls.weights = np.array([0.25, 0.25, 0.25, 0.25])
        cls.frame = cls.family.frame(TAU, GAMMA)
        cls.phase0 = cls.family.signal_phase(cls.frame, cls.weights)
        cls.menu = cls.family.menu(cls.frame, cls.phase0)

    def test_reduced_instrument_matches_the_full_mixture_through_both_rounds(self):
        uneven = np.array([0.5, 0.2, 0.2, 0.1])
        for weights in (self.weights, uneven):
            full = self.family.full_mixture(weights, TAU, GAMMA)
            reduced = self.family.reduced_mixture(self.frame, weights)
            embedded = [self.frame["Q"] @ mu for mu in reduced.mu]
            for got, want in zip(embedded, self.family.component_means(full)):
                self.assertLess(np.linalg.norm(got - want), 1e-8)

            singular = np.linalg.svd(np.column_stack(self.family.component_means(full)), compute_uv=False)
            self.assertGreater(singular[1], 1e-4)
            self.assertLess(singular[2], 1e-8)

            for name, item in self.menu.items():
                self.assertAlmostEqual(item["strength"], 1.0, places=8)
                observed = full.predict_passive(item["vector"], ZETA, phase=item["phase"])
                derived = reduced.predict(item["coupling"], item["phase"], ZETA)
                self.assertLess(np.max(np.abs(observed["component_mean"] - derived["mean"])), 1e-8)
                self.assertLess(np.max(np.abs(observed["component_var"] - derived["var"])), 1e-8)

            y1 = 0.35
            y2 = -0.2
            first = self.menu["agreement_signal"]
            second = self.menu["violation_signal"]
            full_copy = full.copy()
            red_copy = reduced.copy()
            full_round = full_copy.passive_observe(first["vector"], y1, ZETA, phase=first["phase"])
            red_round = red_copy.observe(first["coupling"], y1, first["phase"], ZETA)
            self.assertAlmostEqual(full_round["log_predictive"], red_round["log_density"], places=8)
            self.assertLess(np.max(np.abs(full_copy.weights - red_copy.weights)), 1e-8)
            for got, want in zip(
                [self.frame["Q"] @ mu for mu in red_copy.mu],
                self.family.component_means(full_copy),
            ):
                self.assertLess(np.linalg.norm(got - want), 1e-8)
            full_next = full_copy.predict_passive(second["vector"], ZETA, phase=second["phase"])
            red_next = red_copy.predict(second["coupling"], second["phase"], ZETA)
            joint_full = full_round["log_predictive"] + full_copy.predictive_log_density(full_next, y2)
            joint_reduced = red_round["log_density"] + red_copy.log_density(red_next, y2)
            self.assertAlmostEqual(joint_full, joint_reduced, places=8)

    def test_partial_coupling_keeps_its_strength_and_its_vacuum_floor(self):
        reduced = self.family.reduced_mixture(self.frame, self.weights)
        coupling = self.menu["agreement_signal"]["coupling"]
        phase = self.menu["agreement_signal"]["phase"]
        mu = reduced.mu[0]
        zero = np.zeros((2, 2))
        # physical_homodyne on two modes uses a 2-vector covariance. Build the 4x4 zero explicitly.
        p_cl = np.zeros((4, 4))
        full_mean, full_var = physical_homodyne(coupling, mu, p_cl, ZETA, phase)
        half_mean, half_var = physical_homodyne(0.5 * coupling, mu, p_cl, ZETA, phase)
        self.assertAlmostEqual(half_mean, 0.5 * full_mean, places=10)
        self.assertAlmostEqual(half_var, full_var, places=10)
        self.assertNotAlmostEqual(half_mean, full_mean, places=6)
        port = self.menu["agreement_signal"]["vector"]
        engine = self.family.system
        d = engine.dim
        engine.set_gaussian_state(self.frame["Q"] @ mu, np.zeros((2 * d, 2 * d)))
        public = engine.predict_port_reading(0.5 * port, ZETA, phase=phase)
        self.assertAlmostEqual(public["y_pred"], full_mean, places=8)
        self.assertNotAlmostEqual(public["y_pred"], half_mean, places=6)
        del zero

    def test_first_sample_changes_the_second_port(self):
        reduced = self.family.reduced_mixture(self.frame, self.weights)
        first = self.menu["violation_signal"]
        law = reduced.predict(first["coupling"], first["phase"], ZETA)
        peaked = _decide(reduced, self.menu, float(law["mean"][1]))
        ambiguous = _decide(reduced, self.menu, 0.0)
        self.assertEqual(peaked, "violation_signal")
        self.assertEqual(ambiguous, "agreement_signal")

        rng = np.random.default_rng(0)
        scale = float(np.sqrt(law["var"][1]))
        peaked_draws = [
            _decide(reduced, self.menu, float(rng.normal(law["mean"][1], scale)))
            for _ in range(40)
        ]
        open_draws = [
            _decide(reduced, self.menu, float(rng.normal(0.0, scale)))
            for _ in range(40)
        ]
        peaked_rate = peaked_draws.count("violation_signal") / len(peaked_draws)
        open_rate = open_draws.count("violation_signal") / len(open_draws)
        self.assertGreater(peaked_rate - open_rate, 0.4)

    def test_gaussianization_loses_the_mixture_density(self):
        weights = np.array([0.5, 0.0, 0.0, 0.5])
        full = self.family.full_mixture(weights, TAU, GAMMA)
        port = self.menu["agreement_signal"]["vector"]
        phase = self.menu["agreement_signal"]["phase"]
        law = full.predict_passive(port, ZETA, phase=phase)
        y = float(law["component_mean"][0])
        mixture_log = full.predictive_log_density(law, y)
        aggregate = full.aggregate_moments()
        self.family.system.set_gaussian_state(aggregate["mean"], aggregate["P_cl"])
        collapsed = self.family.system.predict_port_reading(port, ZETA, phase=phase)
        collapsed_log = gaussian_logpdf(y, collapsed["y_pred"], collapsed["predictive_var"])
        self.assertGreater(mixture_log - collapsed_log, 0.3)

    def test_same_agreement_answer_has_two_homodyne_laws(self):
        spec = self.family.spec
        self.assertEqual(spec.spec_definite(+1, +1)["agree_bit"], 1.0)
        self.assertEqual(spec.spec_definite(-1, -1)["agree_bit"], 1.0)
        full = self.family.full_mixture(self.weights, TAU, GAMMA)
        port = self.menu["agreement_signal"]["vector"]
        phase = self.menu["agreement_signal"]["phase"]
        law = full.predict_passive(port, ZETA, phase=phase)
        self.assertLess(abs(law["component_mean"][0] + law["component_mean"][3]), 1e-7)
        self.assertGreater(abs(law["component_mean"][0] - law["component_mean"][3]), 1.0)
        self.assertAlmostEqual(law["component_var"][0], law["component_var"][3], places=8)

    def test_moving_frame_keeps_the_repeated_fixed_port(self):
        fixed = self.family.bf
        q = self.frame["Q"]
        moved = retained_factor(q, fixed, ZETA)
        self.assertLessEqual(moved["rank"], 2)
        self.assertEqual(len(moved["singular_values"]), 2)
        self.assertEqual(moved["rank"], 2)
        old_coupling = measured_coupling(q, fixed)
        self.assertGreater(float(np.linalg.norm(fixed - q @ old_coupling)), 1e-3)
        self.assertLess(float(np.linalg.norm(moved["image"] - moved["Q"] @ moved["R"])), 1e-8)

        for weights in (self.weights, np.array([0.5, 0.2, 0.2, 0.1]), np.array([0.4, 0.1, 0.1, 0.4])):
            full = self.family.full_mixture(weights, TAU, GAMMA)
            reduced = self.family.reduced_mixture(self.frame, weights)
            law = full.predict_passive(fixed, ZETA, phase=self.phase0)
            derived = reduced.predict(old_coupling, self.phase0, ZETA)
            self.assertLess(np.max(np.abs(law["component_mean"] - derived["mean"])), 1e-8)
            self.assertLess(np.max(np.abs(law["component_var"] - derived["var"])), 1e-8)
            self.assertTrue(np.allclose(derived["var"], 0.5, atol=1e-8))
            y = float(law["component_mean"][0])
            stale = reduced.copy()
            stale.observe(old_coupling, y, self.phase0, ZETA)
            full.passive_observe(fixed, y, ZETA, phase=self.phase0)
            reduced.condition_and_retain(old_coupling, moved["R"], y, self.phase0, ZETA)
            self.assertLess(np.max(np.abs(full.weights - reduced.weights)), 1e-8)
            for got, want in zip(
                [moved["Q"] @ mu for mu in reduced.mu],
                self.family.component_means(full),
            ):
                self.assertLess(np.linalg.norm(got - want), 1e-7)
            again = full.predict_passive(fixed, ZETA, phase=self.phase0)
            kept = reduced.predict(measured_coupling(moved["Q"], fixed), self.phase0, ZETA)
            self.assertLess(np.max(np.abs(again["component_mean"] - kept["mean"])), 1e-7)
            self.assertLess(np.max(np.abs(again["component_var"] - kept["var"])), 1e-7)
            projected = [
                physical_homodyne(old_coupling, mu, np.zeros((4, 4)), ZETA, self.phase0)[0]
                for mu in stale.mu
            ]
            self.assertGreater(np.max(np.abs(again["component_mean"] - np.array(projected))), 1e-3)

    def test_adaptive_inquiry_beats_the_best_fixed_schedule(self):
        result = compare_fixed_and_adaptive(
            self.family, self.frame, self.menu, self.weights, ZETA, points=161, coarse_points=81,
        )
        self.assertEqual(result["objective"], "expected_final_record_entropy")
        self.assertEqual(result["best_fixed"]["first"], "agreement_signal")
        self.assertEqual(result["best_fixed"]["second"], "violation_signal")
        self.assertEqual(result["best_adaptive"]["first"], "violation_signal")
        self.assertGreater(result["best_adaptive"]["second_mass"]["agreement_signal"], 0.5)
        self.assertGreater(result["best_adaptive"]["second_mass"]["violation_signal"], 0.2)
        self.assertGreater(result["adaptive_benefit"], result["benefit_uncertainty"])
        self.assertTrue(result["adaptive_benefit_demonstrated"])
        self.assertGreater(result["adaptive_benefit"], 0.001)
        self.assertLess(result["adaptive_benefit"], 0.01)
        for branch in (result["best_fixed"], result["best_adaptive"]):
            self.assertNotAlmostEqual(branch["agreement_entropy"], branch["record_entropy"], places=3)
            self.assertAlmostEqual(
                branch["extracted"] + branch["remaining"],
                result["signal_energy_before_reads"],
                places=8,
            )
        self.assertGreater(result["best_adaptive"]["extracted"], result["best_fixed"]["extracted"])
        account = result["accounting"]
        self.assertIn("full_field_template_propagation", account["compiled_once_per_evolution"])
        self.assertIn("full_field_template_update", account["paid_when_the_frame_moves"])
        self.assertEqual(account["measurement_rounds"], 2)
        chain = result["chain"]
        self.assertAlmostEqual(chain["net_record_gain"], result["adaptive_benefit"], places=12)
        self.assertGreater(chain["agreement_gain"], chain["within_class_increase"])
        self.assertGreater(chain["within_class_increase"], 0.0)
        self.assertGreater(chain["adaptive_within_class"], chain["fixed_within_class"])

    def test_matched_extraction_does_not_resolve_an_adaptive_gap(self):
        capped = compare_at_extraction_cap(
            self.family, self.frame, self.menu, self.weights, ZETA, points=121, coarse_points=61,
        )
        self.assertAlmostEqual(capped["fixed"]["extracted"], capped["cap"], places=9)
        self.assertLessEqual(capped["adaptive"]["extracted"], capped["cap"] + 1e-9)
        self.assertAlmostEqual(
            capped["fixed"]["extracted"] + capped["fixed"]["remaining"],
            capped["adaptive"]["extracted"] + capped["adaptive"]["remaining"],
            places=8,
        )
        self.assertFalse(capped["adaptive_benefit_resolved"])
        self.assertLess(abs(capped["record_entropy_gap"]), 1e-6)
        self.assertIn("full_field_template_update", capped["accounting"]["paid_when_the_frame_moves"])

    def test_cost_names_what_two_modes_are(self):
        cost = continuation_cost(self.family, self.frame, self.weights)
        self.assertEqual(cost["retained_bosonic_modes"], 2)
        self.assertGreater(cost["full_field_complex_dimension"], 2)
        self.assertIsNone(cost["finite_hilbert_dimension"])
        self.assertFalse(cost["total_speedup_claimed"])
        self.assertEqual(cost["measurement_rounds"], 2)
        self.assertEqual(cost["constitutive_learning"], "frozen")
        self.assertGreater(cost["preparation_energy"], 0.0)
        self.assertIn("full_field_template_propagation", cost["compiled_once_per_evolution"])
        self.assertIn("full_field_template_update", cost["paid_when_the_frame_moves"])
        self.assertIn("recompiled_couplings", cost["paid_when_the_frame_moves"])
        self.assertAlmostEqual(cost["menu_coupling_strength"]["agreement"], 1.0, places=8)


if __name__ == "__main__":
    unittest.main()
