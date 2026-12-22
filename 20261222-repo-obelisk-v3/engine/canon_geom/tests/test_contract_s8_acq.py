"""Contract tests for S8/S9 pooled finite-window acquisition, separate cost tracking, and state-dependent K."""

import math
import unittest

from obelisk_canon import measurement_model as mm
from obelisk_run import (
    AcquisitionBudget,
    BudgetSpec,
    CanonicalReadAction,
    FixedSchedulePolicy,
    ProbeAction,
    ProbeOutcome,
    Realization,
    StopAction,
    UnsupportedInterventionError,
    coarsen_outcome,
    run_episode,
)


def _binomial_draw(n: int, p: float, rng) -> int:
    count = 0
    for _ in range(n):
        if rng.random() < p:
            count += 1
    return count


class PooledAssociationRealization(Realization):
    """Measure-first S8/S9 realization (supports_step=False) with finite-window Binomial draws."""

    supports_step = False
    supports_hold = False

    def __init__(self, state_dependent_k: bool = False) -> None:
        self.state_dependent_k = state_dependent_k

    def initial(self, seed=None, params=None):
        p = params or {}
        z = int(p.get("z", 0))
        cfg = tuple(p.get("cfg", (0, 0)))
        nu = list(p.get("nu", [0.4, 0.4]))
        k0 = [[0.06, 0.02], [0.02, 0.06]]
        k1 = [[0.06, 0.14], [0.14, 0.06]]
        k_mat = k1 if (self.state_dependent_k and z == 1) else k0
        alpha = [2.0 * sum(k_mat[i]) + nu[i] for i in range(2)]
        return {"cfg": cfg, "z": z, "K": k_mat, "alpha": alpha}

    def configuration(self, state):
        return state["cfg"]

    def canonical_read(self, configuration, **kwargs):
        # Config-only reading never sees hidden z.
        val = sum(configuration)
        return mm.evaluate_instant(True, val, 1, True)

    def acquire(self, state, probe, *, budget=None, rng=None):
        g = list(probe["mask"])
        windows = budget.windows if budget else 1
        K = state["K"]
        alpha = state["alpha"]
        quad = sum(g[i] * K[i][j] * g[j] for i in range(2) for j in range(2))
        lin = sum(alpha[i] * g[i] for i in range(2))
        v_true = -lin + quad
        p_empty = math.exp(v_true)
        empty_count = _binomial_draw(windows, p_empty, rng) if rng is not None else round(windows * p_empty)
        p_hat = max(empty_count / float(windows), 1e-12) if windows > 0 else p_empty
        return ProbeOutcome(
            value={"empty_count": empty_count, "windows": windows, "v_hat": math.log(p_hat)},
            setting_id=f"mask:{g[0]:.4f},{g[1]:.4f}",
            windows_used=windows,
            samples_used=windows,
            new_state=state,
            retained=False,
        )


class TestS8AcquisitionContract(unittest.TestCase):

    def test_distinct_settings_and_total_windows_tracked_separately(self):
        real = PooledAssociationRealization(state_dependent_k=False)
        h = 0.5
        actions = [
            ProbeAction({"mask": [h, 0.0]}, AcquisitionBudget(windows=4000), tag="m1"),
            ProbeAction({"mask": [0.0, h]}, AcquisitionBudget(windows=4000), tag="m2"),
            ProbeAction({"mask": [h, h]}, AcquisitionBudget(windows=6000), tag="m12"),
            # Query same mask m1 again: adds windows, does NOT increase distinct_settings!
            ProbeAction({"mask": [h, 0.0]}, AcquisitionBudget(windows=2000), tag="m1_extra"),
        ]
        ep = run_episode(real, FixedSchedulePolicy(actions), seed=7)
        self.assertEqual(ep.costs["distinct_settings"], 3)
        self.assertEqual(ep.costs["total_windows"], 16000)
        self.assertEqual(ep.costs["total_samples"], 16000)

        # Estimate K_12 from empirical log-empty values
        v1 = ep.transcript.entries[0].value["v_hat"]
        v2 = ep.transcript.entries[1].value["v_hat"]
        v12 = ep.transcript.entries[2].value["v_hat"]
        k12_hat = (v12 - v1 - v2) / (2 * h * h)
        self.assertAlmostEqual(k12_hat, 0.02, delta=0.15)

    def test_window_budget_exhaustion_stops_cleanly(self):
        real = PooledAssociationRealization()
        pol = FixedSchedulePolicy([
            ProbeAction({"mask": [0.5, 0.0]}, AcquisitionBudget(windows=300)),
            ProbeAction({"mask": [0.0, 0.5]}, AcquisitionBudget(windows=300)),
        ])
        ep = run_episode(real, pol, seed=1, budget=BudgetSpec(max_windows=500))
        self.assertEqual(ep.stop_reason, "budget_exhausted")
        self.assertEqual(ep.costs["total_windows"], 300)
        self.assertEqual(ep.costs["distinct_settings"], 1)

    def test_state_dependent_acquisition_separates_identical_config_when_canonical_cannot(self):
        real = PooledAssociationRealization(state_dependent_k=True)
        h = 0.5
        def run_for_z(z_val):
            pol = FixedSchedulePolicy([
                CanonicalReadAction(),
                ProbeAction({"mask": [h, 0.0]}, AcquisitionBudget(windows=16000), tag="m1"),
                ProbeAction({"mask": [0.0, h]}, AcquisitionBudget(windows=16000), tag="m2"),
                ProbeAction({"mask": [h, h]}, AcquisitionBudget(windows=16000), tag="m12"),
            ])
            return run_episode(real, pol, seed=11, params={"cfg": (1, 0), "z": z_val})

        ep0 = run_for_z(0)
        ep1 = run_for_z(1)
        # Canonical config-only readings are identical:
        self.assertEqual(ep0.transcript.canonical_readings[0].value, ep1.transcript.canonical_readings[0].value)
        # Operational finite-window acquisition (without leaking v_true) separates z=0 (0.02) from z=1 (0.14):
        k12_0 = (ep0.transcript.entries[3].value["v_hat"] - ep0.transcript.entries[1].value["v_hat"] - ep0.transcript.entries[2].value["v_hat"]) / (2 * h * h)
        k12_1 = (ep1.transcript.entries[3].value["v_hat"] - ep1.transcript.entries[1].value["v_hat"] - ep1.transcript.entries[2].value["v_hat"]) / (2 * h * h)
        self.assertAlmostEqual(k12_0, 0.02, delta=0.04)
        self.assertAlmostEqual(k12_1, 0.14, delta=0.04)

    def test_measure_first_rejects_step_and_coarsen_is_pure(self):
        real = PooledAssociationRealization()
        out = real.acquire(real.initial(), {"mask": [0.5, 0.5]}, budget=AcquisitionBudget(windows=100))
        coarsened = coarsen_outcome(out, lambda v: int(v["empty_count"] > 0), label="nonempty_flag")
        self.assertIn(coarsened.value, (0, 1))
        self.assertEqual(coarsened.metadata["coarsened_by"], "nonempty_flag")
        with self.assertRaises(UnsupportedInterventionError):
            real.step(real.initial())


if __name__ == "__main__":
    unittest.main()
