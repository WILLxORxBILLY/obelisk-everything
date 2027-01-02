"""Bouc–Wen predictive reference with latent preparation and train-selected parameters."""

from __future__ import annotations

from dataclasses import dataclass
from typing import Sequence

import numpy as np
from scipy.special import logsumexp

from lab.hysteretic_relation.episodes import RecordedProbe
from lab.hysteretic_relation.source import Params, State, probe_response


@dataclass(frozen=True)
class BoucWenReference:
    """An independent physical model with an equal prior over declared initial candidates."""

    params: Params
    initial_candidates: tuple[State, ...]
    noise_sd: float

    def nll_steps(self, episode: Sequence[RecordedProbe]) -> np.ndarray:
        return self._replay(episode)[0]

    def posterior(self, episode: Sequence[RecordedProbe]) -> tuple[tuple[State, ...], np.ndarray]:
        """Return propagated candidate states and normalized log probabilities."""
        _, states, log_weights = self._replay(episode)
        return states, log_weights

    def _replay(self, episode: Sequence[RecordedProbe]) -> tuple[np.ndarray, tuple[State, ...], np.ndarray]:
        if not self.initial_candidates or not np.isfinite(self.noise_sd) or self.noise_sd <= 0:
            raise ValueError("declare preparation candidates and a positive finite sensor noise")
        states = list(self.initial_candidates)
        log_weights = np.full(len(states), -np.log(len(states)))
        log_scale = np.log(2.0 * np.pi * self.noise_sd**2)
        scores = []
        for probe in episode:
            trajectories = [
                probe_response(state, self.params, probe.drive, probe.amplitude, window=len(probe.readings))
                for state in states
            ]
            expected = np.stack([trajectory for trajectory, _ in trajectories])
            states = [final for _, final in trajectories]
            for reading, means in zip(probe.readings, expected.swapaxes(0, 1)):
                observed = np.isfinite(reading)
                residuals = (reading[observed] - means[:, observed]) / self.noise_sd
                ll = -0.5 * (observed.sum() * log_scale + np.sum(residuals**2, axis=1))
                log_predictive = logsumexp(log_weights + ll)
                scores.append(-log_predictive)
                log_weights += ll - log_predictive
        return np.asarray(scores), tuple(states), log_weights


def fit_bouc_wen_reference(
    training: Sequence[Sequence[RecordedProbe]],
    candidates: Sequence[BoucWenReference],
) -> BoucWenReference:
    """Select a physical model from a caller-declared grid using training likelihood only."""
    if not candidates or not training:
        raise ValueError("supply a reference candidate grid and training episodes")
    return min(candidates, key=lambda model: sum(model.nll_steps(record).sum() for record in training))
