"""Run the sealed write–return–probe comparison.

From the repository root, run python -m lab.hysteretic_relation.run --phase train
and then --phase test. Test requires all training checkpoints from the same seal.
"""
from __future__ import annotations

import argparse
from dataclasses import asdict
from functools import lru_cache
import hashlib
import json
from pathlib import Path
import time

import numpy as np
import scipy

from engine.coherent_bridge.obelisk_system import ApexReference, ObeliskSystem
from engine.learned_map.constitutive_trainer import (
    ConstitutivePortTrainer, ConstitutiveTrainerConfig, multiscale_bulk_cells,
)
from engine.learned_map.port_trainer import FixedNativeFieldBasis
from lab.hysteretic_relation.baselines import ControlledKalman, EchoState
from lab.hysteretic_relation.comparison import ProbeComparison, fit_probe_comparison
from lab.hysteretic_relation.episodes import RecordedProbe, constitutive_episode
from lab.hysteretic_relation.record import PROBE_WINDOW, record_matched_probes
from lab.hysteretic_relation.reference import BoucWenReference
from lab.hysteretic_relation.source import Params, SIGMA, SENSORS, State, condition, probe_response, read

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
REPLICATES = (11, 23, 37, 53, 71)
SCHEDULE = ((0, 1.0), (1, 1.0), (0, -1.0), (1, -1.0), (1, 1.0), (0, 1.0))
AMPLITUDES = {
    "train": (3.0, -3.0, 4.0, -4.0, 5.0, -5.0, 4.0, -4.0),
    "validation": (3.75, -3.75, 4.25, -4.25),
    "test": (3.5, -3.5, 4.5, -4.5) * 4,
}
SEED_BASE = {"train": 100_000, "validation": 200_000, "test": 300_000}
SETTLE = 90.0
REST_TOL = 1e-5
MAXITER = 60
PORT_THRESHOLD = -0.02
# The common terminal prediction is the fifth reading at the farthest sensor
# after the sixth kick, predicted without assimilating that kick's readings.
TERMINAL_BIN = 5 * PROBE_WINDOW + 4
TERMINAL_SENSOR = 3
PAIRINGS = ("OB_frozen", "LG", "NN")


def digest(path: Path) -> str:
    return hashlib.sha256(path.read_bytes()).hexdigest()


def verify_seal() -> str:
    for line in (HERE / "seal.sha256").read_text().splitlines():
        expected, name = line.split(maxsplit=1)
        if digest(HERE / name) != expected:
            raise ValueError(f"seal mismatch: {name}")
    inputs = HERE / "inputs.sha256"
    if f"Input manifest SHA-256: `{digest(inputs)}`" not in (HERE / "forecast.md").read_text():
        raise ValueError("the sealed forecast does not bind the input manifest")
    for line in inputs.read_text().splitlines():
        expected, name = line.split(maxsplit=1)
        if digest(ROOT / name) != expected:
            raise ValueError(f"experiment input changed: {name}")
    return digest(HERE / "seal.sha256")


@lru_cache(maxsize=None)
def prepare(amplitude: float) -> State:
    return condition(State(), Params(), amplitude, 0, settle=SETTLE)


def split_records(split: str, replicate: int):
    amplitudes = AMPLITUDES[split]
    states = tuple(prepare(a) for a in amplitudes)
    seeds = [SEED_BASE[split] + 100 * replicate + i for i in range(len(states))]
    return record_matched_probes(states, Params(), SCHEDULE, seeds=seeds, rest_tolerance=REST_TOL)


def declared_trainer():
    cells = multiscale_bulk_cells(4)
    basis = FixedNativeFieldBasis.from_system(ObeliskSystem(
        "Six-mass velocity-sensor and impulse catalog",
        cells,
        orders=(14, 10, 24),
        roughness_scale="none",
        excitation_capacity=1.0,
        reference=ApexReference(
            -2.0, "Declared benchmark apex",
            resolution=(0, 1), window=4, quadrature=(14, 12, 24),
        ),
    ))
    trainer = ConstitutivePortTrainer(
        basis, len(SENSORS),
        ConstitutiveTrainerConfig(
            pairs=((0, 2),), port_basis="effect", validation_start="restart",
            noise_mode="drive_ports", n_components=2,
        ),
        n_drive_ports=2,
    )
    theta = trainer.init_theta(cells, initial_drive_cells=[cells[1], cells[3]])
    return trainer, theta


def reference_grid() -> tuple[BoucWenReference, ...]:
    candidates = tuple(prepare(a) for a in (3.0, -3.0, 4.0, -4.0, 5.0, -5.0))
    return tuple(BoucWenReference(Params(), candidates, sd) for sd in (SIGMA, 1.5 * SIGMA, 2 * SIGMA))


def train(replicate: int, maxiter: int) -> ProbeComparison:
    trainer, theta = declared_trainer()
    return fit_probe_comparison(
        trainer, theta, split_records("train", replicate).episodes,
        split_records("validation", replicate).episodes, seed=replicate, maxiter=maxiter,
        reference_candidates=reference_grid(),
    )


def save_training(path: Path, comparison: ProbeComparison, seal: str) -> None:
    if comparison.reference is None:
        raise RuntimeError("missing fitted physics reference")
    write_json(path, {
        "seal": seal,
        "active": comparison.active.tolist(),
        "frozen": comparison.frozen.tolist(),
        "kalman": comparison.kalman.theta.tolist(),
        "kalman_dim": comparison.kalman.dim,
        "noise_sd": comparison.reference.noise_sd,
        "echo": {name: values.tolist() for name, values in asdict(comparison.echo_state).items()},
    })


def load_training(path: Path, seal: str) -> ProbeComparison:
    trainer, _ = declared_trainer()
    data = json.loads(path.read_text())
    if data["seal"] != seal:
        raise ValueError(f"checkpoint uses another protocol seal: {path}")
    echo = EchoState(**{k: np.array(v) for k, v in data["echo"].items()})
    kalman = ControlledKalman(np.array(data["kalman"]), data["kalman_dim"])
    reference = next(bw for bw in reference_grid() if bw.noise_sd == data["noise_sd"])
    return ProbeComparison(trainer, np.array(data["active"]), np.array(data["frozen"]),
                           kalman, echo, reference)


def engine_score(trainer, theta, record, freeze: bool) -> dict:
    episode = constitutive_episode(record)
    trace = []
    mode_frame = None

    def observe(t, engine, hamiltonian):
        nonlocal mode_frame
        if t >= 0 and (t + 1) % PROBE_WINDOW:
            return
        system = engine.constitutive
        if mode_frame is None:
            _, modes = np.linalg.eigh(hamiltonian)
            mode_frame = modes[:, :3]
        interior = system.query_interior_field(system.points)
        exterior = system.query_exterior_cells()
        mode_amplitudes = mode_frame.conj().T @ system.mean
        trace.append({
            "bin": t,
            "re": mode_amplitudes.real.tolist(),
            "im": mode_amplitudes.imag.tolist(),
            "omitted_mean_intensity": max(0.0, float(np.vdot(system.mean, system.mean).real
                                                    - np.vdot(mode_amplitudes, mode_amplitudes).real)),
            "z": engine.z.tolist(),
            "weights": engine.weights.tolist(),
            "interior_quadrature_intensity": float(system.weights @ interior["intensity"]),
            "exterior_cell_intensities": exterior["cell_intensities"].tolist(),
        })

    replay = trainer.verify_against_engine(
        theta, episode.stream, controls=episode.controls, freeze_z=freeze, on_step=observe,
    )
    audit = replay["engine"].construction_audit(require_apex=True)
    n_read = int(np.isfinite(episode.stream.observations).sum())
    audit_ok = (
        audit["valid_obelisk_run"] and audit["propagations"] == len(episode.controls)
        and audit["process_noise_steps"] == len(episode.controls)
        and audit["classical_port_reads"] == n_read and audit["passive_port_reads"] == 0
        and audit["coherent_writes"] == len(record) == audit["mixture_coherent_writes"]
        and audit["mixture_components"] == 2 and audit["unread_taps"] == 0
        and audit["interior_queries"] == len(trace) == audit["exterior_queries"]
        and replay["max_step_nll_diff"] < 1e-8
        and replay["z_diff"] < 1e-9 and replay["w_diff"] < 1e-9
    )
    if not audit_ok:
        detail = {k: replay[k] for k in ("nll_diff", "max_step_nll_diff", "z_diff", "w_diff")}
        raise RuntimeError(f"held-out construction audit or replay parity failed: {audit}; {detail}")
    if not all(np.isfinite(row["interior_quadrature_intensity"]) for row in trace):
        raise RuntimeError("nonfinite reconstructed interior field")
    return {"nll_by_probe": replay["step_nll_replay"].reshape(len(record), PROBE_WINDOW).sum(axis=1).tolist(),
            "audit": audit, "trace": trace, "step_replay_error": replay["max_step_nll_diff"],
            "final_z_replay_error": replay["z_diff"], "final_weight_replay_error": replay["w_diff"]}


def terminal_forecasts(comparison, record):
    # The terminal response is a common prediction target. All models see the
    # same first five probes and receive the last kick, with its readings masked.
    last = record[-1]
    masked = (*record[:-1], RecordedProbe(last.drive, last.amplitude, np.full_like(last.readings, np.nan)))
    episode = constitutive_episode(masked)
    trainer = comparison.trainer
    forecasts = {}
    for name, theta, freeze in (("OB", comparison.active, False), ("OB_frozen", comparison.frozen, True),
                                ("OB_same_fit_frozen", comparison.active, True)):
        _, _, info = trainer.nll_and_grad(theta, episode.stream, controls=episode.controls,
                                          compute_grad=False, freeze_z=freeze)
        forecasts[name] = float(info["pred_mean"][TERMINAL_BIN, TERMINAL_SENSOR])
    forecasts["NN"] = float((comparison.echo_state.features(episode) @
                             comparison.echo_state.readout)[TERMINAL_BIN, TERMINAL_SENSOR])
    model = comparison.kalman
    parameters = model._parameters()
    _, (means, _, _) = model._filter(episode, parameters, smooth=True)
    # After the fifth probe all readings are missing. The later smoothed means
    # equal their forward predictions because no future observations enter.
    forecasts["LG"] = float(parameters[3][TERMINAL_SENSOR] @ means[TERMINAL_BIN + 1]
                            + parameters[6][TERMINAL_SENSOR])
    if comparison.reference is None:
        raise RuntimeError("missing fitted physics reference")
    bw = comparison.reference
    states, log_weights = bw.posterior(record[:-1])
    forecasts["BW_ref"] = float(sum(w * probe_response(s, bw.params, last.drive, last.amplitude,
                                                      window=PROBE_WINDOW)[0][4, TERMINAL_SENSOR]
                                    for s, w in zip(states, np.exp(log_weights))))
    return forecasts


def score(comparison, replicate):
    records = split_records("test", replicate)
    fast = comparison.score(records.episodes)
    episodes = []
    for i, record in enumerate(records.episodes):
        fits = {name: engine_score(comparison.trainer, theta, record, freeze)
                for name, theta, freeze in (("OB", comparison.active, False), ("OB_frozen", comparison.frozen, True))}
        observed = float(record[-1].readings[4, TERMINAL_SENSOR])
        preds = terminal_forecasts(comparison, record)
        each = {}
        for name, value in preds.items():
            each[name] = {"terminal_prediction": value, "terminal_error": value - observed,
                          "terminal_decision_correct": (value > PORT_THRESHOLD) == (observed > PORT_THRESHOLD)}
            if name in fast:
                row = fast[name]["episodes"][i]
                if row["readings_by_probe"] != [40] * 6 or row["kicks_by_probe"] != [1] * 6:
                    raise RuntimeError("unmatched held-out probe/read budget")
                each[name]["nll_by_probe"] = row["nll_by_probe"]
            if name in fits:
                if not np.allclose(each[name]["nll_by_probe"], fits[name]["nll_by_probe"], atol=1e-8, rtol=0):
                    raise RuntimeError("fast score differs from live held-out engine")
                each[name].update(fits[name])
        episodes.append({"amplitude": AMPLITUDES["test"][i], "terminal_observed": observed, "arms": each})
    return {"replicate": replicate, "rest_velocity_spread": records.rest_spread.tolist(), "episodes": episodes}


def source_evidence():
    return_rows = []
    for amplitude in AMPLITUDES["test"][:4]:
        state = prepare(amplitude)
        kicked, next_state = probe_response(state, Params(), *SCHEDULE[0], window=PROBE_WINDOW)
        quiet, _ = probe_response(state, Params(), 0, 0.0, window=PROBE_WINDOW)
        return_rows.append({
            "amplitude": amplitude, "returned_sensor_velocity": read(state).tolist(),
            "returned_displacement": state.x.tolist(),
            "h_at_return": state.h, "h_after_first_kick": next_state.h,
            "first_probe_minus_unprobed": (kicked - quiet).tolist(),
        })
    differences = []
    for i in (0, 2):
        a, b = (np.array(row["first_probe_minus_unprobed"]) for row in return_rows[i:i+2])
        differences.append(float(np.linalg.norm(a - b) / (SIGMA * np.sqrt(a.size))))
    return {"preparations": return_rows, "opposite_history_difference_over_noise": differences}


def summaries(replicates):
    episode_rows = [e for r in replicates for e in r["episodes"]]
    summary = {}
    for name in episode_rows[0]["arms"]:
        arm_rows = [e["arms"][name] for e in episode_rows]
        err = np.array([r["terminal_error"] for r in arm_rows])
        result = {"terminal_rmse": float(np.sqrt(np.mean(err**2))),
                  "terminal_correct": sum(r["terminal_decision_correct"] for r in arm_rows)}
        if "nll_by_probe" in arm_rows[0]:
            probes = np.array([r["nll_by_probe"] for r in arm_rows])
            result["nats_per_scalar"] = float(probes.mean() / 40)
            result["nats_per_scalar_by_probe"] = (probes.mean(axis=0)/40).tolist()
        summary[name] = result
    comparisons = {}
    for rival in PAIRINGS:
        deltas = [float(np.mean([
            (sum(e["arms"]["OB"]["nll_by_probe"]) - sum(e["arms"][rival]["nll_by_probe"])) / 240
            for e in r["episodes"]
        ])) for r in replicates]
        comparisons[rival] = {"OB_minus_rival_by_replicate": deltas, "OB_wins": sum(d < 0 for d in deltas)}
    rival_rule = all(comparisons[name]["OB_wins"] >= 4 for name in PAIRINGS)
    return {"arms": summary, "comparisons": comparisons, "active_success_rule": rival_rule,
            "terminal_positive_count": sum(e["terminal_observed"] > PORT_THRESHOLD for e in episode_rows),
            "n_episodes": len(episode_rows), "kicks_per_episode": len(SCHEDULE),
            "scalar_readings_per_episode": 240}


def write_json(path: Path, contents) -> None:
    temporary = path.with_suffix(".tmp")
    temporary.write_text(json.dumps(contents, indent=2, allow_nan=False) + "\n")
    temporary.replace(path)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--phase", required=True, choices=("dev", "train", "test"))
    parser.add_argument("--output-dir", type=Path, required=True)
    args = parser.parse_args()
    output = args.output_dir
    output.mkdir(parents=True, exist_ok=True)
    if args.phase == "dev":
        # No held-out preparations or noise are generated in development.
        started = time.monotonic()
        fit = train(REPLICATES[0], 2)
        episode = split_records("validation", REPLICATES[0]).episodes[0]
        for name, theta, freeze in (("OB", fit.active, False), ("OB_frozen", fit.frozen, True)):
            checked = engine_score(fit.trainer, theta, episode, freeze)
            print(name, "live construction passed", checked["step_replay_error"], flush=True)
        print("development elapsed seconds", time.monotonic() - started, flush=True)
        return
    seal = verify_seal()
    for seed in REPLICATES:
        checkpoint = output / f"fit-{seed}.json"
        if args.phase == "train":
            if checkpoint.exists():
                load_training(checkpoint, seal)
                print(f"replicate {seed} already fit", flush=True)
            else:
                started = time.monotonic()
                save_training(checkpoint, train(seed, MAXITER), seal)
                print(f"replicate {seed} fit in {time.monotonic() - started:.1f} s", flush=True)
    if args.phase == "test":
        checkpoints = [output / f"fit-{seed}.json" for seed in REPLICATES]
        comparisons = [load_training(path, seal) for path in checkpoints]
        results = []
        for seed, model in zip(REPLICATES, comparisons):
            result = score(model, seed)
            results.append(result)
            print(f"replicate {seed} held-out scored and audited", flush=True)
        report = {
            "protocol_seal": seal,
            "training_checkpoint_sha256": {str(seed): digest(path) for seed, path in zip(REPLICATES, checkpoints)},
            "numpy": np.__version__, "scipy": scipy.__version__,
            "source_return": source_evidence(), "summary": summaries(results),
            "replicates": results,
        }
        write_json(output / "results.json", report)
        print(json.dumps(report["summary"], indent=2), flush=True)


if __name__ == "__main__":
    main()
