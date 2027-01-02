"""Contract mechanics tests for multi-step/exact-Fraction writes and 3-site loop gauge checks.

Note: These runtime contract tests exercise fixtures motivated by held/unreviewed `reflection-memory`
(`FRONTIER.md` Held section) and unregistered steering-session `T178` examples; passing these runner
tests establishes API behavior only, not adopted `SOURCE_MAP.md` claims.
"""

from fractions import Fraction
import math
import unittest

from obelisk_run import (
    FixedSchedulePolicy,
    ProbeAction,
    ProbeOutcome,
    Realization,
    StepAction,
    StopAction,
    WriteAction,
    check_gauge_invariance,
    run_episode,
    write_protocol,
)


def _matvec(mat, vec):
    return [sum(m * v for m, v in zip(row, vec)) for row in mat]


def _matinv_3x3(m):
    a, b, c = m[0]
    d, e, f = m[1]
    g, h, i = m[2]
    det = a * (e * i - f * h) - b * (d * i - f * g) + c * (d * h - e * g)
    if abs(det) < 1e-15:
        raise ValueError("singular matrix")
    inv_det = 1.0 / det
    return [
        [(e * i - f * h) * inv_det, (c * h - b * i) * inv_det, (b * f - c * e) * inv_det],
        [(f * g - d * i) * inv_det, (a * i - c * g) * inv_det, (c * d - a * f) * inv_det],
        [(d * h - e * g) * inv_det, (b * g - a * h) * inv_det, (a * e - b * d) * inv_det],
    ]


class ExactReflectionEchoRealization(Realization):
    """Exact rational block involution R (Q=diag(1, 3/5), hidden coupling 4/5 so R^2=I)."""

    supports_step = True
    supports_hold = False

    def __init__(self) -> None:
        self.R = [
            [Fraction(1), Fraction(0), Fraction(0)],
            [Fraction(0), Fraction(3, 5), Fraction(4, 5)],
            [Fraction(0), Fraction(4, 5), Fraction(-3, 5)],
        ]

    def initial(self, seed=None, params=None):
        return [Fraction(0), Fraction(0), Fraction(0)]

    def configuration(self, state):
        return list(state[:2])

    def config_distance(self, cfg_a, cfg_b):
        # L1 distance stays exact Fraction (avoids float coercion edge cases at 1/10, 16/25, 4/5).
        return sum(abs(a - b) for a, b in zip(cfg_a, cfg_b))

    def step(self, state, control=None, *, dt=None, rng=None):
        if control is None or control == "R":
            return _matvec(self.R, state)
        if isinstance(control, tuple) and control[0] == "disp":
            dx = control[1]
            return [state[0] + dx[0], state[1] + dx[1], state[2]]
        raise ValueError(f"unknown control: {control}")

    def acquire(self, state, probe, *, budget=None, rng=None):
        obs = list(probe["O"])
        val = sum(o * q for o, q in zip(obs, state[:2]))
        return ProbeOutcome(value=val, setting_id=f"read:{obs}", new_state=state, retained=True)


class ThreeSiteGaussianRealization(Realization):
    """3-site stationary precision realization exercising loop sign invariance across probes."""

    supports_step = False
    supports_hold = False

    def initial(self, seed=None, params=None):
        p = params or {}
        k0 = float(p.get("k0", 2.5))
        c12 = float(p.get("c12", -0.02))
        c13 = float(p.get("c13", 0.7))
        c23 = float(p.get("c23", 0.7))
        A = [
            [k0, -c12, -c13],
            [-c12, k0, -c23],
            [-c13, -c23, k0],
        ]
        Sigma = _matinv_3x3(A)
        C = [
            [Sigma[i][j] / math.sqrt(Sigma[i][i] * Sigma[j][j]) for j in range(3)]
            for i in range(3)
        ]
        return {"C": C}

    def configuration(self, state):
        return tuple(round(row[j], 6) for row in state["C"] for j in range(3))

    def acquire(self, state, probe, *, budget=None, rng=None):
        i, j = probe["pair"]
        return ProbeOutcome(value=state["C"][i][j], setting_id=f"pair:{i},{j}", new_state=state, retained=True)


class TestReflectionMemoryAndLoopGauge(unittest.TestCase):

    def test_exact_fraction_write_tolerances_and_multistep_echo(self):
        # Regression: float(Fraction(1, 10)) > Fraction(1, 10), float(Fraction(16, 25)) > Fraction(16, 25), etc.
        real = ExactReflectionEchoRealization()
        x = [Fraction(0), Fraction(1)]
        qx = [Fraction(0), Fraction(3, 5)]
        exact_controls = [
            ("disp", x),
            "R",
            ("disp", [-qx[0], -qx[1]]),
        ]
        wr_exact = write_protocol(real, real.initial(), exact_controls, target_cfg=[Fraction(0), Fraction(0)], tol=Fraction(0))
        self.assertTrue(wr_exact.returned)
        self.assertEqual(wr_exact.return_error, Fraction(0))
        self.assertEqual(wr_exact.steps_taken, 3)
        self.assertEqual(wr_exact.final_state[2], Fraction(4, 5))

        # Exact boundary tolerances: err == tol must return True for Fraction(1, 10), Fraction(16, 25), Fraction(4, 5).
        for exact_err in (Fraction(1, 10), Fraction(16, 25), Fraction(4, 5)):
            controls = [("disp", [Fraction(0), exact_err])]
            wr_boundary = write_protocol(
                real,
                real.initial(),
                controls,
                target_cfg=[Fraction(0), Fraction(0)],
                tol=exact_err,
            )
            self.assertTrue(wr_boundary.returned, f"failed exact boundary equality for tol={exact_err}")
            self.assertEqual(wr_boundary.return_error, exact_err)

        # Closed-loop readout via continuation R and O = [0, 1] gives exact (1 - k^2) * x = Fraction(16, 25)
        pol = FixedSchedulePolicy([
            WriteAction(controls=exact_controls, target_cfg=[Fraction(0), Fraction(0)], tol=Fraction(0)),
            StepAction(control="R"),
            ProbeAction(probe={"O": [Fraction(0), Fraction(1)]}),
        ])
        ep = run_episode(real, pol, seed=0)
        self.assertEqual(ep.estimate, Fraction(16, 25))

        # Imperfect calibration: error 1/50 fails tol=0 and tol=1/100, passes exact tol=1/50 and 1/10.
        imperfect_controls = [
            ("disp", x),
            "R",
            ("disp", [Fraction(0), -(qx[1] - Fraction(1, 50))]),
        ]
        self.assertFalse(write_protocol(real, real.initial(), imperfect_controls, target_cfg=[Fraction(0), Fraction(0)], tol=Fraction(0)).returned)
        self.assertFalse(write_protocol(real, real.initial(), imperfect_controls, target_cfg=[Fraction(0), Fraction(0)], tol=Fraction(1, 100)).returned)
        self.assertTrue(write_protocol(real, real.initial(), imperfect_controls, target_cfg=[Fraction(0), Fraction(0)], tol=Fraction(1, 50)).returned)
        self.assertTrue(write_protocol(real, real.initial(), imperfect_controls, target_cfg=[Fraction(0), Fraction(0)], tol=Fraction(1, 10)).returned)

    def test_three_site_gauge_invariant_loop_through_runner(self):
        real = ThreeSiteGaussianRealization()
        pairs = [(i, j) for i in range(3) for j in range(3)]
        actions = [ProbeAction(probe={"pair": p}, setting_id=f"pair:{p[0]},{p[1]}") for p in pairs]

        def build_corr(tr):
            C = [[0.0] * 3 for _ in range(3)]
            for idx, (i, j) in enumerate(pairs):
                C[i][j] = tr.entries[idx].value
            return StopAction(estimate=C, decision="measured")

        ep = run_episode(real, FixedSchedulePolicy(actions, summarize=build_corr), seed=0)
        C = ep.estimate
        for i in range(3):
            for j in range(3):
                self.assertGreater(C[i][j], 0.0)

        def loop_chi(corr_mat):
            P = _matinv_3x3(corr_mat)
            prod = P[0][1] * P[1][2] * P[2][0]
            return -1 if prod > 0 else (1 if prod < 0 else 0)

        self.assertEqual(loop_chi(C), -1)

        def flip_site(eps):
            def _tx(corr_mat):
                return [[eps[i] * eps[j] * corr_mat[i][j] for j in range(3)] for i in range(3)]
            return _tx

        res = check_gauge_invariance(
            loop_chi,
            [
                ("flip_1", flip_site([-1, 1, 1])),
                ("flip_2", flip_site([1, -1, 1])),
                ("flip_13", flip_site([-1, 1, -1])),
            ],
            C,
        )
        self.assertTrue(res["invariant"])


if __name__ == "__main__":
    unittest.main()
