"""Tests for the reciprocal observation interface (reciprocal.py). NumPy required."""
from __future__ import annotations

import math
import unittest

try:
    import numpy as np

    from engine.coherent_bridge.reciprocal import ReciprocalObserver, fixed_share_weights, observation_rank

    HAS_NUMPY = True
except ImportError:
    HAS_NUMPY = False


def _ring_gram(m: int, c: float = 0.25):
    t = np.roll(np.eye(m), 1, axis=1)
    return np.eye(m) + c * (t + t.T)


@unittest.skipUnless(HAS_NUMPY, "NumPy required for the reciprocal observer")
class ReciprocalObserverTests(unittest.TestCase):
    def setUp(self) -> None:
        rng = np.random.default_rng(11)
        self.b = np.abs(rng.normal(size=(40, 12)))  # real nonnegative footprints sqrt(p_i)
        self.g = self.b.T @ self.b
        self.obs = ReciprocalObserver(self.g, eta=0.7, omega=0.9)
        self.rng = rng

    def test_write_back_through_own_footprints_and_imaginary_retention(self) -> None:
        a0 = self.rng.normal(size=12) + 1j * self.rng.normal(size=12)
        idx, y, var = [1, 4, 5, 9], self.rng.normal(size=4), self.rng.uniform(0.5, 2.0, size=4)
        out = self.obs.assimilate(a0, idx, y, var)
        q = self.b @ self.obs.g_inv_sqrt()
        self.assertLess(float(np.abs(q.T @ q - np.eye(12)).max()), 1e-10)  # Q is an isometry
        dx = q @ out["delta"]
        self.assertLess(float(np.abs(dx - self.obs.interior_write(self.b, idx, out["dual"])).max()), 1e-12)
        self.assertEqual(float(np.abs(out["posterior"].imag - a0.imag).max()), 0.0)

    def test_update_is_the_unique_proximal_minimizer_and_nonexpansive(self) -> None:
        a0 = self.rng.normal(size=12) + 1j * self.rng.normal(size=12)
        idx, y, var = [0, 3, 7], self.rng.normal(size=3), np.array([0.3, 1.0, 2.0])
        a1 = self.obs.assimilate(a0, idx, y, var)["posterior"]
        eta, s = self.obs.eta, self.obs.s

        def objective(a):
            return np.sum(np.abs(a - a0) ** 2) / (2 * eta) + 0.5 * np.sum((y - (s @ a).real[idx]) ** 2 / var)

        base = objective(a1)
        for _ in range(100):
            d = self.rng.normal(size=12) + 1j * self.rng.normal(size=12)
            self.assertGreater(objective(a1 + 1e-3 * d), base)
        a_mat = s[idx]
        lin = np.eye(12) - eta * a_mat.T @ np.linalg.solve(np.diag(var) + eta * a_mat @ a_mat.T, a_mat)
        self.assertLessEqual(np.linalg.norm(lin, 2), 1.0 + 1e-12)
        woodbury = np.linalg.inv(np.eye(12) + eta * a_mat.T @ np.diag(1.0 / var) @ a_mat)
        self.assertLess(float(np.abs(lin - woodbury).max()), 1e-12)

    def test_missing_is_not_zero_and_events_are_staged(self) -> None:
        obs = ReciprocalObserver(_ring_gram(8), eta=0.1)
        obs.update(0.0, [2], [0.5], 0.01, event_id="e0")
        before = obs.state.copy()
        obs.update(0.0, [], [], 0.01, event_id="gap")  # a gap only propagates (dt = 0 here)
        self.assertEqual(float(np.abs(obs.state - before).max()), 0.0)
        obs.update(0.0, [2], [0.0], 0.01, event_id="zero")  # an observed zero is a constraint
        self.assertGreater(float(np.abs(obs.state - before).max()), 1e-3)
        snapshot, t = obs.state.copy(), obs.time
        for bad in [dict(time=-1.0, indices=[1], values=[0.1]), dict(time=1.0, indices=[1, 1], values=[0.1, 0.2]),
                    dict(time=1.0, indices=[1], values=[float("nan")]), dict(time=1.0, indices=[9], values=[0.1])]:
            with self.assertRaises(ValueError):
                obs.update(variance=0.01, event_id="bad", **bad)
            self.assertEqual(float(np.abs(obs.state - snapshot).max()), 0.0)
            self.assertEqual(obs.time, t)
        with self.assertRaises(ValueError):
            obs.update(1.0, [1], [0.1], 0.01, event_id="e0")  # duplicate event id

    def test_symmetry_blind_modes_set_the_observation_rank(self) -> None:
        g = _ring_gram(8)
        stages = np.sort(np.random.default_rng(5).uniform(0.0, 40.0, size=60))
        self.assertEqual(observation_rank(g, [0], stages), 10)      # reflection through cell 0 hides sin modes
        self.assertEqual(observation_rank(g, [0, 4], stages), 10)   # the same reflection fixes cell 4
        self.assertEqual(observation_rank(g, [0, 2], stages), 14)   # one sin mode vanishes at both
        self.assertEqual(observation_rank(g, [0, 1], stages), 16)   # adjacent pair: no fixing symmetry

    def test_real_readings_cannot_fix_the_rotation_sign(self) -> None:
        g = _ring_gram(8)
        rng = np.random.default_rng(2)
        a0 = rng.normal(size=8) + 1j * rng.normal(size=8)
        fwd, rev = ReciprocalObserver(g, omega=0.8), ReciprocalObserver(g, omega=-0.8)
        for dt in (0.3, 1.7, 4.2):
            r1 = fwd.real_returns(fwd.propagate(a0, dt))
            r2 = rev.real_returns(rev.propagate(np.conj(a0), dt))
            self.assertLess(float(np.abs(r1 - r2).max()), 1e-12)

    def test_runs_on_the_density_pyramid_gram(self) -> None:
        from engine.coherent_bridge.density_pyramid import PARTNER_GRADIENT_CELLS, density_gram, exact_pyramid

        g = np.array(density_gram(exact_pyramid(3, 4), PARTNER_GRADIENT_CELLS).G)
        obs = ReciprocalObserver(g, eta=0.05)
        rng = np.random.default_rng(9)
        iso, _ = np.linalg.qr(rng.normal(size=(60, 40)))
        b = iso @ obs.s  # an interior realization with B^T B = G
        out = obs.update(0.0, [0, 5, 17, 33], rng.normal(size=4), 0.02)
        dx = b @ obs.g_inv_sqrt() @ out["delta"]
        self.assertLess(float(np.abs(dx - obs.interior_write(b, out["indices"], out["dual"])).max()), 1e-10)

    def test_fixed_share_weights(self) -> None:
        w = fixed_share_weights([0.25, 0.25, 0.5], [1.0, 0.0, 0.5], rate=2.0, exploration=0.06)
        self.assertAlmostEqual(float(w.sum()), 1.0, places=14)
        self.assertGreaterEqual(float(w.min()), 0.02 - 1e-15)
        raw = np.array([0.25, 0.25, 0.5]) * np.exp(-2.0 * np.array([1.0, 0.0, 0.5]))
        expected = 0.94 * raw / raw.sum() + 0.02
        self.assertLess(float(np.abs(w - expected).max()), 1e-14)
        self.assertTrue(math.isclose(float(fixed_share_weights([1.0], [3.0], 1.0, 0.0)[0]), 1.0))


if __name__ == "__main__":
    unittest.main()
