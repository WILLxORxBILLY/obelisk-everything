"""Spectral-norm validated certificate for composed even-ambient 62 -> 60.

Same fixed native Obelisk configuration. Does not modify packaged Case 1 / Case 3
code or witnesses.

Composition:
  |O_96 - O_60| ≤ |O_96 - O_62| + |O_62 - O_60|
  First term: prior Frobenius CERTIFIED_FINITE_MODEL (results.json).
  Second term: this spectral-norm validated run on the reflection-even chart.

Spectral mode uses:
  - beta_spectral = (σ_max(Bc) + δR) / √(1-ε) via exact 2×2 λ_max(Bc Bc^T)
  - omitted prior spectral ≤ d + ||F_res||_F^2
  - write dual ||Q||_* = 1 (exact native Q = (1/4) S structure)
  - AI Frobenius residuals as valid overestimates of spectral residual sources
  - spectral boundary forcing ||Bc P||_2 via 2×2 λ_max((Bc P)(Bc P)^T)
  - observation jump: sharper μ = 1/max(τ, s_r-h²e) and directional
    ||H^T Sr^{-1} ν|| + frozen S-vs-Sr remainder (replaces μ h ||ν||)
"""
from __future__ import annotations

import json
import math
import subprocess
import sys
import time
from pathlib import Path

import numpy as np

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))

import run_native_verification as nv
from run_sharper_reduction import attach_basis, build_even_mode_drop, diagnostic_trajectory_errors


def build_composed_62_to_60():
    mem = nv.build_native_system()
    base96 = nv.extract_native_finite_model(mem)
    W62, J62, V62 = base96["W_full"], base96["J_r"], base96["V_r"]
    m60_96 = build_even_mode_drop(base96, [10])
    model62 = dict(base96)
    model62.update({
        "N": 62,
        "dim": 31,
        "ambient_even_coordinates": True,
        "J_full": J62,
        "V_full": V62,
        "mean0": W62.T @ base96["mean0"],
        "F0": W62.T @ base96["F0"],
        "diag0": np.full(62, nv.D0_PRIOR),
        "F0_port": base96["F0_port"],
        "mc_init": base96["mc_init"],
    })
    W = W62.T @ m60_96["W_full"]
    W[:, :8] = V62
    rem = W[:, 8:] - V62 @ (V62.T @ W[:, 8:])
    rem, _ = np.linalg.qr(rem)
    W = np.hstack([V62, rem])
    model = attach_basis(model62, W, r_c=30, r=60)
    model["ambient_even_coordinates"] = True
    model["comparison_norm"] = "spectral"
    model["B_native"] = model["V_full"] @ model["B"]
    model["D_native"] = model["V_full"] @ model["D"] @ model["V_full"].T
    model["H_obs_native"] = model["C_obs"] @ model["V_full"].T
    model["T_real"] = model["V_full"] @ model["S"] @ model["V_full"].T
    model["dropped_even_energy_indices"] = [10]
    model["dropped_abs_H"] = m60_96["dropped_abs_H"]
    return mem, base96, model


def main():
    t0 = time.perf_counter()
    zip_sha = nv.sha256_file(nv.PKG_ZIP)
    if zip_sha != nv.EXPECTED_PKG_ZIP_SHA256:
        raise RuntimeError("Package zip SHA-256 mismatch")
    commit = subprocess.check_output(["git", "rev-parse", "HEAD"], cwd=nv.REPO_ROOT, text=True).strip()
    print(f"Obelisk commit: {commit}", flush=True)

    mem, base96, model = build_composed_62_to_60()
    print(
        f"Composed even-ambient spectral: N={model['N']} -> r={model['r']}, "
        f"drop |H|={model['dropped_abs_H']}",
        flush=True,
    )

    wit, _ = nv.generate_proposal_and_diagnostic_full(model)
    diag = diagnostic_trajectory_errors(model, wit["event_y"])
    print(f"Diagnostic true errors: {diag}", flush=True)

    # Geometry peek
    geo, exact_geo = nv.validate_exact_geometry(model, wit["m"][0], wit["P"][0])
    g = exact_geo["bounds"]
    print(
        f"beta_F={float(g['beta_frobenius_upper']):.6e} beta_2={float(g['beta_spectral_upper']):.6e} "
        f"omit_F={float(g['initial_covariance_omitted']):.6e} omit_2={float(g['initial_covariance_omitted_spectral']):.6e} "
        f"Q_F={float(g['Q_frobenius_upper']):.6e} Q_*={float(g['Q_nuclear_upper']):.6e}",
        flush=True,
    )

    print("Running spectral validated full-horizon checker...", flush=True)
    cert = nv.run_validated_full_horizon(model, wit)
    print(f"STATUS: {cert['status']} ({cert['comparison_norm']}) in {cert['elapsed_seconds']:.2f}s", flush=True)
    print("public", {k: cert["public_total"][k]["upper"] for k in cert["public_total"]}, flush=True)
    print("KL", cert["conditional_KL_sum"]["upper"], flush=True)

    prior62 = json.loads((HERE / "results.json").read_text())["validated_certificate_N96_to_r62"]
    e96_62 = {k: prior62["public_total"][k]["upper"] for k in prior62["public_total"]}
    e62_60 = {k: cert["public_total"][k]["upper"] for k in cert["public_total"]}
    triangle = {k: e96_62[k] + e62_60[k] for k in e96_62}

    report = {
        "task": "spectral_composed_62_to_60",
        "repo_commit": commit,
        "package_zip_sha256": zip_sha,
        "comparison_norm": "spectral",
        "reduction": "even ambient 62 -> 60 by dropping energy mode |H|≈3.5277",
        "geometry": {
            "beta_frobenius_upper": geo["quantities"]["beta_frobenius_upper"],
            "beta_spectral_upper": geo["quantities"]["beta_spectral_upper"],
            "initial_covariance_omitted": geo["quantities"]["initial_covariance_omitted"],
            "initial_covariance_omitted_spectral": geo["quantities"]["initial_covariance_omitted_spectral"],
            "Q_frobenius_upper": geo["quantities"]["Q_frobenius_upper"],
            "Q_nuclear_upper": geo["quantities"]["Q_nuclear_upper"],
        },
        "diagnostic_true_errors": diag,
        "validated_certificate_62_to_60_spectral": cert,
        "triangle_with_prior_96_to_62": {
            "argument": (
                "|O_96(t) - O_60(t)| ≤ |O_96(t) - O_62(t)| + |O_62(t) - O_60(t)| "
                "for port/write/memory observables (odd sector invisible). "
                "First summand from prior Frobenius CERTIFIED_FINITE_MODEL; "
                "second from this spectral run. Combined only if both certify."
            ),
            "E_96_to_62_frobenius": e96_62,
            "E_62_to_60_spectral": e62_60,
            "triangle_sum": triangle,
            "both_certified": (
                prior62["status"] == "CERTIFIED_FINITE_MODEL"
                and cert["status"] == "CERTIFIED_FINITE_MODEL"
            ),
            "combined_continuum": "NOT claimed — resolved-space error still separate",
        },
        "elapsed_seconds": time.perf_counter() - t0,
    }
    out = HERE / "spectral_62_to_60_results.json"
    out.write_text(json.dumps(report, indent=2) + "\n", encoding="utf-8")
    print(f"Wrote {out} ({out.stat().st_size} bytes)", flush=True)
    if cert["status"] != "CERTIFIED_FINITE_MODEL":
        raise SystemExit(cert["status"])


if __name__ == "__main__":
    main()
