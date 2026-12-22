"""Floating forecast of the signed mean center plus projected jump radii.

Midpoint freezing, zero numerical sources, and floating witness controls are
forecast inputs. This script does not call the validated certificate checker.
"""
from __future__ import annotations

import json
from pathlib import Path

import numpy as np
from scipy.linalg import expm
from scipy.optimize import brentq

import run_native_verification as nv
from run_spectral_62_to_60 import build_composed_62_to_60

HERE = Path(__file__).resolve().parent
PUBLIC_METRICS = ("port_mean", "port_covariance", "write_statistic", "shared_memory")
TOL = 1e-3


def cubic_midpoint(controls, theta):
    weights = np.array([(1-theta)**3, 3*theta*(1-theta)**2,
                        3*theta**2*(1-theta), theta**3])
    return np.tensordot(weights, controls, axes=1)


def affine_step(matrix, source, state, step):
    size = len(state)
    augmented = np.zeros((size + 1, size + 1))
    augmented[:size, :size] = matrix
    augmented[:size, size] = source
    return (expm(step * augmented) @ np.r_[state, 1.0])[:size]


def projected_forecast(model, witness, parent_budget, subdivisions):
    J, Jr, W, V, Vr = (model[k] for k in ("J_full", "J_r", "W_full", "V_full", "V_r"))
    n, r = W.shape
    _, _, vt = np.linalg.svd(W.T, full_matrices=True)
    U = vt[r:].T
    boundary = U.T @ J @ W
    beta = np.linalg.norm(boundary, 2)
    signed_source = J @ W - W @ Jr
    gamma, a, b = (model[k] for k in ("gamma", "a", "b"))
    S, Q = model["S"], model["Q"]
    ambient_memory, retained_memory = V @ S @ V.T, Vr @ S @ Vr.T
    H = model["C_obs"] @ V.T
    noise = np.linalg.eigvalsh(model["Omega"])[0]
    hn = np.linalg.norm(H, 2)
    qnorm = np.linalg.norm(Q, "nuc")

    center = np.zeros(n)
    transport = np.eye(n)
    retained_injection = omitted_injection = 0.0
    # Ambient mean remainder, retained covariance, cross covariance,
    # centered omitted covariance, shared memory.
    radius = np.zeros(5)
    public = np.zeros(4)
    events = []
    conditional_kl = 0.0

    for j, (t0, t1) in enumerate(zip(witness["t"], witness["t"][1:])):
        m, P, z = (witness[k][j] for k in ("mc", "Pc", "zc"))
        qm = max(np.linalg.norm(Q @ Vr.T @ v) for v in m)
        LP = max(np.linalg.norm(retained_memory @ v + v @ retained_memory, 2) for v in P)
        step = (t1 - t0) / subdivisions

        for sub in range(subdivisions):
            start, end = t0 + sub * step, t0 + (sub + 1) * step
            theta = (sub + 0.5) / subdivisions
            z_mid = cubic_midpoint(z, theta)
            m_mid = cubic_midpoint(m, theta)
            port_mid = Vr.T @ m_mid
            P_mid = cubic_midpoint(P, theta)
            q_mid = port_mid @ Q @ port_mid + np.trace(Q @ Vr.T @ P_mid @ Vr)
            kappa = gamma - abs(a * np.tanh(z_mid))
            gain = abs(a) / np.cosh(z_mid)**2
            F = J - gamma * np.eye(n) + a * np.tanh(z_mid) * ambient_memory
            center_start = center
            center = affine_step(F, signed_source @ m_mid, center, step)
            transport = expm(step * F) @ transport
            known_port = np.linalg.norm(V.T @ center)
            projected_past = (retained_injection * np.linalg.norm(V.T @ transport @ W, 2)
                              + omitted_injection * np.linalg.norm(V.T @ transport @ U, 2))
            port_offset = known_port + projected_past
            om_centers = nv.D0_PRIOR * np.exp(-2 * gamma * np.array([start, end]))
            cross_source = max(np.linalg.norm(boundary @ (v - c * np.eye(r)), 2)
                               for v in P for c in om_centers)

            A = np.zeros((5, 5))
            A[0, 0] = -kappa
            A[0, 4] = gain * (
                max(np.linalg.norm(ambient_memory @ (W @ v + c))
                    for v in m for c in (center_start, center))
                + projected_past
            )
            A[1, 1:3] = [-2 * kappa, 2 * beta]
            A[1, 4] = gain * LP
            A[2, 1:4] = [beta, -(kappa + gamma), beta]
            A[3, 2:4] = [2 * beta, -2 * gamma]
            A[4, 0] = gain * (2 * qm + qnorm * (2 * port_offset + radius[0]))
            A[4, 1] = gain * qnorm
            A[4, 4] = 1 - 3 * z_mid**2 - 2 * a * (q_mid - b) * np.tanh(z_mid) / np.cosh(z_mid)**2
            memory_source = gain * (2 * qm + qnorm * port_offset) * port_offset
            radius = affine_step(A, [0, 0, cross_source, 0, memory_source], radius, step)
            pre_mean = port_offset + radius[0]
            public = np.maximum(public, [pre_mean, radius[1],
                (2 * qm + qnorm * pre_mean) * pre_mean + qnorm * radius[1], radius[4]])

        if j + 1 not in nv.EVENT_INDICES:
            continue

        event = len(events)
        Hr = witness["event_H"][event]
        K = witness["event_K"][event]
        A_jump = np.eye(n) - W @ K @ H
        eta = np.linalg.norm(A_jump, 2)
        Sr = Hr @ witness["pre_P"][event] @ Hr.T + model["Omega"]
        sr = np.linalg.eigvalsh(Sr)[0]
        innov = witness["event_y"][event] - Hr @ witness["pre_m"][event]
        innov_norm = np.linalg.norm(innov)
        direction = np.linalg.norm(H.T @ np.linalg.solve(Sr, innov))
        innov_shift = np.linalg.norm(H @ center) + hn * (projected_past + radius[0])

        def inverse_bound(covariance):
            return 1 / max(noise, sr - hn**2 * covariance)

        def retained_gain(covariance):
            inverse = inverse_bound(covariance)
            inverse_defect = inverse * hn**3 * covariance * innov_norm / sr
            return eta * covariance * (direction + inverse_defect + inverse * hn * innov_shift)

        retained_gain_radius = retained_gain(radius[1])
        mu = inverse_bound(radius[1])
        omitted_gain_radius = mu * hn * (innov_norm + innov_shift) * radius[2]
        post_center = np.linalg.norm(V.T @ A_jump @ center)
        post_remainder = np.linalg.norm(V.T @ A_jump, 2) * radius[0]
        post_past = (retained_injection * np.linalg.norm(V.T @ A_jump @ transport @ W, 2)
                     + omitted_injection * np.linalg.norm(V.T @ A_jump @ transport @ U, 2))
        post_base = post_center + post_remainder + post_past
        post_mean = post_base + retained_gain_radius
        scale = 1 + mu * hn**2 * radius[1]
        post_covariance = eta**2 * scale * radius[1]
        kl_covariance_ratio = hn**2 * radius[1] / sr
        conditional_kl += 0.5 * ((hn * pre_mean)**2 / sr
            + kl_covariance_ratio**2 / (1 - kl_covariance_ratio))
        post_qm = np.linalg.norm(Q @ Vr.T @ witness["post_m"][event])
        public = np.maximum(public, [post_mean, post_covariance,
            (2 * post_qm + qnorm * post_mean) * post_mean + qnorm * post_covariance, radius[4]])

        gain_budget = TOL - parent_budget["port_mean"] - post_base
        break_even = None
        if 0 < gain_budget < retained_gain_radius:
            break_even = brentq(lambda cov: retained_gain(cov) - gain_budget, 0, radius[1])
        events.append({
            "time": float(witness["t"][j + 1]),
            "pre_port_mean": float(pre_mean),
            "pre_port_mean_center": float(known_port),
            "pre_port_mean_memory_radius": float(radius[0]),
            "pre_port_mean_projected_first_jump": float(projected_past),
            "pre_retained_covariance_radius": float(radius[1]),
            "pre_cross_covariance_radius": float(radius[2]),
            "post_port_mean": float(post_mean),
            "post_port_mean_center": float(post_center),
            "post_port_mean_memory_radius": float(post_remainder),
            "post_port_mean_projected_first_jump": float(post_past),
            "post_mean_retained_covariance_gain": float(retained_gain_radius),
            "post_mean_omitted_covariance_gain_injection": float(omitted_gain_radius),
            "directional_innovation_factor": float(direction),
            "retained_gain_room_after_parent_budget": float(gain_budget),
            "break_even_second_covariance_radius_with_other_terms_fixed": break_even,
        })
        center = A_jump @ center
        radius[0] *= eta
        radius[1] = post_covariance
        radius[3] += mu * hn**2 * radius[2]**2
        radius[2] *= eta * scale
        retained_injection, omitted_injection = retained_gain_radius, omitted_gain_radius
        transport = np.eye(n)

    forecast = dict(zip(PUBLIC_METRICS, map(float, public)))
    return {
        "subdivisions_per_witness_step": subdivisions,
        "events": events,
        "public_max_over_sampled_nodes": forecast,
        "triangle_by_public_metric": {k: forecast[k] + parent_budget[k] for k in PUBLIC_METRICS},
        "conditional_kl_sum_forecast_62_to_60": float(conditional_kl),
    }


def main():
    sha = nv.sha256_file(nv.PKG_ZIP)
    if sha != nv.EXPECTED_PKG_ZIP_SHA256:
        raise RuntimeError("Package SHA mismatch")
    parent = json.loads((HERE / "results.json").read_text())
    parent_cert = parent["validated_certificate_N96_to_r62"]
    if parent_cert["status"] != "CERTIFIED_FINITE_MODEL":
        raise RuntimeError("Parent certificate is unavailable")
    parent_obs = np.array(parent["diagnostic_full_96D_vs_reduced_62D"]["event_y"])
    parent_budget = {k: parent_cert["public_total"][k]["upper"] for k in PUBLIC_METRICS}
    _, _, model = build_composed_62_to_60()
    witness, diagnostic = nv.generate_proposal_and_diagnostic_full(model, observations=parent_obs)
    if not np.array_equal(parent_obs, witness["event_y"]):
        raise RuntimeError("Forecast and certificate use different observations")
    runs = [projected_forecast(model, witness, parent_budget, subdivisions) for subdivisions in (1, 2)]
    final = runs[-1]
    last = final["events"][-1]
    refused = any(value >= TOL for value in final["triangle_by_public_metric"].values())
    result = {
        "status": "FORECAST_GATE_REFUSED" if refused else "FORECAST_GATE_OPEN",
        "package_zip_sha256": sha,
        "event_y_common_with_parent_certificate": parent_obs.tolist(),
        "forecast_scope": "Floating node forecast with frozen coefficients and zero numerical sources.",
        "parent_public_budget": parent_budget,
        "runs": runs,
        "refusing_term": ({
            "term": "retained covariance times directional innovation in the t=1 post-update mean",
            "gain_charge": last["post_mean_retained_covariance_gain"],
            "room_after_parent_budget": last["retained_gain_room_after_parent_budget"],
        } if refused else None),
        "diagnostic_max_port_mean_62_to_60": diagnostic["max_port_mean_error"],
    }
    output = json.dumps(result, indent=2) + "\n"
    (HERE / "projected_port_mean_forecast_results.json").write_text(output)
    print(output, end="")


if __name__ == "__main__":
    main()
