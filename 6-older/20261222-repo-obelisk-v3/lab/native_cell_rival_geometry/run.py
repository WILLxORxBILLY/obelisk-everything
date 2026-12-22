"""Full-Obelisk mechanism test on native cells against rival geometries (with 3D Hilbert replay).

What runs (all from engine/, nothing re-implemented here):
  canon cells (a, b, theta) -> native profiles phi_i = sqrt(p_i) with peaks at P_r, P_v ([R-034])
  -> exact 3D overlap G and stiffness A on each host -> roughness L = S^+ A S^+
  -> L2 gate B_alpha = B diag(alpha) (silent cells) and the coalesced cell (d = 0, R-008)
  -> learned cell Hamiltonian H = theta1 L / med(L) + theta0 S, paired exactly by K_H
  -> reciprocal observer (forecast, then correction through the same footprints)
  -> one-step forecasts on held-out events.
Layouts: a 7-ring layout, and cells placed by engine/learned_map/placement.py from raw features.
Hosts: canon's 45-degree cone; 30- and 60-degree cones carrying the same abstract cells; the
measure-preserving cylinder twin of the 45-degree cone (same G exactly).

Data are SYNTHETIC: each host in turn generates readings with its own law, i a' = (L / med L) a
(the Galerkin Schroedinger equation of the interior field on the native cell span), so this is an
identifiability test of the construction, not evidence about any real domain.

Run: PYTHONPATH=. .venv/bin/python lab/native_cell_rival_geometry/run.py
"""
from __future__ import annotations

import json
import math
import sys
import time
from pathlib import Path

import numpy as np

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent.parent
sys.path.insert(0, str(ROOT))

from engine.coherent_bridge.reciprocal import ReciprocalObserver  # noqa: E402
from engine.coherent_bridge.roughness import (  # noqa: E402
    CANON,
    Host,
    NativeCell,
    cone_host,
    footprint_columns,
    gate,
    meridional_amplitude,
    hat,
    native_operators,
    pairing_generator,
    peak_report,
    ring_cells,
    roughness,
)
from engine.learned_map.placement import fit_linear_cone_map, project_to_admissible_cell  # noqa: E402

HOSTS = [CANON, cone_host(30), cone_host(60), Host("cylinder_twin", 1.0, label="cylinder twin (same G)")]
N_TRAIN, N_TEST, WARMUP = 300, 300, 40
SEEDS = (11, 12, 13, 14, 15)
# Coarse grids include 0, so each host's family nests the sqrt(G) bridge and the static (no-motion)
# forecast; every model is then refined continuously (Nelder-Mead on (log theta1, theta0), bounded
# Brent on log omega) from its best grid points, by the same procedure for every host.
THETA1 = np.concatenate([[0.0], np.geomspace(1e-3, 30.0, 12)])
THETA0 = (0.0, 0.1, 0.3, 1.0, 3.0)
BRIDGE_ONLY = np.concatenate([[0.0], np.geomspace(1e-3, 30.0, 12)])
REFINE_STARTS, REFINE_EVALS = 2, 70
OBS_FRACTION, NOISE_REL, KICK = 0.3, 0.05, 0.01


# ------------------------------------------------------------------------------------ layouts


def ring_layout():
    rings = []
    for n in range(7):
        d_a = 0.2 + 0.1 * n
        d_b = d_a + 0.2
        m = int(round(2 * math.pi * 0.5 * (d_a + d_b) / (math.sqrt(2) * 0.2)))
        rings.append((d_a, min(d_b, 1.0), m if m % 2 else m + 1))
    cells = ring_cells(rings)
    cells.append(NativeCell(0.55, 0.55, 0.2))  # coalesced: d = 0, no native profile (R-008)
    alpha = np.ones(len(cells))
    alpha[[2, 30, 70]] = 0.0  # three unactivated cells (L2 = 0): never read, never write
    return cells, alpha, {"rings": rings, "coalesced_index": len(cells) - 1, "silent": [2, 30, 70]}


def placed_layout(seed: int = 7, n: int = 60, n_train: int = 40):
    rng = np.random.default_rng(seed)
    feats = rng.normal(size=(n, 4))
    u = np.array([0.6, -0.3, 0.5, 0.2])
    targets = np.abs(feats @ u) / 2.0 + 0.1 * rng.normal(size=n)
    apex = [0.0, 0.0, 0.0, 0.0]
    w_d, w_q = fit_linear_cone_map(feats[:n_train].tolist(), targets[:n_train].tolist(), pinned_apex_features=apex)
    cells = []
    for f in feats:
        pl = project_to_admissible_cell(f.tolist(), w_d, w_q, pinned_apex_features=apex, native_profile_bound=True)
        cells.append(NativeCell(a=pl.h, b=1.0 - pl.r, theta=pl.theta, half_width=math.pi / 4))
    alpha = np.ones(n)
    alpha[[3, 17, 29, 44, 58]] = 0.0
    return cells, alpha, {"placement_train_sensors": n_train, "silent": [3, 17, 29, 44, 58]}


# ------------------------------------------------------------------------------------ operators


def gated_operators(ops, alpha):
    act = (alpha > 0) & ops.active
    am = act.astype(float)
    g_a = ops.G * np.outer(am, am)
    a_a = ops.A * np.outer(am, am)
    rough = roughness(g_a, a_a)
    lam = np.linalg.eigvalsh(rough["L"][np.ix_(act, act)])
    return {"G": g_a, "A": a_a, "S": rough["S"], "L": rough["L"], "Pi": rough["Pi"], "active": act,
            "med": float(np.median(lam)), "rank": rough["rank"], "L_eigs": lam}


# ------------------------------------------------------------------------------------ data


def simulate(op, seed: int):
    rng = np.random.default_rng(seed)
    m = op["G"].shape[0]
    h = op["L"] / op["med"]
    w, v = np.linalg.eigh(h)
    act_idx = np.flatnonzero(op["active"])
    a = op["Pi"] @ (rng.normal(size=m) + 1j * rng.normal(size=m))
    a /= np.linalg.norm(a)
    times, idxs, vals, states = [], [], [], []
    t = 0.0
    rms = None
    for k in range(N_TRAIN + N_TEST):
        dt = rng.uniform(0.15, 0.45)
        t += dt
        a = v @ (np.exp(-1j * w * dt) * (v.conj().T @ a))
        a = a + KICK * (op["Pi"] @ (rng.normal(size=m) + 1j * rng.normal(size=m))) / math.sqrt(m)
        ret = (op["S"] @ a).real
        if rms is None:
            rms = float(np.sqrt(np.mean(ret[act_idx] ** 2)))
        sel = np.sort(rng.choice(act_idx, size=max(1, int(OBS_FRACTION * len(act_idx))), replace=False))
        y = ret[sel] + NOISE_REL * rms * rng.normal(size=len(sel))
        times.append(t)
        idxs.append(sel)
        vals.append(y)
        states.append(a.copy())
    return {"times": times, "idx": idxs, "vals": vals, "states": states, "var": (NOISE_REL * rms) ** 2}


def run_filter(g, data, hamiltonian=None, omega=1.0, keep_path=False, events=None):
    obs = ReciprocalObserver(g, eta=1.0, omega=omega, hamiltonian=hamiltonian)
    a = np.zeros(g.shape[0], dtype=complex)
    t_prev = None
    sq_err = {"train": 0.0, "test": 0.0}
    sq_sig = {"train": 0.0, "test": 0.0}
    path = []
    rng = range(len(data["times"])) if events is None else events
    for k in rng:
        t = data["times"][k]
        dt = 0.0 if t_prev is None else t - t_prev
        t_prev = t
        prior = obs.propagate(a, dt)
        out = obs.assimilate(prior, data["idx"][k], data["vals"][k], data["var"])
        a = out["posterior"]
        e = data["vals"][k] - out["forecast"][data["idx"][k]]
        split = "train" if k < N_TRAIN else "test"
        if k >= WARMUP:
            sq_err[split] += float(e @ e)
            sq_sig[split] += float(data["vals"][k] @ data["vals"][k])
        if keep_path:
            path.append(out["forecast"].copy())
    nmse = {s: sq_err[s] / sq_sig[s] if sq_sig[s] > 0 else float("nan") for s in sq_err}
    return nmse, path


def fit_and_score(op_model, data):
    """Fit (theta1, theta0) on training events only (coarse grid, then Nelder-Mead), then score
    held-out events with them frozen."""
    from scipy.optimize import minimize

    train_events = range(N_TRAIN)

    def loss(t1, t0):
        if t1 < 0.0 or t0 < 0.0:
            return float("inf")
        h = t1 * op_model["L"] / op_model["med"] + t0 * op_model["S"]
        return run_filter(op_model["G"], data, hamiltonian=h, events=train_events)[0]["train"]

    grid = sorted((loss(t1, t0), t1, t0) for t1 in THETA1 for t0 in THETA0)
    best = grid[0]
    for _, t1, t0 in [g for g in grid if g[1] > 0.0][:REFINE_STARTS]:
        res = minimize(lambda x: loss(math.exp(x[0]), x[1]), np.array([math.log(t1), t0]), method="Nelder-Mead",
                       options={"maxfev": REFINE_EVALS, "xatol": 1e-5, "fatol": 1e-9,
                                "initial_simplex": np.array([[math.log(t1), t0], [math.log(t1) + 0.15, t0],
                                                             [math.log(t1), t0 + 0.1]])})
        if res.fun < best[0]:
            best = (float(res.fun), math.exp(res.x[0]), float(res.x[1]))
    h = best[1] * op_model["L"] / op_model["med"] + best[2] * op_model["S"]
    nm, _ = run_filter(op_model["G"], data, hamiltonian=h)
    return {"train_nmse": best[0], "test_nmse": nm["test"], "theta1": float(best[1]), "theta0": float(best[2])}


def fit_bridge_only(op_model, data):
    from scipy.optimize import minimize_scalar

    def loss(om):
        return run_filter(op_model["G"], data, omega=om, events=range(N_TRAIN))[0]["train"]

    grid = sorted((loss(om), om) for om in BRIDGE_ONLY)
    best = grid[0]
    pos = [g for g in grid if g[1] > 0.0][0][1]
    res = minimize_scalar(lambda x: loss(math.exp(x)), bounds=(math.log(pos) - 1.2, math.log(pos) + 1.2),
                          method="bounded", options={"xatol": 1e-5, "maxiter": REFINE_EVALS})
    if res.fun < best[0]:
        best = (float(res.fun), math.exp(res.x))
    nm, _ = run_filter(op_model["G"], data, omega=best[1])
    return {"train_nmse": best[0], "test_nmse": nm["test"], "omega": float(best[1])}


# ------------------------------------------------------------------------------------ construction checks


def construction_checks(cells, alpha, ops_by_host, gated_by_host):
    out = {}
    base = ops_by_host[CANON.name]
    out["G_max_gap_vs_canon"] = {h: float(np.max(np.abs(o.G - base.G))) for h, o in ops_by_host.items()}
    out["A_rel_gap_vs_canon"] = {h: float(np.linalg.norm(o.A - base.A) / np.linalg.norm(base.A)) for h, o in ops_by_host.items()}
    out["kappa_G_active"] = {}
    for h, op in gated_by_host.items():
        ev = np.linalg.eigvalsh(op["G"][np.ix_(op["active"], op["active"])])
        out["kappa_G_active"][h] = float(ev.max() / ev.min())
    out["L_spectrum"] = {h: {"min": float(op["L_eigs"].min()), "median": op["med"], "max": float(op["L_eigs"].max())}
                         for h, op in gated_by_host.items()}
    op = gated_by_host[CANON.name]
    b = footprint_columns(base.G)
    b_gate = gate(b, alpha * base.active)
    h = 1.0 * op["L"] / op["med"] + 0.25 * op["S"]
    kh = pairing_generator(b_gate, h)
    out["K_H_W_minus_W_H"] = kh["kw_err"]
    out["R_K_H_commutator"] = kh["rk_err"]
    silent = np.flatnonzero(~op["active"])
    obs = ReciprocalObserver(op["G"], eta=1.0, hamiltonian=h)
    rng = np.random.default_rng(1)
    idx = np.concatenate([silent, np.flatnonzero(op["active"])[:5]])
    res = obs.assimilate(rng.normal(size=len(cells)) + 0j, idx, rng.normal(size=len(idx)), 0.1)
    write = obs.interior_write(b_gate, res["indices"], res["dual"])
    write_wo = obs.interior_write(b_gate[:, idx[len(silent):]], np.arange(5), res["dual"][len(silent):])
    out["silent_cells"] = silent.tolist()
    out["silent_cell_state_change_max"] = float(np.max(np.abs(res["delta"][silent])))
    out["silent_cell_interior_write_gap"] = float(np.linalg.norm(write - write_wo))
    out["inactive_reasons"] = {int(i): (base.reasons[i] or "L2 = 0 (alpha_i = 0)") for i in silent}
    return out


def peaks_and_limit():
    rep = {}
    for deg in (45, 30, 60):
        k = math.tan(math.radians(deg))
        rep[f"cone_{deg}"] = peak_report(NativeCell(0.7, 0.5, 0.0), k)
    lim = []
    for d in (0.08, 0.04, 0.02, 0.01, 0.005):
        o = native_operators([NativeCell(0.55 + d / 2, 0.55 - d / 2, 0.0, math.pi / 6)], CANON)
        lim.append({"d": d, "unnormalized_norm": float(o.norms[0]), "norm_over_d": float(o.norms[0] / d),
                    "normalized_stiffness_times_d2": float(o.A[0, 0] * d * d),
                    "support_area_meridional": 2.0 * d * d})
    return rep, lim


# ------------------------------------------------------------------------------------ replay data


def density_cloud(cell: NativeCell, host: Host, n: int = 2600, seed: int = 0):
    """Points sampled from p = phi^2 of one native cell, in display coordinates (x, y, z = height)."""
    rng = np.random.default_rng(seed)
    k = host.slope
    d = cell.departure
    pts = []
    tries = 0
    while len(pts) < n and tries < 200:
        tries += 1
        r = rng.uniform(max(0.0, k * (cell.d_a - d)), k * min(1.0, cell.d_b + d), 20000)
        dep = rng.uniform(max(1e-6, cell.d_a - d), min(1.0, cell.d_b + d), 20000)
        th = cell.theta + rng.uniform(-cell.half_width, cell.half_width, 20000)
        p = (meridional_amplitude(cell, r, dep, k) * hat(th - cell.theta, cell.half_width)) ** 2 * r
        keep = rng.uniform(0, 1, 20000) < p / 1.2
        for rr, dd, tt in zip(r[keep], dep[keep], th[keep]):
            if host.kind == "cone":
                x, y, z = rr * math.cos(tt), rr * math.sin(tt), 1.0 - dd
            else:  # cylinder twin coordinates (r' = R r / D, z = D^3 / 3), height shown x3
                rp = host.radius * rr / dd
                x, y, z = rp * math.cos(tt), rp * math.sin(tt), 1.0 - dd ** 3
            pts.extend([round(x, 4), round(y, 4), round(z, 4)])
            if len(pts) >= 3 * n:
                break
    return pts


def project_pcs(series, basis=None):
    x = np.array(series)
    if basis is None:
        mu = x.mean(axis=0)
        _, sv, vt = np.linalg.svd(x - mu, full_matrices=False)
        basis = (mu, vt[:3], float(np.sum(sv[:3] ** 2) / np.sum(sv ** 2)))
    mu, vt, _ = basis
    return ((x - mu) @ vt.T).round(5).tolist(), basis


# ------------------------------------------------------------------------------------ main


def main():
    t0 = time.time()
    results = {"hosts": [h.name for h in HOSTS], "design": {
        "train_events": N_TRAIN, "test_events": N_TEST, "warmup": WARMUP, "seeds": list(SEEDS),
        "obs_fraction": OBS_FRACTION, "noise_rel": NOISE_REL, "kick": KICK,
        "theta1_grid": THETA1.tolist(), "theta0_grid": list(THETA0), "bridge_only_grid": BRIDGE_ONLY.tolist(),
        "refinement": f"Nelder-Mead from the best {REFINE_STARTS} grid points, at most {REFINE_EVALS} evaluations each; bounded Brent for omega",
        "truth_law": "i da/dt = (L_g / median eig L_g) a with process kicks; readings Re(S a) on 30% of active cells + 5% noise",
        "model": "H = theta1 L_g / med + theta0 S_g, fitted on training events only; bridge-only: H = omega S",
    }}
    results["peaks"], results["coalescence_limit"] = peaks_and_limit()
    layouts = {"rings": ring_layout(), "placed": placed_layout()}
    replay = {}
    for lname, (cells, alpha, info) in layouts.items():
        ops_by_host = {h.name: native_operators(cells, h) for h in HOSTS}
        gated = {h: gated_operators(o, alpha) for h, o in ops_by_host.items()}
        lres = {"info": info, "n_cells": len(cells), "n_active": int(np.sum(gated[CANON.name]["active"])),
                "checks": construction_checks(cells, alpha, ops_by_host, gated), "runs": []}
        for truth in HOSTS:
            for seed in SEEDS:
                data = simulate(gated[truth.name], seed)
                row = {"truth": truth.name, "seed": seed, "models": {}}
                for model in HOSTS:
                    row["models"][model.name] = fit_and_score(gated[model.name], data)
                row["models"]["bridge only (sqrt G)"] = fit_bridge_only(gated[CANON.name], data)
                lres["runs"].append(row)
                print(f"[{time.time() - t0:6.1f}s] {lname} truth={truth.name} seed={seed} " +
                      " ".join(f"{k[:14]}={v['test_nmse']:.4f}" for k, v in row["models"].items()), flush=True)
                if lname == "rings" and truth.name == CANON.name and seed == SEEDS[0]:
                    replay["data"] = data
                    replay["gated"] = gated
                    replay["cells"] = cells
                    replay["alpha"] = alpha
                    replay["fits"] = row["models"]
        # summary: mean held-out NMSE matrix and wins
        names = [h.name for h in HOSTS] + ["bridge only (sqrt G)"]
        summ = {}
        for truth in HOSTS:
            rows = [r for r in lres["runs"] if r["truth"] == truth.name]
            means = {n: float(np.mean([r["models"][n]["test_nmse"] for r in rows])) for n in names}
            wins = sum(1 for r in rows if min(names, key=lambda n: r["models"][n]["test_nmse"]) == truth.name)
            rival = min((n for n in names if n != truth.name), key=lambda n: means[n])
            gaps = [r["models"][rival]["test_nmse"] - r["models"][truth.name]["test_nmse"] for r in rows]
            edge = sorted({n for r in rows for n, v in r["models"].items()
                           if v.get("theta1", v.get("omega")) > 30.0 or 0.0 < v.get("theta1", v.get("omega")) < 1e-3})
            summ[truth.name] = {"mean_test_nmse": means, "true_host_wins": f"{wins}/{len(rows)}",
                                "best_rival": rival, "rival_minus_true_per_seed": gaps,
                                "fits_outside_grid_range": edge}
        lres["summary"] = summ
        results[lname] = lres
    results["elapsed_s"] = time.time() - t0
    (HERE / "results.json").write_text(json.dumps(results, indent=1) + "\n")
    write_replay(replay, results)
    print(f"done in {results['elapsed_s']:.1f}s")


def write_replay(rep, results):
    cells, gated, data = rep["cells"], rep["gated"], rep["data"]
    op = gated[CANON.name]
    test = range(N_TRAIN, N_TRAIN + N_TEST)
    truth_ret = [(op["S"] @ data["states"][k]).real for k in test]
    truth3, basis = project_pcs(truth_ret)
    paths = {}
    for model in HOSTS:
        fit = rep["fits"][model.name]
        gm = gated[model.name]
        h = fit["theta1"] * gm["L"] / gm["med"] + fit["theta0"] * gm["S"]
        _, path = run_filter(gm["G"], data, hamiltonian=h, keep_path=True)
        paths[model.name] = project_pcs([path[k] for k in test], basis)[0]
    fit = rep["fits"]["bridge only (sqrt G)"]
    _, path = run_filter(op["G"], data, omega=fit["omega"], keep_path=True)
    paths["bridge only (sqrt G)"] = project_pcs([path[k] for k in test], basis)[0]
    sel = 45  # a cell in the 5th ring
    clouds = {h.name: density_cloud(cells[sel], h) for h in HOSTS}
    payload = {
        "cells": [{"a": c.a, "b": c.b, "theta": c.theta, "active": bool(op["active"][i]),
                   "coalesced": c.coalesced} for i, c in enumerate(cells)],
        "selected": sel,
        "hosts": [{"name": h.name, "slope": h.slope, "kind": h.kind} for h in HOSTS],
        "clouds": clouds,
        "truth": truth3,
        "paths": paths,
        "pc_share": basis[2],
        "summary": results["rings"]["summary"],
        "summary_placed": results["placed"]["summary"],
        "checks": results["rings"]["checks"],
        "fits": {k: {kk: vv for kk, vv in v.items()} for k, v in rep["fits"].items()},
        "n_test": N_TEST,
    }
    template = (HERE / "replay.template.html").read_text()
    (HERE / "replay.html").write_text(template.replace("/*DATA*/", json.dumps(payload, separators=(",", ":"))))


if __name__ == "__main__":
    main()
