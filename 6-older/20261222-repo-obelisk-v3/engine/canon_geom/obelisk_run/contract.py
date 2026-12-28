"""Core runtime contracts for Obelisk v2 realizations, interventions, and adaptive policies.

Design invariants (stdlib only, Python >= 3.9):
- Separate canonical configuration readings (`obelisk_canon.measurement_model.Reading`) from
  operational acquisition (`acquire` acting on complete state with probe, finite-window noise,
  and budget).
- Support multi-step and epsilon-tolerance `write` returns.
- Keep `hold` configuration clamping optional (`supports_hold`).
- Track distinct probe settings separately from total windows, samples, and dynamical steps.
- Support both time-stepped (`supports_step=True`) and measure-first / ensemble realizations.
- Provide closed-loop `Policy` hooks and future-target (`predict_target`) evaluation hooks.
"""

from dataclasses import dataclass, field
from fractions import Fraction
import hashlib
import json
import random
from typing import Any, Callable, Dict, Iterable, List, Optional, Sequence, Tuple, Union


class UnsupportedInterventionError(RuntimeError):
    """Raised when a protocol requests an intervention the realization does not support."""


class BudgetExhaustedError(RuntimeError):
    """Raised when an action would exceed a declared BudgetSpec."""


@dataclass(frozen=True)
class AcquisitionBudget:
    """Budget parameters for a single operational probe acquisition."""

    windows: int = 1
    samples: Optional[int] = None
    deadline: Optional[float] = None

    def __post_init__(self) -> None:
        if self.windows < 0:
            raise ValueError(f"windows must be >= 0, got {self.windows}")
        if self.samples is not None and self.samples < 0:
            raise ValueError(f"samples must be >= 0, got {self.samples}")


@dataclass(frozen=True)
class BudgetSpec:
    """Global resource caps for a full episode or policy run."""

    max_settings: Optional[int] = None
    max_windows: Optional[int] = None
    max_samples: Optional[int] = None
    max_steps: Optional[int] = None
    max_latency: Optional[float] = None


@dataclass
class CostLedger:
    """Tracks distinct settings separately from total windows, samples, steps, latency, and drift."""

    seen_setting_ids: set = field(default_factory=set)
    total_windows: int = 0
    total_samples: int = 0
    total_steps: int = 0
    write_steps: int = 0
    hold_steps: int = 0
    canonical_reads: int = 0
    passive_probes: int = 0
    interventional_probes: int = 0
    elapsed_latency: float = 0.0
    elapsed_time: float = 0.0
    disturbance_events: int = 0
    by_tag: Dict[str, Dict[str, Any]] = field(default_factory=dict)

    @property
    def distinct_settings(self) -> int:
        return len(self.seen_setting_ids)

    def record_tag(
        self,
        tag: str,
        *,
        setting_id: Optional[str] = None,
        windows: int = 0,
        samples: int = 0,
        steps: int = 0,
        canonical_reads: int = 0,
        latency: float = 0.0,
        elapsed_time: float = 0.0,
    ) -> None:
        entry = self.by_tag.setdefault(
            tag,
            {
                "seen_setting_ids": set(),
                "windows": 0,
                "samples": 0,
                "steps": 0,
                "canonical_reads": 0,
                "latency": 0.0,
                "elapsed_time": 0.0,
            },
        )
        if setting_id is not None:
            entry["seen_setting_ids"].add(setting_id)
        entry["windows"] += windows
        entry["samples"] += samples
        entry["steps"] += steps
        entry["canonical_reads"] += canonical_reads
        entry["latency"] += latency
        entry["elapsed_time"] += elapsed_time

    def can_afford(self, budget: Optional[BudgetSpec], *, setting_id: Optional[str] = None,
                   windows: int = 0, samples: int = 0, steps: int = 0,
                   latency: float = 0.0) -> bool:
        if budget is None:
            return True
        if budget.max_settings is not None and setting_id is not None:
            projected = self.distinct_settings + (0 if setting_id in self.seen_setting_ids else 1)
            if projected > budget.max_settings:
                return False
        if budget.max_windows is not None and self.total_windows + windows > budget.max_windows:
            return False
        if budget.max_samples is not None and self.total_samples + samples > budget.max_samples:
            return False
        if budget.max_steps is not None and self.total_steps + steps > budget.max_steps:
            return False
        if budget.max_latency is not None and self.elapsed_latency + latency > budget.max_latency:
            return False
        return True

    def remaining(self, budget: Optional[BudgetSpec]) -> Dict[str, Optional[float]]:
        if budget is None:
            return {"settings": None, "windows": None, "samples": None, "steps": None, "latency": None}
        return {
            "settings": None if budget.max_settings is None else max(0, budget.max_settings - self.distinct_settings),
            "windows": None if budget.max_windows is None else max(0, budget.max_windows - self.total_windows),
            "samples": None if budget.max_samples is None else max(0, budget.max_samples - self.total_samples),
            "steps": None if budget.max_steps is None else max(0, budget.max_steps - self.total_steps),
            "latency": None if budget.max_latency is None else max(0.0, budget.max_latency - self.elapsed_latency),
        }

    def to_dict(self) -> Dict[str, Any]:
        return {
            "distinct_settings": self.distinct_settings,
            "seen_setting_ids": sorted(self.seen_setting_ids),
            "total_windows": self.total_windows,
            "total_samples": self.total_samples,
            "total_steps": self.total_steps,
            "write_steps": self.write_steps,
            "hold_steps": self.hold_steps,
            "canonical_reads": self.canonical_reads,
            "passive_probes": self.passive_probes,
            "interventional_probes": self.interventional_probes,
            "elapsed_latency": self.elapsed_latency,
            "elapsed_time": self.elapsed_time,
            "disturbance_events": self.disturbance_events,
            "by_tag": {
                tag: {
                    "distinct_settings": len(entry["seen_setting_ids"]),
                    "seen_setting_ids": sorted(entry["seen_setting_ids"]),
                    "windows": entry["windows"],
                    "samples": entry["samples"],
                    "steps": entry["steps"],
                    "canonical_reads": entry["canonical_reads"],
                    "latency": entry["latency"],
                    "elapsed_time": entry["elapsed_time"],
                }
                for tag, entry in sorted(self.by_tag.items())
            },
        }


@dataclass(frozen=True)
class ProbeOutcome:
    """Result of an operational probe acting on complete state."""

    value: Any
    setting_id: str
    windows_used: int = 1
    samples_used: int = 1
    new_state: Any = None
    retained: bool = False
    latency: float = 0.0
    state_disturbed: bool = False
    metadata: Dict[str, Any] = field(default_factory=dict)


@dataclass(frozen=True)
class WriteResult:
    """Result of a single-step or multi-step write excursion with return tolerance."""

    initial_state: Any
    final_state: Any
    target_cfg: Any
    returned: bool
    return_error: Any
    tol: Any
    steps_taken: int
    state_changed: bool


@dataclass(frozen=True)
class WriteAction:
    controls: Sequence[Any]
    target_cfg: Any = None
    tol: Any = 0.0
    tag: str = "write"


@dataclass(frozen=True)
class HoldAction:
    target_cfg: Any
    steps: int = 1
    tag: str = "hold"


@dataclass(frozen=True)
class ProbeAction:
    probe: Any
    budget: AcquisitionBudget = field(default_factory=AcquisitionBudget)
    setting_id: Optional[str] = None
    interventional: bool = False
    tag: str = "probe"


@dataclass(frozen=True)
class StepAction:
    control: Any = None
    dt: Optional[float] = None
    tag: str = "step"


@dataclass(frozen=True)
class CanonicalReadAction:
    kwargs: Dict[str, Any] = field(default_factory=dict)
    tag: str = "canonical_read"


@dataclass(frozen=True)
class WaitAction:
    tag: str = "wait"


@dataclass(frozen=True)
class StopAction:
    estimate: Any = None
    decision: Any = None
    metadata: Dict[str, Any] = field(default_factory=dict)


Action = Union[WriteAction, HoldAction, ProbeAction, StepAction, CanonicalReadAction, WaitAction, StopAction]


@dataclass(frozen=True)
class TranscriptEntry:
    step_index: int
    action_type: str
    tag: str
    setting_id: Optional[str]
    value: Any
    cost_delta: Dict[str, Any]
    metadata: Dict[str, Any] = field(default_factory=dict)


@dataclass(frozen=True)
class Transcript:
    """Immutable history passed to closed-loop policies."""

    entries: Tuple[TranscriptEntry, ...]
    costs: Dict[str, Any]
    write_results: Tuple[WriteResult, ...]
    canonical_readings: Tuple[Any, ...]


@dataclass(frozen=True)
class EpisodeResult:
    seed: int
    final_state: Any
    final_cfg: Any
    transcript: Transcript
    costs: Dict[str, Any]
    estimate: Any
    decision: Any
    stop_reason: str
    target_value: Any = None
    target_loss: Any = None
    truncated: bool = False
    metadata: Dict[str, Any] = field(default_factory=dict)


def _decode_exact_num(value: Any) -> Any:
    if isinstance(value, dict) and "__fraction__" in value and len(value) == 1:
        num, den = value["__fraction__"]
        return Fraction(int(num), int(den))
    return 0.0 if value is None else value


@dataclass(frozen=True)
class RunSpec:
    """Pre-registered experiment and comparator specification."""

    spec_id: str
    seeds: Tuple[int, ...]
    budget: BudgetSpec = field(default_factory=BudgetSpec)
    tol: Any = 0.0
    target_horizon: Any = None
    max_actions: Optional[int] = None
    params: Dict[str, Any] = field(default_factory=dict)
    notes: str = ""
    metadata: Dict[str, Any] = field(default_factory=dict)

    _EXECUTION_KEYS = frozenset({"spec_id", "seeds", "budget", "tol", "target_horizon", "max_actions", "params"})
    _PROSE_KEYS = frozenset({"notes", "metadata", "claimed_property", "comparator_kind", "failure_seam"})

    def execution_dict(self) -> Dict[str, Any]:
        """Return only execution-relevant fields hashed into `spec_sha256`."""
        return {
            "spec_id": self.spec_id,
            "seeds": list(self.seeds),
            "budget": {
                "max_settings": self.budget.max_settings,
                "max_windows": self.budget.max_windows,
                "max_samples": self.budget.max_samples,
                "max_steps": self.budget.max_steps,
                "max_latency": self.budget.max_latency,
            },
            "tol": self.tol,
            "target_horizon": self.target_horizon,
            "max_actions": self.max_actions,
            "params": self.params,
        }

    @classmethod
    def from_dict(cls, data: Dict[str, Any]) -> "RunSpec":
        for req in ("spec_id", "seeds"):
            if req not in data:
                raise ValueError(f"RunSpec missing required field '{req}'")
        unknown = sorted(set(data.keys()) - cls._EXECUTION_KEYS - cls._PROSE_KEYS)
        if unknown:
            raise ValueError(
                f"unknown RunSpec fields {unknown}; put parameters under 'params' or annotations under 'metadata'"
            )
        budget_raw = data.get("budget") or {}
        budget = BudgetSpec(
            max_settings=budget_raw.get("max_settings"),
            max_windows=budget_raw.get("max_windows"),
            max_samples=budget_raw.get("max_samples"),
            max_steps=budget_raw.get("max_steps"),
            max_latency=budget_raw.get("max_latency"),
        )
        meta = dict(data.get("metadata") or {})
        for legacy in ("claimed_property", "comparator_kind", "failure_seam"):
            if legacy in data and legacy not in meta:
                meta[legacy] = data[legacy]
        return cls(
            spec_id=str(data["spec_id"]),
            seeds=tuple(int(s) for s in data["seeds"]),
            budget=budget,
            tol=_decode_exact_num(data.get("tol", 0.0)),
            target_horizon=data.get("target_horizon"),
            max_actions=None if data.get("max_actions") is None else int(data["max_actions"]),
            params=dict(data.get("params") or {}),
            notes=str(data.get("notes", "")),
            metadata=meta,
        )


def stable_setting_id(probe: Any) -> str:
    """Deterministic hashable setting ID for arbitrary JSON-friendly or repr-able probes."""
    try:
        payload = json.dumps(probe, sort_keys=True, separators=(",", ":"), ensure_ascii=False)
    except TypeError:
        payload = repr(probe)
    return hashlib.sha256(payload.encode("utf-8")).hexdigest()[:16]


def coarsen_outcome(outcome: ProbeOutcome, transform: Callable[[Any], Any],
                    label: str = "coarsen") -> ProbeOutcome:
    """Apply a post-read coarsening/mediation transform without altering state."""
    meta = dict(outcome.metadata)
    meta["coarsened_by"] = label
    return ProbeOutcome(
        value=transform(outcome.value),
        setting_id=outcome.setting_id,
        windows_used=outcome.windows_used,
        samples_used=outcome.samples_used,
        new_state=outcome.new_state,
        retained=outcome.retained,
        latency=outcome.latency,
        state_disturbed=outcome.state_disturbed,
        metadata=meta,
    )


class Realization:
    """Base interface for Obelisk v2 candidate realizations and generic comparators.

    Subclasses may omit `step` (if `supports_step = False`, e.g. static/ensemble distributions),
    omit `hold` (default `supports_hold = False`), and omit `canonical_read` or `predict_target`.
    """

    supports_step: bool = True
    supports_hold: bool = False

    def describe(self) -> Dict[str, Any]:
        return {
            "name": self.__class__.__name__,
            "supports_step": self.supports_step,
            "supports_hold": self.supports_hold,
        }

    def initial(self, seed: Optional[int] = None, params: Optional[Dict[str, Any]] = None) -> Any:
        raise NotImplementedError

    def configuration(self, state: Any) -> Any:
        raise NotImplementedError

    def config_distance(self, cfg_a: Any, cfg_b: Any) -> Any:
        return 0 if cfg_a == cfg_b else 1

    def states_equal(self, state_a: Any, state_b: Any) -> bool:
        return bool(state_a == state_b)

    def step(self, state: Any, control: Any = None, *, dt: Optional[float] = None,
             rng: Optional[random.Random] = None) -> Any:
        raise UnsupportedInterventionError(f"{self.__class__.__name__} does not support step()")

    def apply_write(self, state: Any, controls: Sequence[Any], *,
                    rng: Optional[random.Random] = None) -> Tuple[Any, int]:
        """Apply a multi-step or direct write sequence, returning (new_state, steps_taken)."""
        if not self.supports_step:
            raise UnsupportedInterventionError(f"{self.__class__.__name__} has supports_step=False")
        current = state
        steps = 0
        for ctrl in controls:
            current = self.step(current, ctrl, rng=rng)
            steps += 1
        return current, steps

    def hold(self, state: Any, target_cfg: Any, steps: int = 1, *,
             rng: Optional[random.Random] = None) -> Any:
        raise UnsupportedInterventionError(f"{self.__class__.__name__} does not support hold()")

    def canonical_read(self, configuration: Any, **kwargs: Any) -> Any:
        raise UnsupportedInterventionError(f"{self.__class__.__name__} defines no canonical_read()")

    def acquire(self, state: Any, probe: Any, *, budget: Optional[AcquisitionBudget] = None,
                rng: Optional[random.Random] = None) -> ProbeOutcome:
        raise NotImplementedError

    def predict_target(self, state: Any, horizon: Any = None, *,
                       rng: Optional[random.Random] = None) -> Any:
        raise UnsupportedInterventionError(f"{self.__class__.__name__} defines no predict_target()")


class Policy:
    """Closed-loop adaptive policy selecting actions from transcript and remaining budget."""

    def select_action(self, transcript: Transcript, remaining: Dict[str, Optional[float]]) -> Action:
        raise NotImplementedError
