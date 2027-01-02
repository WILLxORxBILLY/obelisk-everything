"""Finite checks for one parity family and one four-angle family.

These tests do not establish a general Fourier ceiling, fresh-query equivalence, or a minimal sufficient statistic.

Verifies:
1. Binary parity families (m=2,3,4,5, theta in {0, 0.4, 1.0}):
   - Every proper-subset marginal is exactly uniform 2^(-k).
   - Endpoint conditional mutual information equals g(theta).
2. 4-angle family 512-orientation synchronized cut blindness:
   - 3 coordinates, 4 angles (0, pi/2, pi, 3pi/2).
   - All 512 simultaneous cut orientation triples have IDENTICAL joint distributions under theta=0 and theta=1.
3. 2-cut retained decoding:
   - 2 retained cuts at 0 and pi/2 decode f(a) = -(2b_0 - 1)(2b_2 - 1) exactly across all 4 alphabet angles.
4. Parity witness orthogonality:
   - Over all 20 size-3 candidate subsets of 6 coordinates, only the matching witness has non-zero correlation.
5. Finite-sample sample size and total cut read bound:
   - n = 429 episodes, 4*n = 1716 cut reads for m=4, theta_min=0.4, e_i=0.05, delta=0.05.
"""

from __future__ import annotations

import itertools
import math
import unittest

from engine.canon_geom.obelisk_canon.synchronized_cuts import (
    binary_endpoint_cmi_formula,
    binary_parity_joint_distribution,
    conditional_mutual_information_endpoints,
    decode_retained_quarter_contrast,
    discrete_cut_eighths,
    marginal_distribution,
    quarter_angle_parity_joint_distribution,
    required_sample_size_parity,
    synchronized_cut_histogram,
)


class TestSynchronizedCuts(unittest.TestCase):
    def test_binary_parity_marginals_and_endpoint_cmi(self):
        """Every proper marginal is uniform and endpoint CMI matches g(theta)."""
        for m in (2, 3, 4, 5):
            for theta in (0.0, 0.4, 1.0):
                states, probs = binary_parity_joint_distribution(m, theta)

                # Check all proper-subset marginals are uniform
                for k in range(m):
                    for inds in itertools.combinations(range(m), k):
                        marg = marginal_distribution(states, probs, inds)
                        expected_prob = 1.0 / (2.0 ** k) if k > 0 else 1.0
                        for val in marg.values():
                            self.assertAlmostEqual(val, expected_prob, places=10)

                # Check endpoint CMI
                computed_cmi = conditional_mutual_information_endpoints(states, probs, m)
                expected_cmi = binary_endpoint_cmi_formula(theta)
                self.assertAlmostEqual(computed_cmi, expected_cmi, places=10)

    def test_quarter_angles_512_synchronized_cut_invariance(self):
        """Under all 512 orientation triples, theta=0 and theta=1 have identical joint 1-cut distributions."""
        m = 3
        states_0, probs_0 = quarter_angle_parity_joint_distribution(m, 0.0)
        states_1, probs_1 = quarter_angle_parity_joint_distribution(m, 1.0)

        # Check endpoint CMI under theta=1 is log(2)
        cmi_1 = conditional_mutual_information_endpoints(states_1, probs_1, m)
        self.assertAlmostEqual(cmi_1, math.log(2.0), places=10)

        # Sweep all 8^3 = 512 orientation triples in eighth-turns
        for phi in itertools.product(range(8), repeat=3):
            hist_0 = synchronized_cut_histogram(states_0, probs_0, phi)
            hist_1 = synchronized_cut_histogram(states_1, probs_1, phi)

            # All 2^3 = 8 possible cut bit vectors must have matching probabilities
            for bit_vec in itertools.product((0, 1), repeat=3):
                p0 = hist_0.get(bit_vec, 0.0)
                p1 = hist_1.get(bit_vec, 0.0)
                self.assertAlmostEqual(p0, p1, places=10)

    def test_retained_two_cut_exact_decoding(self):
        """Two retained cuts at 0 and pi/2 decode f(a) perfectly."""
        # 4 angles in eighth-turns: 0 (0), 2 (pi/2), 4 (pi), 6 (3pi/2)
        for a in (0, 2, 4, 6):
            b0 = discrete_cut_eighths(a, 0)
            b2 = discrete_cut_eighths(a, 2)
            decoded_f = decode_retained_quarter_contrast(b0, b2)
            expected_f = 1 if a in (0, 4) else -1
            self.assertEqual(decoded_f, expected_f)

    def test_parity_witness_orthogonality(self):
        """Among 20 candidate 3-variable patterns on 6 inputs, only the true pattern has nonzero correlation."""
        N = 6
        k = 3
        all_patterns = list(itertools.combinations(range(N), k))
        self.assertEqual(len(all_patterns), 20)

        true_pattern = all_patterns[7]  # arbitrary choice of target pattern

        all_inputs = list(itertools.product((-1, 1), repeat=N))
        for cand in all_patterns:
            corr = sum(
                math.prod(x[i] for i in true_pattern) * math.prod(x[i] for i in cand)
                for x in all_inputs
            ) / (2.0 ** N)
            if cand == true_pattern:
                self.assertAlmostEqual(corr, 1.0, places=12)
            else:
                self.assertAlmostEqual(corr, 0.0, places=12)

    def test_finite_sample_bound(self):
        """Test finite-sample formula matches the canonical n = 429 example."""
        # Parameters: m=4, theta_min=0.4, e_i=0.05, delta=0.05
        # Net attenuation a = (1 - 2*0.05)^4 = 0.9^4 = 0.6561
        n = required_sample_size_parity(m=4, theta_min=0.4, error_delta=0.05, coordinate_error=0.05)
        self.assertEqual(n, 429)
        self.assertEqual(4 * n, 1716)


if __name__ == "__main__":
    unittest.main()
