"""Execution engine for multi-step writes, closed-loop policies, coupled observers, comparators, and gauge checks."""

from fractions import Fraction
import hashlib
import random
from typing import Any, Callable, Dict, Iterable, List, Optional, Sequence, Tuple

from .contract import (
    Action,
    BudgetSpec,
    CanonicalReadAction,
    CostLedger,
    EpisodeResult,
    HoldAction,
    Policy,
    ProbeAction,
    Realization,
    RunSpec,
    StepAction,
    StopAction,
    Transcript,
    TranscriptEntry,
    UnsupportedInterventionError,
    WaitAction,
    WriteAction,
    WriteResult,
    stable_setting_id,
)


def _sub_rng(seed: int, label: str) -> random.Random:
    digest = hashlib.sha256(f"{seed}:{label}".encode("utf-8")).digest()
    return random.Random(int.from_bytes(digest, "big"))


def _score_target(estimate: Any, target_val: Any,
                  loss_fn: Optional[Callable[[Any, Any], Any]]) -> Any:
    if loss_fn is None or estimate is None:
        return None
    raw = loss_fn(estimate, target_val)
    if isinstance(raw, dict):
        return dict(raw)
    if isinstance(raw, Fraction):
        return raw
    return float(raw)


class FixedSchedulePolicy(Policy):
    """Non-adaptive open-loop policy executing a pre-registered action sequence."""

    def __init__(self, actions: Sequence[Action],
                 summarize: Optional[Callable[[Transcript], StopAction]] = None) -> None:
        self._actions = list(actions)
        self._summarize = summarize
        self._cursor = 0

    def select_action(self, transcript: Transcript, remaining: Dict[str, Optional[float]]) -> Action:
        if self._cursor < len(self._actions):
            action = self._actions[self._cursor]
            self._cursor += 1
            return action
        if self._summarize is not None:
            return self._summarize(transcript)
        last_val = transcript.entries[-1].value if transcript.entries else None
        return StopAction(estimate=last_val, decision=None)


def write_protocol(
    realization: Realization,
    state: Any,
    controls: Sequence[Any],
    *,
    target_cfg: Any = None,
    tol: Any = 0.0,
    rng: Optional[random.Random] = None,
) -> WriteResult:
    """Apply a 1-step or multi-step control sequence and measure configuration return error."""
    if tol < 0:
        raise ValueError(f"tol must be >= 0, got {tol}")
    target = realization.configuration(state) if target_cfg is None else target_cfg
    current, steps = realization.apply_write(state, controls, rng=rng)
    final_cfg = realization.configuration(current)
    err = realization.config_distance(final_cfg, target)
    return WriteResult(
        initial_state=state,
        final_state=current,
        target_cfg=target,
        returned=(err <= tol),
        return_error=err,
        tol=tol,
        steps_taken=steps,
        state_changed=(not realization.states_equal(state, current)),
    )


def _execute_action(
    realization: Realization,
    state: Any,
    action: Action,
    step_index: int,
    ledger: CostLedger,
    entries: List[TranscriptEntry],
    writes: List[WriteResult],
    canonical_reads: List[Any],
    budget: Optional[BudgetSpec],
    world_rng: random.Random,
    probe_rng: random.Random,
) -> Tuple[Any, Optional[str], bool]:
    """Execute one non-Stop action against `state`, updating only this actor's ledger/transcript."""
    if isinstance(action, WaitAction):
        return state, None, False

    if isinstance(action, WriteAction):
        n_steps = len(action.controls) if realization.supports_step else 1
        if not ledger.can_afford(budget, steps=n_steps):
            return state, "budget_exhausted", False
        wr = write_protocol(
            realization,
            state,
            action.controls,
            target_cfg=action.target_cfg,
            tol=action.tol,
            rng=world_rng,
        )
        # Hide internal state objects from closed-loop policies inside Transcript.write_results.
        writes.append(
            WriteResult(
                initial_state=None,
                final_state=None,
                target_cfg=wr.target_cfg,
                returned=wr.returned,
                return_error=wr.return_error,
                tol=wr.tol,
                steps_taken=wr.steps_taken,
                state_changed=wr.state_changed,
            )
        )
        ledger.total_steps += wr.steps_taken
        ledger.write_steps += wr.steps_taken
        ledger.record_tag(action.tag, steps=wr.steps_taken)
        entries.append(
            TranscriptEntry(
                step_index=step_index,
                action_type="write",
                tag=action.tag,
                setting_id=None,
                value={"returned": wr.returned, "return_error": wr.return_error},
                cost_delta={"steps": wr.steps_taken},
                metadata={"state_changed": wr.state_changed, "tol": wr.tol},
            )
        )
        return wr.final_state, None, True

    if isinstance(action, HoldAction):
        if not realization.supports_hold:
            raise UnsupportedInterventionError(f"{realization.__class__.__name__} has supports_hold=False")
        if not ledger.can_afford(budget, steps=action.steps):
            return state, "budget_exhausted", False
        next_state = realization.hold(state, action.target_cfg, steps=action.steps, rng=world_rng)
        ledger.total_steps += action.steps
        ledger.hold_steps += action.steps
        ledger.record_tag(action.tag, steps=action.steps)
        entries.append(
            TranscriptEntry(
                step_index=step_index,
                action_type="hold",
                tag=action.tag,
                setting_id=None,
                value={"held_cfg": realization.configuration(next_state)},
                cost_delta={"steps": action.steps},
            )
        )
        return next_state, None, True

    if isinstance(action, StepAction):
        if not realization.supports_step:
            raise UnsupportedInterventionError(f"{realization.__class__.__name__} has supports_step=False")
        if not ledger.can_afford(budget, steps=1):
            return state, "budget_exhausted", False
        dt_val = 0.0 if action.dt is None else action.dt
        if dt_val < 0:
            raise ValueError(f"StepAction.dt must be >= 0, got {dt_val}")
        next_state = realization.step(state, action.control, dt=action.dt, rng=world_rng)
        ledger.total_steps += 1
        ledger.elapsed_time += dt_val
        ledger.record_tag(action.tag, steps=1, elapsed_time=dt_val)
        entries.append(
            TranscriptEntry(
                step_index=step_index,
                action_type="step",
                tag=action.tag,
                setting_id=None,
                value={"cfg": realization.configuration(next_state)},
                cost_delta={"steps": 1, "dt": dt_val},
            )
        )
        return next_state, None, True

    if isinstance(action, CanonicalReadAction):
        cfg = realization.configuration(state)
        reading = realization.canonical_read(cfg, **action.kwargs)
        ledger.canonical_reads += 1
        ledger.record_tag(action.tag, canonical_reads=1)
        canonical_reads.append(reading)
        entries.append(
            TranscriptEntry(
                step_index=step_index,
                action_type="canonical_read",
                tag=action.tag,
                setting_id=None,
                value=getattr(reading, "value", reading),
                cost_delta={},
                metadata={"reasons": sorted(getattr(reading, "reasons", ()))},
            )
        )
        return state, None, True

    if isinstance(action, ProbeAction):
        # Action alone determines setting identity; realization metadata cannot merge/split settings.
        sid = action.setting_id if action.setting_id is not None else stable_setting_id(action.probe)
        req_samples = action.budget.windows if action.budget.samples is None else action.budget.samples
        if not ledger.can_afford(
            budget,
            setting_id=sid,
            windows=action.budget.windows,
            samples=req_samples,
        ):
            return state, "budget_exhausted", False
        outcome = realization.acquire(state, action.probe, budget=action.budget, rng=probe_rng)
        if not ledger.can_afford(
            budget,
            setting_id=sid,
            windows=outcome.windows_used,
            samples=outcome.samples_used,
            latency=outcome.latency,
        ):
            return state, "budget_exhausted", False
        if action.budget.deadline is not None and outcome.latency > action.budget.deadline:
            return state, "deadline_exceeded", False
        next_state = state if outcome.new_state is None else outcome.new_state
        disturbed = outcome.state_disturbed or (
            outcome.retained and not realization.states_equal(state, next_state)
        )
        is_new_setting = sid not in ledger.seen_setting_ids
        ledger.seen_setting_ids.add(sid)
        ledger.total_windows += outcome.windows_used
        ledger.total_samples += outcome.samples_used
        ledger.elapsed_latency += outcome.latency
        if action.interventional:
            ledger.interventional_probes += 1
        else:
            ledger.passive_probes += 1
        if disturbed:
            ledger.disturbance_events += 1
        ledger.record_tag(
            action.tag,
            setting_id=sid,
            windows=outcome.windows_used,
            samples=outcome.samples_used,
            latency=outcome.latency,
        )
        meta = {
            "retained": outcome.retained,
            "interventional": action.interventional,
            "state_disturbed": disturbed,
            **outcome.metadata,
        }
        if outcome.setting_id and outcome.setting_id != sid:
            meta["reported_setting_id"] = outcome.setting_id
        entries.append(
            TranscriptEntry(
                step_index=step_index,
                action_type="probe",
                tag=action.tag,
                setting_id=sid,
                value=outcome.value,
                cost_delta={
                    "new_setting": 1 if is_new_setting else 0,
                    "windows": outcome.windows_used,
                    "samples": outcome.samples_used,
                    "latency": outcome.latency,
                },
                metadata=meta,
            )
        )
        return next_state, None, True

    raise TypeError(f"unknown action type: {type(action)!r}")


def run_episode(
    realization: Realization,
    policy: Policy,
    *,
    seed: int = 0,
    params: Optional[Dict[str, Any]] = None,
    budget: Optional[BudgetSpec] = None,
    max_actions: Optional[int] = None,
    target_horizon: Any = None,
    loss_fn: Optional[Callable[[Any, Any], Any]] = None,
) -> EpisodeResult:
    """Run a closed-loop episode with isolated world, probe, and target RNG streams."""
    if max_actions is not None and max_actions < 0:
        raise ValueError(f"max_actions must be >= 0 or None, got {max_actions}")
    world_rng = _sub_rng(seed, "world")
    probe_rng = _sub_rng(seed, "probe")
    target_rng = _sub_rng(seed, "target")
    state = realization.initial(seed=seed, params=params)
    ledger = CostLedger()
    entries: List[TranscriptEntry] = []
    writes: List[WriteResult] = []
    canonical_reads: List[Any] = []
    stop_reason = "policy_stop"
    truncated = False
    estimate = None
    decision = None
    extra_meta: Dict[str, Any] = {}

    idx = 0
    while max_actions is None or idx < max_actions:
        transcript = Transcript(
            entries=tuple(entries),
            costs=ledger.to_dict(),
            write_results=tuple(writes),
            canonical_readings=tuple(canonical_reads),
        )
        action = policy.select_action(transcript, ledger.remaining(budget))
        if isinstance(action, StopAction):
            stop_reason = "policy_stop"
            estimate = action.estimate
            decision = action.decision
            extra_meta = dict(action.metadata)
            break
        if isinstance(action, WaitAction):
            stop_reason = "deadlock_wait"
            break
        state, halted, _ = _execute_action(
            realization,
            state,
            action,
            idx,
            ledger,
            entries,
            writes,
            canonical_reads,
            budget,
            world_rng,
            probe_rng,
        )
        if halted is not None:
            stop_reason = halted
            break
        idx += 1
    else:
        stop_reason = "max_actions"
        truncated = True

    target_val = None
    target_loss = None
    if target_horizon is not None:
        target_val = realization.predict_target(state, horizon=target_horizon, rng=target_rng)
        target_loss = _score_target(estimate, target_val, loss_fn)

    final_transcript = Transcript(
        entries=tuple(entries),
        costs=ledger.to_dict(),
        write_results=tuple(writes),
        canonical_readings=tuple(canonical_reads),
    )
    return EpisodeResult(
        seed=seed,
        final_state=state,
        final_cfg=realization.configuration(state),
        transcript=final_transcript,
        costs=ledger.to_dict(),
        estimate=estimate,
        decision=decision,
        stop_reason=stop_reason,
        target_value=target_val,
        target_loss=target_loss,
        truncated=truncated,
        metadata=extra_meta,
    )


def run_coupled_episode(
    realization: Realization,
    policies: Dict[str, Policy],
    *,
    seed: int = 0,
    params: Optional[Dict[str, Any]] = None,
    budget: Optional[BudgetSpec] = None,
    max_actions: Optional[int] = None,
    target_horizon: Any = None,
    loss_fn: Optional[Callable[[Any, Any], Any]] = None,
) -> Dict[str, EpisodeResult]:
    """Run multiple actors/observers over one shared episode with separate private transcripts."""
    if not policies:
        raise ValueError("policies must be non-empty")
    if max_actions is not None and max_actions < 0:
        raise ValueError(f"max_actions must be >= 0 or None, got {max_actions}")

    world_rng = _sub_rng(seed, "world")
    probe_rng = _sub_rng(seed, "probe")
    target_rng = _sub_rng(seed, "target")
    state = realization.initial(seed=seed, params=params)

    actors: Dict[str, Dict[str, Any]] = {
        name: {
            "policy": pol,
            "ledger": CostLedger(),
            "entries": [],
            "writes": [],
            "canonical_reads": [],
            "active": True,
            "stop_reason": "policy_stop",
            "truncated": False,
            "estimate": None,
            "decision": None,
            "metadata": {},
        }
        for name, pol in policies.items()
    }

    round_idx = 0
    while (max_actions is None or round_idx < max_actions) and any(a["active"] for a in actors.values()):
        progressed = False
        for a in actors.values():
            if not a["active"]:
                continue
            ledger = a["ledger"]
            transcript = Transcript(
                entries=tuple(a["entries"]),
                costs=ledger.to_dict(),
                write_results=tuple(a["writes"]),
                canonical_readings=tuple(a["canonical_reads"]),
            )
            action = a["policy"].select_action(transcript, ledger.remaining(budget))
            if isinstance(action, StopAction):
                a["active"] = False
                a["stop_reason"] = "policy_stop"
                a["estimate"] = action.estimate
                a["decision"] = action.decision
                a["metadata"] = dict(action.metadata)
                progressed = True
                continue
            if isinstance(action, WaitAction):
                continue
            state, halted, acted = _execute_action(
                realization,
                state,
                action,
                round_idx,
                ledger,
                a["entries"],
                a["writes"],
                a["canonical_reads"],
                budget,
                world_rng,
                probe_rng,
            )
            if acted or halted is not None:
                progressed = True
            if halted is not None:
                a["active"] = False
                a["stop_reason"] = halted
        if not progressed:
            for a in actors.values():
                if a["active"]:
                    a["active"] = False
                    a["stop_reason"] = "deadlock_wait"
            break
        round_idx += 1
    else:
        for a in actors.values():
            if a["active"]:
                a["active"] = False
                a["stop_reason"] = "max_actions"
                a["truncated"] = True

    target_val = None
    if target_horizon is not None:
        target_val = realization.predict_target(state, horizon=target_horizon, rng=target_rng)

    final_cfg = realization.configuration(state)
    results: Dict[str, EpisodeResult] = {}
    for name, a in actors.items():
        costs = a["ledger"].to_dict()
        tr = Transcript(
            entries=tuple(a["entries"]),
            costs=costs,
            write_results=tuple(a["writes"]),
            canonical_readings=tuple(a["canonical_reads"]),
        )
        t_loss = _score_target(a["estimate"], target_val, loss_fn) if target_horizon is not None else None
        results[name] = EpisodeResult(
            seed=seed,
            final_state=state,
            final_cfg=final_cfg,
            transcript=tr,
            costs=costs,
            estimate=a["estimate"],
            decision=a["decision"],
            stop_reason=a["stop_reason"],
            target_value=target_val,
            target_loss=t_loss,
            truncated=a["truncated"],
            metadata=a["metadata"],
        )
    return results


def check_gauge_invariance(
    statistic_fn: Callable[[Any], Any],
    transforms: Iterable[Tuple[str, Callable[[Any], Any]]],
    target_input: Any,
    *,
    tol: float = 1e-12,
) -> Dict[str, Any]:
    """Verify whether a reported statistic is invariant under local gauge/coordinate relabelings."""
    base_val = statistic_fn(target_input)
    results = []
    all_ok = True
    for name, fn in transforms:
        transformed_val = statistic_fn(fn(target_input))
        if isinstance(base_val, (int, float)) and isinstance(transformed_val, (int, float)):
            ok = abs(float(base_val) - float(transformed_val)) <= tol
        else:
            ok = bool(base_val == transformed_val)
        if not ok:
            all_ok = False
        results.append({"transform": name, "base": base_val, "transformed": transformed_val, "invariant": ok})
    return {"invariant": all_ok, "checks": results}


def _summarize_losses(losses: List[Any]) -> Dict[str, Any]:
    if all(isinstance(loss, dict) for loss in losses):
        keys = sorted({k for loss in losses for k in loss.keys()})
        means = {}
        for k in keys:
            vals = [float(loss[k]) for loss in losses if k in loss and loss[k] is not None]
            if vals:
                means[k] = sum(vals) / len(vals)
        return {"mean_target_loss": means, "n_scored": len(losses)}
    return {
        "mean_target_loss": sum(float(loss) for loss in losses) / len(losses),
        "n_scored": len(losses),
    }


def run_comparison(
    spec: RunSpec,
    spec_sha256: str,
    realization: Realization,
    comparator: Realization,
    policy_factory: Callable[[], Policy],
    *,
    comparator_policy_factory: Optional[Callable[[], Policy]] = None,
    extra_baselines: Optional[Dict[str, Tuple[Realization, Callable[[], Policy]]]] = None,
    loss_fn: Optional[Callable[[Any, Any], Any]] = None,
    include_transcript: bool = True,
) -> Dict[str, Any]:
    """Execute pre-registered RunSpec across realization, generic comparator, and optional baselines."""
    comp_factory = comparator_policy_factory or policy_factory
    lanes: List[Tuple[str, Realization, Callable[[], Policy]]] = [
        ("realization", realization, policy_factory),
        ("comparator", comparator, comp_factory),
    ]
    if extra_baselines:
        for bname, (breal, bpol) in extra_baselines.items():
            lanes.append((bname, breal, bpol))

    per_seed = []
    lane_losses: Dict[str, List[Any]] = {name: [] for name, _, _ in lanes}
    for seed in spec.seeds:
        seed_row: Dict[str, Any] = {"seed": seed, "lanes": {}}
        for lane_name, model, make_pol in lanes:
            ep = run_episode(
                model,
                make_pol(),
                seed=seed,
                params=spec.params,
                budget=spec.budget,
                max_actions=spec.max_actions,
                target_horizon=spec.target_horizon,
                loss_fn=loss_fn,
            )
            if ep.target_loss is not None:
                lane_losses[lane_name].append(ep.target_loss)
            lane_row: Dict[str, Any] = {
                "estimate": ep.estimate,
                "decision": ep.decision,
                "stop_reason": ep.stop_reason,
                "truncated": ep.truncated,
                "final_cfg": ep.final_cfg,
                "write_returned": [wr.returned for wr in ep.transcript.write_results],
                "canonical_readings": ep.transcript.canonical_readings,
                "canonical_values": [getattr(r, "value", r) for r in ep.transcript.canonical_readings],
                "target_value": ep.target_value,
                "target_loss": ep.target_loss,
                "costs": ep.costs,
            }
            if include_transcript:
                lane_row["transcript"] = ep.transcript
            seed_row["lanes"][lane_name] = lane_row
        per_seed.append(seed_row)

    summary = {name: _summarize_losses(losses) for name, losses in lane_losses.items() if losses}

    out: Dict[str, Any] = {
        "spec_id": spec.spec_id,
        "spec_sha256": spec_sha256,
        "target_horizon": spec.target_horizon,
        "descriptions": {
            "realization": realization.describe(),
            "comparator": comparator.describe(),
            **(
                {k: v[0].describe() for k, v in extra_baselines.items()}
                if extra_baselines
                else {}
            ),
        },
        "summary": summary,
        "runs": per_seed,
    }
    if spec.notes:
        out["notes"] = spec.notes
    if spec.metadata:
        out["metadata"] = spec.metadata
    return out
