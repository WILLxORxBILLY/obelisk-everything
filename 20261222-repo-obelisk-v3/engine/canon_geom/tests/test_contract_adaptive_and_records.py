"""Contract tests for closed-loop policies, coupled observers, RNG isolation, budgets, and hashed run logs."""

from contextlib import contextmanager
from fractions import Fraction
import json
from pathlib import Path
import tempfile
import unittest
from unittest.mock import patch

from obelisk_canon import measurement_model as mm
from obelisk_run import (
    AcquisitionBudget,
    BudgetSpec,
    CanonicalReadAction,
    FixedSchedulePolicy,
    Policy,
    ProbeAction,
    ProbeOutcome,
    Realization,
    RunSpec,
    StepAction,
    StopAction,
    load_spec,
    run_comparison,
    run_coupled_episode,
    run_episode,
    save_run_record,
    sha256_json,
    verify_run_record,
)


class QuadrantSearchRealization(Realization):
    """Adaptive vs non-adaptive witness with optional sample disturbance and random target noise."""

    supports_step = False
    supports_hold = False

    def __init__(self, disturb_on_read: bool = False, extra_probe_draws: int = 0) -> None:
        self.disturb_on_read = disturb_on_read
        self.extra_probe_draws = extra_probe_draws

    def initial(self, seed=None, params=None):
        rng_val = ((seed or 0) % 4)
        return {"true_quadrant": rng_val, "disturbed": False, "cheap_x": 1.0 if rng_val in (2, 3) else -1.0}

    def configuration(self, state):
        return state["cheap_x"]

    def predict_target(self, state, horizon=None, *, rng=None):
        jitter = round(rng.uniform(-0.25, 0.25), 6) if rng is not None else 0.0
        return {"quadrant": state["true_quadrant"], "jitter": jitter}

    def acquire(self, state, probe, *, budget=None, rng=None):
        if rng is not None:
            for _ in range(self.extra_probe_draws):
                rng.random()
        lo, hi = probe["range"]
        in_range = (lo <= state["true_quadrant"] < hi)
        if self.disturb_on_read:
            new_state = dict(state)
            new_state["true_quadrant"] = (state["true_quadrant"] + 1) % 4
            new_state["disturbed"] = True
        else:
            new_state = state
        return ProbeOutcome(
            value=in_range,
            setting_id=f"range:{lo},{hi}",
            windows_used=1,
            samples_used=1,
            new_state=new_state,
            retained=not self.disturb_on_read,
            state_disturbed=self.disturb_on_read,
        )


class CoarseParityComparator(Realization):
    """Distinct comparator realization that collapses {0, 1} vs {2, 3} into sign of cheap_x."""

    supports_step = False
    supports_hold = False

    def initial(self, seed=None, params=None):
        rng_val = ((seed or 0) % 4)
        return {"true_quadrant": rng_val, "cheap_x": 1.0 if rng_val in (2, 3) else -1.0}

    def configuration(self, state):
        return state["cheap_x"]

    def predict_target(self, state, horizon=None, *, rng=None):
        jitter = round(rng.uniform(-0.25, 0.25), 6) if rng is not None else 0.0
        return {"quadrant": state["true_quadrant"], "jitter": jitter}

    def acquire(self, state, probe, *, budget=None, rng=None):
        lo, hi = probe["range"]
        # Comparator only sees half-space threshold via cheap_x (blind within each half!).
        half_flag = state["cheap_x"] < 0
        if hi <= 2:
            return ProbeOutcome(value=half_flag, setting_id=f"cmp:{lo},{hi}", new_state=state)
        return ProbeOutcome(value=(not half_flag), setting_id=f"cmp:{lo},{hi}", new_state=state)


class BinarySearchPolicy(Policy):
    """Closed-loop 2-probe adaptive policy finding true_quadrant in 2 probes (vs 3 non-adaptive)."""

    def select_action(self, transcript, remaining):
        if not transcript.entries:
            return ProbeAction({"range": (0, 2)}, AcquisitionBudget(windows=1), tag="half")
        if len(transcript.entries) == 1:
            in_first_half = bool(transcript.entries[0].value)
            sub = (0, 1) if in_first_half else (2, 3)
            return ProbeAction({"range": sub}, AcquisitionBudget(windows=1), tag="quarter")
        in_first = bool(transcript.entries[0].value)
        in_low = bool(transcript.entries[1].value)
        est = (0 if in_low else 1) if in_first else (2 if in_low else 3)
        return StopAction(estimate=est, decision="identified")


class NonlinearCheapBaseline(Realization):
    """Cheap-info-only baseline seeing only cheap_x (identifies {0,1} vs {2,3}, never within pair)."""

    supports_step = False
    supports_hold = False

    def initial(self, seed=None, params=None):
        rng_val = ((seed or 0) % 4)
        return {"true_quadrant": rng_val, "cheap_x": 1.0 if rng_val in (2, 3) else -1.0}

    def configuration(self, state):
        return state["cheap_x"]

    def predict_target(self, state, horizon=None, *, rng=None):
        jitter = round(rng.uniform(-0.25, 0.25), 6) if rng is not None else 0.0
        return {"quadrant": state["true_quadrant"], "jitter": jitter}

    def acquire(self, state, probe, *, budget=None, rng=None):
        return ProbeOutcome(value=(state["cheap_x"] < 0), setting_id="cheap_only", new_state=state)


class LatencyAndFreshRealization(Realization):
    """Test fixture for latency, dt elapsed_time, rounded setting_id attempts, and fresh updates."""

    supports_step = True
    supports_hold = False

    def initial(self, seed=None, params=None):
        return {"episode": 0, "time": 0.0}

    def configuration(self, state):
        return state["episode"]

    def step(self, state, control=None, *, dt=None, rng=None):
        return {"episode": state["episode"] + 1, "time": state["time"] + (0.0 if dt is None else dt)}

    def apply_write(self, state, controls, *, rng=None):
        return ({"episode": state["episode"], "time": state["time"], "written": controls}, 1)

    def acquire(self, state, probe, *, budget=None, rng=None):
        nxt = {"episode": state["episode"] + 1, "time": state["time"]}
        # Intentionally return a coarse constant setting_id to verify runner ignores realization aliasing.
        w = budget.windows if budget else 1
        return ProbeOutcome(
            value=probe,
            setting_id="rounded_alias",
            windows_used=w,
            samples_used=w,
            new_state=nxt,
            retained=bool(probe == "retained"),
            latency=float(probe == "slow") * 5.0 + 1.0,
        )


class KeyedVsOnlookerWorld(Realization):
    """Shared world for run_coupled_episode: observable q plus keyed hidden partner z."""

    supports_step = True
    supports_hold = False

    def initial(self, seed=None, params=None):
        return {"q": 0, "z": 1 + (seed or 0), "t": 0}

    def configuration(self, state):
        return state["q"]

    def step(self, state, control=None, *, dt=None, rng=None):
        t = state["t"] + 1
        return {"q": state["q"] + t, "z": state["z"], "t": t}

    def acquire(self, state, probe, *, budget=None, rng=None):
        if probe["channel"] == "keyed":
            return ProbeOutcome(value=state["q"] + state["z"], setting_id="keyed", new_state=state, retained=False)
        return ProbeOutcome(value=state["q"], setting_id="passive", new_state=state, retained=False)

    def predict_target(self, state, horizon=None, *, rng=None):
        return state["q"] + state["z"]


class _DummyScalar:
    def __init__(self, v):
        self._v = v

    def item(self):
        return self._v


class _MemPath:
    """In-memory Path double used only when OS sandboxing forbids temp directory creation."""

    def __init__(self, path: str, files: dict, dirs: set) -> None:
        self._p = path.rstrip("/") or "/"
        self._files = files
        self._dirs = dirs

    def __truediv__(self, other: str) -> "_MemPath":
        base = "" if self._p == "/" else self._p
        return _MemPath(f"{base}/{other}", self._files, self._dirs)

    @property
    def parent(self) -> "_MemPath":
        idx = self._p.rfind("/")
        return _MemPath(self._p[:idx] if idx > 0 else "/", self._files, self._dirs)

    @property
    def name(self) -> str:
        return self._p.rsplit("/", 1)[-1]

    def exists(self) -> bool:
        return self._p in self._files or self._p in self._dirs

    def is_dir(self) -> bool:
        return self._p in self._dirs

    def mkdir(self, parents: bool = False, exist_ok: bool = False) -> None:
        parts = self._p.strip("/").split("/")
        cur = ""
        for part in parts:
            cur = f"{cur}/{part}"
            self._dirs.add(cur)

    def read_text(self, encoding: str = "utf-8") -> str:
        if self._p not in self._files:
            raise FileNotFoundError(self._p)
        return self._files[self._p]

    def write_text(self, content: str, encoding: str = "utf-8") -> int:
        self._files[self._p] = content
        return len(content)

    def glob(self, pattern: str):
        prefix = ("" if self._p == "/" else self._p) + "/"
        suffix = pattern[1:] if pattern.startswith("*") else pattern
        return [
            _MemPath(k, self._files, self._dirs)
            for k in sorted(self._files)
            if k.startswith(prefix) and "/" not in k[len(prefix):] and k.endswith(suffix)
        ]

    def __eq__(self, other: object) -> bool:
        return isinstance(other, _MemPath) and self._p == other._p

    def __str__(self) -> str:
        return self._p


@contextmanager
def _scratch_root():
    try:
        tmp = tempfile.TemporaryDirectory()
    except OSError:
        files = {}
        dirs = {"/", "/mem"}
        with patch("obelisk_run.record.Path", side_effect=lambda p: p if isinstance(p, _MemPath) else Path(p)):
            yield _MemPath("/mem", files, dirs)
        return
    with tmp as d:
        yield Path(d)


class TestAdaptivePolicyAndRunRecords(unittest.TestCase):

    def test_adaptive_policy_uses_fewer_settings_than_fixed_schedule(self):
        real = QuadrantSearchRealization()
        ep_adaptive = run_episode(real, BinarySearchPolicy(), seed=3, budget=BudgetSpec(max_settings=3))
        fixed = FixedSchedulePolicy(
            [
                ProbeAction({"range": (0, 1)}),
                ProbeAction({"range": (1, 2)}),
                ProbeAction({"range": (2, 3)}),
            ],
            summarize=lambda tr: StopAction(
                estimate=(0 if tr.entries[0].value else 1 if tr.entries[1].value else 2 if tr.entries[2].value else 3),
                decision="identified",
            ),
        )
        ep_fixed = run_episode(real, fixed, seed=3, budget=BudgetSpec(max_settings=3))
        self.assertEqual(ep_adaptive.estimate, 3)
        self.assertEqual(ep_fixed.estimate, 3)
        self.assertEqual(ep_adaptive.costs["distinct_settings"], 2)
        self.assertEqual(ep_fixed.costs["distinct_settings"], 3)

    def test_write_results_in_transcript_do_not_leak_hidden_state(self):
        class HiddenStateModel(Realization):
            def initial(self, seed=None, params=None):
                return {"q": 0, "secret": 99}

            def configuration(self, state):
                return state["q"]

            def step(self, state, control=None, *, dt=None, rng=None):
                return {"q": 0 if control == "return" else 1, "secret": state["secret"] + 1}

            def acquire(self, state, probe, *, budget=None, rng=None):
                return ProbeOutcome(value=0, setting_id="none", new_state=state)

        from obelisk_run import WriteAction, write_protocol
        model = HiddenStateModel()
        wr_direct = write_protocol(model, model.initial(), ["excite", "return"], target_cfg=0, tol=0)
        self.assertEqual(wr_direct.final_state["secret"], 101)

        seen_states = []
        class SpyPolicy(Policy):
            def __init__(self):
                self._wrote = False
            def select_action(self, transcript, remaining):
                if not self._wrote:
                    self._wrote = True
                    return WriteAction(controls=["excite", "return"], target_cfg=0, tol=0)
                seen_states.append((transcript.write_results[0].initial_state, transcript.write_results[0].final_state))
                return StopAction(estimate=None, decision="done")

        ep = run_episode(model, SpyPolicy(), seed=0)
        self.assertEqual(seen_states, [(None, None)])
        self.assertEqual(ep.transcript.write_results[0].initial_state, None)
        self.assertEqual(ep.transcript.write_results[0].final_state, None)
        self.assertEqual(ep.final_state["secret"], 101)

    def test_isolated_rng_streams_and_distinct_comparator_and_mapping_loss(self):
        disturbed_real = QuadrantSearchRealization(disturb_on_read=True)
        ep = run_episode(disturbed_real, BinarySearchPolicy(), seed=2)
        self.assertEqual(ep.costs["disturbance_events"], 2)

        spec = RunSpec(
            spec_id="quadrant_cmp",
            seeds=(0, 1, 2, 3),
            budget=BudgetSpec(max_settings=3, max_windows=3),
            target_horizon=1,
            metadata={"topic": "adaptive_vs_coarse_comparator"},
        )
        res = run_comparison(
            spec,
            sha256_json(spec.execution_dict()),
            # Draw 17 extra probe RNG numbers in candidate realization to verify target_rng isolation!
            QuadrantSearchRealization(extra_probe_draws=17),
            CoarseParityComparator(),
            BinarySearchPolicy,
            extra_baselines={
                "cheap_nonlinear": (
                    NonlinearCheapBaseline(),
                    lambda: FixedSchedulePolicy(
                        [ProbeAction({"range": (0, 4)}, interventional=False)],
                        summarize=lambda tr: StopAction(
                            estimate=(0 if tr.entries[0].value else 2),
                            decision="coarse_only",
                        ),
                    ),
                )
            },
            loss_fn=lambda est, tgt: {
                "L2": 0.0 if est == tgt["quadrant"] else 1.0,
                "L3": abs(est - tgt["quadrant"]),
            },
        )
        self.assertEqual(len(res["runs"]), 4)
        # Candidate achieves 0 loss; comparator genuinely loses information on half of the seeds.
        self.assertEqual(res["summary"]["realization"]["mean_target_loss"], {"L2": 0.0, "L3": 0.0})
        self.assertGreater(res["summary"]["comparator"]["mean_target_loss"]["L2"], 0.0)
        self.assertGreater(res["summary"]["cheap_nonlinear"]["mean_target_loss"]["L2"], 0.0)
        # Transcript is preserved on every lane:
        self.assertGreater(len(res["runs"][0]["lanes"]["realization"]["transcript"].entries), 0)
        # Target jitter is strictly identical across all three lanes for every seed:
        for row in res["runs"]:
            jitters = {lane["target_value"]["jitter"] for lane in row["lanes"].values()}
            self.assertEqual(len(jitters), 1)

    def test_no_silent_1000_cap_and_explicit_max_actions_truncation(self):
        real = LatencyAndFreshRealization()
        long_pol = FixedSchedulePolicy([StepAction(dt=0.5, tag="main") for _ in range(1200)])
        ep = run_episode(real, long_pol, seed=0)
        self.assertEqual(ep.stop_reason, "policy_stop")
        self.assertFalse(ep.truncated)
        self.assertEqual(ep.costs["total_steps"], 1200)
        self.assertAlmostEqual(ep.costs["elapsed_time"], 600.0, places=12)

        capped = run_episode(real, FixedSchedulePolicy([StepAction() for _ in range(20)]), max_actions=5)
        self.assertEqual(capped.stop_reason, "max_actions")
        self.assertTrue(capped.truncated)
        self.assertEqual(capped.costs["total_steps"], 5)

    def test_action_alone_fixes_setting_id_and_by_tag_and_dt_tracking(self):
        real = LatencyAndFreshRealization()
        # Probes differ slightly (0.50001 vs 0.50004) and realization returns a single coarse setting_id;
        # runner must keep them separate and also track per-tag pilot vs main costs separately.
        pol = FixedSchedulePolicy([
            StepAction(dt=0.5, tag="pilot"),
            ProbeAction({"h": 0.50001}, AcquisitionBudget(windows=2), tag="pilot"),
            StepAction(dt=2.0, tag="main"),
            ProbeAction({"h": 0.50004}, AcquisitionBudget(windows=3), tag="main"),
            ProbeAction({"h": 0.99}, AcquisitionBudget(windows=1), setting_id="A", tag="main"),
            ProbeAction({"h": 0.99}, AcquisitionBudget(windows=1), setting_id="B", tag="main"),
        ])
        ep = run_episode(real, pol, seed=0)
        self.assertEqual(ep.costs["distinct_settings"], 4)
        self.assertAlmostEqual(ep.costs["elapsed_time"], 2.5, places=12)
        self.assertEqual(ep.costs["by_tag"]["pilot"]["distinct_settings"], 1)
        self.assertEqual(ep.costs["by_tag"]["pilot"]["windows"], 2)
        self.assertAlmostEqual(ep.costs["by_tag"]["pilot"]["elapsed_time"], 0.5, places=12)
        self.assertEqual(ep.costs["by_tag"]["main"]["distinct_settings"], 3)
        self.assertEqual(ep.costs["by_tag"]["main"]["windows"], 5)
        self.assertAlmostEqual(ep.costs["by_tag"]["main"]["elapsed_time"], 2.0, places=12)

    def test_fresh_episode_not_counted_as_disturbance_and_latency_enforced(self):
        real = LatencyAndFreshRealization()
        pol_fresh = FixedSchedulePolicy([
            ProbeAction("fresh", interventional=False),
            ProbeAction("retained", interventional=True),
        ])
        ep = run_episode(real, pol_fresh, seed=0)
        self.assertEqual(ep.costs["disturbance_events"], 1)
        self.assertEqual(ep.costs["passive_probes"], 1)
        self.assertEqual(ep.costs["interventional_probes"], 1)

        ep_lat = run_episode(real, FixedSchedulePolicy([ProbeAction("slow")]), budget=BudgetSpec(max_latency=3.0))
        self.assertEqual(ep_lat.stop_reason, "budget_exhausted")

        ep_dl = run_episode(
            real,
            FixedSchedulePolicy([ProbeAction("slow", AcquisitionBudget(windows=1, deadline=2.0))]),
        )
        self.assertEqual(ep_dl.stop_reason, "deadline_exceeded")

    def test_coupled_episode_separates_keyed_and_onlooker_transcripts(self):
        real = KeyedVsOnlookerWorld()
        driver = FixedSchedulePolicy([StepAction(), StepAction(), StopAction(estimate="done")])
        keyed = FixedSchedulePolicy(
            [ProbeAction({"channel": "keyed"}), ProbeAction({"channel": "keyed"})],
            summarize=lambda tr: StopAction(estimate=tr.entries[-1].value, decision="keyed"),
        )
        onlooker = FixedSchedulePolicy(
            [ProbeAction({"channel": "passive"}), ProbeAction({"channel": "passive"})],
            summarize=lambda tr: StopAction(estimate=tr.entries[-1].value, decision="onlooker"),
        )
        res = run_coupled_episode(
            real,
            {"driver": driver, "keyed": keyed, "onlooker": onlooker},
            seed=4,
            target_horizon=1,
            loss_fn=lambda est, tgt: abs(est - tgt) if isinstance(est, int) else 0,
        )
        # After two steps q = 1 + 2 = 3, hidden z = 1 + 4 = 5 -> shared target q + z = 8.
        self.assertEqual(res["keyed"].target_value, 8)
        self.assertEqual(res["onlooker"].target_value, 8)
        self.assertEqual(res["keyed"].estimate, 8)
        self.assertEqual(res["onlooker"].estimate, 3)
        self.assertEqual(res["keyed"].target_loss, 0.0)
        self.assertEqual(res["onlooker"].target_loss, 5.0)
        self.assertEqual(res["keyed"].costs["total_steps"], 0)
        self.assertEqual(res["driver"].costs["total_steps"], 2)

    def test_spec_and_record_serialization_and_notes_edit_stability(self):
        with _scratch_root() as root:
            specs_dir = root / "specs"
            runs_dir = root / "runs"
            specs_dir.mkdir()
            spec_obj = {
                "spec_id": "toy_adaptive",
                "seeds": [0, 1],
                "budget": {"max_settings": 3, "max_windows": 3},
                "notes": "initial wording",
                "metadata": {"author_note": "v1"},
            }
            spec_path = specs_dir / "toy_adaptive.json"
            spec_path.write_text(json.dumps(spec_obj, indent=2) + "\n", "utf-8")

            spec, spec_sha = load_spec(spec_path)
            cmp_res = run_comparison(
                spec,
                spec_sha,
                QuadrantSearchRealization(),
                CoarseParityComparator(),
                BinarySearchPolicy,
            )
            cmp_res["scalar_metric"] = _DummyScalar(1.25)
            cmp_res["fourier_mode"] = complex(1.5, -2.25)
            cmp_res["exact_thresh"] = Fraction(16, 25)
            cmp_res["reading_absent"] = mm.evaluate_instant(False, 1, 1, True)
            cmp_res["reading_inop"] = mm.evaluate_instant(True, 1, 0, True)

            rec_path = save_run_record(runs_dir, spec.spec_id, spec_sha, cmp_res)
            rec_data = json.loads(rec_path.read_text("utf-8"))
            self.assertIn("python_version", rec_data)
            self.assertIn("git_head", rec_data)
            self.assertEqual(rec_data["fourier_mode"], {"__complex__": [1.5, -2.25]})
            self.assertEqual(rec_data["exact_thresh"], {"__fraction__": [16, 25]})
            self.assertEqual(rec_data["reading_absent"]["reasons"], ["Absent"])
            self.assertEqual(rec_data["reading_inop"]["reasons"], ["Inoperative"])

            ok, msg = verify_run_record(rec_path, specs_dir)
            self.assertTrue(ok, msg)

            # Ad-hoc record verifies without requiring a matching file in an empty specs_dir
            ok_no_spec, _ = verify_run_record(rec_path, root / "missing_specs")
            self.assertTrue(ok_no_spec)

            # Editing prose notes/metadata MUST NOT invalidate the spec hash or break verify_run_record!
            spec_obj["notes"] = "edited clarifying prose"
            spec_obj["metadata"] = {"author_note": "edited"}
            spec_path.write_text(json.dumps(spec_obj, indent=2) + "\n", "utf-8")
            _, spec_sha_after_notes = load_spec(spec_path)
            self.assertEqual(spec_sha_after_notes, spec_sha)
            ok_notes, msg_notes = verify_run_record(rec_path, specs_dir)
            self.assertTrue(ok_notes, msg_notes)

            # Editing an execution field DOES fail verify_run_record
            spec_obj["seeds"] = [0, 1, 2]
            spec_path.write_text(json.dumps(spec_obj, indent=2) + "\n", "utf-8")
            ok_bad_spec, _ = verify_run_record(rec_path, specs_dir)
            self.assertFalse(ok_bad_spec)

            # Restore valid spec, confirm identical rerun succeeds and differing rerun raises FileExistsError
            spec_obj["seeds"] = [0, 1]
            spec_path.write_text(json.dumps(spec_obj, indent=2) + "\n", "utf-8")
            same_path = save_run_record(runs_dir, spec.spec_id, spec_sha, cmp_res)
            self.assertEqual(same_path, rec_path)
            tampered_payload = dict(cmp_res, extra="modified")
            with self.assertRaises(FileExistsError):
                save_run_record(runs_dir, spec.spec_id, spec_sha, tampered_payload)

            # Tampering record JSON on disk breaks verify_run_record
            rec_data["spec_id"] = "tampered"
            rec_path.write_text(json.dumps(rec_data), "utf-8")
            ok_after, _ = verify_run_record(rec_path, specs_dir)
            self.assertFalse(ok_after)


if __name__ == "__main__":
    unittest.main()
