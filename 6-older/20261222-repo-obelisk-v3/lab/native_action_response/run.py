"""Native action-response pilot (protocol.md revision 3, frozen before this run).

External system: the independent 12-oscillator network (tiered), velocity impulses with hidden per-episode
actuator faults. The learner must act, see consequences, update its belief about each actuator's signed
effectiveness g_j, and choose the next action from that belief.

Main arm NF: native forecaster da/dtau = (-gamma - i omega S) a propagated by ObeliskSystem.evolve; decoder
p = -(1/omega) E S^-1 Im a, v = E Re a - gamma p with E_ij = F_j(q_i) read at q_i = Phi(P_i); footprint casts
delta a = alpha u g_j S e_j (alpha: known L2 gate, only the commanded cell engaged); gain evidence held and
re-emitted by the R-025 GaussianField with B_g^T B_g = G.

Run:  .venv/bin/python lab/native_action_response/run.py            (full pilot)
      .venv/bin/python lab/native_action_response/run.py --smoke    (one seed, small)
"""
from __future__ import annotations

raise SystemExit(
    "BLOCKED: this pilot is dead code. It builds its external system by loading the oscillator-network simulator "
    "from the oscillator-network benchmark, which was quarantined as INVALID (now in the lab quarantine folder) "
    "(and quarantined code must not be imported or repointed). The pilot also predates [R-037] and was never "
    "rebuilt on a valid ObeliskSystem arm. Rebuild the independent simulator and the learner on a valid "
    "ObeliskSystem arm before reuse; the saved results.json / results_smoke.json are a record only."
)

import argparse
import json
import math
import sys
import time
from pathlib import Path

import numpy as np
from scipy.linalg import expm
from scipy.optimize import minimize

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT))
from engine.coherent_bridge.obelisk_system import ObeliskSystem  # noqa: E402
from engine.coherent_bridge.roughness import footprint_columns  # noqa: E402
from engine.coherent_bridge.smooth_profiles import SmoothCell, normalized_values  # noqa: E402
from engine.constraint_field.field import GaussianField  # noqa: E402

# The independent simulator loader was removed: it pointed at a quarantined INVALID benchmark and must not be
# reused. These names are unavailable until the simulator is rebuilt on a valid arm (see BLOCKED note above).
_sep_cmaes = build_hierarchical_network = None

HERE = Path(__file__).resolve().parent
N = 12
DT = 0.45
SIGMA = 0.08
PROC_SD = 0.01
U_MAX = 1.5
U_GRID = np.linspace(-U_MAX, U_MAX, 13)
ACTION_COST = 0.02
T_CAP = 25
SUCCESS_FRAC = 0.25  # amendment 1: success = true energy below 25% of the episode's initial energy
X0_SD = 0.65
GAIN_PRIOR_SD = 0.6
BETAS = (0.0, 0.2, 1.0)
AXIOM = ("A: the declared 12-oscillator network with its 12 velocity-impulse actuator channels, 12 position "
         "sensor channels and the expression catalog of protocol.md section 1")
FIT_ORDERS, FINAL_ORDERS = (20, 16, 40), (28, 24, 56)


# =============================================================================== episodes
def make_episodes(net, n_ep, seed, faulty):
    rng = np.random.default_rng(seed)
    eps = []
    for _ in range(n_ep):
        g = np.ones(N)
        if faulty:
            g = rng.uniform(0.9, 1.1, N)
            idx = rng.permutation(N)
            g[idx[:3]] = rng.uniform(0.3, 0.6, 3)
            g[idx[3]] = -1.0
            g[idx[4]] = 0.0
        eps.append({"x0": rng.normal(scale=X0_SD, size=2 * N), "g": g,
                    "sensors": [np.sort(rng.choice(N, 6, replace=False)) for _ in range(T_CAP)],
                    "noise": rng.normal(scale=SIGMA, size=(T_CAP, 6)),
                    "proc": rng.normal(scale=PROC_SD, size=(T_CAP, 2 * N)),
                    "acts": [(int(rng.integers(N)), float(rng.uniform(-U_MAX, U_MAX))) for _ in range(T_CAP)]})
    return eps


def rollout_training(net, ep):
    """Training/validation episodes: nominal gains, random actions; returns (actions, sensors, readings)."""
    phi = net["Phi"]
    x = ep["x0"].copy()
    ys = []
    for k in range(T_CAP):
        j, u = ep["acts"][k]
        x = x.copy(); x[N + j] += u * ep["g"][j]
        x = phi @ x + ep["proc"][k]
        ys.append(x[:N][ep["sensors"][k]] + ep["noise"][k])
    return ys


# =============================================================================== models
class Model:
    """A linear-Gaussian physical model: x' = A (x + u g_j d_j) + w, positions sensed."""

    def __init__(self, a_phys, d, q_var, name, extra=None):
        self.A, self.D, self.q_var, self.name = a_phys, d, q_var, name  # d: (2N, N) columns = response dirs
        self.extra = extra or {}


def pack(data):
    """Stack training episodes for the batched filter."""
    eps = [ep for ep, _ in data]
    return {"j": np.array([[a[0] for a in ep["acts"]] for ep in eps]),
            "u": np.array([[a[1] for a in ep["acts"]] for ep in eps]),
            "idx": np.array([ep["sensors"] for ep in eps]),
            "y": np.array([ys for _, ys in data])}


def nll(model, data):
    """One-step prediction NLL over training episodes (actions known, nominal gains), batched over episodes."""
    pk = data if isinstance(data, dict) else pack(data)
    A, D, q = model.A, model.D, model.q_var
    ne = pk["j"].shape[0]
    ar = np.arange(ne)[:, None]
    mu = np.zeros((ne, 2 * N))
    P = np.broadcast_to(X0_SD ** 2 * np.eye(2 * N), (ne, 2 * N, 2 * N)).copy()
    total = 0.0
    I6 = SIGMA ** 2 * np.eye(6)
    for k in range(T_CAP):
        mu = (mu + pk["u"][:, k, None] * D[:, pk["j"][:, k]].T) @ A.T
        P = A @ P @ A.T
        P[:, np.arange(2 * N), np.arange(2 * N)] += q
        idx = pk["idx"][:, k]
        HP = P[ar, idx, :]                                   # (ne, 6, 2N)
        S = np.take_along_axis(HP, idx[:, None, :], axis=2) + I6
        nu = pk["y"][:, k] - mu[ar, idx]
        try:
            L = np.linalg.cholesky(S)
        except np.linalg.LinAlgError:
            return 1e9
        z = np.linalg.solve(L, nu[..., None])[..., 0]
        total += 0.5 * float((z * z).sum()) + float(np.log(np.diagonal(L, axis1=1, axis2=2)).sum())
        Sinv_HP = np.linalg.solve(S, HP)                      # (ne, 6, 2N)
        mu = mu + np.einsum("nki,nk->ni", HP, np.linalg.solve(S, nu[..., None])[..., 0])  # K nu, K = P H^T S^-1
        P = P - np.transpose(HP, (0, 2, 1)) @ Sinv_HP
        if not np.all(np.isfinite(mu)) or np.abs(mu).max() > 1e4:
            return 1e9
    return total / ne


# ---------------------------------------------------------------- native construction
def unpack_native(z):
    z = np.asarray(z, float)
    a = 0.05 + 0.9 / (1 + np.exp(-z[0:N]))
    b = a / (1 + np.exp(-z[N:2 * N]))
    th = z[2 * N:3 * N] % (2 * np.pi)
    omega, gamma, q_var = np.exp(z[3 * N]), np.exp(z[3 * N + 1]), np.exp(z[3 * N + 2])
    return a, b, th, omega, gamma, q_var


def native_parts(z, orders=FIT_ORDERS, perm=None, route_query=False):
    a, b, th, omega, gamma, q_var = unpack_native(z)
    cells = [SmoothCell(float(a[i]), float(b[i]), float(th[i])) for i in range(N)]
    sysm = ObeliskSystem(AXIOM, cells, orders=orders)
    if sysm.rank < N:
        return None
    S, S_inv, G = sysm.S, np.linalg.inv(sysm.S), sysm.G
    o = np.arange(N) if perm is None else np.asarray(perm)
    q_pts = np.array([[(1 - a[o[i]]) * np.cos(th[o[i]]), (1 - a[o[i]]) * np.sin(th[o[i]]), b[o[i]]]
                      for i in range(N)])  # q_i = Phi(P_{o(i)}): inner axle end
    if route_query:  # E_ij = F_j(q_i) read through ObeliskSystem.query_interior_field (unit amplitude per cell)
        cols = []
        for j in range(N):
            sysm.set_pure_state(np.eye(N)[j].astype(complex), eta=1.0)
            cols.append(sysm.query_interior_field(q_pts)["amplitude"])
        E = np.real(np.array(cols).T)
        E_direct = normalized_values(q_pts, sysm.ops) @ sysm.S_pinv
        query_gap = float(np.abs(E - E_direct).max())
    else:
        E = normalized_values(q_pts, sysm.ops) @ sysm.S_pinv  # E_ij = F_j(q_i)
        query_gap = None
    if np.linalg.cond(E) > 1e6:
        return None
    # decoder T: x = [p; v] = T [Re a; Im a]
    T = np.zeros((2 * N, 2 * N))
    T[:N, N:] = -(1 / omega) * E @ S_inv
    T[N:, :N] = E
    T[N:, N:] = (gamma / omega) * E @ S_inv
    M = np.block([[-gamma * np.eye(N), omega * S], [-omega * S, -gamma * np.eye(N)]])
    A_nat = expm(DT * M)
    T_inv = np.linalg.inv(T)
    A_phys = T @ A_nat @ T_inv
    cast_native = np.vstack([S[:, o], np.zeros((N, N))])  # actuator j casts through cell o(j): [Re; Im] of S e
    D = T @ cast_native  # physical response directions: [0; E S e_j]
    return {"sys": sysm, "E": E, "S": S, "G": G, "T": T, "T_inv": T_inv, "A_nat": A_nat, "A_phys": A_phys,
            "D": D, "q_var": q_var, "omega": omega, "gamma": gamma, "a": a, "b": b, "theta": th,
            "q_pts": q_pts, "cells": cells, "perm": o, "query_gap": query_gap}


def native_model(z, orders=FIT_ORDERS, perm=None, route_query=False):
    parts = native_parts(z, orders, perm, route_query)
    if parts is None:
        return None
    return Model(parts["A_phys"], parts["D"], parts["q_var"], "native", parts)


def fit_native(data, seed, budget=(12, 25)):
    rng = np.random.default_rng(seed)
    z0 = np.concatenate([rng.normal(0, 0.3, N), rng.normal(0, 0.3, N), rng.uniform(0, 2 * np.pi, N),
                         [math.log(1.2), math.log(0.05), math.log(1e-3)]])

    def f(z):
        m = native_model(z)
        return 1e9 if m is None else nll(m, data)

    t = time.time()
    zb, fb, nev = _sep_cmaes(f, z0, 0.5, budget[0], budget[1], seed)
    return zb, {"nll": fb, "evals": nev, "seconds": time.time() - t, "optimizer": "sep-CMA-ES"}


# ---------------------------------------------------------------- ordinary learned forecaster
IU = np.triu_indices(N, 1)


def ordinary_A(w):
    k_diag = np.exp(w[:N])
    off = np.zeros((N, N)); off[IU] = w[N:N + len(IU[0])]
    K = np.diag(k_diag) + off + off.T
    c = np.exp(w[N + len(IU[0]):N + len(IU[0]) + N])
    M = np.zeros((2 * N, 2 * N)); M[:N, N:] = np.eye(N); M[N:, :N] = -K; M[N:, N:] = -np.diag(c)
    return expm(DT * M)


N_ORD = N + len(IU[0]) + N + 1  # + log q_var


def fit_ordinary(data, D_fixed, maxiter=60):
    w0 = np.concatenate([np.log(np.full(N, 1.5)), np.zeros(len(IU[0])), np.log(np.full(N, 0.1)), [math.log(1e-3)]])

    def f(w):
        return nll(Model(ordinary_A(w[:-1]), D_fixed, math.exp(w[-1]), "ord"), data)

    t = time.time()
    res = minimize(f, w0, method="L-BFGS-B", options={"maxiter": maxiter})
    return res.x, {"nll": float(res.fun), "evals": int(res.nfev), "seconds": time.time() - t, "optimizer": "L-BFGS-B"}


def fit_template(A, q_var, data, maxiter=40):
    """One velocity-impulse response vector per actuator (12 x 12), learned and then frozen."""
    def build(c):
        D = np.zeros((2 * N, N)); D[N:, :] = c.reshape(N, N)
        return D

    def f(c):
        return nll(Model(A, build(c), q_var, "tmpl"), data)

    t = time.time()
    res = minimize(f, np.zeros(N * N), method="L-BFGS-B", options={"maxiter": maxiter})
    return build(res.x), {"nll": float(res.fun), "evals": int(res.nfev), "seconds": time.time() - t}


# =============================================================================== gain belief (R-025 field)
class GainBelief:
    rk4_checks_left = 20  # the RK4 loop itself is run on the first evidence events and compared with the flow

    def __init__(self, coupling_G=None, learn=True):
        self.learn = learn
        self.relax_gap = 0.0
        lam = 1.0 / GAIN_PRIOR_SD ** 2
        B = np.eye(N) if coupling_G is None else footprint_columns(coupling_G)
        self.field = GaussianField(B, lam=lam, R=1.0)
        self.mean = np.ones(N)
        self.var = np.full(N, GAIN_PRIOR_SD ** 2)
        self.exercised = np.zeros(N, bool)

    def add(self, j, value, precision):
        """One genuine observation: retained statistics change once (n_j counts precision, s_j its sum)."""
        if not self.learn or precision <= 0:
            return
        self.field.n[j] += precision
        self.field.s[j] += precision * value
        self.exercised[j] = True
        # Re-emission of stored evidence only. dx/dtau = -lam x + B e is linear, so its exact flow
        # (GaussianField.exact) is used in the loop; the RK4 cell-by-cell loop is run on early events as a check.
        dur = 12.0 / self.field.lam
        x0 = self.field.x.copy()
        if GainBelief.rk4_checks_left > 0:
            GainBelief.rk4_checks_left -= 1
            x_rk4, _ = self.field.relax_local(duration=dur, x0=x0)
            GainBelief.rk4_vs_flow = max(getattr(GainBelief, "rk4_vs_flow", 0.0),
                                         float(np.abs(x_rk4 - self.field.exact(x0, dur)).max()))
        self.field.x = self.field.exact(x0, dur)
        m_eq, P_eq = self.field.equilibrium()
        self.relax_gap = max(self.relax_gap, float(np.abs(self.field.x - m_eq).max()))
        GainBelief.max_relax_gap = max(getattr(GainBelief, "max_relax_gap", 0.0), self.relax_gap)
        B = self.field.B
        self.mean = 1.0 + B.T @ self.field.x
        self.var = np.einsum("ti,tu,ui->i", B, P_eq, B)


# =============================================================================== controller + episode
def run_episode(model, ep, net, belief, beta, zero_readings=False, true_gains=False, native=None, act=True):
    A, D, Q = model.A, model.D, model.q_var * np.eye(2 * N)
    phi = net["Phi"]
    x = ep["x0"].copy()
    e0 = float(x @ x)
    mu, P = np.zeros(2 * N), X0_SD ** 2 * np.eye(2 * N)
    actions, energies, exp_energies, pred_err, cost = [], [], [], [], 0.0
    steps = None
    for k in range(T_CAP):
        g_mean = ep["g"] if true_gains else belief.mean
        g_var = np.zeros(N) if true_gains else belief.var
        # --- choose action: one-step lookahead on expected energy + cost - beta * gain information
        best = (np.inf, 0, 0.0)
        if act:
            base = A @ mu
            trP = np.trace(A @ P @ A.T + Q)
            W = A @ D                                            # (2N, N)
            ww, wp, bw = (W * W).sum(0), (W[:N] * W[:N]).sum(0), base @ W
            uu = U_GRID[None, :]
            e = (base @ base + 2 * uu * (g_mean * bw)[:, None] + uu ** 2 * ((g_mean ** 2 + g_var) * ww)[:, None] + trP)
            info = 0.5 * np.log1p(uu ** 2 * (g_var * 0.5 * wp)[:, None] / SIGMA ** 2)
            sc = e + ACTION_COST * np.abs(uu) - beta * info
            jj, ui = np.unravel_index(int(np.argmin(sc)), sc.shape)
            best = (float(sc[jj, ui]), int(jj), float(U_GRID[ui]))
        _, j, u = best
        actions.append((j, round(u, 6)))
        cost += ACTION_COST * abs(u)
        # --- true system: impulse before propagation
        x = x.copy(); x[N + j] += u * ep["g"][j]
        x = phi @ x + ep["proc"][k]
        # --- learner predicts (gain uncertainty inflates the covariance)
        pre = mu + u * g_mean[j] * D[:, j]
        mu_m = A @ pre
        P_m = A @ (P + u * u * g_var[j] * np.outer(D[:, j], D[:, j])) @ A.T + Q
        pred_err.append(float(np.sqrt(np.mean((mu_m[:N] - x[:N]) ** 2))))
        if native is not None:  # main arm: mean amplitude propagated by the engine's bridge, checked
            a_q = native["T_inv"] @ pre
            a_c = a_q[:N] + 1j * a_q[N:]
            s = native["sys"]
            s.set_pure_state(a_c)
            s.evolve(native["omega"] * DT, gamma=native["gamma"] / native["omega"])
            amp = s.amplitude
            x_eng = native["T"] @ np.concatenate([amp.real, amp.imag])
            native["engine_gap"] = max(native.get("engine_gap", 0.0), float(np.abs(x_eng - mu_m).max()))
        idx = ep["sensors"][k]
        y = np.zeros(6) if zero_readings else x[:N][idx] + ep["noise"][k]
        H = np.zeros((6, 2 * N)); H[np.arange(6), idx] = 1.0
        S_in = H @ P_m @ H.T + SIGMA ** 2 * np.eye(6)
        S_inv = np.linalg.inv(S_in)
        nu = y - H @ mu_m
        # --- gain evidence for the actuator just used (one genuine observation)
        if not true_gains and abs(u) > 1e-12:
            h = u * (H @ (A @ D[:, j]))
            prec = float(h @ S_inv @ h)
            if prec > 1e-12:
                old = belief.mean[j]
                belief.add(j, old + float(h @ S_inv @ nu) / prec, prec)
                mu_m = mu_m + u * (belief.mean[j] - old) * (A @ D[:, j])
                nu = y - H @ mu_m
        Kg = P_m @ H.T @ S_inv
        mu = mu_m + Kg @ nu
        P = P_m - Kg @ H @ P_m
        e_true = float(x @ x)
        energies.append(e_true)
        exp_energies.append(float(mu @ mu + np.trace(P)))
        if e_true < SUCCESS_FRAC * e0:
            steps = k + 1
            break
    return {"success": steps is not None, "steps": steps if steps else T_CAP, "final_energy_frac": energies[-1] / e0,
            "cost": cost, "actions": actions, "exp_vs_true_log_ratio": float(np.mean(
                np.log(np.array(exp_energies) / np.array(energies)))),
            "pred_rmse": float(np.mean(pred_err)),
            "gain_err_exercised": float(np.mean(np.abs(belief.mean - ep["g"])[belief.exercised]))
            if (not true_gains and belief.exercised.any()) else None}


# =============================================================================== arms
def local_D():
    D = np.zeros((2 * N, N)); D[N:, :] = np.eye(N)
    return D


def evaluate(models, net, val, test):
    out = {}
    for name, spec in models.items():
        model, coupling, learn, kw = spec["model"], spec.get("coupling"), spec.get("learn", True), spec.get("kw", {})
        # tune beta on validation (faulty validation episodes), per arm
        scores = {}
        for beta in (BETAS if kw.get("act", True) and not kw.get("true_gains") else (0.0,)):
            rs = [run_episode(model, ep, net, GainBelief(coupling, learn), beta, **kw) for ep in val]
            scores[beta] = (-np.mean([r["success"] for r in rs]), np.mean([r["steps"] for r in rs]))
        beta = min(scores, key=scores.get)
        res = [run_episode(model, ep, net, GainBelief(coupling, learn), beta, **kw) for ep in test]
        out[name] = {"beta": beta, "episodes": res}
    return out


def summarize(eps):
    ge = [e["gain_err_exercised"] for e in eps if e["gain_err_exercised"] is not None]
    return {"success_rate": float(np.mean([e["success"] for e in eps])),
            "mean_steps": float(np.mean([e["steps"] for e in eps])),
            "median_final_energy_frac": float(np.median([e["final_energy_frac"] for e in eps])),
            "mean_cost": float(np.mean([e["cost"] for e in eps])),
            "pred_rmse": float(np.mean([e["pred_rmse"] for e in eps])),
            "exp_vs_true_log_ratio": float(np.mean([e["exp_vs_true_log_ratio"] for e in eps])),
            "gain_err_exercised": float(np.mean(ge)) if ge else None}


def reachability(net, test):
    phi = net["Phi"]
    ranks = []
    for ep in test:
        B = local_D() * ep["g"][None, :]
        Bk, blocks = B, []
        for _ in range(2 * N):
            blocks.append(Bk); Bk = phi @ Bk
        ranks.append(int(np.linalg.matrix_rank(phi @ np.hstack(blocks), tol=1e-8)))
    return {"min_controllability_rank": min(ranks), "of": 2 * N}


def run_seed(seed, n_train, n_val, n_test, budget, smoke=False):
    net = build_hierarchical_network(seed)
    train_eps = make_episodes(net, n_train, 1000 + seed, faulty=False)
    data = pack([(ep, rollout_training(net, ep)) for ep in train_eps])
    val = make_episodes(net, n_val, 2000 + seed, faulty=True)
    test = make_episodes(net, n_test, 3000 + seed, faulty=True)
    fits = {}
    z_nat, fits["native"] = fit_native(data, seed, budget)
    m_nf = native_model(z_nat, FINAL_ORDERS, route_query=True)
    parts = m_nf.extra
    D_fp = m_nf.D
    w_ord, fits["ordinary_footprint"] = fit_ordinary(data, D_fp, maxiter=8 if smoke else 60)
    m_of = Model(ordinary_A(w_ord[:-1]), D_fp, math.exp(w_ord[-1]), "OF")
    D_nt, fits["template_native"] = fit_template(m_nf.A, m_nf.q_var, data, maxiter=6 if smoke else 40)
    m_nt = Model(m_nf.A, D_nt, m_nf.q_var, "NT")
    w_ot, fits["ordinary_template_dyn"] = fit_ordinary(data, local_D() * 0.0, maxiter=8 if smoke else 60)
    A_ot = ordinary_A(w_ot[:-1])
    D_ot, fits["template_ordinary"] = fit_template(A_ot, math.exp(w_ot[-1]), data, maxiter=6 if smoke else 40)
    m_ot = Model(A_ot, D_ot, math.exp(w_ot[-1]), "OT")
    m_true_local = Model(net["Phi"], local_D(), PROC_SD ** 2, "TL")
    m_true_fp = Model(net["Phi"], D_fp, PROC_SD ** 2, "TF")
    rng = np.random.default_rng(seed + 77)
    perm = rng.permutation(N)
    m_mis = native_model(z_nat, FINAL_ORDERS, perm=perm)
    G = parts["G"]
    G_mis = m_mis.extra["G"] if m_mis is not None else G
    # must-tie: reorder the cells inside the construction, map back
    order = rng.permutation(N)
    a, b, th, *_ = unpack_native(z_nat)
    z_re = z_nat.copy()
    z_re[0:N], z_re[N:2 * N], z_re[2 * N:3 * N] = z_nat[0:N][order], z_nat[N:2 * N][order], z_nat[2 * N:3 * N][order]
    inv = np.argsort(order)
    m_re = native_model(z_re, FINAL_ORDERS, perm=inv)  # same cells listed in another order, each oscillator keeps its own
    tie_gap = float(max(np.abs(m_re.A - m_nf.A).max(), np.abs(m_re.D - m_nf.D).max()))
    nf_native = dict(parts)
    models = {
        "NF": {"model": m_nf, "coupling": G, "kw": {"native": nf_native}},
        "NT": {"model": m_nt, "coupling": None},
        "OF": {"model": m_of, "coupling": G},
        "OT": {"model": m_ot, "coupling": None},
        "TL": {"model": m_true_local, "coupling": None},
        "TF": {"model": m_true_fp, "coupling": G},
        "KG": {"model": m_true_local, "kw": {"true_gains": True}},
        "NA": {"model": m_true_local, "kw": {"act": False}},
        "NF_frozen": {"model": m_nf, "coupling": G, "learn": False},
        "NF_indep": {"model": m_nf, "coupling": None},
        "NF_misaligned": {"model": m_mis, "coupling": G_mis},
    }
    res = evaluate(models, net, val, test)
    beta_nf = res["NF"]["beta"]
    # adaptation check: same episodes, all readings zeroed
    differ = sum(run_episode(m_nf, ep, net, GainBelief(G), beta_nf, zero_readings=True)["actions"]
                 != r["actions"] for ep, r in zip(test, res["NF"]["episodes"]))
    D = parts["E"] @ parts["S"]
    construction = {
        "audit": parts["sys"].construction_audit(require_learned_placement=True),
        "engine_vs_matrix_propagation_max_gap": nf_native.get("engine_gap"),
        "pairing_leakage_max": parts["sys"].telemetry.max_pairing_leakage,
        "cond_E": float(np.linalg.cond(parts["E"])), "cond_G": float(np.linalg.cond(G)),
        "rank_G": int(parts["sys"].rank),
        "wide_span_cells": int(parts["sys"].telemetry.wide_span_cells),
        "response_gram_vs_G_rel_diff": float(np.linalg.norm(D.T @ D - G) / np.linalg.norm(G)),
        "cell_reorder_tie_max_gap": tie_gap,
        "interior_query_vs_direct_basis_gap": parts["query_gap"],
        "r025_rk4_loop_vs_exact_flow_max_gap": getattr(GainBelief, "rk4_vs_flow", None),
        "r025_relaxed_vs_equilibrium_max_gap": getattr(GainBelief, "max_relax_gap", None),
        "omega": float(parts["omega"]), "gamma": float(parts["gamma"]),
        "placement": {"a": parts["a"].tolist(), "b": parts["b"].tolist(), "theta": parts["theta"].tolist(),
                      "departure": (parts["a"] - parts["b"]).tolist(),
                      "scale_span": np.log((1 - parts["b"]) / (1 - parts["a"])).tolist()},
        "decoder_law_check": decoder_law_check(parts),
    }
    return {"seed": seed, "n_train": n_train, "fits": fits, "construction": construction,
            "reachability": reachability(net, test),
            "adaptation_actions_differ_when_readings_zeroed": {"differ": differ, "of": len(test)},
            "arms": {k: {"beta": v["beta"], **summarize(v["episodes"])} for k, v in res.items()},
            "paired": paired(res)}


def decoder_law_check(parts):
    """d/dtau of the decoded (p, v) must equal (v, -2 gamma v - (gamma^2 + omega^2 E G E^-1) p)."""
    E, S, G, om, ga, T = parts["E"], parts["S"], parts["G"], parts["omega"], parts["gamma"], parts["T"]
    M = np.block([[-ga * np.eye(N), om * S], [-om * S, -ga * np.eye(N)]])
    lhs = T @ M @ parts["T_inv"]
    rhs = np.zeros((2 * N, 2 * N)); rhs[:N, N:] = np.eye(N)
    rhs[N:, :N] = -(ga ** 2 * np.eye(N) + om ** 2 * E @ G @ np.linalg.inv(E)); rhs[N:, N:] = -2 * ga * np.eye(N)
    cast = T @ np.vstack([S, np.zeros((N, N))])
    return {"generator_max_gap": float(np.abs(lhs - rhs).max()),
            "cast_changes_position_max": float(np.abs(cast[:N]).max()),
            "cast_velocity_equals_ES_max_gap": float(np.abs(cast[N:] - E @ S).max())}


def paired(res):
    nf = res["NF"]["episodes"]
    out = {}
    for other in ("NT", "OF", "OT", "TL", "TF", "NF_frozen", "NF_indep", "NF_misaligned"):
        oe = res[other]["episodes"]
        out[other] = {"NF_succeeds_other_fails": int(sum(a["success"] and not b["success"] for a, b in zip(nf, oe))),
                      "other_succeeds_NF_fails": int(sum(b["success"] and not a["success"] for a, b in zip(nf, oe))),
                      "mean_steps_diff_NF_minus_other": float(np.mean([a["steps"] - b["steps"] for a, b in zip(nf, oe)]))}
    return out


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--smoke", action="store_true")
    args = ap.parse_args()
    if args.smoke:
        seeds, ntrains, n_val, n_test, budget = [0], [25], 4, 6, (6, 3)
    else:
        seeds, ntrains, n_val, n_test, budget = [0, 1, 2, 3, 4], [25, 100], 20, 60, (12, 25)
    results = []
    for n_train in ntrains:
        for seed in seeds:
            t = time.time()
            r = run_seed(seed, n_train, n_val, n_test, budget, smoke=args.smoke)
            r["seconds"] = time.time() - t
            results.append(r)
            print(f"seed {seed} N={n_train} {r['seconds']:.0f}s  " + "  ".join(
                f"{k}:{v['success_rate']:.2f}/{v['mean_steps']:.1f}" for k, v in r["arms"].items()), flush=True)
            out = HERE / ("results_smoke.json" if args.smoke else "results.json")
            out.write_text(json.dumps({"protocol": "revision 3 (frozen)", "runs": results}, indent=1) + "\n")


if __name__ == "__main__":
    main()
