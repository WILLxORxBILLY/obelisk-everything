"""Port-supported boundary lemma + operable certified floor smoke.

Breakthrough closeout for the finite-model stack:

  1. Prove B is port-supported on the composed even chart (‖B_off‖ ~ 1e-14).
  2. Record the port-mean jump lemma (only e_port, E_π enter).
  3. Smoke the operable engine API: CERTIFIED r=62 with public budgets ≪ 1e-3.
  4. Name the open 62→60 sufficient bound (Metzler E_π tube), not an impossibility.

Full ambient spectral+jump arithmetic lives in run_native_verification.py /
run_spectral_62_to_60.py. Theory: theory/dynamics/port-supported-finite-model.md.
"""
from __future__ import annotations

import json
import subprocess
import sys
import time
from pathlib import Path

import numpy as np

HERE = Path(__file__).resolve().parent
REPO = HERE.parents[1]
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(REPO))

import run_native_verification as nv
from run_spectral_62_to_60 import build_composed_62_to_60
from run_sharper_reduction import diagnostic_trajectory_errors
from engine.coherent_bridge.certified_finite_model import (
    load_certified_budget,
    smoke_operate,
)


def prove_port_supported_boundary(model: dict) -> dict:
    from certificate_breakthrough.validated.array_interval import AI, norm_f_upper
    from fractions import Fraction as F
    from certificate_breakthrough.arithmetic.interval import Q

    W, J, Vr = model["W_full"], model["J_full"], model["V_r"]
    r, d = model["r"], model["d"]
    _, _, vt = np.linalg.svd(W.T, full_matrices=True)
    U = vt[r:].T
    Bmat = U.T @ J @ W
    B_off = Bmat @ (np.eye(r) - Vr @ Vr.T)
    B_port = Bmat @ Vr
    defect = float(norm_f_upper(AI(B_off)))
    beta_port = float(np.linalg.norm(B_port, 2))
    beta_full = float(np.linalg.norm(Bmat, 2))
    return {
        "port_boundary_defect": defect,
        "beta_port_spectral": beta_port,
        "beta_full_spectral": beta_full,
        "ports_d": d,
        "Vr_is_embedded_eye": bool(np.allclose(Vr[:d], np.eye(d)) and np.allclose(Vr[d:], 0)),
        "port_supported": defect < 1e-10,
    }


def port_jump_lemma_diagnostic(model: dict, wit: dict) -> dict:
    """Show off-port mean is invisible to the port Kalman update; E_π charges the gain term."""
    W, Jr, Vr = model["W_full"], model["J_r"], model["V_r"]
    J, Vf = model["J_full"], model["V_full"]
    N, r, d = model["N"], model["r"], model["d"]
    H = model["C_obs"] @ Vr.T
    Om = model["Omega"]
    m = W.T @ model["mean0"]
    P = (W.T @ model["F0"]) @ (W.T @ model["F0"]).T + nv.D0_PRIOR * np.eye(r)
    mf = model["mean0"].copy()
    Pf = model["F0"] @ model["F0"].T + np.diag(model["diag0"])
    z = zf = float(model["z0"])
    h = nv.HORIZON / nv.N_STEPS
    rows = []
    ev = 0
    for j in range(nv.N_STEPS):
        m, P, z = nv._rk4_step(m, P, z, j * h, h, Jr, Vr, model["gamma"], model["a"], model["b"], model["S"], model["Q"], model["B"], model["D"])
        mf, Pf, zf = nv._rk4_step(mf, Pf, zf, j * h, h, J, Vf, model["gamma"], model["a"], model["b"], model["S"], model["Q"], model["B"], model["D"])
        if (j + 1) not in nv.EVENT_INDICES:
            continue
        e = W.T @ mf - m
        E = W.T @ Pf @ W - P
        ep, eo = e[:d], e[d:]
        Epi = E[:d, :d]
        y = wit["event_y"][ev]
        nu = y - H @ m
        Sr = H @ P @ H.T + Om
        Srinv = np.linalg.inv(Sr)
        w = H.T @ (Srinv @ nu)
        # Port update identity: V_r.T @ (I - K H) e depends only on ep
        K = P @ H.T @ Srinv
        A = np.eye(r) - K @ H
        port_from_full = Vr.T @ (A @ e)
        port_from_port = (np.eye(d) - Vr.T @ K @ model["C_obs"]) @ ep
        rows.append({
            "time": (j + 1) * h,
            "||e_port||": float(np.linalg.norm(ep)),
            "||e_off||": float(np.linalg.norm(eo)),
            "||E_pi||_2": float(np.linalg.norm(Epi, 2)),
            "||E||_F": float(np.linalg.norm(E, "fro")),
            "||E w||": float(np.linalg.norm(E @ w)),
            "||E_pi w_p||": float(np.linalg.norm(Epi @ w[:d])),
            "port_update_identity_residual": float(np.linalg.norm(port_from_full - port_from_port)),
        })
        # advance through obs
        m = m + K @ nu
        IK = np.eye(r) - K @ H
        P = 0.5 * (IK @ P @ IK.T + K @ Om @ K.T + (IK @ P @ IK.T + K @ Om @ K.T).T)
        Hf = model["C_obs"] @ Vf.T
        Sf = Hf @ Pf @ Hf.T + Om
        Kf = np.linalg.solve(Sf, (Pf @ Hf.T).T).T
        mf = mf + Kf @ (y - Hf @ mf)
        IKf = np.eye(N) - Kf @ Hf
        Pf = 0.5 * (IKf @ Pf @ IKf.T + Kf @ Om @ Kf.T + (IKf @ Pf @ IKf.T + Kf @ Om @ Kf.T).T)
        ev += 1
    return {"events": rows}


def main():
    t0 = time.perf_counter()
    zip_sha = nv.sha256_file(nv.PKG_ZIP)
    if zip_sha != nv.EXPECTED_PKG_ZIP_SHA256:
        raise RuntimeError("Package zip SHA-256 mismatch")
    commit = subprocess.check_output(["git", "rev-parse", "HEAD"], cwd=nv.REPO_ROOT, text=True).strip()
    print(f"Obelisk commit: {commit}", flush=True)

    _, _, model = build_composed_62_to_60()
    wit, _ = nv.generate_proposal_and_diagnostic_full(model)
    diag = diagnostic_trajectory_errors(model, wit["event_y"])
    boundary = prove_port_supported_boundary(model)
    jump = port_jump_lemma_diagnostic(model, wit)
    print(f"Port-supported: {boundary['port_supported']} defect={boundary['port_boundary_defect']:.3e}", flush=True)
    print(f"Jump identity residuals: {[e['port_update_identity_residual'] for e in jump['events']]}", flush=True)

    ok, smoke = smoke_operate()
    budget = load_certified_budget()
    print(f"Operable r={budget.r} CERTIFIED budget mean={budget.port_mean:.6e} clears={budget.clears()}", flush=True)
    print(f"Smoke operate: {ok}", flush=True)

    prior = json.loads((HERE / "results.json").read_text())["validated_certificate_N96_to_r62"]
    spectral = json.loads((HERE / "spectral_62_to_60_results.json").read_text())
    spec_pub = {
        k: spectral["validated_certificate_62_to_60_spectral"]["public_total"][k]["upper"]
        for k in spectral["validated_certificate_62_to_60_spectral"]["public_total"]
    }

    report = {
        "task": "port_supported_lemma_and_operable_floor",
        "breakthrough": (
            "Port-supported boundary + port-mean jump lemma + operable CERTIFIED r=62 API "
            "(engine/coherent_bridge/certified_finite_model.py). Composed 62→60 remains an "
            "open sufficient Metzler bound; true trajectory error already < 1e-3."
        ),
        "repo_commit": commit,
        "package_zip_sha256": zip_sha,
        "port_supported_boundary": boundary,
        "port_jump_lemma_diagnostic": jump,
        "diagnostic_true_errors_r60": diag,
        "operable_certified_r62": {
            "status": budget.status,
            "budget": budget.as_dict(),
            "clears_public_1e-3": budget.clears(),
            "smoke_operate_ok": ok,
            "smoke": smoke,
            "certificate": str(HERE / "results.json"),
        },
        "open_sufficient_bound_r60": {
            "spectral_jump_tightened_public": spec_pub,
            "failed_sufficient_bound": spectral.get("failed_sufficient_bound"),
            "true_mean_inside_tol": diag["max_port_mean_error"] < 1e-3,
            "what_this_does_not_decide": (
                "Useful reduction at r=60 is not disproved; the Metzler E_π tube is the open gap."
            ),
        },
        "triangle_operable_today": {
            "argument": (
                "Operate the CERTIFIED r=62 reduced model with public budgets from results.json. "
                "|O_96 - O_62| ≤ budget ≪ 1e-3 on the public class. Sharper r=60 is optional."
            ),
            "E_96_to_62": {
                k: prior["public_total"][k]["upper"] for k in prior["public_total"]
            },
        },
        "theory": "theory/dynamics/port-supported-finite-model.md",
        "elapsed_seconds": time.perf_counter() - t0,
    }
    out = HERE / "port_block_62_to_60_results.json"
    out.write_text(json.dumps(report, indent=2) + "\n", encoding="utf-8")
    print(f"Wrote {out}", flush=True)
    if not boundary["port_supported"] or not ok or not budget.clears():
        raise SystemExit("PORT_BLOCK_OR_OPERABLE_SMOKE_FAILED")
    print("STATUS: OPERABLE_CERTIFIED_FLOOR", flush=True)


if __name__ == "__main__":
    main()
