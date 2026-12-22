import unittest
import numpy as np
import complement_robust as robust
from mechanical_learning_bench import ScalarProbe
from test_complement_acquisition import mechanical_fixture


class RobustTests(unittest.TestCase):
    def test_convex_full_observation_has_closed_form(self):
        t=mechanical_fixture();n=len(t)
        observed={(i,j):t[i,j] for i in range(n) for j in range(i,n)}
        fit=robust.fit_convex(n,observed,.01)
        expected=.9*np.eye(n)-robust.spectral_projection(.9*np.eye(n)-t,shift=.01)
        np.testing.assert_allclose(fit['matrix'],expected,atol=1e-12)
        self.assertTrue(fit['converged'])

    def test_noisy_recovery_bound_and_cost(self):
        truth=mechanical_fixture();n=len(truth);epsilon=.001
        rng=np.random.default_rng(91);noise=np.zeros_like(truth);ix=np.triu_indices(n)
        noise[ix]=rng.uniform(-epsilon,epsilon,len(ix[0]));noise+=np.triu(noise,1).T
        result=robust.bounded_acquire(n,ScalarProbe(truth+noise),epsilon,budgets=(8,15,21,36))
        self.assertIsNone(result['failure'])
        for snap in result['snapshots'].values():
            self.assertLessEqual(np.linalg.norm(snap['matrix']-truth,'fro'),snap['frobenius_error_bound']+1e-10)
            self.assertGreater(np.linalg.eigvalsh(snap['matrix']).min(),-1e-12)
            self.assertLess(np.linalg.eigvalsh(snap['matrix']).max(),.9+1e-12)
        final=result['snapshots'][36]
        self.assertEqual(final['reads'],36)
        self.assertLessEqual(np.linalg.norm(final['matrix']-truth,'fro'),n*epsilon+1e-10)

    def test_adversarial_bounded_error(self):
        truth=mechanical_fixture();n=len(truth);epsilon=.01
        # Coherent error reaches spectral norm n*epsilon, unlike typical iid noise.
        for sign in (-1,1):
            result=robust.bounded_acquire(n,ScalarProbe(truth+sign*epsilon*np.ones_like(truth)),epsilon,budgets=(8,21,36))
            self.assertIsNone(result['failure'])
            for s in result['snapshots'].values():
                self.assertLessEqual(np.linalg.norm(s['matrix']-truth,'fro'),s['frobenius_error_bound']+1e-10)

    def test_uniform_grid_shares_reads(self):
        t=mechanical_fixture();reads=[]
        def probe(i,j):reads.append((i,j));return t[i,j]
        result=robust.uniform_completion(8,probe,np.random.default_rng(2),(0.,.001),budgets=(8,15,21))
        self.assertEqual(len(reads),21);self.assertEqual(len(set(reads)),21)
        for snaps in result['snapshots'].values():
            self.assertEqual(snaps[21]['reads'],21)


if __name__=='__main__':unittest.main()
