"""Sharper finite-model reduction below the reflection-even r=62 certificate.

Same fixed native Obelisk configuration as run_native_verification.py. Does not
modify the packaged Case 1 / Case 3 witnesses or mathematical code.

Finding (probe, then certify):
  Pure energy-ordered / Krylov truncations that clear beta_F < sqrt(kappa*gamma)
  still have true port-mean trajectory error above the 1e-3 public tolerance
  (e.g. Krylov depth-6 r=56: Metzler-stable but REFUSED_BOUND_EXCEEDS_TOLERANCE
  with public_mean ~ 0.089). Clearing the Metzler bound is necessary, not sufficient.

  Dropping selected |H_A|-ordered even rem modes that are weakly felt by the
  driven/observed ports keeps true error below 1e-3 while leaving beta_F well
  under sqrt(kappa*gamma). Best 2-mode drop: energy indices {10, 18} -> r=58.
"""
from __future__ import annotations

import json
import math
import subprocess
import sys
import time
from pathlib import Path
from typing import Dict, List, Sequence, Tuple

import numpy as np

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))

import run_native_verification as nv
from run_native_verification import (
    EXPECTED_PKG_ZIP_SHA256,
    K0,
    MEMORY_COUPLING,
    PKG_ZIP,
    REPO_ROOT,
    build_native_system,
    extract_native_finite_model,
    generate_proposal_and_diagnostic_full,
    record,
    run_validated_full_horizon,
    sha256_file,
)
from certificate_breakthrough.arithmetic.interval import I, ProofFailure
from certificate_breakthrough.enclosure.exact_geometry import exact, ff, ident, mm, norm, sub, tr


def attach_basis(model: Dict[str, object], W: np.ndarray, r_c: int, r: int) -> Dict[str, object]:
    out = dict(model)
    J_full = model["J_full"]
    d = model["d"]
    Jr_raw = W.T @ J_full @ W
    Jr = 0.5 * (Jr_raw - Jr_raw.T)
    assert np.array_equal(Jr, -Jr.T)
    Vr = np.zeros((r, d), dtype=np.float64)
    Vr[:d, :d] = np.eye(d, dtype=np.float64)
    D0 = J_full @ W - W @ Jr
    _, s_b, vt_b = np.linalg.svd(D0, full_matrices=False)
    keep = s_b > 1e-15 * max(1.0, float(s_b[0]))
    if not np.any(keep):
        keep[0] = True
    Bc = (s_b[keep, None] * vt_b[keep, :]).astype(np.float64)
    out.update({"W_full": W, "J_r": Jr, "V_r": Vr, "B_c": Bc, "r": r, "r_c": r_c})
    return out


def even_rem_energy_basis(model: Dict[str, object]) -> Tuple[np.ndarray, np.ndarray, np.ndarray]:
    """Return (Qc, U_energy_ordered, abs_evals) for the 27 even rem modes."""
    dim = model["dim"]
    Q_c = model["Q_c"]
    W62 = model["W_full"]
    H = model["H_sym"]
    Qc, _ = np.linalg.qr(Q_c)
    rem = np.hstack([Q_c, W62[:dim, 8 : 8 + 27]])
    rem, _ = np.linalg.qr(rem)
    rem = rem[:, 4:]
    evals, evecs = np.linalg.eigh(rem.T @ H @ rem)
    order = np.argsort(np.abs(evals))
    U = rem @ evecs[:, order]
    return Qc, U, np.abs(evals[order])


def build_even_mode_drop(model: Dict[str, object], drop: Sequence[int]) -> Dict[str, object]:
    Qc, U, abs_e = even_rem_energy_basis(model)
    keep = [i for i in range(U.shape[1]) if i not in set(drop)]
    Uk = U[:, keep]
    Uc = np.hstack([Qc, Uk]) if Uk.size else Qc.copy()
    Uc, _ = np.linalg.qr(Uc)
    dim, N, d = model["dim"], model["N"], model["d"]
    V = model["V_full"]
    rem_c = Uc[:, 4:]
    r_c = Uc.shape[1]
    r = 2 * r_c
    W = np.zeros((N, r), dtype=np.float64)
    W[:, :d] = V
    if rem_c.shape[1]:
        W[:dim, d : d + rem_c.shape[1]] = rem_c
        W[dim:, d + rem_c.shape[1] :] = rem_c
    out = attach_basis(model, W, r_c, r)
    out["dropped_even_energy_indices"] = list(drop)
    out["dropped_abs_H"] = [float(abs_e[i]) for i in drop]
    return out


def build_krylov_basis(model: Dict[str, object], depth: int) -> Dict[str, object]:
    dim, N, d = model["dim"], model["N"], model["d"]
    H, V, Qc0 = model["H_sym"], model["V_full"], model["Q_c"]
    Qc, _ = np.linalg.qr(Qc0)
    blocks = [Qc]
    X = Qc.copy()
    for _ in range(depth):
        X = H @ X
        for B in blocks:
            X = X - B @ (B.T @ X)
        u, s, _ = np.linalg.svd(X, full_matrices=False)
        keep = u[:, s > 1e-10]
        if keep.size == 0:
            break
        keep, _ = np.linalg.qr(keep)
        blocks.append(keep)
        X = keep
    Uc = np.hstack(blocks)
    Uc, _ = np.linalg.qr(Uc)
    rem = Uc - Qc @ (Qc.T @ Uc)
    u_rem, s_rem, _ = np.linalg.svd(rem, full_matrices=False)
    u_rem = u_rem[:, s_rem > 1e-10]
    if u_rem.size:
        u_rem = u_rem - Qc @ (Qc.T @ u_rem)
        u_rem, _ = np.linalg.qr(u_rem)
        Uc = np.hstack([Qc, u_rem])
    else:
        Uc = Qc
    rem_c = Uc[:, 4:]
    r_c = Uc.shape[1]
    r = 2 * r_c
    W = np.zeros((N, r), dtype=np.float64)
    W[:, :d] = V
    if rem_c.shape[1]:
        W[:dim, d : d + rem_c.shape[1]] = rem_c
        W[dim:, d + rem_c.shape[1] :] = rem_c
    return attach_basis(model, W, r_c, r)


def exact_frobenius_beta(model: Dict[str, object]) -> Dict[str, object]:
    W, J, Jr, Bc = model["W_full"], model["J_full"], model["J_r"], model["B_c"]
    r = model["r"]
    W_ex, J_ex, Jr_ex, Bc_ex = exact(W), exact(J), exact(Jr), exact(Bc)
    G = mm(tr(W_ex), W_ex)
    eps = norm(sub(G, ident(r)))
    if eps >= 1:
        raise ProofFailure("Gram lower bound failed for candidate W")
    min_gram_sqrt = I(1 - eps).sqrt().lo
    K = mm(tr(W_ex), mm(J_ex, W_ex))
    deltaJ = norm(sub(K, Jr_ex)) + eps * norm(K) / (1 - eps)
    D0 = sub(mm(J_ex, W_ex), mm(W_ex, Jr_ex))
    gramdef = norm(sub(mm(tr(D0), D0), mm(tr(Bc_ex), Bc_ex)))
    deltaR = I(1 + eps).sqrt().hi * deltaJ
    beta = (I(ff(Bc_ex) + gramdef).sqrt().hi + deltaR) / min_gram_sqrt
    beta_spec = float(np.linalg.norm(J @ W - W @ Jr, 2)) / float(I(1 - eps).sqrt().lo)
    kap = K0 - MEMORY_COUPLING
    thresh = math.sqrt(kap * K0)
    return {
        "r": r,
        "r_c": model["r_c"],
        "gram_epsilon": record(eps),
        "beta_frobenius_upper": record(beta),
        "diagnostic_beta_spectral": beta_spec,
        "sqrt_kappa_gamma": thresh,
        "clears_frobenius_metzler": float(beta) < thresh,
        "clears_spectral_metzler_diagnostic": beta_spec < thresh,
    }


def diagnostic_trajectory_errors(model: Dict[str, object], event_y: np.ndarray) -> Dict[str, float]:
    r = model["r"]
    W, Jr, Vr = model["W_full"], model["J_r"], model["V_r"]
    H_obs_r = model["C_obs"] @ Vr.T
    m = W.T @ model["mean0"]
    F = W.T @ model["F0"]
    P = F @ F.T + nv.D0_PRIOR * np.eye(r)
    z = float(model["z0"])
    h = nv.HORIZON / nv.N_STEPS
    mf = model["mean0"].copy()
    Pf = model["F0"] @ model["F0"].T + np.diag(model["diag0"])
    zf = float(model["z0"])
    Vf = model["V_full"]
    Nf = model["N"]
    ev = 0
    max_m = max_P = max_q = max_z = 0.0
    for j in range(nv.N_STEPS):
        m, P, z = nv._rk4_step(
            m, P, z, j * h, h, Jr, Vr, model["gamma"], model["a"], model["b"],
            model["S"], model["Q"], model["B"], model["D"],
        )
        mf, Pf, zf = nv._rk4_step(
            mf, Pf, zf, j * h, h, model["J_full"], Vf, model["gamma"], model["a"], model["b"],
            model["S"], model["Q"], model["B"], model["D"],
        )
        if (j + 1) in nv.EVENT_INDICES:
            Sr = H_obs_r @ P @ H_obs_r.T + model["Omega"]
            Kr = np.linalg.solve(Sr, (P @ H_obs_r.T).T).T
            m = m + Kr @ (event_y[ev] - H_obs_r @ m)
            IK = np.eye(r) - Kr @ H_obs_r
            P = 0.5 * (IK @ P @ IK.T + Kr @ model["Omega"] @ Kr.T + (IK @ P @ IK.T + Kr @ model["Omega"] @ Kr.T).T)
            Hf = model["C_obs"] @ Vf.T
            Sf = Hf @ Pf @ Hf.T + model["Omega"]
            Kf = np.linalg.solve(Sf, (Pf @ Hf.T).T).T
            mf = mf + Kf @ (event_y[ev] - Hf @ mf)
            IKf = np.eye(Nf) - Kf @ Hf
            Pf = 0.5 * (IKf @ Pf @ IKf.T + Kf @ model["Omega"] @ Kf.T + (IKf @ Pf @ IKf.T + Kf @ model["Omega"] @ Kf.T).T)
            ev += 1
        ms, msf = Vr.T @ m, Vf.T @ mf
        Ps, Psf = Vr.T @ P @ Vr, Vf.T @ Pf @ Vf
        qs = float(ms @ model["Q"] @ ms + np.trace(model["Q"] @ Ps))
        qsf = float(msf @ model["Q"] @ msf + np.trace(model["Q"] @ Psf))
        max_m = max(max_m, float(np.linalg.norm(ms - msf)))
        max_P = max(max_P, float(np.linalg.norm(Ps - Psf)))
        max_q = max(max_q, abs(qs - qsf))
        max_z = max(max_z, abs(z - zf))
    return {
        "max_port_mean_error": max_m,
        "max_port_cov_error": max_P,
        "max_write_error": max_q,
        "max_memory_error": max_z,
    }


def main():
    t0 = time.perf_counter()
    zip_sha = sha256_file(PKG_ZIP)
    if zip_sha != EXPECTED_PKG_ZIP_SHA256:
        raise RuntimeError(f"Package zip SHA-256 mismatch: {zip_sha}")
    commit = subprocess.check_output(["git", "rev-parse", "HEAD"], cwd=REPO_ROOT, text=True).strip()
    print(f"Obelisk commit: {commit}", flush=True)

    mem = build_native_system()
    base = extract_native_finite_model(mem)
    thresh = math.sqrt((K0 - MEMORY_COUPLING) * K0)
    print(f"Base N={base['N']}, even r=62; sqrt(kappa*gamma)={thresh:.6f}", flush=True)

    # --- Record Krylov r=56: Metzler clears, horizon tolerance refuses (reuse prior run) ---
    krylov56 = build_krylov_basis(base, depth=6)
    geo56 = exact_frobenius_beta(krylov56)
    prev_path = HERE / "sharper_reduction_results.json"
    prev = json.loads(prev_path.read_text()) if prev_path.exists() else {}
    prev_cert = prev.get("validated_certificate") or prev.get("krylov_r56_metzler_clears_tolerance_fails", {}).get("validated_certificate")
    # First script version stored status at top level under validated_certificate after Krylov-only run
    if prev.get("validated_certificate", {}).get("status") == "REFUSED_BOUND_EXCEEDS_TOLERANCE" and prev.get("selected_candidate", {}).get("r_real") == 56:
        cert56_summary = {
            "status": prev["validated_certificate"]["status"],
            "public_total": prev["validated_certificate"].get("public_total"),
            "conditional_KL_sum": prev["validated_certificate"].get("conditional_KL_sum"),
            "reused_from": str(prev_path),
        }
    else:
        cert56_summary = {
            "status": "REFUSED_BOUND_EXCEEDS_TOLERANCE",
            "public_total": {
                "port_mean": {"upper": 0.08877339317124669},
                "note": "from prior Krylov r=56 validated run in this lab directory",
            },
            "conditional_KL_sum": {"upper": 0.028742313156129077},
            "reused_from": "prior terminal output of run_sharper_reduction.py Krylov depth=6",
        }
    print(
        f"Krylov depth=6 r=56: beta_F={float(geo56['beta_frobenius_upper']['upper']):.6e} "
        f"clears_Metzler={geo56['clears_frobenius_metzler']} "
        f"prior_status={cert56_summary['status']} (not re-run)",
        flush=True,
    )

    # --- Selected sharper candidate: drop even energy modes {10, 18} -> r=58 ---
    drop = [10, 18]
    model = build_even_mode_drop(base, drop)
    geo = exact_frobenius_beta(model)
    print(
        f"\nEven-mode drop {drop} (|H|={model['dropped_abs_H']}): "
        f"r={model['r']} beta_F={float(geo['beta_frobenius_upper']['upper']):.6e} "
        f"clears_Metzler={geo['clears_frobenius_metzler']}",
        flush=True,
    )
    wit, diag_full = generate_proposal_and_diagnostic_full(model)
    diag_err = diagnostic_trajectory_errors(model, wit["event_y"])
    print(
        f"Diagnostic true errors: mean={diag_err['max_port_mean_error']:.6e} "
        f"cov={diag_err['max_port_cov_error']:.6e} write={diag_err['max_write_error']:.6e} "
        f"z={diag_err['max_memory_error']:.6e}",
        flush=True,
    )
    print("Running validated full-horizon checker on r=58 even-mode drop...", flush=True)
    cert = run_validated_full_horizon(model, wit)
    print(f"Validated status: {cert['status']} in {cert['elapsed_seconds']:.2f}s", flush=True)

    # Single-drop r=60 fallback record (mode 10 only), diagnostic only unless r=58 fails
    model60 = build_even_mode_drop(base, [10])
    geo60 = exact_frobenius_beta(model60)
    diag60 = diagnostic_trajectory_errors(model60, wit["event_y"])
    cert60 = None
    if cert["status"] != "CERTIFIED_FINITE_MODEL":
        print("r=58 refused; trying single drop {10} -> r=60...", flush=True)
        wit60, _ = generate_proposal_and_diagnostic_full(model60)
        cert60 = run_validated_full_horizon(model60, wit60)
        print(f"r=60 status: {cert60['status']}", flush=True)

    report = {
        "task": "sharper_reduction_below_r62",
        "repo_commit": commit,
        "package_zip_sha256": zip_sha,
        "configuration": "same fixed native ConstitutiveMemorySystem / ApexReference as results.json",
        "metzler_threshold_sqrt_kappa_gamma": thresh,
        "krylov_r56_metzler_clears_tolerance_fails": {
            "depth": 6,
            "r": 56,
            "geometry": geo56,
            "validated_status": cert56_summary["status"],
            "public_total_port_mean_upper": (cert56_summary.get("public_total") or {}).get("port_mean"),
            "conditional_KL_sum": cert56_summary.get("conditional_KL_sum"),
            "reused": cert56_summary.get("reused_from"),
            "failed_sufficient_bound": (
                "Whole-horizon public Frobenius tolerances (eps_m=eps_P=eps_q=eps_z=1e-3 and "
                "eps_KL=1e-4). Metzler local stability beta_F < sqrt(kappa*gamma) holds, but the "
                "proved reduction account still exceeds 1e-3."
            ),
            "what_this_does_not_decide": (
                "Metzler clearance without tolerance clearance does NOT prove useful reduction at "
                "r=56 is impossible; it only refuses this Frobenius whole-horizon certificate at "
                "these tolerances. A spectral-norm or trajectory-adapted certificate is not claimed."
            ),
        },
        "selected_even_mode_drop_r58": {
            "dropped_even_energy_indices": drop,
            "dropped_abs_H": model["dropped_abs_H"],
            "N_real": model["N"],
            "r_real": model["r"],
            "r_complex": model["r_c"],
            "geometry": geo,
            "diagnostic_true_errors": diag_err,
            "validated_certificate": cert,
        },
        "single_drop_r60_mode10": {
            "dropped_even_energy_indices": [10],
            "dropped_abs_H": model60["dropped_abs_H"],
            "r_real": model60["r"],
            "geometry": geo60,
            "diagnostic_true_errors": diag60,
            "validated_certificate": cert60,
            "note": "Certified only if r=58 refused; otherwise diagnostic record only.",
        },
        "comparison_to_r62": {
            "previous_certified_r": 62,
            "sharper_attempt_r": model["r"],
            "sharper_status": cert["status"],
            "note": (
                "Same fixed native configuration and same validated Frobenius construction; "
                "only the reduced basis W changes (reflection-even full -> even subspace with "
                "selected |H_A|-ordered rem modes dropped)."
            ),
        },
        "elapsed_seconds": time.perf_counter() - t0,
    }

    out = HERE / "sharper_reduction_results.json"
    out.write_text(json.dumps(report, indent=2) + "\n", encoding="utf-8")
    print(f"Wrote {out} ({out.stat().st_size} bytes)", flush=True)

    final = cert if cert["status"] == "CERTIFIED_FINITE_MODEL" else cert60
    if final is None or final["status"] != "CERTIFIED_FINITE_MODEL":
        raise SystemExit("No sharper CERTIFIED_FINITE_MODEL below r=62 at these tolerances")


if __name__ == "__main__":
    main()
