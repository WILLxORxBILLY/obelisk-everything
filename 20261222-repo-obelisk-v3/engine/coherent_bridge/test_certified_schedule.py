import unittest

from engine.coherent_bridge.certified_finite_model import operate_certified_native


class CertifiedScheduleTests(unittest.TestCase):
    def test_rank62_rejects_other_partitions(self):
        for horizon, steps in ((1.0, 50), (1.0, 201), (0.5, 100), (0.5, 200)):
            with self.subTest(horizon=horizon, steps=steps):
                with self.assertRaisesRegex(ValueError, "certified horizon and step schedule"):
                    operate_certified_native(horizon=horizon, n_steps=steps)
