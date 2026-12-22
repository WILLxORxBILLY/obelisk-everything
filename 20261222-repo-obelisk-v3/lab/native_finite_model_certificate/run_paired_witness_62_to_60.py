"""Certify signed public differences on the fixed native 62 and 60 charts."""
from __future__ import annotations

import argparse
from concurrent.futures import ProcessPoolExecutor
import json
from fractions import Fraction
from hashlib import sha256
from pathlib import Path

import numpy as np

import run_native_verification as nv
from run_sharper_reduction import attach_basis
from run_spectral_62_to_60 import build_composed_62_to_60

HERE = Path(__file__).resolve().parent
PUBLIC = ("port_mean", "port_covariance", "write_statistic", "shared_memory")
TOL = Fraction(1, 1000)
KL_TOL = Fraction(1, 10000)


def fraction(record):
    return Fraction(int(record["numerator"]), int(record["denominator"]))


def identity_chart(model, generator, ports, mean, factors):
    """Validate integration on a declared chart with no omitted coordinates."""
    size, d = ports.shape
    if not np.array_equal(ports, np.eye(size, d)):
        raise nv.ProofFailure("Expected a literal leading-coordinate port embedding")
    chart = dict(model, N=size, dim=size // 2, J_full=generator, V_full=ports,
                 mean0=mean, F0=factors, diag0=np.full(size, model["diag0"][0]),
                 B_native=ports @ model["B"], D_native=ports @ model["D"] @ ports.T,
                 T_real=ports @ model["S"] @ ports.T,
                 H_obs_native=model["C_obs"] @ ports.T)
    chart = attach_basis(chart, np.eye(size), size // 2, size)
    # Frobenius mode has a zero isotropic omitted prior when N=r.
    chart["comparison_norm"] = "frobenius"
    return chart


def interval_outputs(witness, index, d):
    return ([nv.AI(m[:d]) for m in witness["mc"][index]],
            [nv.AI(p[:d, :d]) for p in witness["Pc"][index]],
            nv.B(witness["zc"][index].tolist()))


def projected_gain_direction(right, j, model):
    """Exact frozen innovation direction on the rank-60 candidate's port block."""
    d = model["d"]
    C = nv.exact(model["C_obs"])
    P = nv.exact(right["pre_P"][j, :d, :d])
    m = nv.exact(right["pre_m"][j, :d, None])
    y = nv.exact(right["event_y"][j, :, None])
    innovation = nv.sub(y, nv.mm(C, m))
    covariance = nv.exact_plus(nv.mm(nv.mm(C, P), nv.tr(C)),
                               nv.exact(model["Omega"]))
    return nv.mm(nv.tr(C), nv.mm(nv.inverse_spd2(covariance), innovation))


def output_gaps(left, right, model):
    """Outward Bernstein hulls of signed public differences, including resets."""
    d = model["d"]
    Q = nv.AI(model["Q"])
    maxima = [Fraction(0)] * len(PUBLIC)
    for j in range(nv.N_STEPS):
        m1, p1, z1 = interval_outputs(left, j, d)
        m2, p2, z2 = interval_outputs(right, j, d)
        dm = [a-b for a, b in zip(m1, m2)]
        dp = [a-b for a, b in zip(p1, p2)]
        sum_m = [a+b for a, b in zip(m1, m2)]
        write = nv.dot_polynomial(dm, [Q @ m for m in sum_m])
        write += nv.B([nv.scalar(nv.trace_ai(Q @ p)) for p in dp])
        values = [max(map(nv.ai_norm, dm)), max(map(nv.ai_norm, dp)),
                  write.magnitude(), (z1-z2).magnitude()]
        maxima = list(map(max, maxima, values))

    events = []
    for j, time in enumerate(left["event_times"]):
        row = {"time": float(time)}
        for side in ("pre", "post"):
            m1 = nv.AI(left[f"{side}_m"][j, :d])
            m2 = nv.AI(right[f"{side}_m"][j, :d])
            dm = m1-m2
            dp = nv.AI(left[f"{side}_P"][j, :d, :d]) - nv.AI(right[f"{side}_P"][j, :d, :d])
            dz = abs(nv.Q(float(left[f"{side}_z"][j])) - nv.Q(float(right[f"{side}_z"][j])))
            write = nv.scalar(dm @ Q @ (m1+m2) + nv.trace_ai(Q @ dp)).magnitude
            values = [nv.ai_norm(dm), nv.ai_norm(dp), write, dz]
            row[side] = dict(zip(PUBLIC, map(nv.record, values)))
            maxima = list(map(max, maxima, values))
        direction = projected_gain_direction(right, j, model)
        pre_difference = (nv.AI(left["pre_P"][j, :d, :d])
                          - nv.AI(right["pre_P"][j, :d, :d]))
        row["candidate_direction_norm"] = nv.record(nv.norm(direction))
        row["proposal_covariance_times_direction"] = nv.record(
            nv.ai_norm(pre_difference @ nv.ai(direction)))
        events.append(row)
    return dict(zip(PUBLIC, maxima)), events


def witness_sha256(witness):
    digest = sha256()
    for key, values in sorted(witness.items()):
        array = np.ascontiguousarray(values, dtype="<f8")
        digest.update(f"{key} {array.shape}\n".encode("ascii"))
        digest.update(array.tobytes())
    return digest.hexdigest()


def kl_bound(events, numerical, model):
    # Both exact covariances are positive from the declared PSD priors and
    # diffusion and the positive observation noise. Use noise as a lower
    # eigenvalue bound for the rank-60 chart’s innovation covariance.
    noise = nv.eigen_min2(nv.exact(model["Omega"]))
    c_norm = nv.ai_norm(nv.AI(model["C_obs"]))
    total = Fraction(0)
    for event in events:
        mean = fraction(event["pre"]["port_mean"]) + numerical["port_mean"]
        covariance = fraction(event["pre"]["port_covariance"]) + numerical["port_covariance"]
        delta = c_norm**2 * covariance / noise
        if delta >= 1:
            raise nv.ProofFailure("Paired predictive covariance enclosure failed")
        # Frobenius controls the sum over the two relative eigenvalues.
        total += (c_norm**2 * mean**2 / noise + delta**2 / (1-delta)) / 2
    return total


def compose(report, replay, model):
    """Compose using the fresh parent replay on the same rank-62 witness."""
    if replay["status"] != "CERTIFIED_FINITE_MODEL":
        raise nv.ProofFailure("Parent replay did not certify")
    checks = report["witness_validation_by_rank"]
    radii = [{k: fraction(checks[rank]["public_total"][k]) for k in PUBLIC}
             for rank in ("62", "60")]
    numerical = {k: radii[0][k] + radii[1][k] for k in PUBLIC}
    reduction = {k: fraction(report["proposal_gap"][k]) + numerical[k] for k in PUBLIC}
    bridge = {k: fraction(replay["public_total"][k]) + radii[0][k] for k in PUBLIC}
    triangle = {k: bridge[k] + reduction[k] for k in PUBLIC}
    total_kl = kl_bound(report["events"], {k: numerical[k] + bridge[k] for k in PUBLIC}, model)
    local_kl = kl_bound(report["events"], numerical, model)
    passed = (all(c["status"] == "CERTIFIED_FINITE_MODEL" for c in checks.values())
              and all(v <= TOL for v in triangle.values())
              and max(total_kl, local_kl) <= KL_TOL)
    observation_mean = []
    for j, event in enumerate(report["events"]):
        at_event = {"time": event["time"]}
        for side in ("pre", "post"):
            radius = sum(fraction(checks[rank]["events"][j][f"{side}_total"][0])
                         for rank in ("62", "60"))
            paired = fraction(event[side]["port_mean"]) + radius
            at_event[f"{side}_mean_62_to_60"] = nv.record(paired)
            at_event[f"{side}_mean_96_to_60"] = nv.record(paired + bridge["port_mean"])
        covariance_radius = sum(fraction(checks[rank]["events"][j]["pre_total"][2])
                                for rank in ("62", "60"))
        directional = (fraction(event["proposal_covariance_times_direction"])
                       + covariance_radius * fraction(event["candidate_direction_norm"]))
        at_event["exact_port_covariance_times_candidate_direction"] = nv.record(directional)
        observation_mean.append(at_event)
    report.update(
        status="CERTIFIED_FINITE_MODEL" if passed else "REFUSED_BOUND_EXCEEDS_TOLERANCE",
        parent_replay=replay,
        observation_mean_bounds=observation_mean,
        exact_model_bridge_96_to_62={k: nv.record(v) for k, v in bridge.items()},
        exact_model_reduction_62_to_60={k: nv.record(v) for k, v in reduction.items()},
        numerical_enclosure_62_plus_60={k: nv.record(v) for k, v in numerical.items()},
        triangle_exact_models={k: nv.record(v) for k, v in triangle.items()},
        conditional_kl_62_to_60=nv.record(local_kl),
        conditional_kl_96_to_60=nv.record(total_kl),
    )


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    action = parser.add_mutually_exclusive_group()
    action.add_argument("--validate", action="store_true")
    action.add_argument("--replay-parent", type=Path,
                        help="Write a separate parent replay for composing the paired proof")
    action.add_argument("--compose-parent", type=Path,
                        help="Compose saved paired results with a fresh parent replay")
    args = parser.parse_args()
    sha = nv.sha256_file(nv.PKG_ZIP)
    if sha != nv.EXPECTED_PKG_ZIP_SHA256:
        raise nv.ProofFailure("Package SHA mismatch")
    parent_path = HERE / "results.json"
    parent_sha = nv.sha256_file(parent_path)
    parent = json.loads(parent_path.read_text())
    prior = parent["validated_certificate_N96_to_r62"]
    if prior["status"] != "CERTIFIED_FINITE_MODEL":
        raise nv.ProofFailure("Parent certificate is unavailable")
    obs = np.array(parent["diagnostic_full_96D_vs_reduced_62D"]["event_y"])
    _, base96, model = build_composed_62_to_60()
    W = model["W_full"]
    chart62 = identity_chart(model, model["J_full"], model["V_full"], model["mean0"], model["F0"])
    chart60 = identity_chart(model, model["J_r"], model["V_r"], W.T @ model["mean0"], W.T @ model["F0"])
    witnesses = [nv.generate_proposal_and_diagnostic_full(chart, observations=obs)[0]
                 for chart in (chart62, chart60)]
    for witness in witnesses:
        if (not np.array_equal(witness["event_y"], obs)
                or not np.array_equal(witness["event_indices"], nv.EVENT_INDICES)
                or not np.array_equal(witness["t"], witnesses[0]["t"])):
            raise nv.ProofFailure("Inconsistent observation replay or partition")
    gap, events = output_gaps(*witnesses, model)
    prior_budget = {k: fraction(prior["public_total"][k]) for k in PUBLIC}
    # Use the accepted parent numerical account as a scale estimate for each
    # new identity check. The validated pass replaces both estimates.
    estimate = {k: 2 * fraction(prior["public_numerical_account"][k]) for k in PUBLIC}
    # Charge one more 62D numerical radius to bridge the parent witness to
    # the exact 62D model before adding the exact 62 to 60 reduction bound.
    forecast = {k: prior_budget[k] + gap[k] + Fraction(3, 2)*estimate[k] for k in PUBLIC}
    forecast_kl = kl_bound(events, {k: prior_budget[k] + Fraction(3, 2)*estimate[k]
                                    for k in PUBLIC}, model)
    opens = all(v < TOL for v in forecast.values()) and forecast_kl < KL_TOL
    report = dict(package_zip_sha256=sha, parent_results_sha256=parent_sha,
                  observation_values=obs.tolist(), proposal_gap={k: nv.record(v) for k,v in gap.items()},
                  events=events, forecast_triangle={k: nv.record(v) for k,v in forecast.items()},
                  forecast_kl_96_to_60=nv.record(forecast_kl), forecast_opens=opens)
    print("Forecast", {k: float(v) for k, v in forecast.items()}, "KL", float(forecast_kl), flush=True)
    path = HERE / "paired_witness_62_to_60_results.json"
    fingerprints = dict(zip(("62", "60"), map(witness_sha256, witnesses)))
    report["witness_sha256_by_rank"] = fingerprints
    if args.replay_parent:
        if not opens:
            raise nv.ProofFailure("Paired forecast gate refused")
        parent_witness = nv.generate_proposal_and_diagnostic_full(base96, observations=obs)[0]
        if witness_sha256(parent_witness) != fingerprints["62"]:
            raise nv.ProofFailure("Rank-62 witness differs from the parent replay")
        replay = nv.run_validated_full_horizon(base96, parent_witness)
        args.replay_parent.write_text(json.dumps(dict(
            witness_sha256=fingerprints["62"], certificate=replay), indent=2) + "\n")
        return
    if args.compose_parent:
        saved = json.loads(path.read_text())
        replay = json.loads(args.compose_parent.read_text())
        if (any(saved[key] != report[key] for key in
                ("package_zip_sha256", "parent_results_sha256", "observation_values",
                 "proposal_gap"))
                or any(old[side] != new[side] for old, new in
                       zip(saved["events"], events, strict=True) for side in ("time", "pre", "post"))
                or replay["witness_sha256"] != fingerprints["62"]
                or saved["witness_sha256_by_rank"] != fingerprints):
            raise nv.ProofFailure("Saved validations do not match the current witness replay")
        saved["events"] = events
        compose(saved, replay["certificate"], model)
        report = saved
    elif args.validate and opens:
        with ProcessPoolExecutor(max_workers=2) as workers:
            checks = list(workers.map(nv.run_validated_full_horizon, (chart62, chart60), witnesses))
        radii = [{k: fraction(check["public_total"][k]) for k in PUBLIC} for check in checks]
        numerical = {k: radii[0][k] + radii[1][k] for k in PUBLIC}
        reduction = {k: gap[k] + numerical[k] for k in PUBLIC}
        triangle = {k: prior_budget[k] + radii[0][k] + reduction[k] for k in PUBLIC}
        kl = kl_bound(events, numerical, model)
        passed = (all(c["status"] == "CERTIFIED_FINITE_MODEL" for c in checks)
                  and all(v <= TOL for v in triangle.values()) and kl <= KL_TOL)
        report.update(
            status="RANK_PAIR_VALIDATED" if passed else "REFUSED_BOUND_EXCEEDS_TOLERANCE",
            witness_validation_by_rank=dict(zip(("62", "60"), checks)),
            exact_model_reduction_62_to_60={k: nv.record(v) for k, v in reduction.items()},
            triangle_exact_models={k: nv.record(v) for k,v in triangle.items()},
            conditional_kl_62_to_60=nv.record(kl),
        )
        if nv.sha256_file(parent_path) != parent_sha:
            raise nv.ProofFailure("Parent certificate changed during validation")
    else:
        report["status"] = "FORECAST_GATE_OPEN" if opens else "FORECAST_GATE_REFUSED"
    if args.validate or args.compose_parent or not path.exists():
        path.write_text(json.dumps(report, indent=2) + "\n")
    print(report["status"], flush=True)


if __name__ == "__main__":
    main()
