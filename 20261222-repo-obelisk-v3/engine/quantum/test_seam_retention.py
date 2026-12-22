import unittest

import numpy as np
from scipy.linalg import expm

from engine.quantum.seam_retention import audit_quantum_tail


class QuantumSeamRetentionTests(unittest.TestCase):
    def test_noncommuting_gibbs_completion_preserves_short_interval_marginals(self):
        x = np.array([[0., 1.], [1., 0.]])
        z = np.diag([1., -1.])
        left = np.kron(x, x) / 5
        right = np.kron(z, z) / 4
        sigma = expm(np.kron(left, np.eye(2)) + np.kron(np.eye(2), right))
        sigma /= np.trace(sigma)
        rho = sigma + 0.02 * np.kron(np.kron(z, z), z)
        terms = [(0, 2, left), (1, 2, right)]
        residual = audit_quantum_tail(rho, (2, 2, 2), 1, terms)
        np.testing.assert_allclose(residual.reconstruction, sigma, atol=1e-12)
        self.assertLess(residual.max_marginal_error, 1e-12)
        self.assertGreater(residual.relative_entropy_bits, 0.0)
        self.assertGreater(residual.reconstruction_tail_bits, 0.0)
        self.assertAlmostEqual(residual.source_tail_bits,
                               residual.reconstruction_tail_bits + residual.relative_entropy_bits)
        with self.assertRaisesRegex(ValueError, "quantum reconstruction loses"):
            audit_quantum_tail(rho, (2, 2, 2), 1, terms, max_loss_bits=0)
        with self.assertRaisesRegex(ValueError, "retained density-matrix matching"):
            audit_quantum_tail(rho, (2, 2, 2), 1, [])

    def test_opposite_ghz_phases_leave_the_same_tail_budget(self):
        rho = np.eye(8) / 16
        rho[0, 0] += 0.25
        rho[-1, -1] += 0.25
        left = np.kron(np.diag([1., -1.]), np.diag([1., -1.])) * np.log(3) / 2
        budgets = []
        for sign in (-1, 1):
            state = rho.copy()
            state[0, -1] = state[-1, 0] = sign / 4
            budgets.append(audit_quantum_tail(state, (2, 2, 2), 1, [(0, 2, left), (1, 2, left)]))
        self.assertAlmostEqual(budgets[0].relative_entropy_bits, budgets[1].relative_entropy_bits)
        self.assertGreater(budgets[0].relative_entropy_bits, 0.0)
        np.testing.assert_array_equal(budgets[0].reconstruction, budgets[1].reconstruction)
