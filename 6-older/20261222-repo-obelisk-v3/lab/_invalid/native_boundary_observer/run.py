"""Native boundary-learning probe: the reciprocal observer tracks a hidden localized kick through cell readings.

Status: explore (synthetic; the source is simulated from the same equations, except in the mismatch arm).

Construction (all from engine/, nothing hand-rolled):
  * 12 smooth native cells (engine.coherent_bridge.smooth_profiles): height pairs (0.42,0.12), (0.68,0.34),
    (0.88,0.59) x angles 0, pi/2, pi, 3pi/2. Genuine cone quadrature gives G; S = sqrt(G).
  * Declared evolution law: the coherent bridge a -> exp(-i omega dt sqrt(G)) a (coherent-polar-bridge.md).
  * Declared readout: one real native return Re(S a)_i per step (reciprocal-observer.md section 1),
    Gaussian noise sigma. This is the raw footprint return, not a probability readout.
  * Declared unknown: the state a, plus one hidden kick a += kappa e_k at an unknown step and cell.
  * Learner: engine.coherent_bridge.reciprocal.ReciprocalObserver (unchanged update). Its probe choice
    uses a separately tracked error covariance of that fixed-gain update (an explicit addition: the
    observer itself carries no uncertainty).

Arms, all with the same seeds, geometry, readings, action set (which cell to read) and budget (one per step):
  R-rr   reciprocal observer, frozen round-robin probes
  R-ad   reciprocal observer, adaptive probes (minimize own tracked posterior error trace)
  K-rr   Kalman filter on the same model, round-robin
  K-ad   Kalman filter, adaptive (same rule on its own covariance)
  R-sym  reciprocal observer restricted to the mirror-fixed cells (theta in {0, pi}): R4 ablation
Controls: consistent relabeling of the cells (must tie), matched-spectrum operator rotation G' = O G O^T
with ports fixed (structure ablation), and a model-mismatch source (true widths 0.20 vs assumed 0.16).
"""
from __future__ import annotations

import json
import math
import sys
from pathlib import Path

import numpy as np

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT))
from engine.coherent_bridge.reciprocal import ReciprocalObserver, observation_rank  # noqa: E402
from engine.coherent_bridge.smooth_profiles import SmoothCell, conditioning, smooth_operators  # noqa: E402

HEIGHTS = ((0.42, 0.12), (0.68, 0.34), (0.88, 0.59))
ANGLES = (0.0, math.pi / 2, math.pi, 3 * math.pi / 2)
OMEGA, DT, SIGMA, Q_VAR = 1.0, 0.25, 0.02, 1e-4
T_STEPS, KICK_WINDOW, KAPPA = 120, (40, 60), 0.6
REC_THRESH = 0.12  # declared common recovery threshold on all-cell prediction RMSE
EVAL_SEEDS, TUNE_SEEDS = range(100, 130), range(900, 910)
Q_MULT_GRID = (1.0, 2.0, 5.0, 10.0, 30.0)
ETA_GRID = (0.0002, 0.0005, 0.001, 0.002, 0.005, 0.01, 0.02, 0.05, 0.2)


def build_g(tangent: float = 0.16) -> np.ndarray:
    cells = [SmoothCell(a, b, t, tangent_width=tangent) for a, b in HEIGHTS for t in ANGLES]
    return smooth_operators(cells).G


def sqrt_psd(g):
    w, v = np.linalg.eigh(0.5 * (g + g.T))
    return (v * np.sqrt(np.clip(w, 0, None))) @ v.T


def real_dynamics(g):
    """z = [Re a; Im a]; a -> exp(-i omega dt sqrt G) a in real block form."""
    w, v = np.linalg.eigh(0.5 * (g + g.T))
    sq = np.sqrt(np.clip(w, 0, None))
    c = (v * np.cos(OMEGA * DT * sq)) @ v.T
    s = (v * np.sin(OMEGA * DT * sq)) @ v.T
    return np.block([[c, s], [-s, c]])


def rows(g):
    m = g.shape[0]
    return np.hstack([sqrt_psd(g), np.zeros((m, m))])  # row i reads Re(S a)_i


# ------------------------------------------------------------------------------- the source
def simulate_source(g_true, seed):
    rng = np.random.default_rng(seed)
    m = g_true.shape[0]
    a_dyn, h_all = real_dynamics(g_true), rows(g_true)
    z = rng.normal(scale=1 / math.sqrt(2 * m), size=2 * m)
    t_kick = int(rng.integers(*KICK_WINDOW))
    k_cell = int(rng.integers(m))
    sign = rng.choice([-1.0, 1.0])
    zs, noise = [], rng.normal(scale=SIGMA, size=(T_STEPS, m))
    for t in range(T_STEPS):
        if t > 0:
            z = a_dyn @ z + rng.normal(scale=math.sqrt(Q_VAR), size=2 * m)
        if t == t_kick:
            z = z.copy(); z[k_cell] += sign * KAPPA
        zs.append(z.copy())
    zs = np.array(zs)
    readings = zs @ h_all.T + noise  # reading available for every cell; the learner may take one
    return {"z": zs, "readings": readings, "t_kick": t_kick, "k_cell": k_cell, "h": h_all, "A": a_dyn}


# ------------------------------------------------------------------------------- learners
class KalmanLearner:
    def __init__(self, g, q_mult=1.0):
        self.m = g.shape[0]
        self.A, self.H = real_dynamics(g), rows(g)
        self.z = np.zeros(2 * self.m)
        self.P = np.eye(2 * self.m) / (2 * self.m)
        self.Q = q_mult * Q_VAR * np.eye(2 * self.m)

    def predict(self):
        self.z = self.A @ self.z
        self.P = self.A @ self.P @ self.A.T + self.Q

    def gain(self, i):
        h = self.H[i]
        return self.P @ h / (h @ self.P @ h + SIGMA ** 2)

    def post_trace(self, i):
        h, k = self.H[i], self.gain(i)
        return np.trace(self.P) - k @ (self.P @ h)

    def innovation_var(self, i):
        return self.H[i] @ self.P @ self.H[i] + SIGMA ** 2

    def update(self, i, y):
        h, k = self.H[i], self.gain(i)
        nu = y - h @ self.z
        self.z = self.z + k * nu
        self.P = self.P - np.outer(k, h @ self.P)
        return nu

    def state(self):
        return self.z


class ReciprocalLearner:
    """engine ReciprocalObserver for the update; Joseph-form error covariance tracked only for probes and NIS."""

    def __init__(self, g, eta):
        self.m = g.shape[0]
        self.obs = ReciprocalObserver(g, eta=eta, omega=OMEGA)
        self.eta = eta
        self.A, self.H = real_dynamics(g), rows(g)
        self.g = g
        self.P = np.eye(2 * self.m) / (2 * self.m)
        self.Q = Q_VAR * np.eye(2 * self.m)
        self.t = 0
        self.prior = None

    def predict(self):
        self.prior = self.obs.propagate(self.obs.state, DT if self.obs.time is not None else 0.0)
        self.P = self.A @ self.P @ self.A.T + self.Q

    def gain(self, i):
        # fixed gain of the engine update: delta Re a = eta S_i / (sigma^2 + eta G_ii) * nu, Im a untouched
        k = np.zeros(2 * self.m)
        k[: self.m] = self.eta * self.H[i, : self.m] / (SIGMA ** 2 + self.eta * self.g[i, i])
        return k

    def _joseph(self, i):
        h, k = self.H[i], self.gain(i)
        ikh = np.eye(2 * self.m) - np.outer(k, h)
        return ikh @ self.P @ ikh.T + SIGMA ** 2 * np.outer(k, k)

    def post_trace(self, i):
        return np.trace(self._joseph(i))

    def innovation_var(self, i):
        return self.H[i] @ self.P @ self.H[i] + SIGMA ** 2

    def update(self, i, y):
        self.P = self._joseph(i)
        out = self.obs.assimilate(self.prior, [i], [y], SIGMA ** 2)
        self.obs.state = out["posterior"]
        self.obs.time = DT * self.t
        self.t += 1
        return float(out["innovation"][0])

    def state(self):
        a = self.obs.state
        return np.concatenate([a.real, a.imag])


# ------------------------------------------------------------------------------- one run
def run(learner, src, policy, allowed=None):
    m = learner.m
    allowed = list(range(m)) if allowed is None else list(allowed)
    pred_err, nis, picks, logs = [], [], [], []
    for t in range(T_STEPS):
        learner.predict()
        if t > 0:
            # held-out response prediction: every cell's noiseless return at this step, before reading it
            resid = src["h"] @ src["z"][t] - learner.H @ learner.state()
            pred_err.append(float(np.sqrt(np.mean(resid ** 2))))
            # proper predictive score: Gaussian log density of each cell's noisy reading under the learner
            var = np.einsum("ij,jk,ik->i", learner.H, learner.P, learner.H) + SIGMA ** 2
            logs.append(float(np.mean(-0.5 * (np.log(2 * np.pi * var) + (resid ** 2 + SIGMA ** 2) / var))))
        if policy == "rr":
            i = allowed[t % len(allowed)]
        else:
            i = min(allowed, key=learner.post_trace)
        s2 = learner.innovation_var(i)
        nu = learner.update(i, src["readings"][t, i])
        nis.append(nu ** 2 / s2)
        picks.append(i)
    pred_err = np.array(pred_err)  # index t-1 is the error at step t
    tk = src["t_kick"]
    pre = pred_err[19:tk - 1]
    post = pred_err[tk - 1:]
    nis = np.array(nis)
    logs = np.array(logs)
    # absolute, arm-independent recovery: first step after the kick whose error is back under REC_THRESH
    under = np.nonzero(post[1:] < REC_THRESH)[0]
    rec = int(under[0]) + 1 if len(under) else len(post)
    return {"pre_rmse": float(pre.mean()), "post10_rmse": float(post[:10].mean()),
            "post30_rmse": float(post[:30].mean()), "kick_excess_10": float(post[:10].mean() - pre.mean()),
            "recovery_steps_abs": rec, "nis_prekick": float(nis[20:tk].mean()),
            "logscore_pre": float(logs[19:tk - 1].mean()), "logscore_post30": float(logs[tk - 1:tk + 29].mean()),
            "picks": picks}


def summarize(rs):
    keys = ("pre_rmse", "post10_rmse", "post30_rmse", "kick_excess_10", "recovery_steps_abs", "nis_prekick",
            "logscore_pre", "logscore_post30")
    return {k: float(np.mean([r[k] for r in rs])) for k in keys} | {
        "median_recovery_steps_abs": float(np.median([r["recovery_steps_abs"] for r in rs]))}


def tune_eta(g_assumed, g_true):
    scores = {}
    for eta in ETA_GRID:
        rs = [run(ReciprocalLearner(g_assumed, eta), simulate_source(g_true, s), "rr") for s in TUNE_SEEDS]
        scores[eta] = float(np.mean([r["pre_rmse"] + r["post30_rmse"] for r in rs]))
    return min(scores, key=scores.get), scores


def tune_q(g_assumed, g_true):
    """Comparable validation budget for Kalman: process-noise inflation tuned on the same tuning seeds."""
    scores = {}
    for qm in Q_MULT_GRID:
        rs = [run(KalmanLearner(g_assumed, qm), simulate_source(g_true, s), "rr") for s in TUNE_SEEDS]
        scores[qm] = float(np.mean([r["pre_rmse"] + r["post30_rmse"] for r in rs]))
    return min(scores, key=scores.get), scores


def schedule_is_precomputable(g, eta):
    """Covariance-only probe choice: does the live schedule equal one computed with every reading zeroed?"""
    same = 0
    for s in EVAL_SEEDS:
        src = simulate_source(g, s)
        blank = dict(src, readings=np.zeros_like(src["readings"]), z=np.zeros_like(src["z"]))
        for make in (lambda: ReciprocalLearner(g, eta), lambda: KalmanLearner(g)):
            same += run(make(), src, "ad")["picks"] == run(make(), blank, "ad")["picks"]
    return {"identical": same, "of": 2 * len(EVAL_SEEDS)}


def write_back_locality(g, eta):
    """Pairing x = Q a holds for both learners (both store a). R1 is different: does the interior correction
    delta x = Q delta a lie in the read cell's own footprint B e_i, i.e. is delta a parallel to S e_i?"""
    s_mat = sqrt_psd(g)
    out = {}
    for name, learner in (("reciprocal", ReciprocalLearner(g, eta)), ("kalman", KalmanLearner(g))):
        worst = 0.0
        src = simulate_source(g, EVAL_SEEDS[0])
        for t in range(40):
            learner.predict()
            i = t % learner.m
            if isinstance(learner, ReciprocalLearner):  # its state() is the last posterior; use the prior
                before = np.concatenate([learner.prior.real, learner.prior.imag])
            else:
                before = learner.state().copy()
            learner.update(i, src["readings"][t, i])
            dz = learner.state() - before
            da = dz[: learner.m] + 1j * dz[learner.m:]
            u = s_mat[:, i] / np.linalg.norm(s_mat[:, i])
            off = da - u * (u @ da)
            if np.linalg.norm(da) > 1e-14:
                worst = max(worst, float(np.linalg.norm(off) / np.linalg.norm(da)))
        out[name] = worst
    return out


def arms(g_assumed, g_true, eta, sym_cells, q_mult=1.0):
    out, per_seed = {}, {}
    specs = {"R-rr": ("R", "rr", None), "R-ad": ("R", "ad", None), "K-rr": ("K", "rr", None),
             "K-ad": ("K", "ad", None), "R-sym": ("R", "rr", sym_cells), "K-sym": ("K", "rr", sym_cells)}
    for name, (kind, pol, allowed) in specs.items():
        rs = []
        for s in EVAL_SEEDS:
            learner = ReciprocalLearner(g_assumed, eta) if kind == "R" else KalmanLearner(g_assumed, q_mult)
            rs.append(run(learner, simulate_source(g_true, s), pol, allowed))
        out[name] = summarize(rs)
        per_seed[name] = rs
    return out, per_seed


def wins(per_seed, a, b, key):
    return int(sum(x[key] < y[key] for x, y in zip(per_seed[a], per_seed[b])))


# ------------------------------------------------------------------------------- identifiability
def identifiability(g):
    m = g.shape[0]
    mirror = [4 * r + {0: 0, 1: 3, 2: 2, 3: 1}[t] for r in range(3) for t in range(4)]
    perm = np.eye(m)[mirror]
    sym_err = float(np.abs(perm @ g @ perm.T - g).max())
    stages = [DT * k for k in range(40)]
    sym_cells = [4 * r + t for r in range(3) for t in (0, 2)]
    ranks = {"all 12 cells": observation_rank(g, range(m), stages),
             "mirror-fixed cells (theta 0, pi), all 6": observation_rank(g, sym_cells, stages),
             "one cell (ring 0, theta 0)": observation_rank(g, [0], stages),
             "one cell (ring 0, theta pi/2)": observation_rank(g, [1], stages)}
    # mirror-image kicks: cell (ring 0, pi/2) vs (ring 0, 3pi/2), from the same mirror-even start
    a_dyn, h_all = real_dynamics(g), rows(g)
    rng = np.random.default_rng(1)
    z0 = rng.normal(size=2 * m)
    z0 = 0.5 * (z0 + np.concatenate([perm @ z0[:m], perm @ z0[m:]]))  # mirror-even start
    trajs = []
    for k in (1, 3):
        z, seq = z0.copy(), []
        z[k] += KAPPA
        for _ in range(40):
            seq.append(h_all @ z); z = a_dyn @ z
        trajs.append(np.array(seq))
    diff = np.abs(trajs[0] - trajs[1])
    return {"mirror_symmetry_of_G_max_err": sym_err, "observation_rank_of_24_real_dims": ranks,
            "mirror_kicks_max_reading_difference_on_fixed_cells": float(diff[:, sym_cells].max()),
            "mirror_kicks_max_reading_difference_on_cell_theta_pi2": float(diff[:, 1].max())}, sym_cells


# ------------------------------------------------------------------------------- controls
def relabel_control(g, eta):
    rng = np.random.default_rng(7)
    perm = rng.permutation(g.shape[0])
    p = np.eye(g.shape[0])[perm]
    gp = p @ g @ p.T
    worst = 0.0
    for s in list(EVAL_SEEDS)[:5]:
        src = simulate_source(g, s)
        r1 = run(ReciprocalLearner(g, eta), src, "rr")
        # same physical experiment in relabeled ports: reading order mapped through the permutation
        src_p = dict(src)
        m = g.shape[0]
        big = np.block([[p, np.zeros((m, m))], [np.zeros((m, m)), p]])
        src_p["z"] = src["z"] @ big.T
        src_p["readings"] = src["readings"][:, perm]
        src_p["h"] = rows(gp)
        inv = np.argsort(perm)
        r2 = run(ReciprocalLearner(gp, eta), src_p, "rr", allowed=[int(inv[i]) for i in range(m)])
        worst = max(worst, abs(r1["pre_rmse"] - r2["pre_rmse"]), abs(r1["post30_rmse"] - r2["post30_rmse"]))
    return worst


def matched_spectrum(g, seed=11):
    rng = np.random.default_rng(seed)
    o, _ = np.linalg.qr(rng.normal(size=g.shape))
    gr = o @ g @ o.T
    return 0.5 * (gr + gr.T)


def main():
    g = build_g()
    ident, sym_cells = identifiability(g)
    eta, eta_scores = tune_eta(g, g)
    matched, per_m = arms(g, g, eta, sym_cells)
    g_mis = build_g(0.20)
    eta_mis, _ = tune_eta(g, g_mis)
    q_mis, q_scores = tune_q(g, g_mis)
    mismatch, per_x = arms(g, g_mis, eta_mis, sym_cells, q_mis)
    g_rot = matched_spectrum(g)
    rotated, per_r = arms(g_rot, g_rot, eta, sym_cells)
    result = {
        "construction": "12 smooth native cells, bridge exp(-i omega dt sqrt G), one real native return per step",
        "params": {"omega": OMEGA, "dt": DT, "sigma": SIGMA, "process_var": Q_VAR, "steps": T_STEPS,
                   "kick_window": KICK_WINDOW, "kappa": KAPPA, "eval_seeds": len(EVAL_SEEDS)},
        "G_conditioning": conditioning(g)["cond"],
        "identifiability": ident,
        "eta_tuned_on_separate_seeds": eta, "eta_scores": eta_scores,
        "matched_model": matched,
        "matched_wins_out_of_30": {
            "R-ad beats R-rr (post30_rmse)": wins(per_m, "R-ad", "R-rr", "post30_rmse"),
            "K-ad beats K-rr (post30_rmse)": wins(per_m, "K-ad", "K-rr", "post30_rmse"),
            "R-ad beats K-ad (post30_rmse)": wins(per_m, "R-ad", "K-ad", "post30_rmse"),
            "R-rr beats K-rr (post30_rmse)": wins(per_m, "R-rr", "K-rr", "post30_rmse")},
        "relabel_control_max_metric_difference": relabel_control(g, eta),
        "matched_spectrum_rotation": rotated,
        "probe_schedule_precomputable": schedule_is_precomputable(g, eta),
        "write_back_off_footprint_fraction": write_back_locality(g, eta),
        "mismatch_true_width_0p20": {"eta": eta_mis, "kalman_q_mult": q_mis, "kalman_q_scores": q_scores,
                                     "arms": mismatch,
                                     "R-ad beats K-ad (post30_rmse)": wins(per_x, "R-ad", "K-ad", "post30_rmse"),
                                     "R-rr beats K-rr (post30_rmse)": wins(per_x, "R-rr", "K-rr", "post30_rmse")},
    }
    (Path(__file__).parent / "results.json").write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()
