"""Encode recorded probe responses for independent-episode constitutive fitting."""

from __future__ import annotations

from dataclasses import dataclass
from typing import Sequence

import numpy as np

from engine.learned_map.constitutive_trainer import ConstitutiveEpisode, ConstitutivePortTrainer
from engine.learned_map.port_trainer import PortStream
from lab.hysteretic_relation.source import DRIVES, DT_OBS, SENSORS


@dataclass(frozen=True)
class RecordedProbe:
    """One kick and the readings that follow it in the same physical history."""

    drive: int
    amplitude: float
    readings: np.ndarray


def constitutive_episode(probes: Sequence[RecordedProbe]) -> ConstitutiveEpisode:
    """Encode one history without supplying its hidden conditioning or resetting between kicks."""
    if not probes:
        raise ValueError("an episode needs at least one probe")
    response_blocks = []
    control_blocks = []
    for probe in probes:
        if (
            not isinstance(probe.drive, (int, np.integer))
            or probe.drive not in range(len(DRIVES))
            or not np.isfinite(probe.amplitude)
        ):
            raise ValueError("each probe needs a valid drive index and finite amplitude")
        readings = np.asarray(probe.readings, dtype=float)
        if readings.ndim != 2 or readings.shape[0] == 0 or readings.shape[1] != len(SENSORS):
            raise ValueError(f"probe readings must have a nonempty shape (T, {len(SENSORS)})")
        controls = np.zeros((readings.shape[0], len(DRIVES)), dtype=float)
        controls[0, probe.drive] = probe.amplitude
        response_blocks.append(readings)
        control_blocks.append(controls)

    observations = np.concatenate(response_blocks)
    return ConstitutiveEpisode(
        stream=PortStream(dts=np.full(observations.shape[0], DT_OBS), observations=observations),
        controls=np.concatenate(control_blocks),
    )


def fit_obelisk_arms(
    trainer: ConstitutivePortTrainer,
    theta0: np.ndarray,
    training: Sequence[Sequence[RecordedProbe]],
    validation: Sequence[Sequence[RecordedProbe]],
    *,
    maxiter: int = 60,
) -> dict[str, object]:
    """Fit the two declared Obelisk arms and replay each selected training trajectory."""
    if trainer.n_ports != len(SENSORS) or trainer.n_drive_ports != len(DRIVES):
        raise ValueError("expected the declared chain sensor and drive counts")
    if trainer.basis.system.reference is None:
        raise ValueError("this lab requires an explicit ApexReference")
    if trainer.config.learn_bulk:
        raise ValueError("use a fixed bulk for Apex fitting until bulk-coordinate gradients are verified")
    if trainer.config.noise_mode != "drive_ports":
        raise ValueError("this lab requires process noise at the fitted drive ports")

    train_episodes = tuple(constitutive_episode(record) for record in training)
    validation_episodes = tuple(constitutive_episode(record) for record in validation)
    arms = {}
    for name, freeze_z in (("OB", False), ("OB_frozen", True)):
        fit = trainer.fit(
            train_episodes, theta0, val_stream=validation_episodes, maxiter=maxiter, freeze_z=freeze_z,
        )
        replays = []
        for episode in train_episodes:
            replay = trainer.verify_against_engine(
                fit["theta"], episode.stream, controls=episode.controls, freeze_z=freeze_z,
            )
            if not (
                np.isclose(replay["nll_replay"], replay["nll_fast"], atol=1e-9, rtol=1e-10)
                and replay["z_diff"] < 1e-9
                and replay["w_diff"] < 1e-9
            ):
                raise RuntimeError(f"{name} disagrees with engine replay")
            del replay["engine"]
            replays.append(replay)
        arms[name] = {"fit": fit, "training_replays": replays}
    return arms
