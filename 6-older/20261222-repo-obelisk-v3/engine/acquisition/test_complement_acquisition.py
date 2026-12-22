"""Independent mechanical fixtures and access-contract checks."""
import unittest

import numpy as np

from complement_acquisition import acquire, entropy_error_bound
from mechanical_learning_bench import ScalarProbe, decode
from check_complement_diagonal_correction import corrected_matrix


def mechanical_fixture(n=8, redundancy=2):
    rng = np.random.default_rng(742)
    b = np.vstack((np.eye(n), rng.normal(size=(redundancy, n))))
    return .9*np.linalg.solve(b.T@b, np.eye(n))


class AcquisitionTests(unittest.TestCase):
    def test_full_rank_response_low_rank_complement_and_cost(self):
        t = mechanical_fixture()
        self.assertEqual(np.linalg.matrix_rank(t), 8)
        result = acquire(8, ScalarProbe(t), budgets=(8, 15, 21, 36))
        self.assertIsNone(result['failure'])
        self.assertEqual([result['snapshots'][b]['reads'] for b in (8, 15, 21, 36)], [8, 15, 21, 21])
        self.assertEqual(len(result['snapshots'][36]['pivots']), 2)
        np.testing.assert_allclose(result['snapshots'][36]['matrix'], t, atol=1e-13)
        self.assertFalse(result['snapshots'][36]['numerical_certificate'])

    def test_all_groups_and_intermediate_bounds(self):
        import itertools
        t = mechanical_fixture()
        for complement in (False, True):
            result = acquire(8, ScalarProbe(t), budgets=(8, 15, 21, 36), complement=complement)
            self.assertIsNone(result['failure'])
            for snap in result['snapshots'].values():
                residual = snap['matrix']-t if complement else t-snap['matrix']
                self.assertGreater(np.linalg.eigvalsh(residual).min(), -1e-12)
                for k in range(1, 5):
                    for group in itertools.combinations(range(8), k):
                        bound = entropy_error_bound(snap['residual_diagonal'], group)
                        actual, predicted = decode(t, group), decode(snap['matrix'], group)
                        self.assertIsNotNone(predicted)
                        for x, y in zip(actual, predicted):
                            self.assertLessEqual(abs(x-y), bound+1e-11)

    def test_full_rank_has_no_free_recovery(self):
        # Both T and its complement have full rank. Diagonals alone do not
        # establish that every unmeasured off-diagonal is actually zero.
        t = .45*np.eye(8)
        result = acquire(8, ScalarProbe(t), budgets=(8, 21, 36))
        self.assertEqual(result['snapshots'][36]['reads'], 36)
        self.assertEqual(len(result['snapshots'][36]['pivots']), 8)

    def test_zero_complement_stops_at_diagonal(self):
        t = .9*np.eye(8)
        result = acquire(8, ScalarProbe(t), budgets=(8, 36))
        self.assertEqual(result['snapshots'][36]['reads'], 8)
        np.testing.assert_array_equal(result['snapshots'][36]['matrix'], t)

    def test_signed_permutation(self):
        t = mechanical_fixture()
        order = np.random.default_rng(19).permutation(8)
        signs = np.array([1, -1]*4)
        transformed = t[np.ix_(order, order)]*np.outer(signs, signs)
        base = acquire(8, ScalarProbe(t), budgets=(8, 15, 21))
        other = acquire(8, ScalarProbe(transformed), budgets=(8, 15, 21))
        for budget in (8, 15, 21):
            expected = base['snapshots'][budget]['matrix'][np.ix_(order, order)]*np.outer(signs, signs)
            np.testing.assert_allclose(other['snapshots'][budget]['matrix'], expected, atol=1e-13)

    def test_random_budget_nesting(self):
        t = mechanical_fixture(redundancy=4)
        a = acquire(8, ScalarProbe(t), budgets=(8, 16, 23, 36),
                    policy='random', rng=np.random.default_rng(42))
        b = acquire(8, ScalarProbe(t), budgets=(36,),
                    policy='random', rng=np.random.default_rng(42))
        self.assertEqual(a['transcript'], b['transcript'])
        self.assertEqual(a['snapshots'][36]['reads'], 30)

    def test_invalid_probe_has_penalizable_failure_and_ledger(self):
        result = acquire(3, lambda i,j: float('nan'), budgets=(3, 6))
        self.assertIn('nonfinite', result['failure'])
        self.assertEqual(len(result['transcript']), 1)
        self.assertIsNone(result['snapshots'][6]['matrix'])
        self.assertEqual(result['snapshots'][6]['reads'], 1)

    def test_opaque_callback_only_and_no_duplicate_reads(self):
        t = mechanical_fixture()
        seen = set()
        def callback(i, j):
            self.assertLessEqual(i, j)
            self.assertNotIn((i, j), seen)
            seen.add((i,j))
            return t[i,j]
        result = acquire(8, callback, budgets=(8, 16, 36))
        self.assertEqual(len(seen), 21)
        self.assertEqual(len(result['transcript']), 21)

    def test_point_correction_restores_known_singleton_entropies(self):
        t = mechanical_fixture()
        snap = acquire(8, ScalarProbe(t), budgets=(15,))['snapshots'][15]
        point = corrected_matrix(snap['matrix'], snap['observed'])
        for i in range(8):
            self.assertAlmostEqual(decode(point, (i,))[0], decode(t, (i,))[0])
        for (i,j), y in snap['observed'].items():
            self.assertAlmostEqual(point[i,j], y)
        off = np.triu_indices(8, 1)
        np.testing.assert_array_equal(point[off], snap['matrix'][off])

    def test_point_correction_needs_its_own_psd_check(self):
        # A legitimate residual decomposition where diagonal restoration
        # makes the point response indefinite. The upper-bound theorem must
        # therefore not be transferred to the corrected point estimator.
        a = np.ones(3)/np.sqrt(3)
        b = np.array([0.,1.,-1.])/np.sqrt(2)
        q, residual = .9*np.outer(a,a), .9*np.outer(b,b)
        truth = .9*np.eye(3)-q-residual
        upper = .9*np.eye(3)-q
        self.assertGreater(np.linalg.eigvalsh(truth).min(), -1e-12)
        point = corrected_matrix(upper, {(i,i):truth[i,i] for i in range(3)})
        self.assertLess(np.linalg.eigvalsh(point).min(), -.1)


if __name__ == '__main__':
    unittest.main()
