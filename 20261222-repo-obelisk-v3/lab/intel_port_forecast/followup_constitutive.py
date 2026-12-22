"""Same-data follow-up on intel_port_forecast with upgraded Obelisk (ConstitutiveCoherentMixture + learned multiscale bulk).

Uses the exact sealed grid.npz, splits (Days 0-1 train, Day 2 continued val, Day 3 held-out test),
standardization, MAXITER=200 budget, and scoring definitions from lab/intel_port_forecast/run.py,
without modifying sealed files or rerunning the saved baselines in results.json.
"""
from __future__ import annotations

import json
import math
import time
from pathlib import Path

import numpy as np

from engine.coherent_bridge.obelisk_system import ObeliskSystem
from engine.coherent_bridge.smooth_profiles import SmoothCell
from engine.learned_map.constitutive_trainer import (
    ConstitutivePortTrainer,
    ConstitutiveTrainerConfig,
    multiscale_bulk_cells,
)
from engine.learned_map.port_trainer import FixedNativeFieldBasis, PortStream, project_candidate_cell
from lab.intel_port_forecast import run as sealed_run

HERE = Path(__file__).resolve().parent
PAIRS = ((0, 6), (1, 7), (2, 8))


def initial_port_cells(xy: np.ndarray) -> list[SmoothCell]:
    x_max = float(np.max(np.abs(xy[:, 0])))
    cells = []
    for x, y in xy:
        a = float(np.clip(0.65 + 0.04 * y, 0.40, 0.90))
        b = 0.30
        theta = float(math.pi + 0.85 * math.pi * (x / x_max))
        cells.append(SmoothCell(a=a, b=b, theta=theta))
    return cells


def training_regime_component_means(basis: FixedNativeFieldBasis, init_cells: list[SmoothCell], y_tr: np.ndarray) -> list[np.ndarray]:
    """Build two declared, distinct initial component means from cool vs warm halves of training bins."""
    n = basis.n_cells
    B = np.vstack([project_candidate_cell(basis, c)["b_m"] for c in init_cells])  # (n_ports, n)
    bin_means = np.nanmean(y_tr, axis=1)
    med = float(np.nanmedian(bin_means))
    cool_y = np.nanmean(y_tr[bin_means <= med], axis=0)
    warm_y = np.nanmean(y_tr[bin_means > med], axis=0)
    cool_y = np.nan_to_num(cool_y, nan=0.0)
    warm_y = np.nan_to_num(warm_y, nan=0.0)
    # Least-squares native field projection (ridge-regularized) in quadrature coordinates
    reg = 1e-2 * np.eye(n)
    m_cool_re = math.sqrt(2.0) * np.linalg.solve(B.T @ B + reg, B.T @ cool_y)
    m_warm_re = math.sqrt(2.0) * np.linalg.solve(B.T @ B + reg, B.T @ warm_y)
    return [
        np.concatenate([basis.Pi @ m_cool_re, np.zeros(n, dtype=float)]),
        np.concatenate([basis.Pi @ m_warm_re, np.zeros(n, dtype=float)]),
    ]


def build_trainer_and_theta0(xy: np.ndarray, y_tr: np.ndarray):
    cells0 = multiscale_bulk_cells(
        n_cells=12,
        heights_a=(0.48, 0.72, 0.90),
        departures=(0.20, 0.34, 0.52),
    )
    sys0 = ObeliskSystem(
        axiom="45deg",
        cells=cells0,
        orders=(20, 16, 40),
        roughness_scale="none",
        placement_source="declared",
    )
    basis0 = FixedNativeFieldBasis.from_system(sys0)
    init_cells = initial_port_cells(xy)
    comp_means0 = training_regime_component_means(basis0, init_cells, y_tr)

    cfg = ConstitutiveTrainerConfig(
        pairs=PAIRS,
        port_basis="native",  # pinned: the reported results belong to the native-footprint memory model
        poly_degree=1,
        noise_mode="distributed",
        R_bg=None,  # fixed zero-background reference (not 1-pair stationary_noise centering)
        n_components=2,
        learn_bulk=True,
        learn_calibration=True,
        learn_z0=True,
        kappa_min=0.05,
        obs_var_floor=1e-4,
        min_coverage=0.5,
        validation_start="continue",
        dt_substeps=1,
    )
    trainer = ConstitutivePortTrainer(
        basis=basis0,
        n_ports=y_tr.shape[1],
        config=cfg,
        descriptor_features=xy,
        initial_component_means=comp_means0,
        initial_weights=[0.5, 0.5],
    )

    ev_pi, vec_pi = np.linalg.eigh(basis0.Pi)
    U_act = vec_pi[:, ev_pi > 0.5]
    L_act = U_act.conj().T @ basis0.L_ref @ U_act
    ev_L = np.linalg.eigvalsh(0.5 * (L_act + L_act.conj().T))
    ev_pos = ev_L[ev_L > 1e-8]
    lam_low = float(ev_pos[0]) if ev_pos.size else 1.0
    c1_init = 0.05 / lam_low

    theta_unit = trainer.init_theta(
        init_cells,
        c0=2.0 * math.pi / 24.0,
        c1=c1_init,
        omega=0.0,
        kappa_slack=0.08,
        alpha=0.05,
        z0=-0.8,
        noise_rates=0.05,
        obs_vars=0.1,
    )
    _, _, P0_list, _ = trainer.initial_belief(theta_unit)
    P0 = P0_list[0]
    _, info0 = trainer._forward_trajectory(
        theta_unit,
        PortStream(observations=y_tr[:1], dts=np.array([sealed_run.DT], dtype=float)),
        enforce_coverage=False,
    )
    scales0 = np.ones(trainer.n_ports, dtype=float)
    for e, b_e in enumerate(info0["obs_ports"]):
        h_e = np.concatenate([b_e, np.zeros_like(b_e)]) / math.sqrt(2.0)
        var_e = float(h_e @ P0 @ h_e)
        scales0[e] = math.sqrt(0.9 / max(var_e, 1e-6))

    theta0 = trainer.init_theta(
        init_cells,
        c0=2.0 * math.pi / 24.0,
        c1=c1_init,
        omega=0.0,
        kappa_slack=0.08,
        alpha=0.05,
        z0=-0.8,
        noise_rates=0.05,
        obs_vars=0.1,
        scales=scales0,
    )
    return sys0, trainer, theta0


def main():
    y, xy, mu, sd, motes = sealed_run.load()
    y_tr, y_va, y_te = y[sealed_run.TRAIN], y[sealed_run.VAL], y[sealed_run.TEST]
    stream_tr = PortStream(observations=y_tr, dts=np.full(y_tr.shape[0], sealed_run.DT, dtype=float))
    stream_va = PortStream(observations=y_va, dts=np.full(y_va.shape[0], sealed_run.DT, dtype=float))
    stream_all = PortStream(observations=y, dts=np.full(y.shape[0], sealed_run.DT, dtype=float))

    sys0, trainer, theta0 = build_trainer_and_theta0(xy, y_tr)
    print(f"Starting upgraded ConstitutivePortTrainer fit: n_cells={sys0.n_cells}, K={trainer.n_components}, learn_bulk={trainer.config.learn_bulk}, pairs={PAIRS}, n_params={theta0.size}, maxiter={sealed_run.MAXITER}")
    t0 = time.time()
    fit_res = trainer.fit(stream_tr, theta0, val_stream=stream_va, maxiter=sealed_run.MAXITER)
    fit_seconds = time.time() - t0
    theta_best = fit_res["theta"]

    replay_tr = trainer.verify_against_engine(theta_best, stream_tr)
    t_score0 = time.time()
    _, full_info = trainer._forward_trajectory(theta_best, stream_all, enforce_coverage=True)
    score_seconds = time.time() - t_score0
    replay_full = trainer.verify_against_engine(theta_best, stream_all)

    # Predictive feedback sensitivity at the fitted parameters via implemented derivative path
    _, grad_tr, _ = trainer.nll_and_grad(theta_best, stream_tr, compute_grad=True)
    # Locate alpha and z0 indices in theta (after bulk_u[3*n], obs_loc[(d+1)*3], dyn[c0, u_c1, omega, u_kappa, alpha])
    idx_dyn_start = 3 * sys0.n_cells + (xy.shape[1] + 1) * 3
    idx_alpha = idx_dyn_start + 4
    idx_z0_start = idx_alpha + 1
    d_nll_d_alpha = float(grad_tr[idx_alpha])
    d_nll_d_z0 = grad_tr[idx_z0_start : idx_z0_start + len(PAIRS)].tolist()
    theta_no_alpha = theta_best.copy()
    theta_no_alpha[idx_alpha] = 0.0
    val_nll_alpha_zero = trainer.validation_nll(theta_no_alpha, stream_tr, stream_va)

    # Check passive-equilibrium coupled Jacobian retention at solved fixed points
    retention = trainer.check_retention_equilibria(theta_best)

    # Exact Day 3 scoring matching sealed_run.phase_test (using trainer's own mixture forward pass)
    temp = y * sd + mu
    obs_te = np.isfinite(y_te)
    log_sd = np.log(sd)[None, :] * obs_te
    step_nll_C = full_info["step_nll"][sealed_run.TEST] + log_sd.sum(1)
    m_c = full_info["pred_mean"][sealed_run.TEST] * sd + mu
    s_c = np.sqrt(full_info["pred_var"][sealed_run.TEST]) * sd
    err = np.where(obs_te, m_c - temp[sealed_run.TEST], np.nan)
    z_err = np.where(obs_te, np.abs(err) / s_c, np.nan)
    marg_C = np.where(obs_te, full_info["marg_nll"][sealed_run.TEST] + np.log(sd)[None, :], 0.0)

    sq_bin = np.nan_to_num(err ** 2).sum(1)
    inside_bin = np.nan_to_num(z_err <= 1.959964).sum(1)
    n_bin = obs_te.sum(1)
    N_te = int(obs_te.sum())

    test_nll_C = float(step_nll_C.sum() / N_te)
    test_marg_C = float(marg_C.sum() / N_te)
    test_rmse_C = float(math.sqrt(sq_bin.sum() / N_te))
    test_cov95 = float(inside_bin.sum() / N_te)

    rng = np.random.default_rng(sealed_run.BOOT_SEED)
    def stats_fn(idx):
        n_b = n_bin[idx].sum()
        return [
            float(step_nll_C[idx].sum() / n_b),
            float(math.sqrt(sq_bin[idx].sum() / n_b)),
            float(inside_bin[idx].sum() / n_b),
        ]
    lo, hi = sealed_run.block_bootstrap(stats_fn, y_te.shape[0], rng)

    saved = json.loads((HERE / "results.json").read_text())
    saved_test = saved["test"]
    deltas = {
        f"constitutive_minus_{arm}": {
            "nll_per_obs_C": test_nll_C - float(saved_test[arm]["test_nll_per_obs_C"]),
            "marginal_nll_per_obs_C": test_marg_C - float(saved_test[arm]["test_marginal_nll_per_obs_C"]),
            "rmse_C": test_rmse_C - float(saved_test[arm]["test_rmse_C"]),
            "cov95": test_cov95 - float(saved_test[arm]["test_cov95"]),
        }
        for arm in ("obelisk", "cylinder", "kalman")
    }

    unpacked = fit_res["unpacked"]
    bulk_cells_fit = unpacked["bulk_cells"]
    geom_fit = unpacked["geom"]
    z_trace = full_info["z_trace"]
    w_trace = full_info["w_trace"]
    eff_k = 1.0 / np.sum(w_trace ** 2, axis=1)

    out = {
        "kind": "same_data_followup",
        "note": "Same sealed grid.npz, splits, standardization, MAXITER=200, and Day 3 scoring as results.json; baselines are not rerun.",
        "model": {
            "n_bulk_cells": int(sys0.n_cells),
            "learn_bulk": True,
            "n_components": int(trainer.n_components),
            "initial_weights": trainer.w0.tolist(),
            "pairs": [list(pair) for pair in PAIRS],
            "reference_mode": "fixed_zero_R_bg",
            "initial_covariance_note": "P0 is stationary field covariance conditional on fixed z0 (not claimed stationary for coupled field-memory).",
            "n_params": int(theta0.size),
            "maxiter": sealed_run.MAXITER,
        },
        "dev": {
            "fit_seconds": fit_seconds,
            "nit": int(fit_res["nit"]),
            "selected_iterate": int(fit_res["selected_iterate"]),
            "n_candidates": int(fit_res["n_candidates"]),
            "train_nll": float(fit_res["train_nll"]),
            "train_nll_per_obs": float(fit_res["train_nll"]) / sealed_run.n_obs(y_tr),
            "val_nll": float(fit_res["val_nll"]),
            "val_nll_per_obs": float(fit_res["val_nll"]) / sealed_run.n_obs(y_va),
            "coverage_min": float(np.min(fit_res["coverages"])),
            "train_replay_nll_diff": float(replay_tr["nll_diff"]),
            "train_replay_z_diff": float(replay_tr["z_diff"]),
            "train_replay_w_diff": float(replay_tr["w_diff"]),
        },
        "learned_params": {
            "c0": float(unpacked["c0"]),
            "c1": float(unpacked["c1"]),
            "omega": float(unpacked["omega"]),
            "k0": float(unpacked["k0"]),
            "kappa": float(unpacked["kappa"]),
            "alpha": float(unpacked["alpha"]),
            "z0": unpacked["z0"].tolist(),
            "q": float(unpacked["noise_rates"][0]),
            "obs_var_median": float(np.median(unpacked["obs_vars"])),
        },
        "mechanism_trace": {
            "learned_geometry": {
                "initial_heights_a": [round(c.a, 4) for c in sys0.cells],
                "fitted_heights_a": [round(c.a, 4) for c in bulk_cells_fit],
                "initial_departures": [round(c.departure, 4) for c in sys0.cells],
                "fitted_departures": [round(c.departure, 4) for c in bulk_cells_fit],
                "fitted_wide_span_cells": int(geom_fit["basis"].system.telemetry.wide_span_cells),
                "min_port_coverage": float(np.min(fit_res["coverages"])),
                "rank_G": int(geom_fit["rank"]),
                "cond_G": float(geom_fit["cond_G"]),
            },
            "constitutive_memory": {
                "z_train_end": z_trace[sealed_run.TRAIN.stop - 1].tolist(),
                "z_val_end": z_trace[sealed_run.VAL.stop - 1].tolist(),
                "z_test_end": z_trace[sealed_run.TEST.stop - 1].tolist(),
                "z_min": z_trace.min(axis=0).tolist(),
                "z_max": z_trace.max(axis=0).tolist(),
                "K_diff_frobenius_max": float(np.max(full_info["K_diff_trace"])),
                "K_diff_frobenius_test_end": float(full_info["K_diff_trace"][-1]),
            },
            "mixture_representation": {
                "weights_train_end": w_trace[sealed_run.TRAIN.stop - 1].tolist(),
                "weights_val_end": w_trace[sealed_run.VAL.stop - 1].tolist(),
                "weights_test_end": w_trace[sealed_run.TEST.stop - 1].tolist(),
                "effective_components_train_mean": float(np.mean(eff_k[sealed_run.TRAIN])),
                "effective_components_test_mean": float(np.mean(eff_k[sealed_run.TEST])),
                "max_component_pred_spread_test": float(np.max(full_info["comp_pred_spread"][sealed_run.TEST])),
            },
            "constitutive_writing": {
                "mean_activity_abs_max": float(np.max(np.abs(full_info["coact_mean_trace"]))),
                "covariance_abs_max": float(np.max(np.abs(full_info["coact_cov_trace"]))),
                "reference_term": 0.0,
            },
            "predictive_feedback": {
                "d_train_nll_d_alpha": d_nll_d_alpha,
                "d_train_nll_d_z0": d_nll_d_z0,
                "val_nll_fitted": float(fit_res["val_nll"]),
                "val_nll_with_alpha_zero": float(val_nll_alpha_zero),
            },
        },
        "canon_distinctions": {
            "apex_A": "axiom='45deg' is the declared fixed geometric reference, distinct from temperature port encoding and causal NLL objective.",
            "L2_L3_status": "L2 and L3 remain open mathematical definitions in canon/measurement.md; no dummy definitions or calls were added.",
        },
        "retention_equilibria": retention,
        "test": {
            "n_test_obs": N_te,
            "test_nll_per_obs_C": test_nll_C,
            "test_marginal_nll_per_obs_C": test_marg_C,
            "test_rmse_C": test_rmse_C,
            "test_cov95": test_cov95,
            "ci95_self": {
                "nll_per_obs_C": [float(lo[0]), float(hi[0])],
                "rmse_C": [float(lo[1]), float(hi[1])],
                "cov95": [float(lo[2]), float(hi[2])],
            },
            "score_seconds": score_seconds,
            "replay_parity_full_stream": float(replay_full["nll_diff"]),
            "replay_z_diff_full_stream": float(replay_full["z_diff"]),
            "replay_w_diff_full_stream": float(replay_full["w_diff"]),
            "audit": replay_full["audit"],
        },
        "saved_baselines": saved_test,
        "deltas_vs_saved": deltas,
    }
    (HERE / "followup_results.json").write_text(json.dumps(sealed_run.jsonable(out), indent=2) + "\n")
    np.savez(
        HERE / "followup_checkpoint.npz",
        theta=theta_best,
        initial_means_r=np.stack(trainer.initial_means_r, axis=0),
        initial_weights=trainer.w0,
    )
    print(f"Fit done in {fit_seconds:.1f}s (nit={fit_res['nit']}, sel={fit_res['selected_iterate']}/{fit_res['n_candidates']})")
    print(f"Dev: train={out['dev']['train_nll_per_obs']:.4f}  val={out['dev']['val_nll_per_obs']:.4f}  train_replay_diff={replay_tr['nll_diff']:.2e}")
    print(f"Test: NLL={test_nll_C:.4f}  marg={test_marg_C:.4f}  RMSE={test_rmse_C:.3f} C  cov95={test_cov95:.3f}  replay_diff={replay_full['nll_diff']:.2e}")
    print("Deltas vs saved:", {k: round(v["nll_per_obs_C"], 4) for k, v in deltas.items()})


if __name__ == "__main__":
    main()
