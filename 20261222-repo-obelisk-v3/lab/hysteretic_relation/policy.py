"""Choose a signed kick for distinguishing latent preparation hypotheses."""

from __future__ import annotations

from dataclasses import dataclass
from typing import Sequence

import numpy as np
from scipy.special import logsumexp

from lab.hysteretic_relation.episodes import RecordedProbe
from lab.hysteretic_relation.record import PROBE_CATALOG, PROBE_WINDOW
from lab.hysteretic_relation.reference import BoucWenReference
from lab.hysteretic_relation.source import SENSORS, State, probe_response


@dataclass(frozen=True)
class PreparationInformationPolicy:
    """Maximize estimated information about preparation under a declared physical prior.

    Integration samples are drawn from a separate seeded standard-normal
    stream and reused for every candidate action. The policy averages
    each preparation's conditional samples with its current posterior
    weight. The resulting score is a Monte Carlo estimate, in nats.
    """

    reference: BoucWenReference
    seed: int
    samples_per_preparation: int = 128

    def __post_init__(self) -> None:
        if not isinstance(self.samples_per_preparation, int) or self.samples_per_preparation < 1:
            raise ValueError("samples_per_preparation must be a positive integer")

    def scores(self, history: Sequence[RecordedProbe]) -> dict[tuple[int, float], float]:
        states, log_weights = self.reference.posterior(history)
        noise = self._noise(len(history))
        return {
            action: _information(self._simulate(states, action)[0], noise, log_weights, self.reference.noise_sd)
            for action in PROBE_CATALOG
        }

    def fixed_schedule(self, budget: int) -> tuple[tuple[int, float], ...]:
        """Plan a greedy open-loop schedule under the same preparation prior and information objective."""
        if not isinstance(budget, int) or not 1 <= budget <= 6:
            raise ValueError("probe budget must be one to six kicks")
        states, log_weights = self.reference.posterior(())
        schedule = []
        means = np.empty((len(states), 0))
        all_noise = np.empty((self.samples_per_preparation, 0))
        for step in range(budget):
            all_noise = np.column_stack((all_noise, self._noise(step)))
            options = {}
            for action in PROBE_CATALOG:
                next_means, next_states = self._simulate(states, action)
                joint_means = np.column_stack((means, next_means))
                value = _information(joint_means, all_noise, log_weights, self.reference.noise_sd)
                options[action] = (value, joint_means, next_states)
            choice = max(options, key=lambda action: options[action][0])
            _, means, states = options[choice]
            schedule.append(choice)
        return tuple(schedule)

    def _noise(self, probe_index: int) -> np.ndarray:
        seed = np.random.SeedSequence(self.seed, spawn_key=(probe_index,))
        rng = np.random.default_rng(seed)
        return rng.standard_normal((self.samples_per_preparation, PROBE_WINDOW * len(SENSORS)))

    def _simulate(
        self, states: Sequence[State], action: tuple[int, float],
    ) -> tuple[np.ndarray, tuple[State, ...]]:
        responses, final = zip(*[
            probe_response(state, self.reference.params, *action, window=PROBE_WINDOW)
            for state in states
        ])
        return np.stack(responses).reshape(len(states), -1), final

    def __call__(self, history: Sequence[RecordedProbe]) -> tuple[int, float]:
        scores = self.scores(history)
        return max(scores, key=scores.__getitem__)


def _information(
    responses: np.ndarray, noise: np.ndarray, log_weights: np.ndarray, noise_sd: float,
) -> float:
    conditional = -0.5 * np.sum(noise**2, axis=1)
    information = 0.0
    for i, weight in enumerate(np.exp(log_weights)):
        if weight == 0:
            continue
        differences = (responses[i] - responses) / noise_sd
        residuals = noise[:, None, :] + differences[None, :, :]
        predictive = logsumexp(-0.5 * np.sum(residuals**2, axis=2) + log_weights, axis=1)
        information += weight * np.mean(conditional - predictive)
    return float(information)
