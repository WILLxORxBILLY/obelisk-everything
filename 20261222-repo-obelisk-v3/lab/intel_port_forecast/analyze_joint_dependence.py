"""Analyze the Day 3 joint-minus-marginal NLL gap of obelisk_constitutive from a saved checkpoint.

Requires a saved checkpoint (followup_checkpoint.npz) — never calls fit().
Decomposes:
  l_joint - sum_j l_j = 0.5 * log det(C_t) + 0.5 * u_t^T (C_t^-1 - I) u_t
and separates:
  - per-bin mixture vs Gaussian joint and marginal max discrepancy,
  - signed residual bias and marginal scale vs cross-sensor correlation,
  - covariance eigenvector residual projections a_t = V_t^T u_t,
  - leave-one-out deletion diagnostics per mote,
  - missingness mask identity vs observation count.
"""
from __future__ import annotations

import json
import math
from pathlib import Path

import numpy as np
from scipy.special import logsumexp

from engine.learned_map.port_trainer import PortStream
from lab.intel_port_forecast import followup_constitutive as fc
from lab.intel_port_forecast import run as sealed_run

HERE = Path(__file__).resolve().parent


def main() -> None:
    ckpt_path = HERE / "followup_checkpoint.npz"
    if not ckpt_path.exists():
        raise SystemExit(
            f"Missing {ckpt_path}; refusing to call fit() to reconstruct a checkpoint."
        )
    ckpt = np.load(ckpt_path)
    theta_best = ckpt["theta"]

    saved_fu = json.loads((HERE / "followup_results.json").read_text())
    y, xy, mu, sd, motes = sealed_run.load()
    y_tr, y_va, y_te = y[sealed_run.TRAIN], y[sealed_run.VAL], y[sealed_run.TEST]
    stream_tr = PortStream(observations=y_tr, dts=np.full(y_tr.shape[0], sealed_run.DT, dtype=float))
    stream_va = PortStream(observations=y_va, dts=np.full(y_va.shape[0], sealed_run.DT, dtype=float))
    stream_all = PortStream(observations=y, dts=np.full(y.shape[0], sealed_run.DT, dtype=float))

    _, trainer, _ = fc.build_trainer_and_theta0(xy, y_tr)
    val_nll_chk = trainer.validation_nll(theta_best, stream_tr, stream_va)
    if abs(float(val_nll_chk) - float(saved_fu["dev"]["val_nll"])) > 1e-8:
        raise SystemExit(
            f"Checkpoint val_nll {val_nll_chk} != saved {saved_fu['dev']['val_nll']}"
        )

    _, full_info = trainer._forward_trajectory(theta_best, stream_all, enforce_coverage=True)
    p = full_info["unpacked"]
    geom = p["geom"]
    basis = geom["basis"]
    n = basis.n_cells
    dim_r = 2 * n
    obs_ports = full_info["obs_ports"]
    H = p["H"]
    D_r = p["D_r"]
    k0, alpha = p["k0"], p["alpha"]
    obs_vars, scales, offsets = p["obs_vars"], p["scales"], p["offsets"]

    log_w, mu_list, P_list, z = trainer.initial_belief(theta_best, unpacked=p)
    H_mat = np.vstack([
        np.concatenate([obs_ports[e], np.zeros(n, dtype=float)]) * (float(scales[e]) / math.sqrt(2.0))
        for e in range(trainer.n_ports)
    ])

    T_all = y.shape[0]
    T_te = y_te.shape[0]
    bin_records = []
    max_joint_mix_vs_gauss = 0.0
    max_marg_mix_vs_gauss = 0.0

    # Per-sensor accumulators across Day 3
    sensor_marg_nll = np.zeros(trainer.n_ports, dtype=float)
    sensor_loo_cond_nll = np.zeros(trainer.n_ports, dtype=float)
    sensor_var_ratio_sum = np.zeros(trainer.n_ports, dtype=float)
    sensor_u_sum = np.zeros(trainer.n_ports, dtype=float)
    sensor_u_sq_sum = np.zeros(trainer.n_ports, dtype=float)
    sensor_cond_z_sq_sum = np.zeros(trainer.n_ports, dtype=float)
    sensor_count = np.zeros(trainer.n_ports, dtype=int)

    # Eigenvector-projected mode accumulators (grouped by smallest, middle, largest eigenvalue quantiles)
    mode_a_sq_over_lam = []
    mode_quad_contrib = []
    mode_lams = []

    U_te = np.full((T_te, trainer.n_ports), np.nan, dtype=float)
    C_pred_sum = np.zeros((trainer.n_ports, trainer.n_ports), dtype=float)
    C_pred_cnt = np.zeros((trainer.n_ports, trainer.n_ports), dtype=int)
    mask_groups: dict[str, list[float]] = {}

    for t in range(T_all):
        dt = float(stream_all.dts[t])
        w_cur = np.exp(log_w)
        c0_val, _, _ = trainer._mixture_coactivity(w_cur, mu_list, P_list, geom)
        f0 = -np.array([z_i ** 3 - z_i for z_i in z]) + (alpha / np.cosh(z) ** 2) * c0_val
        z_pred = z + dt * f0
        z_mid = 0.5 * (z + z_pred)
        K_mid = trainer._K_from_z(z_mid, k0, alpha, geom)
        X_r, Q_d, *_ = trainer._van_loan(K_mid, H, D_r, dt, basis)
        mu_list = [X_r @ mk for mk in mu_list]
        P_list = [0.5 * (X_r @ Pk @ X_r.T + Q_d + (X_r @ Pk @ X_r.T + Q_d).T) for Pk in P_list]
        c1_val, _, _ = trainer._mixture_coactivity(w_cur, mu_list, P_list, geom)
        f1 = -np.array([z_i ** 3 - z_i for z_i in z_pred]) + (alpha / np.cosh(z_pred) ** 2) * c1_val
        z = z + 0.5 * dt * (f0 + f1)

        if t >= sealed_run.TEST.start:
            ti = t - sealed_run.TEST.start
            obs_idx = np.flatnonzero(np.isfinite(y[t]))
            d = int(obs_idx.size)
            mu0, P0_cur = mu_list[0], P_list[0]
            H_o = H_mat[obs_idx]
            mean_o = H_o @ mu0 + offsets[obs_idx]
            Sigma_o = H_o @ P0_cur @ H_o.T + np.diag(obs_vars[obs_idx])
            Sigma_o = 0.5 * (Sigma_o + Sigma_o.T)
            sd_o = np.sqrt(np.diag(Sigma_o))
            C_o = Sigma_o / np.outer(sd_o, sd_o)
            C_o = 0.5 * (C_o + C_o.T)
            u_o = (y[t, obs_idx] - mean_o) / sd_o

            sign, logdet_Sigma = np.linalg.slogdet(Sigma_o)
            assert sign > 0
            _, logdet_C = np.linalg.slogdet(C_o)
            C_inv_u = np.linalg.solve(C_o, u_o)
            gauss_joint = 0.5 * (d * math.log(2.0 * math.pi) + float(logdet_Sigma) + float(u_o @ C_inv_u))
            gauss_marg_vec = 0.5 * (np.log(2.0 * math.pi * (sd_o ** 2)) + u_o ** 2)
            gauss_marg_sum = float(np.sum(gauss_marg_vec))

            mix_joint = float(full_info["step_nll"][t])
            mix_marg_vec = full_info["marg_nll"][t, obs_idx]
            mix_marg_sum = float(np.sum(mix_marg_vec))

            max_joint_mix_vs_gauss = max(max_joint_mix_vs_gauss, abs(mix_joint - gauss_joint))
            max_marg_mix_vs_gauss = max(max_marg_mix_vs_gauss, float(np.max(np.abs(mix_marg_vec - gauss_marg_vec))))

            quad_mismatch = 0.5 * float(u_o @ (C_inv_u - u_o))
            logdet_half = 0.5 * float(logdet_C)

            # Exact eigendecomposition C_t = V_t Lambda_t V_t^T and projections a_t = V_t^T u_t
            eigs_C, vecs_C = np.linalg.eigh(C_o)
            a_t = vecs_C.T @ u_o
            mode_lams.extend(eigs_C.tolist())
            mode_a_sq_over_lam.extend(((a_t ** 2) / eigs_C).tolist())
            mode_quad_contrib.extend((0.5 * ((1.0 / eigs_C) - 1.0) * (a_t ** 2)).tolist())

            # Leave-one-out deletion diagnostics
            C_inv = np.linalg.inv(C_o)
            prec_diag = np.diag(C_inv)
            cond_var_ratio = 1.0 / prec_diag
            cond_z = C_inv_u / np.sqrt(prec_diag)

            for loc_j, e in enumerate(obs_idx):
                marg_j = float(gauss_marg_vec[loc_j])
                cond_var_j = (sd_o[loc_j] ** 2) * float(cond_var_ratio[loc_j])
                cond_j = 0.5 * (math.log(2.0 * math.pi * cond_var_j) + float(cond_z[loc_j] ** 2))
                sensor_marg_nll[e] += marg_j
                sensor_loo_cond_nll[e] += cond_j
                sensor_var_ratio_sum[e] += float(cond_var_ratio[loc_j])
                sensor_u_sum[e] += float(u_o[loc_j])
                sensor_u_sq_sum[e] += float(u_o[loc_j] ** 2)
                sensor_cond_z_sq_sum[e] += float(cond_z[loc_j] ** 2)
                sensor_count[e] += 1
                U_te[ti, e] = float(u_o[loc_j])

            C_pred_sum[np.ix_(obs_idx, obs_idx)] += C_o
            C_pred_cnt[np.ix_(obs_idx, obs_idx)] += 1
            mask_key = ",".join(str(int(motes[e])) for e in obs_idx)
            mask_groups.setdefault(mask_key, []).append((mix_joint - mix_marg_sum) / d)

            bin_records.append({
                "bin": int(t),
                "test_bin": int(ti),
                "n_obs": d,
                "exact_mix_joint_minus_marg": mix_joint - mix_marg_sum,
                "gauss_joint_minus_marg": gauss_joint - gauss_marg_sum,
                "logdet_half": logdet_half,
                "quad_mismatch": quad_mismatch,
                "per_obs_excess": (mix_joint - mix_marg_sum) / d,
                "min_eig_C": float(eigs_C[0]),
                "max_eig_C": float(eigs_C[-1]),
                "max_abs_u": float(np.max(np.abs(u_o))),
                "mean_u_sq": float(np.mean(u_o ** 2)),
            })

        log_w_pre = log_w.copy()
        ell = np.zeros(trainer.n_components, dtype=float)
        bin_scored = 0
        for e in range(trainer.n_ports):
            y_obs = float(y[t, e])
            if not math.isfinite(y_obs):
                continue
            bin_scored += 1
            h = H_mat[e]
            s_noise = float(obs_vars[e])
            for k in range(trainer.n_components):
                mu_in, P_in = mu_list[k], P_list[k]
                nu = y_obs - (float(offsets[e]) + float(h @ mu_in))
                s_val = float(h @ P_in @ h) + s_noise
                ell[k] += -0.5 * (math.log(2.0 * math.pi * s_val) + (nu * nu) / s_val)
                K_gain = (P_in @ h) / s_val
                mu_list[k] = mu_in + K_gain * nu
                I_K = np.eye(dim_r) - np.outer(K_gain, h)
                P_new = I_K @ P_in @ I_K.T + s_noise * np.outer(K_gain, K_gain)
                P_list[k] = 0.5 * (P_new + P_new.T)
        if bin_scored > 0:
            log_num = log_w_pre + ell
            log_w = log_num - float(logsumexp(log_num))

    N_te = int(np.sum(sensor_count))
    tot_mix_diff = sum(r["exact_mix_joint_minus_marg"] for r in bin_records)
    tot_gauss_diff = sum(r["gauss_joint_minus_marg"] for r in bin_records)
    tot_logdet = sum(r["logdet_half"] for r in bin_records)
    tot_quad = sum(r["quad_mismatch"] for r in bin_records)

    sorted_bins = sorted(bin_records, key=lambda r: r["exact_mix_joint_minus_marg"], reverse=True)
    n_obs_arr = np.array([r["n_obs"] for r in bin_records], dtype=float)
    per_obs_arr = np.array([r["per_obs_excess"] for r in bin_records], dtype=float)

    # Mode-wise eigenvector projection summary (low/mid/high lambda thirds)
    lams_arr = np.array(mode_lams)
    a2l_arr = np.array(mode_a_sq_over_lam)
    qmc_arr = np.array(mode_quad_contrib)
    order_lam = np.argsort(lams_arr)
    t1, t2 = len(order_lam) // 3, (2 * len(order_lam)) // 3
    narrow_idx, mid_idx, wide_idx = order_lam[:t1], order_lam[t1:t2], order_lam[t2:]

    # Sensor-by-sensor bias/scale vs LOO deletion diagnostics
    sensor_rows = []
    for e in range(trainer.n_ports):
        cnt = int(sensor_count[e])
        if cnt == 0:
            continue
        mean_u = float(sensor_u_sum[e] / cnt)
        mean_u_sq = float(sensor_u_sq_sum[e] / cnt)
        var_u = max(0.0, mean_u_sq - mean_u ** 2)
        sensor_rows.append({
            "mote_idx": int(e),
            "mote_id": int(motes[e]),
            "n_obs": cnt,
            "marg_nll_per_obs": float(sensor_marg_nll[e] / cnt),
            "loo_cond_nll_per_obs": float(sensor_loo_cond_nll[e] / cnt),
            "loo_deletion_delta": float((sensor_loo_cond_nll[e] - sensor_marg_nll[e]) / cnt),
            "mean_cond_var_ratio": float(sensor_var_ratio_sum[e] / cnt),
            "mean_signed_u_bias": mean_u,
            "centered_u_var": var_u,
            "mean_marg_u_sq": mean_u_sq,
            "mean_loo_cond_z_sq": float(sensor_cond_z_sq_sum[e] / cnt),
        })
    sensor_rows_sorted = sorted(sensor_rows, key=lambda r: r["loo_deletion_delta"], reverse=True)

    C_pred_mean = np.divide(C_pred_sum, np.maximum(C_pred_cnt, 1))
    emp_corr_pairs, pred_corr_pairs = [], []
    for i in range(trainer.n_ports):
        for j in range(i + 1, trainer.n_ports):
            both = np.isfinite(U_te[:, i]) & np.isfinite(U_te[:, j])
            if np.sum(both) >= 20:
                ec = float(np.corrcoef(U_te[both, i], U_te[both, j])[0, 1])
                if math.isfinite(ec):
                    emp_corr_pairs.append(ec)
                    pred_corr_pairs.append(float(C_pred_mean[i, j]))
    emp_corr_arr = np.array(emp_corr_pairs)
    pred_corr_arr = np.array(pred_corr_pairs)

    # Marginal scale-vs-correlation separation (in-sample Day 3 descriptive rescaling, C_t untouched)
    per_sensor_rms = np.sqrt(np.maximum(sensor_u_sq_sum / np.maximum(sensor_count, 1), 1e-12))
    global_rms = math.sqrt(float(np.sum(sensor_u_sq_sum)) / N_te)
    # Recompute 0.5 * logdet(C) + 0.5 * u_scaled^T (C^-1 - I) u_scaled using U_te and stored C_t?
    # Note: we can accumulate quad_global and quad_per_sensor directly in the loop in future runs;
    # here we record the marginal RMS factors for reference.
    scale_factors = {
        "global_u_rms": float(global_rms),
        "per_sensor_u_rms_min": float(np.min(per_sensor_rms[sensor_count > 0])),
        "per_sensor_u_rms_median": float(np.median(per_sensor_rms[sensor_count > 0])),
        "per_sensor_u_rms_max": float(np.max(per_sensor_rms[sensor_count > 0])),
    }

    summary = {
        "verification": {
            "val_nll_diff_vs_followup_results": abs(float(val_nll_chk) - float(saved_fu["dev"]["val_nll"])),
            "max_abs_joint_mix_vs_gauss_per_bin": float(max_joint_mix_vs_gauss),
            "max_abs_marg_mix_vs_gauss_per_obs": float(max_marg_mix_vs_gauss),
            "n_test_obs": N_te,
            "exact_mix_joint_minus_marg_per_obs": float(tot_mix_diff / N_te),
            "gauss_joint_minus_marg_per_obs": float(tot_gauss_diff / N_te),
            "logdet_C_half_per_obs": float(tot_logdet / N_te),
            "quad_mismatch_per_obs": float(tot_quad / N_te),
        },
        "eigenvector_mode_projections": {
            "narrow_lambda_third": {"lambda_range": [float(lams_arr[narrow_idx].min()), float(lams_arr[narrow_idx].max())], "mean_a_sq_over_lam": float(np.mean(a2l_arr[narrow_idx])), "sum_quad_contrib": float(np.sum(qmc_arr[narrow_idx]))},
            "mid_lambda_third": {"lambda_range": [float(lams_arr[mid_idx].min()), float(lams_arr[mid_idx].max())], "mean_a_sq_over_lam": float(np.mean(a2l_arr[mid_idx])), "sum_quad_contrib": float(np.sum(qmc_arr[mid_idx]))},
            "wide_lambda_third": {"lambda_range": [float(lams_arr[wide_idx].min()), float(lams_arr[wide_idx].max())], "mean_a_sq_over_lam": float(np.mean(a2l_arr[wide_idx])), "sum_quad_contrib": float(np.sum(qmc_arr[wide_idx]))},
        },
        "concentration_and_missingness": {
            "n_test_bins": len(bin_records),
            "n_distinct_sensor_masks": len(mask_groups),
            "top_10_bins_share_of_excess": float(sum(r["exact_mix_joint_minus_marg"] for r in sorted_bins[:10]) / tot_mix_diff),
            "corr_n_obs_vs_per_obs_excess": float(np.corrcoef(n_obs_arr, per_obs_arr)[0, 1]),
            "first_half_day3_per_obs_excess": float(sum(r["exact_mix_joint_minus_marg"] for r in bin_records[:72]) / sum(r["n_obs"] for r in bin_records[:72])),
            "second_half_day3_per_obs_excess": float(sum(r["exact_mix_joint_minus_marg"] for r in bin_records[72:]) / sum(r["n_obs"] for r in bin_records[72:])),
        },
        "correlation_diagnostics": {
            "n_mote_pairs_ge_20_obs": int(emp_corr_arr.size),
            "mean_abs_pred_corr": float(np.mean(np.abs(pred_corr_arr))),
            "mean_abs_emp_residual_corr": float(np.mean(np.abs(emp_corr_arr))),
            "corr_between_pred_and_emp_corr": float(np.corrcoef(pred_corr_arr, emp_corr_arr)[0, 1]),
            "sign_agreement_fraction": float(np.mean(np.sign(pred_corr_arr) == np.sign(emp_corr_arr))),
            "mean_cond_var_ratio_all_sensors": float(np.sum(sensor_var_ratio_sum) / N_te),
            "mean_marg_u_sq_all_sensors": float(np.sum(sensor_u_sq_sum) / N_te),
            "mean_loo_cond_z_sq_all_sensors": float(np.sum(sensor_cond_z_sq_sum) / N_te),
            "scale_factors": scale_factors,
        },
        "top_10_high_error_motes_loo_deletion": sensor_rows_sorted[:10],
        "bottom_5_motes_loo_deletion": sensor_rows_sorted[-5:],
    }
    (HERE / "joint_dependence_analysis.json").write_text(json.dumps(summary, indent=2) + "\n")


if __name__ == "__main__":
    main()
