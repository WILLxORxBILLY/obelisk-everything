"""Intel lab 4-day real-data forecast: PortTrainer + ObeliskSystem vs matched-G cylinder twin vs Kalman SSM.

Run (lab venv):  .venv/bin/python lab/intel_port_forecast/run.py --phase dev    (train + continued val only)
                 python3 tools/seal.py lab/intel_port_forecast                  (seal before any test read)
                 .venv/bin/python lab/intel_port_forecast/run.py --phase test   (Day 3, once)

Data: grid.npz from prepare.py (37 motes, 576 ten-minute bins, NaN = missing, never zero). Days 0-1 train
(bins 0-287), Day 2 continued validation (288-431), Day 3 held-out test (432-575). Each mote is centered and
scaled by its own training-fold mean and standard deviation. Time unit: hour (dt = 1/6 per bin).

All three arms see the same standardized readings and missingness, score the same causal Kalman predictive
NLL (each reading's density before it is assimilated; the per-step sum is the joint one-step-ahead NLL),
start from their own stationary law with mean 0, run L-BFGS-B for the same MAXITER on the training NLL only,
and select among the accepted iterates by continued-validation NLL (filter run through train, then val).

Arm "obelisk" (45-degree cone): a fixed populated ObeliskSystem (one 16-cell ring (a, b) = (0.65, 0.30),
  weights 2 pi / 16, roughness_scale="none", orders (20, 16, 40)) gives the bulk basis U_m. PortTrainer learns
  descriptor-mapped continuous native ports: (sigma, tau, theta)_e = [x_e, y_e, 1] W_loc from each mote's
  standardized floor coordinates (9 parameters for all 37 ports), with H = c0 Pi + c1 L_ref + i omega J_theta
  (poly_degree 1, c1 > 0; i omega J_theta is the antisymmetric residual mode, Re H = f(L) exactly), loss
  gamma >= 0, ProcessNoise.distributed(q) (D = q G), classical_port_observe with learned obs_var, scale and
  offset per port (learn_calibration=True), min_coverage 0.5. The winner is replayed step by step through a
  fresh ObeliskSystem (evolve + classical_port_observe); its NLL must match the trainer's to < 1e-10.
Arm "cylinder" (matched-G control): identical ObeliskSystem, G, U_m, ports, config, init rule and budget; only
  (L_ref, J_theta) are swapped for ObeliskSystem.cylinder_twin_operators() (volume-preserving twin, R = 1).
  J_theta_cyl equals J_theta exactly (the twin map fixes theta and the measure), so the contrast isolates
  the twin's stiffness L_cyl.
Arm "kalman": a regularized linear-Gaussian state-space model with latent dimension 2 * 16 = 32, the real
  dimension of the Obelisk state. x_t = A x_{t-1} + w, A = expm(F dt), F = (K - K^T) - (M M^T + 1e-3 I)
  (every dissipative drift), Q = L L^T (+1e-8 I), y_t = C x_t + off + v, R diagonal, stationary P0 from the
  discrete Lyapunov equation. Ridge LAMBDA_KF (||C||^2 + ||K||^2 + ||M||^2) on the training loss only.
  Exact gradients from the Fisher identity (RTS smoother moments) plus the Lyapunov adjoint for P0.

PortTrainer here tests the reduced linear-Gaussian native-port model: no constitutive-memory z feedback, no
interior-field or exterior-cell reads, no activation reads.
"""
from __future__ import annotations

import argparse
import dataclasses
import json
import math
import sys
import time
from pathlib import Path

import numpy as np
from scipy.linalg import expm, expm_frechet, solve_discrete_lyapunov
from scipy.optimize import minimize

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT))

from engine.coherent_bridge.obelisk_system import ObeliskSystem  # noqa: E402
from engine.coherent_bridge.smooth_profiles import SmoothCell, smooth_ring  # noqa: E402
from engine.learned_map.port_trainer import (  # noqa: E402
    FixedNativeFieldBasis,
    PortStream,
    PortTrainer,
    PortTrainerConfig,
    project_candidate_cell,
)

HERE = Path(__file__).resolve().parent
AXIOM = ("Heat conducts continuously through the Intel Berkeley lab: temperature is one spatially "
         "continuous field over the floor, and every mote expresses it at its own location.")
DT = 1.0 / 6.0
TRAIN, VAL, TEST = slice(0, 288), slice(288, 432), slice(432, 576)
N_CELLS, RING, ORDERS = 16, (0.65, 0.30), (20, 16, 40)
MAXITER = 200
LAMBDA_KF = 1.0
KF_EPS = 1e-3
INIT = {"c0": 2.0 * math.pi / 24.0, "c1_times_low_mode": 0.05, "omega": 0.0, "gamma": 0.1, "q": 0.05,
        "obs_var": 0.1, "port_var": 0.9}
BOOT_BLOCK, BOOT_N, BOOT_SEED = 12, 4000, 20261122
ARMS = ("obelisk", "cylinder", "kalman")


def load():
    z = np.load(HERE / "grid.npz")
    temp, xy = z["temp"].astype(float), z["xy"].astype(float)
    mu, sd = np.nanmean(temp[TRAIN], 0), np.nanstd(temp[TRAIN], 0)
    return (temp - mu) / sd, xy, mu, sd, z["motes"]


def stream(y):
    return PortStream(dts=np.full(y.shape[0], DT), observations=y)


# ----------------------------------------------------------------------------- Obelisk arms (PortTrainer)


def build_obelisk(host, xy):
    s = ObeliskSystem(AXIOM, smooth_ring(*RING, N_CELLS), orders=ORDERS,
                      cell_weights=[2.0 * math.pi / N_CELLS] * N_CELLS, roughness_scale="none")
    basis = FixedNativeFieldBasis.from_system(s)
    info = {}
    if host == "cylinder":
        tw = s.cylinder_twin_operators(radius=1.0)
        info = {"rel_L_gap": float(np.linalg.norm(tw["L_norm_cyl"] - basis.L_ref) / np.linalg.norm(basis.L_ref)),
                "J_theta_gap": float(np.linalg.norm(tw["J_theta_cyl"] - basis.J_theta))}
        basis = dataclasses.replace(basis, L_ref=np.asarray(tw["L_norm_cyl"], float),
                                    J_theta=np.asarray(tw["J_theta_cyl"], float))
    ev = np.linalg.eigvalsh(basis.L_ref)
    low = float(np.min(ev[ev > 1e-8 * float(np.max(ev))]))
    feats = (xy - xy.mean(0)) / xy.std(0)
    cfg = PortTrainerConfig(observation_mode="classical", poly_degree=1, initial_cov_mode="stationary",
                            validation_start="continue", learn_calibration=True, noise_mode="distributed",
                            min_coverage=0.5)
    tr = PortTrainer(basis, n_ports=len(xy), config=cfg, descriptor_features=feats)
    fx = feats[:, 0] / np.max(np.abs(feats[:, 0]))
    cells0 = [SmoothCell(RING[0] + 0.04 * float(fy), RING[1], math.pi + 0.85 * math.pi * float(f))
              for f, fy in zip(fx, feats[:, 1])]
    c1 = INIT["c1_times_low_mode"] / low
    kw = dict(c0=INIT["c0"], c1=c1, omega=INIT["omega"], gamma=INIT["gamma"], noise_rates=INIT["q"],
              obs_vars=INIT["obs_var"])
    th = tr.init_theta(cells0, **kw)
    # scales: each port's stationary predictive variance (before sensor noise) starts at port_var
    _, P0 = tr.initial_belief(th)
    ports = tr.nll_and_grad(th, stream(np.full((1, len(xy)), np.nan)), compute_grad=False)[2]["ports"]
    n = N_CELLS
    var1 = np.array([0.5 * float(b @ P0[:n, :n] @ b) for b in ports])
    th = tr.init_theta(cells0, scales=np.sqrt(INIT["port_var"] / var1), **kw)
    info.update({"L_low_mode": low, "c1_init": c1})
    return s, tr, th, info


def obelisk_replay(sys0, tr, theta, y):
    """Step-by-step causal replay through a fresh ObeliskSystem; per-step joint NLL and marginal predictions."""
    p = tr.unpack(theta)
    cells = tr.nll_and_grad(theta, stream(y[:1]), compute_grad=False)[2]["cells"]
    s = ObeliskSystem(sys0.axiom, sys0.cells, orders=sys0.orders, placement_source="learned",
                      cell_weights=sys0.cell_weights, roughness_scale=sys0.roughness_scale)
    H, g, pn = p["H"], p["gamma"], p["process_noise"]
    s.set_gaussian_state(np.zeros(s.n_cells, dtype=complex), s.stationary_covariance(H, gamma=g, process_noise=pn))
    ports = [project_candidate_cell(tr.basis, c, min_coverage=tr.config.min_coverage)["b_m"].astype(complex)
             for c in cells]
    T, P = y.shape
    step_nll, mean, var = np.zeros(T), np.zeros((T, P)), np.zeros((T, P))
    for t in range(T):
        s.evolve(DT, H=H, gamma=g, process_noise=pn)
        for e in range(P):
            pr = s.predict_classical_port_reading(ports[e], obs_var=float(p["obs_vars"][e]),
                                                  scale=float(p["scales"][e]), offset=float(p["offsets"][e]))
            mean[t, e], var[t, e] = pr["y_pred"], pr["predictive_var"]
        for e in range(P):
            if np.isfinite(y[t, e]):
                o = s.classical_port_observe(ports[e], y_obs=float(y[t, e]), obs_var=float(p["obs_vars"][e]),
                                             scale=float(p["scales"][e]), offset=float(p["offsets"][e]))
                step_nll[t] -= float(o["log_likelihood"])
    return {"step_nll": step_nll, "mean": mean, "var": var, "audit": s.construction_audit(require_learned_placement=True)}


def fit_obelisk(host, xy, y_tr, y_va):
    sys0, tr, th0, info = build_obelisk(host, xy)
    t0 = time.time()
    res = tr.fit(stream(y_tr), th0, val_stream=stream(y_va), maxiter=MAXITER)
    fit_s = time.time() - t0
    theta = res["theta"]
    ver = tr.verify_against_obelisk_system(theta, stream(y_tr))
    p = tr.unpack(theta)
    out = {
        "fit_seconds": fit_s, "nit": res["nit"], "n_candidates": res["n_candidates"],
        "selected_iterate": res["selected_iterate"], "n_infeasible_candidates": res["n_infeasible_candidates"],
        "train_nll": res["train_nll"], "val_nll": res["val_nll"], "n_params": int(th0.size),
        "c0": p["c0"], "c1": p["c1"], "omega": p["omega"], "gamma": p["gamma"], "q": float(p["q_rates"][0]),
        "obs_var_median": float(np.median(p["obs_vars"])), "coverage_min": float(np.min(res["coverages"])),
        "cells": [[c.a, c.b, c.theta] for c in res["cells"]],
        "train_replay_nll_diff": ver["nll_diff"], "train_replay_audit": ver["audit"], **info,
    }
    if host == "obelisk":
        H_bh = sys0.build_hamiltonian(poly_coeffs=(p["c0"], p["c1"]), residual_mode="antisymmetric",
                                      theta_flow=p["omega"])
        out["build_hamiltonian_gap"] = float(np.linalg.norm(H_bh - p["H"]))
    return {"sys0": sys0, "trainer": tr, "theta": theta, "summary": out}


# ----------------------------------------------------------------------------- regularized Kalman baseline


def _softplus(u):
    return np.where(u > 30.0, u, np.log1p(np.exp(np.minimum(u, 30.0))))


def _sigmoid(u):
    return 1.0 / (1.0 + np.exp(-np.clip(u, -60.0, 60.0)))


class KalmanSSM:
    def __init__(self, n_obs, dim, lam):
        self.P, self.d, self.lam = n_obs, dim, lam
        self.tril = np.tril_indices(dim)
        self.sizes = [dim * dim, dim * dim, len(self.tril[0]), n_obs * dim, n_obs, n_obs]

    def split(self, v):
        out, i = [], 0
        for s in self.sizes:
            out.append(v[i:i + s])
            i += s
        d, P = self.d, self.P
        L = np.zeros((d, d))
        L[self.tril] = out[2]
        return out[0].reshape(d, d), out[1].reshape(d, d), L, out[3].reshape(P, d), out[4], out[5]

    def mats(self, v):
        K, M, L, C, uR, off = self.split(v)
        F = (K - K.T) - (M @ M.T + KF_EPS * np.eye(self.d))
        A = expm(F * DT)
        Q = L @ L.T + 1e-8 * np.eye(self.d)
        P0 = solve_discrete_lyapunov(A, Q)
        return {"K": K, "M": M, "L": L, "C": C, "uR": uR, "off": off, "F": F, "A": A, "Q": Q,
                "P0": 0.5 * (P0 + P0.T), "R": 1e-6 + _softplus(uR)}

    def init(self, y_tr):
        d = self.d
        gam, om = INIT["gamma"], INIT["c0"]
        J = np.zeros((d, d))
        for k in range(0, d, 2):
            J[k, k + 1], J[k + 1, k] = -1.0, 1.0
        K0, M0 = 0.5 * om * J, math.sqrt(gam - KF_EPS) * np.eye(d)
        L0 = math.sqrt(1.0 - math.exp(-2.0 * gam * DT)) * np.eye(d)
        yc = np.where(np.isfinite(y_tr), y_tr, 0.0)
        m = np.isfinite(y_tr).astype(float)
        cov = (yc.T @ yc) / np.maximum(m.T @ m, 1.0)
        lam, V = np.linalg.eigh(0.5 * (cov + cov.T))
        lam, V = lam[::-1][:d], V[:, ::-1][:, :d]
        C0 = V * np.sqrt(np.clip(lam, 0.0, None) * 0.9)[None, :]
        uR0 = np.full(self.P, math.log(math.expm1(INIT["obs_var"] - 1e-6)))
        return np.concatenate([K0.ravel(), M0.ravel(), L0[self.tril], C0.ravel(), uR0, np.zeros(self.P)])

    def run(self, v, y, state=None, smooth=False):
        mt = self.mats(v)
        A, Q, C, R, off = mt["A"], mt["Q"], mt["C"], mt["R"], mt["off"]
        d, (T, P) = self.d, y.shape
        m, Pc = (np.zeros(d), mt["P0"].copy()) if state is None else (state[0].copy(), state[1].copy())
        mf, Pf, mp, Pp = [m], [Pc], [], []
        step_nll, mean, var = np.zeros(T), np.zeros((T, P)), np.zeros((T, P))
        for t in range(T):
            m, Pc = A @ m, A @ Pc @ A.T + Q
            Pc = 0.5 * (Pc + Pc.T)
            mp.append(m)
            Pp.append(Pc)
            mean[t], var[t] = C @ m + off, np.einsum("ij,jk,ik->i", C, Pc, C) + R
            o = np.isfinite(y[t])
            if o.any():
                Co = C[o]
                S = Co @ Pc @ Co.T + np.diag(R[o])
                cs = np.linalg.cholesky(0.5 * (S + S.T))
                nu = y[t, o] - Co @ m - off[o]
                w = np.linalg.solve(cs, nu)
                step_nll[t] = 0.5 * (o.sum() * math.log(2.0 * math.pi) + 2.0 * np.sum(np.log(np.diag(cs))) + w @ w)
                Kg = np.linalg.solve(cs.T, np.linalg.solve(cs, Co @ Pc)).T
                IK = np.eye(d) - Kg @ Co
                m = m + Kg @ nu
                Pc = IK @ Pc @ IK.T + (Kg * R[o]) @ Kg.T
                Pc = 0.5 * (Pc + Pc.T)
            mf.append(m)
            Pf.append(Pc)
        out = {"step_nll": step_nll, "mean": mean, "var": var, "final_state": (m, Pc), "mats": mt}
        if not smooth:
            return out
        ms, Ps = [None] * (T + 1), [None] * (T + 1)  # index k <-> time k - 1 (k = 0 is the prior x_{-1})
        ms[T], Ps[T] = mf[T], Pf[T]
        cross = [None] * T  # Cov(x_t, x_{t-1} | all), t = 0..T-1
        for k in range(T - 1, -1, -1):
            Jg = np.linalg.solve(Pp[k], A @ Pf[k]).T  # Pf A^T Pp^{-1}
            ms[k] = mf[k] + Jg @ (ms[k + 1] - mp[k])
            Ps[k] = Pf[k] + Jg @ (Ps[k + 1] - Pp[k]) @ Jg.T
            Ps[k] = 0.5 * (Ps[k] + Ps[k].T)
            cross[k] = Ps[k + 1] @ Jg.T
        out.update({"ms": ms, "Ps": Ps, "cross": cross})
        return out

    def loss_grad(self, v, y):
        r = self.run(v, y, smooth=True)
        mt, ms, Ps, cross = r["mats"], r["ms"], r["Ps"], r["cross"]
        A, Q, C, R, off, P0 = mt["A"], mt["Q"], mt["C"], mt["R"], mt["off"], mt["P0"]
        d, (T, P) = self.d, y.shape
        Exx = [Ps[k] + np.outer(ms[k], ms[k]) for k in range(T + 1)]
        S11, S00 = sum(Exx[1:]), sum(Exx[:-1])
        S10 = sum(cross[k] + np.outer(ms[k + 1], ms[k]) for k in range(T))
        Qi = np.linalg.inv(Q)
        gA = Qi @ (S10 - A @ S00)
        W = S11 - S10 @ A.T - A @ S10.T + A @ S00 @ A.T
        gQ = -0.5 * T * Qi + 0.5 * Qi @ W @ Qi
        P0i = np.linalg.inv(P0)
        gP0 = -0.5 * P0i + 0.5 * P0i @ Exx[0] @ P0i
        gC, gR, goff = np.zeros_like(C), np.zeros(P), np.zeros(P)
        for t in range(T):
            o = np.isfinite(y[t])
            if not o.any():
                continue
            mk, Pk, Ek, Co = ms[t + 1], Ps[t + 1], Exx[t + 1], C[o]
            res = y[t, o] - Co @ mk - off[o]
            gC[o] += ((y[t, o] - off[o])[:, None] * mk[None, :] - Co @ Ek) / R[o][:, None]
            goff[o] += res / R[o]
            gR[o] += -0.5 / R[o] + 0.5 * (res * res + np.einsum("ij,jk,ik->i", Co, Pk, Co)) / (R[o] * R[o])
        Lam = solve_discrete_lyapunov(A.T, 0.5 * (gP0 + gP0.T))
        Lam = 0.5 * (Lam + Lam.T)
        gA = gA + 2.0 * Lam @ A @ P0
        gQ = 0.5 * (gQ + gQ.T) + Lam
        gF = DT * expm_frechet(DT * mt["F"].T, gA, compute_expm=False)
        gK, gM = gF - gF.T, -(gF + gF.T) @ mt["M"]
        gL = (2.0 * gQ @ mt["L"])[self.tril]
        ll = -float(np.sum(r["step_nll"]))
        reg = self.lam * (np.sum(C * C) + np.sum(mt["K"] ** 2) + np.sum(mt["M"] ** 2))
        grad_ll = np.concatenate([gK.ravel(), gM.ravel(), gL, gC.ravel(), gR * _sigmoid(mt["uR"]), goff])
        grad_reg = np.concatenate([2.0 * self.lam * mt["K"].ravel(), 2.0 * self.lam * mt["M"].ravel(),
                                   np.zeros(len(gL)), 2.0 * self.lam * C.ravel(), np.zeros(2 * P)])
        return -ll + reg, -grad_ll + grad_reg, -ll

    def val_nll(self, v, y_tr, y_va):
        st = self.run(v, y_tr)["final_state"]
        return float(np.sum(self.run(v, y_va, state=st)["step_nll"]))

    def fit(self, y_tr, y_va, v0):
        cands = [v0.copy()]
        res = minimize(lambda v: self.loss_grad(v, y_tr)[:2], v0, method="L-BFGS-B", jac=True,
                       callback=lambda xk: cands.append(np.asarray(xk, float).copy()),
                       options={"maxiter": MAXITER, "ftol": 1e-10, "gtol": 1e-6})
        if not np.array_equal(res.x, cands[-1]):
            cands.append(np.asarray(res.x, float).copy())
        scored = [(self.val_nll(v, y_tr, y_va), i, v) for i, v in enumerate(cands)]
        best, it, v = min(scored, key=lambda r: (r[0], r[1]))
        return {"theta": v, "val_nll": best, "selected_iterate": it, "n_candidates": len(cands), "nit": int(res.nit),
                "train_nll": float(np.sum(self.run(v, y_tr)["step_nll"]))}


def kalman_grad_check(y):
    """Fisher-identity gradient vs central differences on a small instance (5 ports, dim 4, 40 steps)."""
    rng = np.random.default_rng(7)
    km = KalmanSSM(5, 4, LAMBDA_KF)
    v = km.init(y[:40, :5]) + 0.05 * rng.standard_normal(sum(km.sizes))
    _, g, _ = km.loss_grad(v, y[:40, :5])
    errs = []
    for i in rng.choice(v.size, 25, replace=False):
        e = np.zeros_like(v)
        e[i] = 1e-6
        fd = (km.loss_grad(v + e, y[:40, :5])[0] - km.loss_grad(v - e, y[:40, :5])[0]) / 2e-6
        errs.append(abs(fd - g[i]) / max(1.0, abs(fd)))
    return float(max(errs))


def fit_kalman(y_tr, y_va):
    km = KalmanSSM(y_tr.shape[1], 2 * N_CELLS, LAMBDA_KF)
    v0 = km.init(y_tr)
    t0 = time.time()
    res = km.fit(y_tr, y_va, v0)
    s = {k: res[k] for k in ("val_nll", "selected_iterate", "n_candidates", "nit", "train_nll")}
    s.update({"fit_seconds": time.time() - t0, "n_params": int(v0.size), "latent_dim": km.d, "lambda": LAMBDA_KF})
    return {"model": km, "theta": res["theta"], "summary": s}


# ----------------------------------------------------------------------------- phases


def fit_all(y_tr, y_va, xy):
    arms = {h: fit_obelisk(h, xy, y_tr, y_va) for h in ("obelisk", "cylinder")}
    arms["kalman"] = fit_kalman(y_tr, y_va)
    return arms


def n_obs(y):
    return int(np.isfinite(y).sum())


def jsonable(x):
    if isinstance(x, dict):
        return {k: jsonable(v) for k, v in x.items()}
    if isinstance(x, (list, tuple)):
        return [jsonable(v) for v in x]
    if isinstance(x, np.ndarray):
        return x.tolist()
    if isinstance(x, (np.floating, np.integer, np.bool_)):
        return x.item()
    return x


def phase_dev():
    y, xy, mu, sd, motes = load()
    y = y[:VAL.stop]  # the test fold is never read in this phase
    y_tr, y_va = y[TRAIN], y[VAL]
    arms = fit_all(y_tr, y_va, xy)
    out = {"phase": "dev", "n_motes": int(y.shape[1]), "n_train_obs": n_obs(y_tr), "n_val_obs": n_obs(y_va),
           "maxiter": MAXITER, "kalman_grad_check_max_rel_err": kalman_grad_check(y_tr), "arms": {}}
    for a in ARMS:
        s = dict(arms[a]["summary"])
        s["train_nll_per_obs"] = s["train_nll"] / out["n_train_obs"]
        s["val_nll_per_obs"] = s["val_nll"] / out["n_val_obs"]
        out["arms"][a] = s
    (HERE / "results_dev.json").write_text(json.dumps(jsonable(out), indent=2) + "\n")
    for a in ARMS:
        s = out["arms"][a]
        print(f"{a:9s} train {s['train_nll_per_obs']:.4f}  val {s['val_nll_per_obs']:.4f} nats/reading  "
              f"nit {s['nit']}  sel {s['selected_iterate']}/{s['n_candidates']}  {s['fit_seconds']:.0f}s")
    print("replay |dNLL| obelisk", out["arms"]["obelisk"]["train_replay_nll_diff"],
          "cylinder", out["arms"]["cylinder"]["train_replay_nll_diff"],
          "| kalman grad check", out["kalman_grad_check_max_rel_err"])


def block_bootstrap(stats_fn, T, rng):
    n_blocks = int(math.ceil(T / BOOT_BLOCK))
    draws = []
    for _ in range(BOOT_N):
        starts = rng.integers(0, T, n_blocks)
        idx = ((starts[:, None] + np.arange(BOOT_BLOCK)[None, :]) % T).ravel()[:T]
        draws.append(stats_fn(idx))
    draws = np.array(draws)
    return np.percentile(draws, [2.5, 97.5], axis=0)


def phase_test():
    dev = json.loads((HERE / "results_dev.json").read_text())
    y, xy, mu, sd, motes = load()
    y_tr, y_va, y_te = y[TRAIN], y[VAL], y[TEST]
    arms = fit_all(y_tr, y_va, xy)  # deterministic refit on train + val; must reproduce the dev selection
    det = {a: abs(arms[a]["summary"]["val_nll"] - dev["arms"][a]["val_nll"]) for a in ARMS}
    if max(det.values()) > 1e-8:
        raise SystemExit(f"refit does not reproduce the dev selection: {det}")
    temp = y * sd + mu
    obs_te = np.isfinite(y_te)
    log_sd = np.log(sd)[None, :] * obs_te
    per = {}
    for a in ARMS:
        t0 = time.time()
        if a == "kalman":
            r = arms[a]["model"].run(arms[a]["theta"], y)
            parity = None
        else:
            r = obelisk_replay(arms[a]["sys0"], arms[a]["trainer"], arms[a]["theta"], y)
            fast = arms[a]["trainer"].nll_and_grad(arms[a]["theta"], stream(y), compute_grad=False)[2]["nll"]
            parity = abs(float(np.sum(r["step_nll"])) - float(fast))
        score_s = time.time() - t0
        m_c = r["mean"][TEST] * sd + mu
        s_c = np.sqrt(r["var"][TEST]) * sd
        err = np.where(obs_te, m_c - temp[TEST], np.nan)
        z = np.where(obs_te, np.abs(err) / s_c, np.nan)
        marg = np.where(obs_te, 0.5 * np.log(2 * np.pi * s_c ** 2) + 0.5 * z ** 2, 0.0)
        per[a] = {"step_nll_C": r["step_nll"][TEST] + log_sd.sum(1), "sq": np.nan_to_num(err ** 2),
                  "inside": np.nan_to_num(z <= 1.959964), "marg": marg.sum(1), "n": obs_te.sum(1),
                  "parity": parity, "score_seconds": score_s, "audit": r.get("audit")}
    N = int(obs_te.sum())
    summary = {}
    for a in ARMS:
        p = per[a]
        summary[a] = {"test_nll_per_obs_C": float(p["step_nll_C"].sum() / N),
                      "test_marginal_nll_per_obs_C": float(p["marg"].sum() / N),
                      "test_rmse_C": float(math.sqrt(p["sq"].sum() / N)),
                      "test_cov95": float(p["inside"].sum() / N),
                      "fit_seconds": arms[a]["summary"]["fit_seconds"], "score_seconds": p["score_seconds"],
                      "replay_parity_full_stream": p["parity"], "audit": p["audit"]}
    rng = np.random.default_rng(BOOT_SEED)
    T = y_te.shape[0]
    comps = {}
    for b in ("cylinder", "kalman"):
        o, q = per["obelisk"], per[b]

        def stats(idx, o=o, q=q):
            n = o["n"][idx].sum()
            return [(o["step_nll_C"][idx].sum() - q["step_nll_C"][idx].sum()) / n,
                    math.sqrt(o["sq"][idx].sum() / n) - math.sqrt(q["sq"][idx].sum() / n),
                    abs(o["inside"][idx].sum() / n - 0.95) - abs(q["inside"][idx].sum() / n - 0.95)]
        point = stats(np.arange(T))
        lo, hi = block_bootstrap(stats, T, rng)
        comps[f"obelisk_minus_{b}"] = {k: {"point": point[i], "ci95": [float(lo[i]), float(hi[i])]}
                                       for i, k in enumerate(("nll_per_obs", "rmse_C", "abs_cov95_error"))}
    out = {"phase": "test", "n_test_obs": N, "test_observed_fraction": float(obs_te.mean()),
           "refit_val_nll_gap": det, "dev_arms": {a: jsonable(arms[a]["summary"]) for a in ARMS},
           "test": jsonable(summary), "comparisons": comps,
           "bootstrap": {"block_bins": BOOT_BLOCK, "resamples": BOOT_N, "seed": BOOT_SEED, "circular": True}}
    (HERE / "results.json").write_text(json.dumps(jsonable(out), indent=2) + "\n")
    for a in ARMS:
        s = summary[a]
        print(f"{a:9s} NLL {s['test_nll_per_obs_C']:.4f}  RMSE {s['test_rmse_C']:.3f} C  cov95 {s['test_cov95']:.3f}"
              f"  fit {s['fit_seconds']:.0f}s  parity {s['replay_parity_full_stream']}")
    for k, c in comps.items():
        print(k, {m: (round(v["point"], 4), [round(x, 4) for x in v["ci95"]]) for m, v in c.items()})


if __name__ == "__main__":
    ap = argparse.ArgumentParser()
    ap.add_argument("--phase", choices=("dev", "test"), required=True)
    {"dev": phase_dev, "test": phase_test}[ap.parse_args().phase]()
