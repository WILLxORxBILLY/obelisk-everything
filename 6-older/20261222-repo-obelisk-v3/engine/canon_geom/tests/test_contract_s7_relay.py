"""Contract tests for S7-style multi-step write, optional hold, and canonical Reading separation."""

from fractions import Fraction
import random
import unittest

from obelisk_canon import measurement_model as mm
from obelisk_run import (
    AcquisitionBudget,
    CanonicalReadAction,
    FixedSchedulePolicy,
    HoldAction,
    ProbeAction,
    ProbeOutcome,
    Realization,
    StepAction,
    StopAction,
    UnsupportedInterventionError,
    WriteAction,
    run_episode,
    write_protocol,
)


class HystereticRelayRealization(Realization):
    """Toy S7 realization: state is (q, m), configuration is q, hidden relay is m in {0, 1}."""

    supports_step = True
    supports_hold = True

    def __init__(self, kappa: float = 0.5, feedback: bool = True) -> None:
        self.kappa = kappa
        self.feedback = feedback

    def initial(self, seed=None, params=None):
        return (0.0, 0)

    def configuration(self, state):
        return state[0]

    def config_distance(self, cfg_a, cfg_b):
        return abs(float(cfg_a) - float(cfg_b))

    def step(self, state, control=None, *, dt=None, rng=None):
        q, m = state
        if isinstance(control, tuple) and control[0] == "clamp":
            q_next = float(control[1])
            m_next = 1 if q_next > 0.5 else (0 if q_next < -0.5 else m)
            return (q_next, m_next)
        # Release dynamics: q_{k+1} = q + kappa * ((m if feedback else 0) - q)
        target = float(m) if self.feedback else 0.0
        q_next = q + self.kappa * (target - q)
        m_next = 1 if q_next > 0.5 else (0 if q_next < -0.5 else m)
        return (q_next, m_next)

    def hold(self, state, target_cfg, steps=1, *, rng=None):
        _, m = state
        return (float(target_cfg), m)

    def canonical_read(self, configuration, **kwargs):
        a_supplied = kwargs.get("a_supplied", True)
        l1_now = kwargs.get("l1_now", 1)
        req_op = kwargs.get("requires_operativity", True)
        # Map configuration q >= 0 to an enclosing region S(q) using exact rational radius^2 proxy
        q_frac = Fraction(round(max(0.0, float(configuration)) * 1000), 1000)
        region = mm.Region([(0, 1, 1 + q_frac, -1)])
        gap_val = mm.gap_over_pi(region)
        return mm.evaluate_instant(a_supplied, gap_val, l1_now, req_op)

    def acquire(self, state, probe, *, budget=None, rng=None):
        q, _ = state
        return ProbeOutcome(
            value=float(q),
            setting_id=str(probe),
            windows_used=(budget.windows if budget else 1),
            samples_used=1,
            new_state=state,
            retained=True,
        )


class NoHoldModel(Realization):
    supports_step = True
    supports_hold = False

    def initial(self, seed=None, params=None):
        return 0.0

    def configuration(self, state):
        return state

    def step(self, state, control=None, *, dt=None, rng=None):
        return float(state if control is None else control)

    def acquire(self, state, probe, *, budget=None, rng=None):
        return ProbeOutcome(value=float(state), setting_id=str(probe), new_state=state)


class TestS7RelayContract(unittest.TestCase):

    def test_multistep_clamped_excursion_writes_hidden_mode_and_returns_cfg(self):
        real = HystereticRelayRealization(kappa=0.5, feedback=True)
        s0 = real.initial()
        wr = write_protocol(real, s0, [("clamp", 0.75), ("clamp", 0.0)], tol=0.0)
        self.assertTrue(wr.returned)
        self.assertEqual(wr.return_error, 0.0)
        self.assertEqual(wr.steps_taken, 2)
        self.assertTrue(wr.state_changed)
        self.assertEqual(wr.final_state, (0.0, 1))

    def test_hold_and_release_canonical_gap_distinguishes_written_vs_ref(self):
        real = HystereticRelayRealization(kappa=0.5, feedback=True)
        pol_written = FixedSchedulePolicy([
            WriteAction(controls=[("clamp", 0.75), ("clamp", 0.0)], tol=0.0),
            HoldAction(target_cfg=0.0, steps=2),
            CanonicalReadAction(),
            StepAction(control=None),
            CanonicalReadAction(),
            ProbeAction(probe="release_q", budget=AcquisitionBudget(windows=1)),
        ])
        pol_ref = FixedSchedulePolicy([
            HoldAction(target_cfg=0.0, steps=2),
            CanonicalReadAction(),
            StepAction(control=None),
            CanonicalReadAction(),
            ProbeAction(probe="release_q", budget=AcquisitionBudget(windows=1)),
        ])
        ep_w = run_episode(real, pol_written, seed=0)
        ep_r = run_episode(real, pol_ref, seed=0)

        # Held canonical reading sees zero gap difference; post-release reading separates them.
        self.assertEqual(ep_w.transcript.canonical_readings[0].value, 0)
        self.assertEqual(ep_r.transcript.canonical_readings[0].value, 0)
        self.assertGreater(ep_w.transcript.canonical_readings[1].value, 0)
        self.assertEqual(ep_r.transcript.canonical_readings[1].value, 0)
        self.assertEqual(ep_w.costs["hold_steps"], 2)
        self.assertEqual(ep_w.costs["write_steps"], 2)
        self.assertEqual(ep_w.estimate, 0.5)
        self.assertEqual(ep_r.estimate, 0.0)

    def test_no_feedback_obstruction_hides_written_mode(self):
        blind = HystereticRelayRealization(kappa=0.5, feedback=False)
        pol = FixedSchedulePolicy([
            WriteAction(controls=[("clamp", 0.75), ("clamp", 0.0)], tol=0.0),
            StepAction(control=None),
            ProbeAction(probe="release_q"),
        ])
        ep = run_episode(blind, pol, seed=0)
        self.assertEqual(ep.final_state, (0.0, 1))
        self.assertEqual(ep.estimate, 0.0)

    def test_hold_rejected_when_supports_hold_is_false(self):
        model = NoHoldModel()
        pol = FixedSchedulePolicy([HoldAction(target_cfg=0.0, steps=1)])
        with self.assertRaises(UnsupportedInterventionError):
            run_episode(model, pol, seed=0)


if __name__ == "__main__":
    unittest.main()
