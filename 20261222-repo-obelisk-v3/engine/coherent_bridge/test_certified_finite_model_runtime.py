import json
import unittest
from unittest.mock import patch

from engine.coherent_bridge import certified_finite_model as certified


class CertifiedRuntimeTests(unittest.TestCase):
    def replay_with_external_package(self, operation, **kwargs):
        try:
            return operation(**kwargs)
        except ModuleNotFoundError as exc:
            if exc.name != "certificate_breakthrough":
                raise
            self.skipTest("Accepted external finite-model package is required for operating replay")

    def test_rank62_requires_certified_schedule(self):
        for horizon, steps in ((1.0, 50), (0.5, 200), (1.0, 201)):
            with self.subTest(horizon=horizon, steps=steps):
                with self.assertRaisesRegex(ValueError, "certified horizon and step schedule"):
                    certified.operate_certified_native(horizon=horizon, n_steps=steps)

    def test_rank62_smoke_uses_both_observations(self):
        ok, result = self.replay_with_external_package(certified.smoke_operate)
        self.assertTrue(ok)
        self.assertEqual(result["n_samples"], 201)

    def test_rank60_requires_certified_schedule(self):
        with self.assertRaisesRegex(ValueError, "certified horizon and step schedule"):
            certified.operate_certified_native(rank=60, n_steps=50)
        with self.assertRaisesRegex(ValueError, "certified horizon and step schedule"):
            certified.operate_certified_native(rank=60, horizon=0.5)

    def test_rank60_witness_fingerprint(self):
        trajectory = self.replay_with_external_package(certified.operate_certified_native, rank=60)
        self.assertEqual(trajectory.r, 60)
        self.assertEqual(len(trajectory.t), 201)

        certificate = json.loads(certified.PAIRED_RESULTS.read_text())
        certificate["witness_sha256_by_rank"]["60"] = "invalid"
        with patch.object(certified.PAIRED_RESULTS.__class__, "read_text",
                          return_value=json.dumps(certificate)):
            with self.assertRaisesRegex(RuntimeError, "differs from the validated witness"):
                certified.operate_certified_native(rank=60)


if __name__ == "__main__":
    unittest.main()
