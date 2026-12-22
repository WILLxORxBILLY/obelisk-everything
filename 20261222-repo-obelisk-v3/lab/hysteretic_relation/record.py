"""Make matched source-side records without passing hidden preparation to a fitted arm."""

from __future__ import annotations

from dataclasses import dataclass
from typing import Callable, Sequence

import numpy as np

from lab.hysteretic_relation.episodes import RecordedProbe
from lab.hysteretic_relation.source import DRIVES, Params, State, probe_response, read

PROBE_WINDOW = 10
PROBE_CATALOG = tuple((drive, kick) for drive in range(len(DRIVES)) for kick in (1.0, -1.0))


@dataclass(frozen=True)
class MatchedRecords:
    episodes: tuple[tuple[RecordedProbe, ...], ...]
    rest_spread: np.ndarray


def record_matched_probes(
    preparations: Sequence[State],
    params: Params,
    schedule: Sequence[tuple[int, float]],
    *,
    seeds: Sequence[int],
    rest_tolerance: float,
) -> MatchedRecords:
    """Check source-side velocity match, then run the same schedule without between-kick resets."""
    for action in schedule:
        _validate_action(action)
    return _record(preparations, params, len(schedule), lambda history: schedule[len(history)],
                   seeds, rest_tolerance)


def record_adaptive_probes(
    preparations: Sequence[State],
    params: Params,
    policy: Callable[[tuple[RecordedProbe, ...]], tuple[int, float]],
    *,
    budget: int,
    seeds: Sequence[int],
    rest_tolerance: float,
) -> MatchedRecords:
    """Run a policy from the public history, with the same noise pairing as the fixed runner."""
    return _record(preparations, params, budget, policy, seeds, rest_tolerance)


def _validate_action(action: tuple[int, float]) -> None:
    drive, kick = action
    if not isinstance(drive, (int, np.integer)) or (drive, kick) not in PROBE_CATALOG:
        raise ValueError("probe must use the declared signed unit kicks")


def _record(preparations, params, budget, choose, seeds, rest_tolerance) -> MatchedRecords:
    if not isinstance(budget, int) or not 1 <= budget <= 6:
        raise ValueError("probe budget must be one to six kicks")
    if len(preparations) < 2 or len(seeds) != len(preparations) or len(set(seeds)) != len(seeds):
        raise ValueError("provide at least two preparations, each with a distinct observation seed")
    if not np.isfinite(rest_tolerance) or rest_tolerance < 0:
        raise ValueError("rest_tolerance must be finite and nonnegative")
    rest = np.stack([read(state) for state in preparations])
    if not np.all(np.isfinite(rest)):
        raise ValueError("preparations must have finite rest readings")
    spread = np.ptp(rest, axis=0)
    if np.any(spread > rest_tolerance):
        raise ValueError("preparations fail the declared sensor-return tolerance")

    episodes = []
    for state, seed in zip(preparations, seeds):
        rng = np.random.default_rng(seed)
        episode = []
        for _ in range(budget):
            action = choose(tuple(episode))
            _validate_action(action)
            drive, amplitude = action
            readings, state = probe_response(state, params, drive, amplitude, window=PROBE_WINDOW, rng=rng)
            readings.setflags(write=False)
            episode.append(RecordedProbe(drive, amplitude, readings))
        episodes.append(tuple(episode))
    return MatchedRecords(tuple(episodes), spread)
