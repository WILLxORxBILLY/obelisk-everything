"""Tests for referential_computation.py.

The co-moving and calibrated equalities are identities: they hold for every unitary
and every calibration matrix. The fixed native-port test is the one that asks the
generator to carry the zone rule and the apex to move a reading that does not
co-move with that generator.
"""
from __future__ import annotations

import math
import unittest

try:
    import numpy as np

    from engine.coherent_bridge.apex_engine import ApexReference
    from engine.coherent_bridge.referential_computation import (
        FIXED_READOUT_FLOOR,
        ReferentialComputationEngine,
        UmpireRuleSpec,
        majority_recorded_call,
    )
    HAVE = True
except ImportError:  # pragma: no cover
    HAVE = False

PROV = "Declared zone rule reference specification (referential_computation test fixture)"


def _spec(rule_sign: int = 1, alpha: float = -2.0, window: int | None = 80) -> UmpireRuleSpec:
    ref = ApexReference(
        apex_alpha=alpha,
        provenance=PROV,
        resolution=(3, 6),
        cutoff=(0.45, 0.9),
        window=window,
    )
    return UmpireRuleSpec(apex_reference=ref, rule_sign=rule_sign, pitch_cell=0, call_cell=4, amplitude=1.0)


@unittest.skipUnless(HAVE, "NumPy and SciPy required")
class ReferentialComputationTests(unittest.TestCase):
    def test_all_four_definite_cases_match_spec_with_separate_encoding(self):
        """Co-moving readout matches the agreement bit. The identity holds for every unitary."""
        for rule_sign in (+1, -1):
            eng = ReferentialComputationEngine(_spec(rule_sign=rule_sign))
            self.assertGreater(abs(eng.gamma), 0.01)  # overlapping 3D profiles
            for pitch_x in (+1, -1):
                for call_c in (+1, -1):
                    for tau in (0.0, 0.18):
                        res = eng.run_definite_query(
                            pitch_x, call_c, tau=tau, gamma=0.2, z=-0.7,
                            apply_projective_collapse=(tau > 0.0),
                        )
                        # Verify separate encoding at tau = 0
                        self.assertAlmostEqual(res["encode"]["pitch_port_amp"], float(pitch_x), places=12)
                        self.assertAlmostEqual(res["encode"]["call_port_amp"], float(call_c), places=12)
                        # The bit is recomputed here from the labels. It is not res["error_prob_*"],
                        # which is the module subtracting its own spec from its own read.
                        expected_bit = 0.5 * (1.0 + rule_sign * pitch_x * call_c)
                        expected_sign = float(rule_sign * pitch_x * call_c)
                        self.assertAlmostEqual(res["read"]["agree_prob_born"], expected_bit, places=12)
                        self.assertAlmostEqual(res["read"]["agree_prob_port"], expected_bit, places=12)
                        self.assertAlmostEqual(res["read"]["agree_sign_coactivity"], expected_sign, places=12)
                        self.assertLess(res["read"]["orthogonality_defect"], 1e-14)
                        if tau == 0.0 and call_c == rule_sign * pitch_x:
                            self.assertGreater(res["read"]["rest_weight"], 1e-6)
                            self.assertLess(res["read"]["unconditional_agree_weight"], 1.0 - 1e-3)
                            self.assertEqual(res["read"]["instrument_space"], "one_particle_mode_matrix")
                        if tau > 0.0:
                            self.assertGreater(res["read"]["non_cell_fraction"], 0.05)
                            self.assertGreater(res["read"]["a_engaged"]["singular_coefficient_sq"], 1e-6)
                            self.assertEqual(res["read"]["collapse_space"], "one_particle_mode_matrix")
                            self.assertAlmostEqual(res["read"]["collapse_info"]["prob"], 1.0, places=12)

    def test_alice_bob_mixtures_certain_relation_with_uncertain_marginals(self):
        """Classical mixtures of coherent states: equal marginals, opposite correlation. Not an entangled state."""
        eng = ReferentialComputationEngine(_spec(rule_sign=+1))
        agree_records = [(0.5, +1, +1), (0.5, -1, -1)]      # 50% Inside+Strike, 50% Outside+Ball
        disagree_records = [(0.5, +1, -1), (0.5, -1, +1)]   # 50% Inside+Ball,   50% Outside+Strike

        res_agree = eng.run_mixture_query(agree_records, tau=0.15, gamma=0.2)
        res_disagree = eng.run_mixture_query(disagree_records, tau=0.15, gamma=0.2)

        # Both mixtures have zero aggregate mean amplitude (first moment is completely uninformative)
        self.assertLess(res_agree["aggregate_mean_norm"], 1e-14)
        self.assertLess(res_disagree["aggregate_mean_norm"], 1e-14)
        self.assertGreater(res_agree["between_cov_norm"], 0.1)

        # Both mixtures have identical single-port pitch and call marginals
        self.assertAlmostEqual(
            res_agree["read"]["I_pitch_marginal"], res_disagree["read"]["I_pitch_marginal"], places=12
        )
        self.assertAlmostEqual(
            res_agree["read"]["I_call_marginal"], res_disagree["read"]["I_call_marginal"], places=12
        )

        # Yet the relational agreement is 1.0 vs 0.0 (+1 vs -1) to machine precision
        self.assertAlmostEqual(res_agree["read"]["agree_prob_born"], 1.0, places=13)
        self.assertAlmostEqual(res_disagree["read"]["agree_prob_born"], 0.0, places=13)
        self.assertLess(res_agree["error_prob_born"], 1e-13)
        self.assertLess(res_disagree["error_prob_born"], 1e-13)
        self.assertLess(res_agree["error_sign_coact"], 1e-13)
        self.assertLess(res_disagree["error_sign_coact"], 1e-13)

        # Violation port has exact R-026 vacuum silence (var = 0.5) on rho_agree, and excess variance on rho_disagree
        self.assertAlmostEqual(res_agree["read"]["homodyne_minus"]["predictive_var"], 0.5, places=13)
        self.assertGreater(res_disagree["read"]["homodyne_minus"]["predictive_var"], 0.8)
        self.assertAlmostEqual(res_disagree["read"]["homodyne_plus"]["predictive_var"], 0.5, places=13)

    def test_incomplete_and_missing_evidence_semantics(self):
        """Unresolved 50/50 pitch evidence has conditional agreement weight 0.5; missing inputs are Underspecified."""
        eng = ReferentialComputationEngine(_spec(rule_sign=+1))
        # Pitch is 50/50 Inside/Outside, call is fixed as Strike (+1)
        unresolved = [(0.5, +1, +1), (0.5, -1, +1)]
        res = eng.run_mixture_query(unresolved, tau=0.12, gamma=0.1)
        self.assertAlmostEqual(res["spec"]["agree_prob"], 0.5, places=14)
        self.assertAlmostEqual(res["read"]["agree_prob_born"], 0.5, places=13)
        self.assertAlmostEqual(res["read"]["agree_prob_port"], 0.5, places=13)
        self.assertAlmostEqual(res["read"]["agree_sign_coactivity"], 0.0, places=13)

        # Missing inputs return canonical Underspecified category without fabricating numbers
        missing = eng.spec.spec_definite(None, +1)
        self.assertEqual(missing["validity"], "Underspecified")
        self.assertIsNone(missing["agree_bit"])

    def test_linear_first_moment_no_go_vs_second_moment(self):
        """A linear functional of m flips between the two agreeing records. The intensity |b†m|² does not."""
        eng = ReferentialComputationEngine(_spec(rule_sign=+1))
        r_pp = eng.run_definite_query(+1, +1, tau=0.0)
        r_mm = eng.run_definite_query(-1, -1, tau=0.0)
        # First-moment linear readings sum to zero across the two agreeing inputs
        y_pp = r_pp["read"]["homodyne_plus"]["y_pred"]
        y_mm = r_mm["read"]["homodyne_plus"]["y_pred"]
        self.assertGreater(abs(y_pp), 0.5)
        self.assertAlmostEqual(y_pp + y_mm, 0.0, places=13)
        self.assertAlmostEqual(r_pp["read"]["I_plus"], r_mm["read"]["I_plus"], places=12)
        self.assertAlmostEqual(r_pp["read"]["agree_prob_born"], 1.0, places=13)
        self.assertAlmostEqual(r_mm["read"]["agree_prob_born"], 1.0, places=13)
        m_agree = eng.record_amplitude(+1, +1)
        m_viol = eng.record_amplitude(+1, -1)
        self.assertAlmostEqual(abs(np.vdot(m_agree, m_viol)), 0.0, places=8)
        self.assertGreater(abs(eng.coherent_overlap(m_agree, m_viol)), 0.0)

    def test_simultaneous_ought_and_history_conditioned_is(self):
        """Constitutive memory z learns conforming vs violating umpire behavior (even from zero-mean mixtures)
        while leaving the normative evaluation q_ought completely invariant to z."""
        eng = ReferentialComputationEngine(_spec(rule_sign=+1))
        conforming_history = [(0.5, +1, +1), (0.5, -1, -1)]
        violating_history = [(0.5, +1, -1), (0.5, -1, +1)]

        # 1. Conforming umpire history -> z settles near +1 -> predicts Strike (+1) on Inside (+1), Ball (-1) on Outside (-1)
        for pitch_x in (+1, -1):
            for proposed_c in (+1, -1):
                out_conf = eng.train_umpire_history_and_predict(
                    conforming_history, query_pitch_x=pitch_x, query_call_c=proposed_c
                )
                self.assertGreater(out_conf["z_settled"], 0.8)
                self.assertLess(out_conf["field_return_error"], 1e-6)
                self.assertEqual(
                    out_conf["predicted_likely_call"],
                    majority_recorded_call(conforming_history, pitch_x),
                )
                self.assertTrue(out_conf["likely_call_matches_spec"])
                self.assertEqual(out_conf["learned_polarity_matches_rule"], +1)
                self.assertEqual(out_conf["h_scale"], 0.02)
                self.assertEqual(out_conf["read_phase"], 0.0)
                self.assertEqual(out_conf["predicted_likely_call"], out_conf["ought_call"])
                self.assertTrue(out_conf["ought_matches_spec"])

        # 2. Biased/violating umpire history -> z settles near -1 -> predicts opposite of ought_call,
        #    yet q_ought still evaluates whether proposed_c agrees with the unchanged rule A!
        for pitch_x in (+1, -1):
            for proposed_c in (+1, -1):
                out_viol = eng.train_umpire_history_and_predict(
                    violating_history, query_pitch_x=pitch_x, query_call_c=proposed_c
                )
                self.assertLess(out_viol["z_settled"], -0.8)
                self.assertLess(out_viol["field_return_error"], 1e-6)
                self.assertEqual(
                    out_viol["predicted_likely_call"],
                    majority_recorded_call(violating_history, pitch_x),
                )
                self.assertTrue(out_viol["likely_call_matches_spec"])
                self.assertEqual(out_viol["learned_polarity_matches_rule"], -1)
                self.assertEqual(out_viol["predicted_likely_call"], -out_viol["ought_call"])
                # Even though the umpire is biased (z < 0), q_ought is 100% invariant to z:
                self.assertTrue(out_viol["ought_matches_spec"])
                expected_bit = 1.0 if proposed_c == pitch_x else 0.0
                self.assertAlmostEqual(out_viol["ought_agree_prob_born"], expected_bit, places=13)

    def test_apex_role_and_heisenberg_pullback_reduction(self):
        """Quantifies apex_alpha engagement, cell-only projection failure, window reduction, and refinement pullback."""
        eng = ReferentialComputationEngine(_spec(rule_sign=+1, alpha=-2.0, window=80))
        audit = eng.audit_apex_and_reduction(tau=0.2, other_alpha=2.0, windows=(None, 80, 40))

        # Matched apex_alpha preserves exact agreement at tau > 0
        self.assertAlmostEqual(audit["matched_agree_prob"], 1.0, places=13)
        self.assertGreater(audit["non_cell_fraction_at_tau"], 0.05)
        self.assertGreater(audit["singular_coefficient_sq_at_tau"], 1e-6)
        self.assertGreater(audit["native_read_diff_alpha"], 1e-4)

        # Dropping the interior modes (projecting onto P_c) breaks the equality:
        # <psi|P_c|psi> = 1 - non_cell_fraction, so Tr((P_c rho P_c) E_agree) = (1 - non_cell_fraction)^2
        self.assertGreater(audit["cell_only_pullback_defect"], 0.1)
        f_nc = audit["non_cell_fraction_at_tau"]
        self.assertAlmostEqual(audit["cell_only_agree_prob"], (1.0 - f_nc) ** 2, places=12)
        self.assertAlmostEqual(audit["cell_only_loss"], 1.0 - (1.0 - f_nc) ** 2, places=12)

        # Window reduction error decreases as window grows toward the full resolved space
        w_rows = {r["window"]: r for r in audit["window_reduction"]}
        self.assertAlmostEqual(w_rows[None]["agree_prob_born"], 1.0, places=13)
        self.assertLess(w_rows[80]["error_vs_full_y_pred"], w_rows[40]["error_vs_full_y_pred"])
        self.assertLess(w_rows[80]["error_vs_full_y_pred"], 5e-3)

        # Cell refinement preserves the pair's Heisenberg pullback E_{A, q}
        self.assertLess(audit["refine_pullback_defect_on_pair"], 1e-12)
        self.assertGreater(audit["refine_retained_fraction"], 0.99)

        # Resource cost account is complete and consistent
        cost = eng.cost_account()
        self.assertEqual(cost["state_dimension_complex"], eng.system.dim)
        self.assertEqual(cost["preparation_writes_per_record"], 2)
        self.assertGreater(cost["preparation_energy_agree"], 0.0)
        self.assertGreater(cost["fixed_port_weight_abs"], 1.0)
        self.assertGreater(
            abs(cost["calibrated_preparation_energy_agree"] - cost["preparation_energy_agree"]),
            0.1,
        )
        self.assertGreater(cost["bright_port_no_click_probability"], 0.0)
        self.assertLess(cost["bright_port_no_click_probability"], 1.0)
        self.assertGreater(cost["coherent_overlap_magnitude"], 0.0)

    def test_orthogonal_pair_call_amplitude_is_minus_sin(self):
        """On an orthogonal pair, U(θ) = cos θ I + sin θ [[0, 1], [-1, 0]] puts -sin(θ) on the call mode."""
        theta0 = 1.6
        turn = np.array([[0.0, 1.0], [-1.0, 0.0]], dtype=complex)
        for sigma in (1.0, -1.0):
            theta = sigma * theta0
            unitary = np.cos(theta) * np.eye(2) + np.sin(theta) * turn
            amplitude = (unitary @ np.array([1.0, 0.0]))[1]
            self.assertAlmostEqual(amplitude.real, -sigma * np.sin(theta0), places=12)
            self.assertAlmostEqual(amplitude.imag, 0.0, places=12)

    def test_calibrated_fixed_port_is_an_identity_for_every_generator(self):
        """The fixed port compares separately written pitch and call by interference.

        Compiling w_e from a generator and evolving with that generator returns the
        agreement bit, for H_A and for a random Hermitian. H = 0 has no pitch transfer,
        so the compiler refuses it. Freezing the H_A weight and evolving with another
        generator misses the bit. A vanishing retained-call amplitude is also refused.
        """
        eng = ReferentialComputationEngine(_spec(rule_sign=+1, alpha=-2.0, window=40))
        for pitch_x in (+1, -1):
            for call_c in (+1, -1):
                res = eng.run_fixed_port_interference_query([(1.0, pitch_x, call_c)], tau=0.18, gamma=0.2)
                self.assertAlmostEqual(res["I_bf_at_tau_zero"][0], 1.0, places=12)
                self.assertLess(res["error_fixed_bf"], 1e-12)

        draw = np.random.default_rng(0)
        noise = draw.normal(size=eng.system.L.shape) + 1j * draw.normal(size=eng.system.L.shape)
        random_H = eng.system.Pi @ (noise + noise.conj().T) @ eng.system.Pi
        for pitch_x, call_c, expected in ((+1, +1, 1.0), (+1, -1, 0.0), (-1, -1, 1.0), (-1, +1, 0.0)):
            res = eng.run_fixed_port_interference_query(
                [(1.0, pitch_x, call_c)], tau=0.18, gamma=0.2,
                run_H=random_H, calibration_H=random_H,
            )
            self.assertAlmostEqual(res["agree_prob_fixed_bf"], expected, places=8)

        zero = np.zeros_like(eng.system.L)
        with self.assertRaises(ValueError):
            eng.fixed_port_transfer_calibration(tau=0.18, gamma=0.2, override_H=zero)
        drifted = eng.run_fixed_port_interference_query(
            [(1.0, +1, -1)], tau=0.18, gamma=0.2, run_H=zero
        )
        self.assertGreater(drifted["error_fixed_bf"], 1e-2)
        other = eng.run_fixed_port_interference_query(
            [(1.0, +1, -1)], tau=0.18, gamma=0.2, run_H=random_H
        )
        self.assertGreater(other["error_fixed_bf"], 1e-2)
        with self.assertRaises(ValueError) as missing_call:
            eng.compile_fixed_port_weight(0.4 + 0.0j, 0.0 + 0.0j)
        self.assertIn("alpha_ff", str(missing_call.exception))
        inverted = _spec(rule_sign=-1, window=40)
        learned = inverted.spec_definite(+1, -1, memory_z=1.0)
        self.assertEqual(learned["likely_call"], +1)
        self.assertEqual(learned["learned_polarity_matches_rule"], -1)

    def test_apex_moves_the_transfer_ratio_and_a_frozen_ratio_loses_the_bit(self):
        """The alpha is w = σ α_ff / α_fe. Recompiled, the bit is 1. Frozen, it is not."""
        def weight(alpha):
            eng = ReferentialComputationEngine(_spec(rule_sign=+1, alpha=alpha, window=40))
            cal = eng.fixed_port_transfer_calibration(tau=0.18, gamma=0.2)
            matched = eng.run_fixed_port_interference_query([(1.0, +1, +1)], tau=0.18, gamma=0.2)
            return eng, cal, matched

        neg, cal_neg, hit_neg = weight(-2.0)
        pos, cal_pos, hit_pos = weight(2.0)
        self.assertLess(hit_neg["error_fixed_bf"], 1e-9)
        self.assertLess(hit_pos["error_fixed_bf"], 1e-9)
        w_neg = complex(cal_neg["w_e"])
        w_pos = complex(cal_pos["w_e"])
        self.assertGreater(abs(w_pos), 1.7 * abs(w_neg))
        self.assertGreater(abs(cal_neg["alpha_fe"]), 1.8 * abs(cal_pos["alpha_fe"]))
        self.assertLess(
            abs(abs(cal_neg["alpha_ff"]) - abs(cal_pos["alpha_ff"])) / abs(cal_neg["alpha_ff"]),
            0.15,
        )
        turn = abs(math.atan2(w_pos.imag, w_pos.real) - math.atan2(w_neg.imag, w_neg.real))
        self.assertGreater(min(turn, 2.0 * math.pi - turn), math.radians(60.0))
        frozen = pos.run_fixed_port_interference_query(
            [(1.0, +1, +1)], tau=0.18, gamma=0.2,
            calibration_H=neg.system.L, run_H=pos.system.L,
        )
        self.assertGreater(frozen["error_fixed_bf"], 0.5)

    def test_fixed_native_port_call_tracks_rule_and_apex_moves_amplitude(self):
        """Fixed phase-0 call port. The bit is σ x. The apex changes the amplitude."""
        saved = {}
        for alpha in (-2.0, 2.0):
            for sigma in (+1, -1):
                eng = ReferentialComputationEngine(_spec(rule_sign=sigma, alpha=alpha, window=40))
                for pitch_x in (+1, -1):
                    out = eng.run_fixed_readout_call(pitch_x)
                    self.assertEqual(out["spec_call"], sigma * pitch_x)
                    self.assertEqual(out["call"], sigma * pitch_x)
                    self.assertGreater(out["abs_y"], FIXED_READOUT_FLOOR)
                if sigma == +1:
                    saved[alpha] = eng.run_fixed_readout_call(+1)["y"]
        self.assertLess(saved[-2.0], -0.4)
        self.assertLess(saved[2.0], -0.4)
        self.assertGreater(abs(saved[-2.0] - saved[2.0]), 0.02)

        eng = ReferentialComputationEngine(_spec(rule_sign=+1, alpha=-2.0, window=40))
        zero = eng.run_fixed_readout_call(+1, generator="zero")
        self.assertIsNone(zero["call"])
        self.assertLess(zero["abs_y"], 1e-8)
        random_only = eng.run_fixed_readout_call(+1, generator="random", rng=0)
        self.assertIsNone(random_only["call"])
        self.assertLess(random_only["abs_y"], 0.05)
        apex_only = eng.run_fixed_readout_call(+1, generator="apex")
        self.assertIsNone(apex_only["call"])
        self.assertGreater(apex_only["y"], 0.0)
        flipped = eng.run_fixed_readout_call(+1, generator="flipped_rule")
        self.assertEqual(flipped["call"], -1)
        rule = eng.run_fixed_readout_call(+1, generator="rule")
        full = eng.run_fixed_readout_call(+1, generator="apex_plus_rule")
        self.assertEqual(rule["call"], 1)
        self.assertGreater(rule["abs_y"], full["abs_y"])
        carried = eng.run_fixed_readout_call(+1, generator="random_plus_rule", rng=0)
        self.assertEqual(carried["call"], 1)
        self.assertGreater(carried["abs_y"], FIXED_READOUT_FLOOR)


if __name__ == "__main__":
    unittest.main()
