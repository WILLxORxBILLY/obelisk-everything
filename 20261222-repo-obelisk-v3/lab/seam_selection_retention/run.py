"""Equal-readout comparison of seam selection and phase retention on a fixed Apex chart."""
from __future__ import annotations

import argparse
import hashlib
import json
import math
from pathlib import Path

import numpy as np
from scipy.special import ndtr

from engine.acquisition.shannon_seams import context_cut
from engine.coherent_bridge.apex_engine import ApexReference
from engine.coherent_bridge.obelisk_system import ObeliskSystem
from engine.coherent_bridge.smooth_profiles import smooth_ring

HERE = Path(__file__).resolve().parent
PHASES = (0.0, math.pi / 4, math.pi / 2)
FIXED_PHASE = math.pi / 4
RETENTION = 0.5
WAIT = 0.2
LOSS_BUDGET_BITS = 0.001
TEST_SEED = 2026112501
EPISODES = 4096


def new_system():
    cells = smooth_ring(0.85, 0.6, 4) + smooth_ring(0.6, 0.3, 4, offset=0.4)
    reference = ApexReference(-2.0, "Fixed Apex phase-retention fixture", resolution=(3, 6), window=40)
    return ObeliskSystem("A", cells, reference=reference, roughness_scale="none")


def ports(system):
    u = system.native_port(0).real
    v = system.native_port(4).real
    v -= (u @ v) * u
    return u, v / np.linalg.norm(v)


def positive_probability(read):
    return float(ndtr(read["y_pred"] / math.sqrt(read["predictive_var"])))


def calibrate(system, phase):
    """Exact thresholded Gaussian law for this zero classical-covariance fixture."""
    u, v = ports(system)
    laws, configurations, next_by_sign, extraction = [], [], [], []
    for sign in (-1, 1):
        system.set_pure_state((u + sign * 1j * v) / math.sqrt(2))
        start_eta = system.eta
        means = []
        for angle in (math.pi / 4, phase):
            means.append(positive_probability(system.predict_port_reading(v, RETENTION, phase=angle)))
            system.apply_unread_tap(v, RETENTION)
        extraction.append(start_eta - system.eta)
        configurations.append(system.predict_cell_probabilities())
        system.evolve(WAIT)
        means.append(positive_probability(system.predict_port_reading(v, RETENTION)))
        next_by_sign.append(means[-1])
        a, b, c = ([1 - probability, probability] for probability in means)
        laws.append(0.5 * np.einsum("i,j,k->ijk", a, b, c))
    np.testing.assert_allclose(*configurations, atol=1e-12, rtol=0)
    return sum(laws), np.array(next_by_sign), np.array(extraction)


def forecast(law):
    return law[:, :, 1] / law.sum(axis=2)


def guarded_policy(law):
    """Try the recent-read-only seam, retaining both bits if the guard refuses."""
    try:
        cut = context_cut(law, (0, 0, 1), max_loss_bits=LOSS_BUDGET_BITS)
        return forecast(cut.law), {"retained": "recent read", "discarded_bits": cut.discarded_bits}
    except ValueError as error:
        full = context_cut(law, (0, 0, 0), max_loss_bits=LOSS_BUDGET_BITS)
        return forecast(full.law), {"retained": "both reads", "refused_cut": str(error)}


def next_bit_loss(probability, truth):
    return -np.log2(np.where(truth == 1, probability, 1.0 - probability))


def policies(system):
    choices = {}
    for phase in PHASES:
        law, phase_return, extraction = calibrate(system, phase)
        prediction, decision = guarded_policy(law)
        risk = float(np.sum(law * next_bit_loss(prediction[:, :, None], np.arange(2))))
        choices[phase] = (risk, prediction, decision, phase_return, extraction)
    selected = min(choices, key=lambda phase: (choices[phase][0], phase))
    return selected, choices


def prepare_replay(system, sign, phase, innovations):
    """Replay two charged reads and expose the scoring probe law before its outcome."""
    u, v = ports(system)
    system.set_pure_state((u + sign * 1j * v) / math.sqrt(2))
    bits = []
    for angle, innovation in zip((math.pi / 4, phase), innovations):
        law = system.predict_port_reading(v, RETENTION, phase=angle)
        observed = law["y_pred"] + math.sqrt(law["predictive_var"]) * innovation
        system.passive_port_observe(v, observed, RETENTION, phase=angle)
        bits.append(int(observed >= 0))
    system.evolve(WAIT)
    return tuple(bits), system.predict_port_reading(v, RETENTION), v


def smoke(system, selected, choices):
    """Exercise live taps and checkpoint continuity with fixed development inputs."""
    u, v = ports(system)
    system.set_pure_state((u + 1j * v) / math.sqrt(2))
    for angle in (math.pi / 4, selected):
        system.passive_port_observe(v, 0.0, RETENTION, phase=angle)
    resumed = ObeliskSystem.from_state_dict(json.loads(json.dumps(system.state_dict())))
    for state in (system, resumed):
        state.evolve(WAIT)
    original = positive_probability(system.predict_port_reading(v, RETENTION))
    replay = positive_probability(resumed.predict_port_reading(v, RETENTION))
    np.testing.assert_allclose(replay, original, atol=1e-12, rtol=0)
    np.testing.assert_allclose(replay, choices[selected][3][1], atol=1e-12, rtol=0)
    np.testing.assert_allclose(choices[selected][4], choices[FIXED_PHASE][4], atol=1e-12, rtol=0)
    return {"phase_selected": selected, "guard": choices[selected][2],
            "next_read_probability_after_checkpoint": replay,
            "opposite_phase_return_gap": float(abs(np.diff(choices[selected][3])[0])),
            "status": "development smoke only"}


def score(system, phase, choice, labels, noise):
    _, prediction, decision, return_probabilities, extraction = choice
    losses = {"guarded": [], "full_history": [], "forced_cut": [], "snapshot_only": []}
    law = calibrate(system, phase)[0]
    full_history = forecast(law)
    forced_cut = forecast(context_cut(law, (0, 0, 1), max_loss_bits=1.0).law)
    initial_reads = system.telemetry.passive_port_reads
    for sign, innovations in zip(labels, noise):
        bits, probe, port = prepare_replay(system, sign, phase, innovations[:2])
        # Freeze all predictions before drawing the scored probe outcome.
        guarded, full = prediction[bits], full_history[bits]
        cut, snapshot = forced_cut[bits], return_probabilities.mean()
        observed = probe["y_pred"] + math.sqrt(probe["predictive_var"]) * innovations[2]
        system.passive_port_observe(port, observed, RETENTION)
        outcome = int(observed >= 0)
        losses["guarded"].append(next_bit_loss(guarded, outcome))
        losses["full_history"].append(next_bit_loss(full, outcome))
        losses["forced_cut"].append(next_bit_loss(cut, outcome))
        losses["snapshot_only"].append(next_bit_loss(snapshot, outcome))
    actual_reads = system.telemetry.passive_port_reads - initial_reads
    if actual_reads != 3 * len(labels):
        raise RuntimeError("scored arm used an unequal read count")
    system.query_interior_field(np.array([[0.10, 0.10, 0.25]]))
    system.query_exterior_cells()
    system.activation()
    audit = system.construction_audit(require_apex=True)
    if not audit["valid_obelisk_run"]:
        raise RuntimeError(f"scored arm did not exercise native construction: {audit['missing']}")
    return losses, {"phase": phase, "guard": decision, "reads_per_episode": 3,
                    "actual_passive_reads": actual_reads, "construction_audit": audit,
                    "preprobe_extraction_by_sign": extraction.tolist(),
                    "mean_bits": {key: float(np.mean(values)) for key, values in losses.items()}}


def paired_difference(a, b):
    delta = np.asarray(a) - np.asarray(b)
    mean, se = np.mean(delta), np.std(delta, ddof=1) / math.sqrt(delta.size)
    return {"mean_bits": float(mean), "se_bits": float(se),
            "normal_95_interval_bits": [float(mean - 1.96 * se), float(mean + 1.96 * se)]}


def verify_seal():
    seal = (HERE / "seal.sha256").read_bytes()
    manifest = json.loads((HERE / "manifest.json").read_text())
    fingerprint = hashlib.sha256(seal).hexdigest()
    if fingerprint != manifest["seal_sha256"]:
        raise RuntimeError("seal fingerprint changed")
    for line in seal.decode().splitlines():
        expected, filename = line.split(maxsplit=1)
        if hashlib.sha256((HERE / filename).read_bytes()).hexdigest() != expected:
            raise RuntimeError(f"sealed input changed: {filename}")
    return fingerprint


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--phase", choices=("smoke", "test"), default="smoke")
    args = parser.parse_args()
    system = new_system()
    selected, choices = policies(system)
    development = smoke(system, selected, choices)
    if args.phase == "smoke":
        print(json.dumps(development, indent=2))
        return
    fingerprint = verify_seal()
    rng = np.random.default_rng(TEST_SEED)
    labels = rng.choice((-1, 1), EPISODES)
    noise = rng.standard_normal((EPISODES, 3))
    active, active_report = score(new_system(), selected, choices[selected], labels, noise)
    fixed, fixed_report = score(new_system(), FIXED_PHASE, choices[FIXED_PHASE], labels, noise)
    print(json.dumps({
        "protocol_seal": fingerprint, "episodes": EPISODES, "selected": active_report, "fixed": fixed_report,
        "seam_effect": paired_difference(active["guarded"], fixed["guarded"]),
        "guard_cost": paired_difference(active["guarded"], active["full_history"]),
        "forced_cut_cost": paired_difference(active["forced_cut"], active["full_history"]),
        "retention_effect": paired_difference(active["full_history"], active["snapshot_only"]),
    }, indent=2, allow_nan=False))


if __name__ == "__main__":
    main()
