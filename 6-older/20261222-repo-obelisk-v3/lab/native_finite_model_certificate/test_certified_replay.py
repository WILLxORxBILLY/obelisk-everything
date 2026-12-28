import json
import unittest
from unittest.mock import patch

import numpy as np

from engine.coherent_bridge import certified_finite_model as certified
from lab.native_finite_model_certificate import run_native_verification


class CertifiedReplayTests(unittest.TestCase):
    def test_moved_observation_cannot_receive_the_budget(self):
        with patch.object(run_native_verification, "EVENT_INDICES", (99, 200)):
            with self.assertRaisesRegex(RuntimeError, "certified schedule"):
                certified.operate_certified_native()

    def test_smoke_runs_both_certified_observations(self):
        ok, result = certified.smoke_operate()
        self.assertTrue(ok)
        self.assertEqual(result["n_samples"], 201)
        self.assertEqual(result["meta"]["observation_times"], [0.5, 1.0])

    def test_post_observation_trajectory(self):
        trajectory = certified.operate_certified_native()
        recorded = json.loads(certified.CERT_RESULTS.read_text())
        reference = recorded["diagnostic_full_96D_vs_reduced_62D"]
        self.assertEqual(trajectory.budget.status, "CERTIFIED_FINITE_MODEL")
        np.testing.assert_array_equal(trajectory.t[[100, 200]], [0.5, 1.0])
        np.testing.assert_allclose(
            trajectory.memory[-1], reference["reduced_terminal_z"], rtol=0, atol=1e-12
        )
        self.assertLessEqual(
            np.linalg.norm(trajectory.port_mean[-1] - reference["full_terminal_ms"]),
            trajectory.budget.port_mean,
        )
