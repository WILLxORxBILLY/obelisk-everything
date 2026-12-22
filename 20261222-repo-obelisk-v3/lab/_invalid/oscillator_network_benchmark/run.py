"""Independent 12-oscillator hierarchical network benchmark for Obelisk (5-arm + phase ablation).

Protocol from chatgpt:6b0321a0 Turn 244:
- Ground truth is an independently specified 12-oscillator hierarchical damped mechanical
  network (3 tiers: 2 slow global hubs, 4 mid-tier group hubs, 6 fast local leaves),
  evolved by exact matrix exponential — NOT generated from Obelisk's profiles or G.
- Each episode provides T_hist=6 partial, noisy sensor readings (6 of 12 sensors observed
  with explicit missingness mask) plus known impulse disturbances, then asks every model
  to predict designated sensor readings 3 updates after a known next disturbance.
- Compares 6 arms across N_train in {25, 100, 400} x 5 seeds:
    1. obelisk_geo_tied    : 3D smooth cone (G, L) + soft prior f(L)+E + reciprocal tied observer
    2. obelisk_scrambled   : same Obelisk architecture with scrambled oscillator-to-cell mapping
    3. obelisk_untied      : same Obelisk geometry with separately learned (untied) update gain
    4. graph_ssm           : strong graph-Laplacian state-space baseline (same graph info)
    5. complex_latent_ssm  : strong unstructured complex latent-state baseline (same 24 real DOF)
    6. phase_erased        : real-only / phase-erased diagnostic
    7. obelisk_learned_place: as arm 1, but cell heights (a_i, b_i) are learned from training
                              episodes (2-fold CV, separable CMA-ES) starting from one neutral
                              height; the tiers are never read. A enters as the objective.
  Matched-budget controls (same 24 parameters, same CV objective, same CMA-ES budget as arm 7):
    8. learned_place_sqrtG : same placement search, dynamics/readout from sqrt(G) instead of L
    9. searched_diag_ssm   : no geometry; 12 searched frequencies + 12 write gains from complex_latent_ssm

Networks (--network): tiered (original; tier = frequency band) or decoupled (same topology, tier and
frequency uncorrelated by design), so "span tracks the hierarchy" and "span tracks the oscillator's
own time scale" can be told apart. Full runs write results.json / results_decoupled.json.

Run:
    PYTHONPATH=. .venv/bin/python lab/_invalid/oscillator_network_benchmark/run.py
    PYTHONPATH=. .venv/bin/python lab/_invalid/oscillator_network_benchmark/run.py --smoke
"""
from __future__ import annotations

import argparse
import json
import math
import time
from pathlib import Path
from typing import Dict, List, Sequence, Tuple

import numpy as np
from scipy.linalg import expm

from engine.coherent_bridge.roughness import roughness
from engine.coherent_bridge.smooth_profiles import SmoothCell, smooth_operators

HERE = Path(__file__).resolve().parent


# ---------------------------------------------------------------------------
# 1. Independent 12-oscillator hierarchical network simulator
# ---------------------------------------------------------------------------

def build_hierarchical_network(seed: int, decoupled: bool = False) -> Dict[str, np.ndarray]:
    """Build a 12-oscillator 3-tier mechanical network independent of Obelisk.

    Tiers:
      - Tier 1 (global hubs):    0, 1
      - Tier 2 (mid bridges):    2, 3, 4, 5
      - Tier 3 (local leaves):   6, 7, 8, 9, 10, 11

    decoupled=False: tier and frequency coincide (slow hubs, fast leaves), as in the original protocol.
    decoupled=True: same topology, but 4 slow / 4 mid / 4 fast frequencies are spread across the tiers
    so that tier and frequency are uncorrelated by design; damping follows frequency, not tier.
    """
    rng = np.random.default_rng(seed)
    n = 12
    edges: List[Tuple[int, int, float]] = [
        # Tier 1 global hub coupling
        (0, 1, 0.45),
        # Tier 1 <-> Tier 2
        (0, 2, 0.55), (0, 3, 0.55),
        (1, 4, 0.55), (1, 5, 0.55),
        # Tier 2 cross-bridge (weak)
        (2, 3, 0.30), (4, 5, 0.30), (3, 4, 0.18),
        # Tier 2 <-> Tier 3
        (2, 6, 0.75), (2, 7, 0.75),
        (3, 8, 0.75),
        (4, 9, 0.75),
        (5, 10, 0.75), (5, 11, 0.75),
        # Tier 3 local pair couplings
        (6, 7, 0.65), (8, 9, 0.25), (10, 11, 0.65),
    ]

    adj = np.zeros((n, n), dtype=float)
    for u, v, w in edges:
        w_j = w * (1.0 + 0.12 * rng.normal())
        w_j = max(0.05, float(w_j))
        adj[u, v] = w_j
        adj[v, u] = w_j

    deg = np.diag(adj.sum(axis=1))
    L_graph = deg - adj

    if not decoupled:
        # Tier-dependent natural stiffness (slow hubs -> mid -> fast leaves)
        omega_design = [0.55, 0.60, 1.05, 1.12, 1.08, 1.15, 1.85, 1.92, 1.80, 1.88, 1.95, 1.90]
        # Mild tier-dependent damping
        damp_design = [0.06, 0.06, 0.09, 0.09, 0.09, 0.09, 0.12, 0.12, 0.12, 0.12, 0.12, 0.12]
    else:
        # Tier 1: slow, fast | Tier 2: slow, mid, mid, fast | Tier 3: slow, fast, mid, slow, mid, fast
        omega_design = [0.55, 1.90, 0.60, 1.08, 1.12, 1.85, 0.58, 1.95, 1.05, 0.62, 1.15, 1.80]
        damp_design = [0.06 if w < 0.8 else (0.09 if w < 1.5 else 0.12) for w in omega_design]
    base_omega = np.array(omega_design, dtype=float) * (1.0 + 0.06 * rng.normal(size=n))
    K_phys = np.diag(base_omega ** 2) + L_graph
    damp = np.array(damp_design, dtype=float)

    # First-order state-space matrix for x = [q; p] in R^{24}
    M = np.zeros((2 * n, 2 * n), dtype=float)
    M[:n, n:] = np.eye(n)
    M[n:, :n] = -K_phys
    M[n:, n:] = -np.diag(damp)

    dt = 0.45
    Phi = expm(dt * M)  # exact 1-step propagator on R^{24}

    return {
        "n": n,
        "tiers": np.array([1, 1, 2, 2, 2, 2, 3, 3, 3, 3, 3, 3], dtype=int),
        "adj": adj,
        "L_graph": L_graph,
        "K_phys": K_phys,
        "omega": base_omega,
        "damp": damp,
        "dt": dt,
        "Phi": Phi,
    }


def generate_episodes(
    net: Dict[str, np.ndarray],
    n_episodes: int,
    seed: int,
    t_hist: int = 6,
    horizon: int = 3,
    n_obs: int = 6,
    noise_std: float = 0.08,
) -> List[Dict[str, np.ndarray]]:
    """Generate partially observed episodes with impulse disturbances."""
    rng = np.random.default_rng(seed)
    n = int(net["n"])
    Phi = net["Phi"]
    episodes = []

    for _ in range(n_episodes):
        # Random initial position & velocity
        x = rng.normal(scale=0.65, size=2 * n)
        obs_list = []
        mask_list = []
        kick_list = []

        for step in range(t_hist):
            # Apply a sparse impulse disturbance to velocity on some history steps
            kick = np.zeros(n, dtype=float)
            if step in (1, 3):
                idx = int(rng.integers(0, n))
                kick[idx] = float(rng.normal(scale=0.9))
                x[n:] += kick

            # Evolve 1 step
            x = Phi @ x

            # Observe n_obs oscillators (position + noise) with explicit mask
            obs_idx = np.sort(rng.choice(n, size=n_obs, replace=False))
            mask = np.zeros(n, dtype=float)
            mask[obs_idx] = 1.0
            y = np.zeros(n, dtype=float)
            y[obs_idx] = x[:n][obs_idx] + rng.normal(scale=noise_std, size=n_obs)

            obs_list.append(y)
            mask_list.append(mask)
            kick_list.append(kick)

        # Known next disturbance applied at t_hist
        u_next = np.zeros(n, dtype=float)
        kick_nodes = rng.choice(n, size=2, replace=False)
        u_next[kick_nodes] = rng.normal(scale=1.1, size=2)
        x_future = x.copy()
        x_future[n:] += u_next

        # Roll forward horizon steps, recording step+1 (immediate) and step+horizon (target)
        x_step1 = Phi @ x_future
        x_curr = x_step1.copy()
        for _ in range(horizon - 1):
            x_curr = Phi @ x_curr

        episodes.append(
            {
                "Y_hist": np.stack(obs_list, axis=0),      # (t_hist, n)
                "M_hist": np.stack(mask_list, axis=0),     # (t_hist, n)
                "U_hist": np.stack(kick_list, axis=0),     # (t_hist, n)
                "u_next": u_next,                          # (n,)
                "y_step1": x_step1[:n].copy(),             # (n,) clean target +1
                "y_target": x_curr[:n].copy(),             # (n,) clean target +horizon
            }
        )
    return episodes


# ---------------------------------------------------------------------------
# 2. Obelisk 3D smooth cone cell placement from declared hierarchy + graph
# ---------------------------------------------------------------------------

def build_obelisk_operators(
    net: Dict[str, np.ndarray],
    orders: Tuple[int, int, int] = (28, 24, 56),
    perm: Sequence[int] | None = None,
    ab: Sequence[Tuple[float, float]] | None = None,
) -> Dict[str, np.ndarray]:
    """Map the 12 oscillators into 3D SmoothCells on the 45 deg cone and compute G, A, L.

    ab=None places heights from the declared tiers. ab = [(a_i, b_i)] uses those heights instead
    (the learned-placement arm), and the tiers are never read.
    """
    n = int(net["n"])
    tiers = net["tiers"]
    L_g = net["L_graph"]

    # Derive azimuth angles from Fiedler / spectral embedding of the known graph
    evals, evecs = np.linalg.eigh(L_g)
    v1 = evecs[:, 1]
    v2 = evecs[:, 2]
    thetas = np.arctan2(v2, v1) % (2.0 * math.pi)

    # Hierarchical (a, b) placement: Tier 1 = wide-span near-apex, Tier 2 = mid, Tier 3 = low
    tier_ab = {
        1: (0.86, 0.22),
        2: (0.66, 0.26),
        3: (0.44, 0.16),
    }

    order_idx = list(range(n)) if perm is None else list(perm)
    cells = []
    for k in range(n):
        src = order_idx[k]
        a_val, b_val = tier_ab[int(tiers[src])] if ab is None else ab[src]
        th = float(thetas[src])
        cells.append(
            SmoothCell(
                a=a_val,
                b=b_val,
                theta=th,
                tangent_width=0.16,
                azimuth_width=0.22,
                inward_floor=0.12,
                inward_ratio=0.70,
            )
        )

    ops = smooth_operators(cells, orders=orders, coalesced_policy="silent")
    r_data = roughness(ops.G, ops.A)
    L_raw = r_data["L"]
    S = r_data["S"]
    S_inv = r_data["S_pinv"]
    G = ops.G

    eigs_L = np.linalg.eigvalsh(L_raw)
    med_L = float(np.median(eigs_L[eigs_L > 1e-12]))
    L_norm = L_raw / med_L
    eigs_S = np.linalg.eigvalsh(S)
    S_op = S / float(np.median(eigs_S[eigs_S > 1e-12]))  # geometry-blind sqrt(G) generator (control)

    return {
        "G": G,
        "A": ops.A,
        "S": S,
        "S_inv": S_inv,
        "L": L_norm,
        "S_op": S_op,
        "kappa_G": float(np.linalg.cond(G)),
        "active_count": int(sum(ops.active)),
    }


# ---------------------------------------------------------------------------
# 3. Unified linear-structured state-space & Obelisk rollout + ridge training
# ---------------------------------------------------------------------------

def _basis_from_operator(op: np.ndarray) -> List[np.ndarray]:
    """Low-degree geometric basis {I, op, op^2} for soft prior H_theta = f_theta(op) + E."""
    n = op.shape[0]
    op_s = op / max(float(np.linalg.norm(op, ord=2)), 1e-12)
    return [np.eye(n), op_s, op_s @ op_s]


def _rollout_features(
    episodes: Sequence[Dict[str, np.ndarray]],
    S: np.ndarray,
    G: np.ndarray,
    H_init: np.ndarray,
    gamma: float,
    eta: float,
    r_obs: float,
    horizon: int = 3,
    phase_erased: bool = False,
    tied: bool = True,
    untied_gain: np.ndarray | None = None,
) -> Tuple[np.ndarray, np.ndarray, np.ndarray]:
    """Run causal observer through history + disturbance, returning state features & targets.

    State a in C^n evolves via a <- exp(-gamma - i H_init) a, with reciprocal tied update
    (or untied gain) on observed real entries and impulse injection into imaginary momentum.
    Returns:
      X_feat : (N, 2*n) real+imag state right after u_next (or (N, n) if phase_erased)
      Y_1    : (N, n) clean target at +1 step
      Y_H    : (N, n) clean target at +horizon steps
    """
    n = S.shape[0]
    U_step = expm((-gamma * np.eye(n) - 1j * H_init))

    feats = []
    y1s = []
    yhs = []

    for ep in episodes:
        a = np.zeros(n, dtype=complex)
        Y_hist = ep["Y_hist"]
        M_hist = ep["M_hist"]
        U_hist = ep["U_hist"]

        for t in range(Y_hist.shape[0]):
            # Inject known velocity disturbance via canonical footprint write delta_a = S u
            if np.any(U_hist[t] != 0.0):
                if phase_erased:
                    a = a + 0.5 * (S @ U_hist[t])
                else:
                    a = a + 1j * (S @ U_hist[t])

            # Coherent propagation
            a = U_step @ a
            if phase_erased:
                a = np.real(a).astype(complex)

            # Partial observation update
            obs_idx = np.where(M_hist[t] > 0.5)[0]
            if obs_idx.size > 0:
                M_sel = np.zeros((obs_idx.size, n), dtype=float)
                for row, col in enumerate(obs_idx):
                    M_sel[row, col] = 1.0

                y_obs = Y_hist[t, obs_idx]
                y_hat = M_sel @ np.real(S @ a)
                nu = y_obs - y_hat

                if tied:
                    # Exact reciprocal observer update: a+ = a- + eta S M^T (R + eta M G M^T)^{-1} nu
                    R_mat = r_obs * np.eye(obs_idx.size)
                    v = np.linalg.solve(R_mat + eta * (M_sel @ G @ M_sel.T), nu)
                    a = a + eta * (S @ M_sel.T @ v)
                else:
                    # Untied diagonal/learned gain update
                    assert untied_gain is not None
                    full_nu = np.zeros(n, dtype=float)
                    full_nu[obs_idx] = nu
                    a = a + untied_gain @ full_nu

                if phase_erased:
                    a = np.real(a).astype(complex)

        # Apply known next disturbance u_next via canonical footprint write delta_a = S u
        if phase_erased:
            a_after = a + 0.5 * (S @ ep["u_next"])
            feat = np.real(a_after)
        else:
            a_after = a + 1j * (S @ ep["u_next"])
            feat = np.concatenate([np.real(a_after), np.imag(a_after)])

        feats.append(feat)
        y1s.append(ep["y_step1"])
        yhs.append(ep["y_target"])

    return np.stack(feats, axis=0), np.stack(y1s, axis=0), np.stack(yhs, axis=0)


def _fit_soft_prior_readout(
    X_tr: np.ndarray,
    Y_tr: np.ndarray,
    X_val: np.ndarray,
    Y_val: np.ndarray,
    prior_basis: Sequence[np.ndarray],
    use_complex_pair: bool = True,
) -> Dict[str, object]:
    """Fit readout W_total = sum_k c_k B_k + E with separately regularized residual E.

    - Shared geometric coefficients c_k get light ridge penalty.
    - Unconstrained residual E gets validation-selected ridge penalty lambda_res.
    This directly implements the soft prior H_theta = f_theta(L) + E_theta from
    chatgpt:6b02fffa / HilbertStructure.lean.
    """
    n_out = Y_tr.shape[1]
    d_in = X_tr.shape[1]

    # Build basis features projected through prior_basis (applied to real and imag halves)
    basis_cols_tr = []
    basis_cols_val = []
    basis_mats = []

    for B_mat in prior_basis:
        if use_complex_pair:
            # Real half and imaginary half each get their own scalar coefficient on B_mat
            W_re = np.zeros((d_in, n_out), dtype=float)
            W_re[:n_out, :] = B_mat.T
            W_im = np.zeros((d_in, n_out), dtype=float)
            W_im[n_out:, :] = B_mat.T
            basis_mats.extend([W_re, W_im])
            basis_cols_tr.extend([X_tr @ W_re, X_tr @ W_im])
            basis_cols_val.extend([X_val @ W_re, X_val @ W_im])
        else:
            W_re = B_mat.T
            basis_mats.append(W_re)
            basis_cols_tr.append(X_tr @ W_re)
            basis_cols_val.append(X_val @ W_re)

    # Fit shared scalar coefficients c on flattened predictions (very low DOF!)
    Phi_tr = np.stack([c.reshape(-1) for c in basis_cols_tr], axis=1)
    y_flat = Y_tr.reshape(-1)
    k_b = Phi_tr.shape[1]

    best_val = float("inf")
    best_W = None
    best_cfg = None

    for lam_c in (1e-4, 1e-2, 1e-1):
        c_hat = np.linalg.solve(Phi_tr.T @ Phi_tr + lam_c * np.eye(k_b), Phi_tr.T @ y_flat)
        W_prior = sum(float(c_hat[j]) * basis_mats[j] for j in range(k_b))
        Res_tr = Y_tr - X_tr @ W_prior

        # Now fit penalized residual E on remaining error (including infinite lambda = pure prior)
        XtX = X_tr.T @ X_tr
        XtR = X_tr.T @ Res_tr
        for lam_e in (1e9, 100.0, 30.0, 10.0, 3.0, 1.0, 0.3, 0.1):
            if lam_e >= 1e8:
                E_hat = np.zeros((d_in, n_out), dtype=float)
            else:
                E_hat = np.linalg.solve(XtX + lam_e * np.eye(d_in), XtR)
            W_tot = W_prior + E_hat
            pred_val = X_val @ W_tot
            val_err = float(np.mean((Y_val - pred_val) ** 2))
            if val_err < best_val:
                best_val = val_err
                best_W = W_tot
                best_cfg = {"lam_c": lam_c, "lam_e": lam_e, "n_shared": k_b, "n_res": d_in * n_out}

    return {"W": best_W, "val_mse": best_val, "cfg": best_cfg}


def _fit_dense_ridge(
    X_tr: np.ndarray,
    Y_tr: np.ndarray,
    X_val: np.ndarray,
    Y_val: np.ndarray,
) -> Dict[str, object]:
    """Unstructured dense ridge readout (same validation grid)."""
    d_in = X_tr.shape[1]
    n_out = Y_tr.shape[1]
    XtX = X_tr.T @ X_tr
    XtY = X_tr.T @ Y_tr

    best_val = float("inf")
    best_W = None
    best_lam = 1.0
    for lam in (100.0, 30.0, 10.0, 3.0, 1.0, 0.3, 0.1, 0.03):
        W = np.linalg.solve(XtX + lam * np.eye(d_in), XtY)
        val_err = float(np.mean((Y_val - X_val @ W) ** 2))
        if val_err < best_val:
            best_val = val_err
            best_W = W
            best_lam = lam
    return {"W": best_W, "val_mse": best_val, "cfg": {"lam": best_lam, "n_params": d_in * n_out}}


def nmse(y_true: np.ndarray, y_pred: np.ndarray) -> float:
    denom = float(np.mean(y_true ** 2))
    return float(np.mean((y_true - y_pred) ** 2) / max(denom, 1e-12))


# Coherent propagation grid (scale_h, gamma, eta), shared by every arm and by placement learning.
PROP_GRID = [(0.55, 0.04, 0.8), (0.85, 0.05, 1.0), (1.15, 0.06, 1.2)]


# ---------------------------------------------------------------------------
# 3b. Learned placement: A enters as the objective, the tiers stay hidden
# ---------------------------------------------------------------------------
#
# A for this instance is the task's question family: forecast the network's sensors after a known
# disturbance. The map learns each oscillator's setpoint heights (a_i, b_i) from training episodes
# alone, starting from one shared neutral height, so nothing about the hierarchy is supplied.
# Angles are the same graph-derived angles obelisk_geo_tied uses, so heights are the only
# difference between the two arms. Geometry reaches the forecasts through the stiffness L
# (H = scale * L and the soft prior f(L) + E); overlap G alone cannot see heights (theory N1-N2).


def _placement_ab(z: np.ndarray) -> List[Tuple[float, float]]:
    """Unconstrained (u_i, v_i) -> a_i = 0.05 + 0.9 sigmoid(u_i), b_i = a_i sigmoid(v_i): 0 < b < a < 0.95."""
    z = np.asarray(z, dtype=float).reshape(-1, 2)
    a = 0.05 + 0.9 / (1.0 + np.exp(-z[:, 0]))
    b = a / (1.0 + np.exp(-z[:, 1]))
    return [(float(ai), float(bi)) for ai, bi in zip(a, b)]


def _sep_cmaes(f, x0: np.ndarray, sigma0: float, popsize: int, generations: int, seed: int):
    """Minimal separable CMA-ES (diagonal covariance). Returns (best_x, best_f, n_evals)."""
    rng = np.random.default_rng(seed)
    n = len(x0)
    mean = np.asarray(x0, dtype=float).copy()
    sigma = float(sigma0)
    mu = popsize // 2
    w = np.log(mu + 0.5) - np.log(np.arange(1, mu + 1))
    w /= w.sum()
    mueff = 1.0 / float(np.sum(w ** 2))
    cs = (mueff + 2.0) / (n + mueff + 5.0)
    ds = 1.0 + 2.0 * max(0.0, math.sqrt((mueff - 1.0) / (n + 1.0)) - 1.0) + cs
    cc = (4.0 + mueff / n) / (n + 4.0 + 2.0 * mueff / n)
    c1 = (n + 2.0) / 3.0 * 2.0 / ((n + 1.3) ** 2 + mueff)
    cmu = min(1.0 - c1, (n + 2.0) / 3.0 * 2.0 * (mueff - 2.0 + 1.0 / mueff) / ((n + 2.0) ** 2 + mueff))
    chi_n = math.sqrt(n) * (1.0 - 1.0 / (4.0 * n) + 1.0 / (21.0 * n * n))
    diag_c = np.ones(n)
    ps = np.zeros(n)
    pc = np.zeros(n)
    best_x, best_f = mean.copy(), float(f(mean))
    n_evals = 1
    for g in range(generations):
        y = rng.standard_normal((popsize, n)) * np.sqrt(diag_c)
        xs = mean + sigma * y
        fs = np.array([f(x) for x in xs])
        n_evals += popsize
        order = np.argsort(fs)
        if fs[order[0]] < best_f:
            best_f, best_x = float(fs[order[0]]), xs[order[0]].copy()
        y_w = w @ y[order[:mu]]
        mean = mean + sigma * y_w
        ps = (1.0 - cs) * ps + math.sqrt(cs * (2.0 - cs) * mueff) * y_w / np.sqrt(diag_c)
        hsig = float(np.linalg.norm(ps) / math.sqrt(1.0 - (1.0 - cs) ** (2 * (g + 1))) / chi_n
                     < 1.4 + 2.0 / (n + 1.0))
        pc = (1.0 - cc) * pc + hsig * math.sqrt(cc * (2.0 - cc) * mueff) * y_w
        diag_c = ((1.0 - c1 - cmu) * diag_c + c1 * (pc ** 2 + (1.0 - hsig) * cc * (2.0 - cc) * diag_c)
                  + cmu * (w @ (y[order[:mu]] ** 2)))
        sigma *= math.exp((cs / ds) * (np.linalg.norm(ps) / chi_n - 1.0))
    return best_x, best_f, n_evals


def _search_operators(build, n_params: int, train_eps, generations: int, popsize: int, seed: int,
                      sigma0: float = 1.0):
    """Same budget for every searched arm: separable CMA-ES from z = 0 on 2-fold CV horizon-3 error.

    build(z) -> {"S", "G", "op"}; op drives both H = scale * op and the soft-prior readout basis.
    Uses training episodes only. Returns (z_best, cv_best, n_evals, cv_start).
    """
    folds = (list(train_eps[0::2]), list(train_eps[1::2]))

    def objective(z: np.ndarray) -> float:
        try:
            ops = build(z)
            basis = _basis_from_operator(ops["op"])
            best = float("inf")
            for scale_h, gamma, eta in PROP_GRID:
                errs = []
                for k in (0, 1):
                    fit_eps, hold_eps = folds[k], folds[1 - k]
                    X_f, _, YH_f = _rollout_features(fit_eps, ops["S"], ops["G"], scale_h * ops["op"], gamma, eta, 0.05)
                    X_h, _, YH_h = _rollout_features(hold_eps, ops["S"], ops["G"], scale_h * ops["op"], gamma, eta, 0.05)
                    errs.append(_fit_soft_prior_readout(X_f, YH_f, X_h, YH_h, basis)["val_mse"])
                best = min(best, float(np.mean(errs)))
            return best if math.isfinite(best) else 1e9
        except (np.linalg.LinAlgError, ValueError, FloatingPointError):
            return 1e9

    z0 = np.zeros(n_params)
    z_best, f_best, n_evals = _sep_cmaes(objective, z0, sigma0=sigma0, popsize=popsize,
                                         generations=generations, seed=seed)
    return z_best, float(f_best), int(n_evals), float(objective(z0))


def _std_ols(y: np.ndarray, *xs: np.ndarray) -> List[float]:
    """Standardized OLS coefficients of y on xs (only meaningful when the xs are not collinear)."""
    zs = lambda v: (v - v.mean()) / (v.std() if v.std() > 0 else 1.0)
    X = np.column_stack([zs(np.asarray(x, dtype=float)) for x in xs])
    beta, *_ = np.linalg.lstsq(X, zs(np.asarray(y, dtype=float)), rcond=None)
    return [float(b) for b in beta]


def learn_placement(
    net: Dict[str, np.ndarray],
    train_eps: Sequence[Dict[str, np.ndarray]],
    orders: Tuple[int, int, int],
    generations: int,
    popsize: int,
    seed: int,
    op_key: str = "L",
) -> Dict[str, object]:
    """Fit per-oscillator heights on training episodes only; op_key "L" (stiffness) or "S_op" (sqrt G)."""
    from scipy.stats import spearmanr

    n = int(net["n"])

    def build(z: np.ndarray) -> Dict[str, np.ndarray]:
        ops = build_obelisk_operators(net, orders=orders, ab=_placement_ab(z))
        return {"S": ops["S"], "G": ops["G"], "op": ops[op_key]}

    t0 = time.perf_counter()
    z_best, f_best, n_evals, f_start = _search_operators(build, 2 * n, train_eps, generations, popsize, seed)
    ab = _placement_ab(z_best)
    final = build(z_best)

    tiers = net["tiers"]
    hub_rank = -tiers.astype(float)
    omega = np.asarray(net["omega"], dtype=float)
    spans = np.array([math.log((1.0 - b) / (1.0 - a)) for a, b in ab])
    heights = np.array([a for a, _ in ab])
    return {
        "ops": final,
        "ab": ab,
        "diagnostics": {
            "a": heights.round(4).tolist(),
            "b": [round(b, 4) for _, b in ab],
            "span": spans.round(4).tolist(),
            "mean_span_by_tier": {str(t): float(spans[tiers == t].mean()) for t in (1, 2, 3)},
            "mean_a_by_tier": {str(t): float(heights[tiers == t].mean()) for t in (1, 2, 3)},
            # Positive = hubs (tier 1) get wider spans / sit higher; positive omega = faster oscillators do.
            "spearman_span_vs_hub_rank": float(spearmanr(spans, hub_rank).statistic),
            "spearman_a_vs_hub_rank": float(spearmanr(heights, hub_rank).statistic),
            "spearman_span_vs_omega": float(spearmanr(spans, omega).statistic),
            "spearman_a_vs_omega": float(spearmanr(heights, omega).statistic),
            "ols_span_on_hub_rank_and_omega": _std_ols(spans, hub_rank, omega),
            "design_spearman_hub_rank_vs_omega": float(spearmanr(hub_rank, omega).statistic),
            "cv_mse_start": f_start,
            "cv_mse_best": f_best,
            "n_evals": n_evals,
            "seconds": time.perf_counter() - t0,
        },
    }


def learn_diag_ssm(
    net: Dict[str, np.ndarray],
    train_eps: Sequence[Dict[str, np.ndarray]],
    generations: int,
    popsize: int,
    seed: int,
) -> Dict[str, object]:
    """Matched-budget non-geometric control: 12 searched frequencies + 12 write gains, same search.

    z = 0 starts at complex_latent_ssm's operators (H = I, S = G = I), with the same soft-prior readout
    as the searched Obelisk arms. No cone, no placement. Step size 0.3, not 1.0: at 1.0 every random
    perturbation of exp-parameterized frequencies is far worse than the start and the search never
    moves (checked on the smoke split), which would make this control unfairly weak.
    """
    from scipy.stats import spearmanr

    n = int(net["n"])

    def build(z: np.ndarray) -> Dict[str, np.ndarray]:
        z = np.asarray(z, dtype=float)
        w = np.exp(np.clip(z[:n], -4.0, 4.0))
        g = np.exp(np.clip(z[n:], -4.0, 4.0))
        s = np.diag(g)
        return {"S": s, "G": s @ s, "op": np.diag(w / float(np.median(w)))}

    t0 = time.perf_counter()
    z_best, f_best, n_evals, f_start = _search_operators(build, 2 * n, train_eps, generations, popsize, seed,
                                                         sigma0=0.3)
    w = np.exp(np.clip(z_best[:n], -4.0, 4.0))
    return {
        "ops": build(z_best),
        "diagnostics": {
            "frequencies": (w / float(np.median(w))).round(4).tolist(),
            "spearman_learned_freq_vs_omega": float(spearmanr(w, net["omega"]).statistic),
            "cv_mse_start": f_start,
            "cv_mse_best": f_best,
            "n_evals": n_evals,
            "seconds": time.perf_counter() - t0,
        },
    }


# ---------------------------------------------------------------------------
# 4. Run one seed x sample size across all 6 arms
# ---------------------------------------------------------------------------

def evaluate_seed_and_n(
    net: Dict[str, np.ndarray],
    ob_ops: Dict[str, np.ndarray],
    ob_scram: Dict[str, np.ndarray],
    train_eps: Sequence[Dict[str, np.ndarray]],
    test_eps: Sequence[Dict[str, np.ndarray]],
    seed: int,
    orders: Tuple[int, int, int] = (28, 24, 56),
    place_generations: int = 25,
    place_popsize: int = 12,
) -> Dict[str, Dict[str, float]]:
    """Train and evaluate all 7 arms on identical train/val/test episodes."""
    rng = np.random.default_rng(seed + 999)
    n = int(net["n"])
    n_val = max(5, len(train_eps) // 5)
    tr_split = train_eps[:-n_val]
    val_split = train_eps[-n_val:]

    # Normalized graph Laplacian for graph_ssm
    L_g = net["L_graph"]
    eigs_g = np.linalg.eigvalsh(L_g)
    med_g = float(np.median(eigs_g[eigs_g > 1e-12]))
    L_g_norm = L_g / med_g
    I_n = np.eye(n)

    # Small validation grid over coherent propagation scale (shared by all arms)
    prop_grid = PROP_GRID

    results: Dict[str, Dict[str, float]] = {}

    def run_arm(
        name: str,
        S: np.ndarray,
        G: np.ndarray,
        op_for_H: np.ndarray,
        prior_basis: Sequence[np.ndarray] | None,
        phase_erased: bool = False,
        tied: bool = True,
    ) -> None:
        t0 = time.perf_counter()
        best_val_h = float("inf")
        best_bundle = None

        untied_gain = None
        if not tied:
            # Untied readout/write gain (fixed random-init ridge-tuned diagonal + weak off-diag)
            untied_gain = 0.35 * np.eye(n) + 0.05 * rng.normal(size=(n, n))

        for scale_h, gamma, eta in prop_grid:
            H_init = scale_h * op_for_H
            X_tr, Y1_tr, YH_tr = _rollout_features(
                tr_split, S, G, H_init, gamma, eta, r_obs=0.05,
                phase_erased=phase_erased, tied=tied, untied_gain=untied_gain,
            )
            X_val, Y1_val, YH_val = _rollout_features(
                val_split, S, G, H_init, gamma, eta, r_obs=0.05,
                phase_erased=phase_erased, tied=tied, untied_gain=untied_gain,
            )
            if prior_basis is not None:
                fit_h = _fit_soft_prior_readout(
                    X_tr, YH_tr, X_val, YH_val, prior_basis, use_complex_pair=not phase_erased
                )
                fit_1 = _fit_soft_prior_readout(
                    X_tr, Y1_tr, X_val, Y1_val, prior_basis, use_complex_pair=not phase_erased
                )
            else:
                fit_h = _fit_dense_ridge(X_tr, YH_tr, X_val, YH_val)
                fit_1 = _fit_dense_ridge(X_tr, Y1_tr, X_val, Y1_val)

            if fit_h["val_mse"] < best_val_h:
                best_val_h = fit_h["val_mse"]
                best_bundle = (scale_h, gamma, eta, fit_h, fit_1)

        scale_h, gamma, eta, fit_h, fit_1 = best_bundle
        X_te, Y1_te, YH_te = _rollout_features(
            test_eps, S, G, scale_h * op_for_H, gamma, eta, r_obs=0.05,
            phase_erased=phase_erased, tied=tied, untied_gain=untied_gain,
        )
        nmse_h = nmse(YH_te, X_te @ fit_h["W"])
        nmse_1 = nmse(Y1_te, X_te @ fit_1["W"])
        elapsed = time.perf_counter() - t0
        results[name] = {
            "test_nmse_h3": nmse_h,
            "test_nmse_h1": nmse_1,
            "val_mse_h3": float(best_val_h),
            "elapsed_s": elapsed,
        }

    # 1. Full Obelisk (3D smooth cone G, L + soft prior + reciprocal tied observer)
    run_arm(
        "obelisk_geo_tied",
        S=ob_ops["S"],
        G=ob_ops["G"],
        op_for_H=ob_ops["L"],
        prior_basis=_basis_from_operator(ob_ops["L"]),
        phase_erased=False,
        tied=True,
    )
    # 2. Obelisk with scrambled oscillator-to-cell mapping
    run_arm(
        "obelisk_scrambled",
        S=ob_scram["S"],
        G=ob_scram["G"],
        op_for_H=ob_scram["L"],
        prior_basis=_basis_from_operator(ob_scram["L"]),
        phase_erased=False,
        tied=True,
    )
    # 3. Obelisk with untied read/write update
    run_arm(
        "obelisk_untied",
        S=ob_ops["S"],
        G=ob_ops["G"],
        op_for_H=ob_ops["L"],
        prior_basis=_basis_from_operator(ob_ops["L"]),
        phase_erased=False,
        tied=False,
    )
    # 4. Graph-informed state-space model (exact same interaction graph Laplacian)
    run_arm(
        "graph_ssm",
        S=I_n,
        G=I_n,
        op_for_H=L_g_norm,
        prior_basis=_basis_from_operator(L_g_norm),
        phase_erased=False,
        tied=True,
    )
    # 5. Unstructured complex latent-state model (same 24 real DOF)
    run_arm(
        "complex_latent_ssm",
        S=I_n,
        G=I_n,
        op_for_H=I_n,
        prior_basis=None,
        phase_erased=False,
        tied=True,
    )
    # 6. Phase-erased (real-only) diagnostic
    run_arm(
        "phase_erased",
        S=ob_ops["S"],
        G=ob_ops["G"],
        op_for_H=ob_ops["L"],
        prior_basis=_basis_from_operator(ob_ops["L"]),
        phase_erased=True,
        tied=True,
    )
    # 7. Obelisk with learned placement: heights fit on training episodes, tiers hidden
    learned = learn_placement(net, train_eps, orders, place_generations, place_popsize, seed=seed + 4242)
    lp = learned["ops"]
    run_arm(
        "obelisk_learned_place",
        S=lp["S"],
        G=lp["G"],
        op_for_H=lp["op"],
        prior_basis=_basis_from_operator(lp["op"]),
        phase_erased=False,
        tied=True,
    )
    results["obelisk_learned_place"]["placement"] = learned["diagnostics"]

    # Matched-budget controls: same 24 parameters, same CV objective, same CMA-ES budget.
    # 8. Same placement search, but dynamics/readout from sqrt(G) (geometry-blind) instead of stiffness L
    learned_s = learn_placement(net, train_eps, orders, place_generations, place_popsize,
                                seed=seed + 4242, op_key="S_op")
    ls = learned_s["ops"]
    run_arm(
        "learned_place_sqrtG",
        S=ls["S"],
        G=ls["G"],
        op_for_H=ls["op"],
        prior_basis=_basis_from_operator(ls["op"]),
        phase_erased=False,
        tied=True,
    )
    results["learned_place_sqrtG"]["placement"] = learned_s["diagnostics"]

    # 9. No geometry: 12 searched frequencies + 12 write gains, starting at complex_latent_ssm
    diag = learn_diag_ssm(net, train_eps, place_generations, place_popsize, seed=seed + 4242)
    dg = diag["ops"]
    run_arm(
        "searched_diag_ssm",
        S=dg["S"],
        G=dg["G"],
        op_for_H=dg["op"],
        prior_basis=_basis_from_operator(dg["op"]),
        phase_erased=False,
        tied=True,
    )
    results["searched_diag_ssm"]["search"] = diag["diagnostics"]

    return results


def main() -> None:
    parser = argparse.ArgumentParser(description="12-oscillator hierarchical benchmark for Obelisk")
    parser.add_argument("--smoke", action="store_true", help="Quick 1-seed smoke test")
    parser.add_argument("--network", choices=("tiered", "decoupled"), default="tiered",
                        help="tiered: tier = frequency band (original); decoupled: tier and frequency uncorrelated")
    args = parser.parse_args()
    decoupled = args.network == "decoupled"

    t_start = time.perf_counter()
    if args.smoke:
        train_sizes = [25]
        seeds = [20261122]
        n_test = 30
        quad_orders = (20, 16, 40)
        place_generations = 6
    else:
        train_sizes = [25, 100, 400]
        seeds = [20261122, 20261123, 20261124, 20261125, 20261126]
        n_test = 120
        quad_orders = (28, 24, 56)
        place_generations = 25

    arms = [
        "obelisk_geo_tied",
        "obelisk_scrambled",
        "obelisk_untied",
        "graph_ssm",
        "complex_latent_ssm",
        "phase_erased",
        "obelisk_learned_place",
        "learned_place_sqrtG",
        "searched_diag_ssm",
    ]

    per_n_runs: Dict[str, List[Dict[str, Dict[str, float]]]] = {str(n_tr): [] for n_tr in train_sizes}
    geo_diagnostics = []

    for s_idx, seed in enumerate(seeds):
        net = build_hierarchical_network(seed, decoupled=decoupled)
        ob_ops = build_obelisk_operators(net, orders=quad_orders, perm=None)
        rng_perm = np.random.default_rng(seed + 777)
        perm = rng_perm.permutation(int(net["n"])).tolist()
        ob_scram = build_obelisk_operators(net, orders=quad_orders, perm=perm)

        geo_diagnostics.append(
            {
                "seed": seed,
                "active_cells": ob_ops["active_count"],
                "kappa_G": ob_ops["kappa_G"],
                "kappa_G_scrambled": ob_scram["kappa_G"],
            }
        )

        max_train = max(train_sizes)
        all_train = generate_episodes(net, max_train, seed=seed + 1000)
        test_eps = generate_episodes(net, n_test, seed=seed + 5000)

        for n_tr in train_sizes:
            res = evaluate_seed_and_n(net, ob_ops, ob_scram, all_train[:n_tr], test_eps, seed=seed + n_tr,
                                      orders=quad_orders, place_generations=place_generations)
            per_n_runs[str(n_tr)].append(res)

    summary: Dict[str, Dict[str, Dict[str, float]]] = {}
    for n_tr in train_sizes:
        key = str(n_tr)
        summary[key] = {}
        for arm in arms:
            vals_h3 = [r[arm]["test_nmse_h3"] for r in per_n_runs[key]]
            vals_h1 = [r[arm]["test_nmse_h1"] for r in per_n_runs[key]]
            summary[key][arm] = {
                "mean_nmse_h3": float(np.mean(vals_h3)),
                "std_nmse_h3": float(np.std(vals_h3)),
                "mean_nmse_h1": float(np.mean(vals_h1)),
            }
        # Did learned placement find the hierarchy, or each oscillator's frequency, without being told?
        for arm_name, out_key in (("obelisk_learned_place", "learned_placement_recovery"),
                                  ("learned_place_sqrtG", "learned_place_sqrtG_recovery")):
            diags = [r[arm_name]["placement"] for r in per_n_runs[key]]
            mean = lambda f: float(np.mean([d[f] for d in diags]))
            summary[key][out_key] = {
                "mean_spearman_span_vs_hub_rank": mean("spearman_span_vs_hub_rank"),
                "mean_spearman_span_vs_omega": mean("spearman_span_vs_omega"),
                "mean_spearman_a_vs_hub_rank": mean("spearman_a_vs_hub_rank"),
                "mean_spearman_a_vs_omega": mean("spearman_a_vs_omega"),
                "mean_ols_span_beta_hub_rank": float(np.mean([d["ols_span_on_hub_rank_and_omega"][0] for d in diags])),
                "mean_ols_span_beta_omega": float(np.mean([d["ols_span_on_hub_rank_and_omega"][1] for d in diags])),
                "design_spearman_hub_rank_vs_omega": mean("design_spearman_hub_rank_vs_omega"),
                "mean_span_by_tier": {t: float(np.mean([d["mean_span_by_tier"][t] for d in diags])) for t in ("1", "2", "3")},
                "declared_span_by_tier": {"1": math.log(0.78 / 0.14), "2": math.log(0.74 / 0.34), "3": math.log(0.84 / 0.56)},
            }
        sd = [r["searched_diag_ssm"]["search"] for r in per_n_runs[key]]
        summary[key]["searched_diag_freq_recovery"] = float(np.mean([d["spearman_learned_freq_vs_omega"] for d in sd]))

    out = {
        "mode": "smoke" if args.smoke else "full",
        "network": args.network,
        "train_sizes": train_sizes,
        "seeds": seeds,
        "n_test": n_test,
        "quad_orders": list(quad_orders),
        "geo_diagnostics": geo_diagnostics,
        "summary": summary,
        "per_n_runs": per_n_runs,
        "elapsed_s": time.perf_counter() - t_start,
    }

    if not args.smoke:
        name = "results.json" if args.network == "tiered" else "results_decoupled.json"
        (HERE / name).write_text(json.dumps(out, indent=2) + "\n")

    print(json.dumps({"mode": out["mode"], "elapsed_s": round(out["elapsed_s"], 2), "summary": summary}, indent=2))


if __name__ == "__main__":
    main()
