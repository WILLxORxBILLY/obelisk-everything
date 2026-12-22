"""Fit and score the four learned arms on the same logged probes."""

from __future__ import annotations

from dataclasses import dataclass
from typing import Callable, Sequence

import numpy as np

from engine.learned_map.constitutive_trainer import ConstitutivePortTrainer
from lab.hysteretic_relation.baselines import ControlledKalman, EchoState, fit_controlled_kalman, fit_echo_state
from lab.hysteretic_relation.episodes import RecordedProbe, constitutive_episode, fit_obelisk_arms
from lab.hysteretic_relation.policy import PreparationInformationPolicy
from lab.hysteretic_relation.record import record_adaptive_probes, record_matched_probes
from lab.hysteretic_relation.reference import BoucWenReference, fit_bouc_wen_reference
from lab.hysteretic_relation.source import Params, State


@dataclass(frozen=True)
class ProbeComparison:
    trainer: ConstitutivePortTrainer
    active: np.ndarray
    frozen: np.ndarray
    kalman: ControlledKalman
    echo_state: EchoState
    reference: BoucWenReference | None = None

    def score(self, records: Sequence[Sequence[RecordedProbe]]) -> dict[str, dict[str, object]]:
        """Score an untouched split without fitting or inspecting a future reading before predicting it."""
        episodes = _encode(records)
        results = {name: [] for name in ("OB", "OB_frozen", "LG", "NN")}
        if self.reference is not None:
            results["BW_ref"] = []
        for probes, episode in zip(records, episodes):
            scores = {}
            for name, theta, freeze_z in (("OB", self.active, False), ("OB_frozen", self.frozen, True)):
                _, _, prediction = self.trainer.nll_and_grad(
                    theta, episode.stream, controls=episode.controls, compute_grad=False, freeze_z=freeze_z,
                )
                scores[name] = prediction["step_nll"]
            scores["LG"] = self.kalman.nll_steps(episode)
            scores["NN"] = self.echo_state.nll_steps(episode)
            if self.reference is not None:
                scores["BW_ref"] = self.reference.nll_steps(probes)
            boundaries = np.r_[0, np.cumsum([len(probe.readings) for probe in probes])]
            observed = np.isfinite(episode.stream.observations).sum(axis=1)
            for name, steps in scores.items():
                results[name].append({
                    "nll_by_probe": [float(steps[a:b].sum()) for a, b in zip(boundaries[:-1], boundaries[1:])],
                    "readings_by_probe": [int(observed[a:b].sum()) for a, b in zip(boundaries[:-1], boundaries[1:])],
                    "kicks_by_probe": [int(probe.amplitude != 0.0) for probe in probes],
                })
        summary = {}
        for name, rows in results.items():
            total = sum(sum(row["nll_by_probe"]) for row in rows)
            count = sum(sum(row["readings_by_probe"]) for row in rows)
            summary[name] = {"nll": total, "n_readings": count, "nll_per_reading": total / count, "episodes": rows}
        return summary


def _encode(records):
    if not records:
        raise ValueError("a split requires at least one recorded episode")
    episodes = []
    for record in records:
        if sum(probe.amplitude != 0.0 for probe in record) > 6:
            raise ValueError("an episode exceeds the six-intervention budget")
        episodes.append(constitutive_episode(record))
    if not any(np.any(np.isfinite(e.stream.observations)) for e in episodes):
        raise ValueError("a split requires at least one finite reading")
    return tuple(episodes)


def fit_probe_comparison(
    trainer: ConstitutivePortTrainer,
    theta0: np.ndarray,
    training: Sequence[Sequence[RecordedProbe]],
    validation: Sequence[Sequence[RecordedProbe]],
    *,
    seed: int,
    maxiter: int = 60,
    kalman_ridge: float = 1e-3,
    echo_ridges: tuple[float, ...] = (1e-3, 1e-2, 1e-1, 1.0),
    reference_candidates: Sequence[BoucWenReference] = (),
) -> ProbeComparison:
    """Fit shared-input comparators. Keep the final evaluation split outside this call."""
    train, val = _encode(training), _encode(validation)
    observed = np.concatenate([np.isfinite(e.stream.observations) for e in train])
    if not np.all(observed.any(axis=0)):
        raise ValueError("training needs a finite reading from every sensor")
    if maxiter < 1 or not np.isfinite(kalman_ridge) or kalman_ridge < 0:
        raise ValueError("expected a positive iteration budget and finite nonnegative Kalman ridge")
    if not echo_ridges or not np.all(np.isfinite(echo_ridges)) or np.any(np.asarray(echo_ridges) <= 0):
        raise ValueError("echo-state ridge grid must contain finite positive values")

    obelisk = fit_obelisk_arms(trainer, theta0, training, validation, maxiter=maxiter)
    # Match the size of one real field state, a declared dimension convention.
    dim = 2 * trainer.basis.dim
    kalman = fit_controlled_kalman(train, val, dim=dim, maxiter=maxiter, ridge=kalman_ridge, seed=seed)
    echo_state = fit_echo_state(train, val, dim=dim, seed=seed, ridge_grid=echo_ridges)
    reference = fit_bouc_wen_reference(training, reference_candidates) if reference_candidates else None
    return ProbeComparison(
        trainer, obelisk["OB"]["fit"]["theta"], obelisk["OB_frozen"]["fit"]["theta"],
        kalman, echo_state, reference,
    )


def evaluate_probe_policy(
    comparison: ProbeComparison,
    preparations: Sequence[State],
    source_params: Params,
    fixed_schedule: Sequence[tuple[int, float]],
    policy: Callable[[tuple[RecordedProbe, ...]], tuple[int, float]],
    *,
    seeds: Sequence[int],
    rest_tolerance: float,
) -> dict[str, object]:
    """Pair fixed and adaptive trajectories at the same preparation, noise and kick budget."""
    fixed = record_matched_probes(
        preparations, source_params, fixed_schedule, seeds=seeds, rest_tolerance=rest_tolerance,
    )
    adaptive = record_adaptive_probes(
        preparations, source_params, policy, budget=len(fixed_schedule), seeds=seeds,
        rest_tolerance=rest_tolerance,
    )
    fixed_scores = comparison.score(fixed.episodes)
    adaptive_scores = comparison.score(adaptive.episodes)
    differences = {}
    for name, fixed_arm in fixed_scores.items():
        adaptive_arm = adaptive_scores[name]
        differences[name] = [
            sum(adaptive_episode["nll_by_probe"]) - sum(fixed_episode["nll_by_probe"])
            for fixed_episode, adaptive_episode in zip(fixed_arm["episodes"], adaptive_arm["episodes"])
        ]
    return {
        "fixed": fixed_scores,
        "adaptive": adaptive_scores,
        "adaptive_minus_fixed_nll_by_episode": differences,
        "adaptive_actions": [[(probe.drive, probe.amplitude) for probe in e] for e in adaptive.episodes],
        "fixed_actions": tuple(fixed_schedule),
        "kick_budget": len(fixed_schedule),
        "rest_velocity_spread": fixed.rest_spread.tolist(),
    }


def evaluate_information_policy(
    comparison: ProbeComparison,
    preparations: Sequence[State],
    source_params: Params,
    *,
    budget: int,
    seeds: Sequence[int],
    rest_tolerance: float,
    policy_seed: int,
    samples_per_preparation: int = 128,
) -> dict[str, object]:
    """Compare feedback against greedy open loop using the fitted reference for both policies."""
    if comparison.reference is None:
        raise ValueError("fit the comparison with a declared Bouc–Wen reference grid first")
    policy = PreparationInformationPolicy(comparison.reference, policy_seed, samples_per_preparation)
    return evaluate_probe_policy(
        comparison, preparations, source_params, policy.fixed_schedule(budget), policy,
        seeds=seeds, rest_tolerance=rest_tolerance,
    )
