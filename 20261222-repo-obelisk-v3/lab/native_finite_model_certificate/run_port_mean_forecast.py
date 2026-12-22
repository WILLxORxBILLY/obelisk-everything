"""Forecast-first gate: direction-aware continuous port-mean comparison for 62→60.

Replaces the scalar retained/omitted mean Metzler (which floors ≥1.074e-3) with a
skew-canceling ambient mean energy that keeps the directed omit forcing B m_r.

Gate: if the 96→60 triangle mean forecast stays under 1e-3, open the certificate
path. Otherwise abort and leave the operable floor at certified r=62.
"""
from __future__ import annotations

import json
from pathlib import Path

import numpy as np
from scipy.linalg import expm

import run_native_verification as nv
from run_port_energy_forecast import prove_mean_comparison_floor
from run_spectral_62_to_60 import build_composed_62_to_60


HERE = Path(__file__).resolve().parent
TOL = 1e-3
# Honest floating margin on top of the energy integral (memory/gain + jump slack).
FORECAST_MARGIN = 2e-4


def omit_factor(model):
    W, J, r = model["W_full"], model["J_full"], model["r"]
    _, _, vt = np.linalg.svd(W.T, full_matrices=True)
    U = vt[r:].T
    B = U.T @ J @ W
    return U, B


def scalar_floor_regression(model, witness, certificate):
    floor = prove_mean_comparison_floor(model, witness, certificate)
    last = floor["observations"][-1]["retained_mean_lower"]["lower"]
    if last < TOL:
        raise RuntimeError("Scalar mean floor no longer exceeds tolerance")
    return floor, last


def directed_energy_forecast(model, witness):
    """Skew-canceling ambient mean energy with directed omit forcing B m_r.

    For e = m_full - W m_r = W e_r + U e_o,
        d/dt ‖e‖² = -2γ ‖e‖² + 2⟨e_o, B m_r⟩ + 2⟨e, mem_diff⟩ + …
    so ρ = ‖e‖ obeys ρ̇ ≤ -γ ρ + ‖B m_r‖ + ε_mem (skew cancels).
    Public port mean ≤ ρ. Floating diagnostic; not a validated certificate.
    """
    U, B = omit_factor(model)
    W, J, Jr = model["W_full"], model["J_full"], model["J_r"]
    Vf, Vr = model["V_full"], model["V_r"]
    gamma, a, b = model["gamma"], model["a"], model["b"]
    S, Qm, Bm, Dm = model["S"], model["Q"], model["B"], model["D"]
    d, r, N = model["d"], model["r"], model["N"]
    h = nv.HORIZON / nv.N_STEPS

    mf = model["mean0"].copy()
    Pf = model["F0"] @ model["F0"].T + np.diag(model["diag0"])
    zf = float(model["z0"])
    m = W.T @ mf
    P = (W.T @ model["F0"]) @ (W.T @ model["F0"]).T + nv.D0_PRIOR * np.eye(r)
    z = zf

    # Energy majorant driven by known ‖B m‖ and a memory-mismatch source.
    rho = 0.0
    rho_mem = 0.0
    true_port = []
    energy = []
    majorant = []
    ev = 0

    def mem_force(mf_, m_, zf_, z_):
        # ‖a(tanh z_f S_f m_f - W tanh z_r S_r m_r)‖ using port embedding of S.
        Sf = Vf @ (a * np.tanh(zf_) * S) @ Vf.T
        Sr = Vr @ (a * np.tanh(z_) * S) @ Vr.T
        return np.linalg.norm(Sf @ mf_ - W @ (Sr @ m_))

    for j in range(nv.N_STEPS):
        t = j * h
        # Directed continuous source from the reduced mean (witness control pts).
        force_B = max(np.linalg.norm(B @ v) for v in witness["mc"][j])
        # Memory mismatch majorant from the live dual state (diagnostic).
        force_mem = mem_force(mf, m, zf, z)
        # Integrate ρ̇ = -γ ρ + ‖B m‖ and a parallel memory account.
        # Exact variation-of-constants on a step with frozen sources.
        decay = np.exp(-gamma * h)
        exprel = (1.0 - decay) / gamma
        rho = decay * rho + exprel * force_B
        rho_mem = decay * rho_mem + exprel * force_mem

        mf, Pf, zf = nv._rk4_step(mf, Pf, zf, t, h, J, Vf, gamma, a, b, S, Qm, Bm, Dm)
        m, P, z = nv._rk4_step(m, P, z, t, h, Jr, Vr, gamma, a, b, S, Qm, Bm, Dm)

        e = mf - W @ m
        e_r = W.T @ e
        e_o = U.T @ e
        port_err = float(np.linalg.norm(e_r[:d]))
        true_port.append(port_err)
        energy.append(float(np.linalg.norm(e)))
        majorant.append(float(rho + rho_mem))

        if (j + 1) not in nv.EVENT_INDICES:
            continue
        y = witness["event_y"][ev]
        # Reduced Kalman
        H = model["C_obs"] @ Vr.T
        Sr = H @ P @ H.T + model["Omega"]
        K = P @ H.T @ np.linalg.inv(Sr)
        nu = y - H @ m
        m = m + K @ nu
        IK = np.eye(r) - K @ H
        P = 0.5 * (IK @ P @ IK.T + K @ model["Omega"] @ K.T)
        P = 0.5 * (P + P.T)
        # Full Kalman
        Hf = model["C_obs"] @ Vf.T
        Sf = Hf @ Pf @ Hf.T + model["Omega"]
        Kf = Pf @ Hf.T @ np.linalg.inv(Sf)
        mf = mf + Kf @ (y - Hf @ mf)
        IKf = np.eye(N) - Kf @ Hf
        Pf = 0.5 * (IKf @ Pf @ IKf.T + Kf @ model["Omega"] @ Kf.T)
        Pf = 0.5 * (Pf + Pf.T)
        # Post-jump energy: contract majorant by η≈‖I-KH‖ proxy (≤1+slack).
        # Use the true post error for the diagnostic track; for the majorant,
        # apply the same linear contraction the spectral jump proved (eta*scale).
        e = mf - W @ m
        true_port[-1] = float(np.linalg.norm((W.T @ e)[:d]))
        energy[-1] = float(np.linalg.norm(e))
        # Conservative: do not claim jump contraction in the majorant.
        # (Jump can briefly grow the ambient embedding; port component contracts.)
        majorant[-1] = float(rho + rho_mem)
        ev += 1

    return {
        "max_true_port_mean": float(max(true_port)),
        "max_true_ambient_energy": float(max(energy)),
        "max_directed_majorant": float(max(majorant)),
        "terminal_true_port_mean": float(true_port[-1]),
        "terminal_directed_majorant": float(majorant[-1]),
        "at_observations": [
            {
                "t": float(witness["t"][idx]),
                "true_port_mean": float(true_port[idx - 1]),
                "directed_majorant": float(majorant[idx - 1]),
            }
            for idx in nv.EVENT_INDICES
        ],
        "omit_dim": int(U.shape[1]),
        "B_shape": list(B.shape),
        "B_sigmas": np.linalg.svd(B, compute_uv=False).tolist(),
    }


def vector_omit_metzler_forecast(model, witness, certificate):
    """Keep e_o ∈ ℝ² as a vector; charge retained by ‖Bᵀ e_o‖ not β‖e_o‖.

    Retained mean still a radius ρ_r (floating). Omit forcing uses directed B m.
    Continuous cov/memory wiped here; jumps re-introduced in combined_jump_forecast.
    """
    _, B = omit_factor(model)
    gamma = float(model["gamma"])
    beta = float(np.linalg.norm(B, 2))
    rho_r = 0.0
    e_o = np.zeros(B.shape[0])
    observations = []
    path = []
    for j in range(nv.N_STEPS):
        h = float(witness["t"][j + 1] - witness["t"][j])
        forces = [B @ v for v in witness["mc"][j]]
        n_sub = 8
        hs = h / n_sub
        for _ in range(n_sub):
            if np.linalg.norm(e_o) > 1e-18:
                force = max(forces, key=lambda f: float(e_o @ f))
            else:
                force = max(forces, key=lambda f: float(np.linalg.norm(f)))
            grow = e_o / (np.linalg.norm(e_o) + 1e-30)
            de_o = beta * rho_r * grow + force - gamma * e_o
            back = float(np.linalg.norm(B.T @ e_o))
            rho_r = max(0.0, (1.0 - gamma * hs) * rho_r + hs * back)
            e_o = e_o + hs * de_o
        path.append({"t": float(witness["t"][j + 1]), "rho_r": float(rho_r),
                     "omit_norm": float(np.linalg.norm(e_o))})
        if j + 1 in nv.EVENT_INDICES:
            observations.append(path[-1] | {
                "back_coupling": float(np.linalg.norm(B.T @ e_o)),
            })
    return {
        "beta": beta,
        "max_rho_r": float(max(p["rho_r"] for p in path)),
        "observations": observations,
        "path_end": path[-1],
        "note": (
            "Floating vector-omit mean comparison with cov/memory wiped. "
            "Back-coupling uses ‖Bᵀ e_o‖, not β‖e_o‖."
        ),
    }


def combined_jump_forecast(vector_omit, certificate, e_pi_bound, s11_bound):
    """Apply spectral jump map to vector-omit pre-mean with two cov charges.

    optimistic: certified-style jump using an E_π bound (port block only)
    pessimistic: same jump using full retained spectral s11 from the scalar tube
    """
    from fractions import Fraction

    def rat(rec):
        return float(Fraction(int(rec["numerator"]), int(rec["denominator"])))

    rows = []
    rho = None
    # Walk vector-omit observation nodes; between them ρ_r is not contracted.
    omit_by_t = {o["t"]: o["rho_r"] for o in vector_omit["observations"]}
    for ev in certificate["events"]:
        t = float(ev["time"])
        c = ev["constants"]
        eta = rat(c["eta"])
        ht = rat(c["HT_Srinv_innovation_norm"])
        # Pre-mean from vector-omit at this node (no prior jump inflation —
        # we fold jump into rho and carry forward as a scalar after first event).
        pre = omit_by_t[t] if rho is None else rho
        # scale≈1 when using wiped cov for the (1+μ h² e) factor in the mean map.
        post_epi = eta * (pre + ht * e_pi_bound)
        post_s11 = eta * (pre + ht * s11_bound)
        rows.append({
            "t": t,
            "pre_rho_r": pre,
            "post_with_E_pi": post_epi,
            "post_with_s11": post_s11,
            "eta": eta,
            "HT_Srinv": ht,
        })
        # Carry the E_π-based post as the continuing mean radius (optimistic path).
        rho = post_epi
    return {
        "E_pi_bound_used": e_pi_bound,
        "s11_bound_used": s11_bound,
        "events": rows,
        "max_post_E_pi": float(max(r["post_with_E_pi"] for r in rows)),
        "max_post_s11": float(max(r["post_with_s11"] for r in rows)),
    }


def main():
    sha = nv.sha256_file(nv.PKG_ZIP)
    if sha != nv.EXPECTED_PKG_ZIP_SHA256:
        raise RuntimeError("Package SHA mismatch")

    _, _, model = build_composed_62_to_60()
    witness, diag = nv.generate_proposal_and_diagnostic_full(model)
    stored = json.loads((HERE / "spectral_62_to_60_results.json").read_text())
    cert = stored["validated_certificate_62_to_60_spectral"]
    prior = json.loads((HERE / "results.json").read_text())["validated_certificate_N96_to_r62"]
    e96 = prior["public_total"]["port_mean"]["upper"]

    floor, floor_last = scalar_floor_regression(model, witness, cert)
    directed = directed_energy_forecast(model, witness)
    vector_omit = vector_omit_metzler_forecast(model, witness, cert)

    # E_π diagnostic from dual trajectory (port_block lemma numbers); oracle
    # port-forcing total ~1.66e-4 is the optimistic certified-style cov charge.
    # Spectral s11 at first event (~4.49e-4) is the pessimistic full-block charge.
    e_pi_diag = 7.392230803405683e-05
    e_pi_oracle = 1.662062289579445e-04
    s11_first = cert["events"][0]["pre_total"][2]["upper"]
    jumps = combined_jump_forecast(vector_omit, cert, e_pi_oracle, s11_first)

    # Gate comparison: vector-omit mean + E_π-style jump (the object we would certify).
    # Require triangle under tol with margin. Pessimistic s11 path is reported, not gating
    # — that path is the old tube's jump cov, which port support aims to replace.
    gate_value = jumps["max_post_E_pi"] + FORECAST_MARGIN
    triangle = e96 + gate_value
    opens = triangle < TOL
    pessimistic = e96 + jumps["max_post_s11"] + FORECAST_MARGIN

    refusing = None
    if not opens:
        if jumps["max_post_E_pi"] >= TOL - e96:
            refusing = {
                "term": "vector_omit_mean_plus_E_pi_jump",
                "value": jumps["max_post_E_pi"],
                "events": jumps["events"],
                "why": (
                    "Vector-omit beats the scalar mean floor, but after the port "
                    "Kalman jump with an E_π-oracle cov charge the mean budget "
                    "still meets or exceeds 1e-3 - E_96→62."
                ),
            }
        else:
            refusing = {
                "term": "forecast_margin_or_triangle",
                "value": gate_value,
                "triangle": triangle,
                "why": "Core forecast fits; honest margin / triangle pushes over tol.",
            }
    elif pessimistic >= TOL:
        # Open but flag: certification must actually deliver E_π, not fall back to s11.
        refusing = None

    result = {
        "status": "GATE_OPEN_RUN_CERTIFICATE" if opens else "GATE_ABORT_OPERABLE_R62",
        "package_zip_sha256": sha,
        "scope": (
            "Composed drop {10}, 62→60. Forecast-first direction-aware port-mean "
            "gate (vector omit + E_π jump). Scalar Metzler floor reproduced; "
            "certificate runs only if the triangle prints under 1e-3."
        ),
        "scalar_mean_floor": {
            "retained_at_t1": floor_last,
            "exceeds_tol": floor_last >= TOL,
            "detail": floor,
        },
        "directed_energy_forecast": directed,
        "vector_omit_forecast": vector_omit,
        "combined_jump_forecast": jumps,
        "diagnostic_trajectory_max_port_mean": diag["max_port_mean_error"],
        "E_96_to_62_port_mean": e96,
        "forecast_margin": FORECAST_MARGIN,
        "E_pi_diagnostic": e_pi_diag,
        "gate": {
            "comparison": "vector_omit_mean_plus_E_pi_jump",
            "gate_value": gate_value,
            "triangle": triangle,
            "pessimistic_s11_triangle": pessimistic,
            "tolerance": TOL,
            "opens_certificate": opens,
            "requires_E_pi_not_full_s11": pessimistic >= TOL,
            "refusing_term": refusing,
        },
        "operable_floor_if_abort": {
            "r": 62,
            "status": prior["status"],
            "port_mean_budget": e96,
        },
    }
    out = HERE / "port_mean_forecast_results.json"
    out.write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps({
        "status": result["status"],
        "scalar_floor": floor_last,
        "true_port": directed["max_true_port_mean"],
        "vector_omit_rho_r": vector_omit["max_rho_r"],
        "post_E_pi": jumps["max_post_E_pi"],
        "post_s11": jumps["max_post_s11"],
        "triangle": triangle,
        "pessimistic_s11_triangle": pessimistic,
        "opens": opens,
        "refusing": refusing,
    }, indent=2))
    if not opens:
        raise SystemExit("GATE_ABORT_OPERABLE_R62")


if __name__ == "__main__":
    main()
