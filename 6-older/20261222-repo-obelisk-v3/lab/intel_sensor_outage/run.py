"""Intel Berkeley lab sensor-outage benchmark (protocol.md). NumPy + SciPy.

Obelisk arms use engine.coherent_bridge.obelisk_system.ObeliskSystem directly (no local wrapper):
  one canon cell per mote, placed by a dev-searched chart from the mote's physical floor position;
  propagation sys.evolve(u, H_theta, gamma) with H_theta = th0 Pi + th1 L_norm, u = 10 min in hours;
  correction sys.reciprocal_update (native returns of observed motes' cells). L2 (R-037): activation
  I_i = Tr(R E_i) is read from the state by the engine; only activated cells write. A withheld or
  missing reading is simply absent from the mask (data never switch cells on or off);
  readout: observed / active motes from the exterior native return Re(S a)_i, unobserved motes from
  the interior field Re x(q_i) at the cell's partner point, times one gain c.
Every Obelisk result is reported only after sys.construction_audit()["valid_obelisk_run"] is True.

  .venv/bin/python lab/intel_sensor_outage/run.py --phase dev     # tune on dev-train, score dev-val
  .venv/bin/python lab/intel_sensor_outage/run.py --phase test    # once, after tools/seal.py
"""
from __future__ import annotations

import argparse
import hashlib
import json
import math
import os
import sys
import time
from multiprocessing import Pool
from pathlib import Path

import numpy as np

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
sys.path.insert(0, str(ROOT))

from engine.coherent_bridge.obelisk_system import ObeliskSystem  # noqa: E402
from engine.coherent_bridge.smooth_profiles import SmoothCell  # noqa: E402

GRID = Path(os.environ.get("INTEL_GRID", "/tmp/intel_lab_work/grid.npz"))
ENGINE_SHA = hashlib.sha256((ROOT / "engine/coherent_bridge/obelisk_system.py").read_bytes()).hexdigest()
STEP_H = 1.0 / 6.0
BPD = 144
TRAIN, VAL, TEST = (0, 6 * BPD), (6 * BPD, 10 * BPD), (10 * BPD, 20 * BPD)
N_CONFIGS = 40
SEED = 20261122
BLOCKS = ((0, 24), (36, 60), (72, 96), (108, 132))      # 4-hour outage blocks within each day
FRACS = {"out20": 0.2, "out40": 0.4}
METRICS = ("out20", "out40", "f1", "f3")
GATE_MARGIN = 0.005                                      # deg C on the mean of the four RMSEs
N_BOOT = 5000
AXIOM = ("Heat conducts continuously through the Intel Berkeley lab: temperature is one spatially "
         "continuous field over the floor, and every mote expresses it at its own location.")
OBELISK_ARMS = ("obelisk", "obelisk_H0", "untied")
INIT_SCALE = 1e-3  # initial state: the constructor's uniform direction Pi 1, scaled (activation is scale-free)
BASELINES = ("static_kernel", "diag_kalman", "gp_kalman", "climatology")


# ================================================================================ data and splits

def load():
    z = np.load(GRID)
    return z["temp"], z["xy"]


def dist_matrix(xy):
    return np.linalg.norm(xy[:, None, :] - xy[None, :, :], axis=-1)


def outage_mask(shape, xy, frac):
    """Pre-registered clustered whole-mote outages: per 4-hour block, a random seed mote and its
    nearest neighbours (round(frac * n) motes in all) are withheld."""
    n_bins, n = shape
    D = dist_matrix(xy)
    k = int(round(frac * n))
    drop = np.zeros(shape, dtype=bool)
    for day in range(n_bins // BPD):
        for bi, (s, e) in enumerate(BLOCKS):
            rng = np.random.default_rng([SEED, int(round(100 * frac)), day, bi])
            seed = int(rng.integers(n))
            drop[day * BPD + s:day * BPD + e, np.argsort(D[seed], kind="stable")[:k]] = True
    return drop


def sensor_means(T):
    mu = np.nanmean(T[TRAIN[0]:TRAIN[1]], axis=0)
    return np.where(np.isfinite(mu), mu, np.nanmean(T[TRAIN[0]:TRAIN[1]]))


# ================================================================================ Obelisk arms

def chart(xy, prm):
    """Floor plan drawn on the cone seen from the apex: floor angle -> azimuth, floor radius from the
    centroid -> cone depth D_a = D0 + D1 * rho (room centre nearest the apex); shared departure d."""
    c = xy.mean(axis=0)
    rel = xy - c
    theta = np.arctan2(rel[:, 1], rel[:, 0]) % (2 * math.pi)
    rho = np.hypot(rel[:, 0], rel[:, 1])
    rho = rho / rho.max()
    d_a = prm["D0"] + prm["D1"] * rho
    a = 1.0 - d_a
    b = np.maximum(a - prm["dep"], 0.0)
    cells, pts = [], []
    for ai, bi, ti in zip(a, b, theta):
        d_mid = 1.0 - 0.5 * (ai + bi)
        cells.append(SmoothCell(float(ai), float(bi), float(ti), tangent_width=prm["s_t"],
                                azimuth_width=prm["s_y"] * max(d_mid, 0.05), inward_floor=0.75 * prm["s_t"]))
        pts.append([(1.0 - ai) * math.cos(ti), (1.0 - ai) * math.sin(ti), bi])  # partner Phi(P)
    return cells, np.array(pts)


def run_obelisk(variant, prm, T, xy, mu, drop, end, forecast):
    cells, qpts = chart(xy, prm)
    n = len(cells)
    vis = np.isfinite(T) & ~drop
    s = ObeliskSystem(AXIOM, cells, placement_source="learned")
    s.set_pure_state(INIT_SCALE * (s.Pi @ np.ones(n, dtype=complex)))
    coeffs = (0.0,) if variant == "obelisk_H0" else (prm["th0"], prm["th1"])
    H = s.build_hamiltonian(coeffs)
    now = np.full((end, n), np.nan)
    f1 = np.full((end, n), np.nan) if forecast else None
    f3 = np.full((end, n), np.nan) if forecast else None
    n_silent, n_inactive_steps = 0, 0

    def read():
        ext = s.query_exterior_cells()           # reads activation I_i = Tr(R E_i) from the state
        intr = prm["c"] * s.query_interior_field(qpts)["amplitude"].real
        return ext["native_return"].real, intr, ext["active"]

    for t in range(end):
        if t > 0:
            s.evolve(STEP_H, H, gamma=prm["gamma"])
        obs = vis[t]
        idx = np.flatnonzero(obs)
        y = T[t, idx] - mu[idx]
        if variant == "untied":
            # untied ablation: reads through S (native return) like the tied arm and respects the
            # state's activation, but writes each observed cell's own coordinate (identity write gain)
            # instead of the footprint S M^T v. Bypasses reciprocal_update by construction.
            act = s.activation()["active"]
            idx_w, y_w = idx[act[idx]], y[act[idx]]
            n_silent += int(idx.size - idx_w.size)
            if idx_w.size:
                a = s.amplitude.copy()
                nu = y_w - (s.S @ a).real[idx_w]
                v = np.linalg.solve(prm["r"] * np.eye(idx_w.size) + prm["eta"] * s.S[np.ix_(idx_w, idx_w)], nu)
                a[idx_w] += prm["eta"] * v
                s.set_pure_state(s.Pi @ a)
        else:
            res = s.reciprocal_update(idx, y, eta_step=prm["eta"], r_obs=prm["r"])
            n_silent += int(np.size(res.get("silent", [])))
        ext, intr, active = read()
        n_inactive_steps += int(np.sum(~active))
        now[t] = mu + np.where(obs & active, ext, intr)
        if forecast:
            a0 = s.amplitude.copy()
            for h, arr in ((1, f1), (3, f3)):
                s.evolve(h * STEP_H, H, gamma=prm["gamma"])
                e2, i2, act2 = read()
                arr[t] = mu + np.where(act2, e2, i2)
                s.set_pure_state(a0)
    # every value placed in now / f1 / f3 came out of query_exterior_cells or query_interior_field
    n_placed = int(now.size + (f1.size + f3.size if forecast else 0))
    l123 = s.readout()
    audit = s.construction_audit(n_scored_predictions=n_placed)
    extra = {"audit": {k: (v if not isinstance(v, (np.floating, np.integer)) else float(v))
                       for k, v in audit.items()},
             "n_scored_predictions_declared": n_placed, "silent_readings": n_silent, "inactive_cell_steps": n_inactive_steps,
             "L3": {k: float(v) for k, v in l123["L3"].items()},
             "L2_eta_final": float(l123["L2"]["eta"]),
             "L2_active_cells_final": int(len(l123["L2"]["active_cells"])),
             "active_rank_final": int(l123["L1"]["active_rank"]),
             "pairing_leakage_final": float(l123["pairing"]["leakage"])}
    return now, f1, f3, extra


# ================================================================================ baselines

def run_static_kernel(prm, T, xy, mu, drop, end, forecast):
    """Gate H0 baseline: static spatial-kernel (Nadaraya-Watson) interpolation of the current anomalies;
    forecasts are persistence of the current estimate (no propagation)."""
    K = np.exp(-0.5 * (dist_matrix(xy) / prm["ell"]) ** 2)
    np.fill_diagonal(K, 0.0)
    vis = np.isfinite(T) & ~drop
    n = T.shape[1]
    now = np.full((end, n), np.nan)
    last = np.zeros(n)
    for t in range(end):
        o = vis[t]
        z = np.where(o, T[t] - mu, 0.0)
        w = K[:, o]
        est = (w @ z[o]) / (prm["lam"] + w.sum(axis=1))
        last = np.where(o, z, est)
        now[t] = mu + last
    return now, (now.copy() if forecast else None), (now.copy() if forecast else None), {}


def _kalman(Q, phi, r, T, mu, drop, end, forecast, p0=1.0):
    vis = np.isfinite(T) & ~drop
    n = T.shape[1]
    m = np.zeros(n)
    P = p0 * np.eye(n)
    now = np.full((end, n), np.nan)
    f1 = np.full((end, n), np.nan) if forecast else None
    f3 = np.full((end, n), np.nan) if forecast else None
    for t in range(end):
        if t > 0:
            m = phi * m
            P = phi * phi * P + Q
        o = np.flatnonzero(vis[t])
        if o.size:
            S = P[np.ix_(o, o)] + r * np.eye(o.size)
            Kg = np.linalg.solve(S, P[o]).T
            m = m + Kg @ (T[t, o] - mu[o] - m[o])
            P = P - Kg @ P[o]
            P = 0.5 * (P + P.T)
        now[t] = mu + m
        if forecast:
            f1[t] = mu + phi * m
            f3[t] = mu + phi ** 3 * m
    return now, f1, f3


def run_diag_kalman(prm, T, xy, mu, drop, end, forecast):
    """Uncoupled per-mote local-level Kalman filter (no spatial coupling)."""
    n = T.shape[1]
    now, f1, f3 = _kalman(prm["q"] * np.eye(n), prm["phi"], prm["r"], T, mu, drop, end, forecast)
    return now, f1, f3, {}


def run_gp_kalman(prm, T, xy, mu, drop, end, forecast):
    """Spatially coupled Kalman filter: process noise from a GP kernel or a k-NN graph Laplacian."""
    n = T.shape[1]
    D = dist_matrix(xy)
    if prm["kind"] == "gp":
        C = np.exp(-0.5 * (D / prm["ell"]) ** 2)
    else:
        k = int(prm["knn"])
        W = np.zeros((n, n))
        nn = np.argsort(D, axis=1)[:, 1:k + 1]
        for i in range(n):
            W[i, nn[i]] = 1.0
        W = np.maximum(W, W.T)
        L = np.diag(W.sum(1)) - W
        C = np.linalg.inv(L + prm["eps"] * np.eye(n))
        C = C / np.mean(np.diag(C))
    Q = prm["q"] * (C + prm["nug"] * np.eye(n))
    now, f1, f3 = _kalman(Q, prm["phi"], prm["r"], T, mu, drop, end, forecast)
    return now, f1, f3, {}


def run_climatology(prm, T, xy, mu, drop, end, forecast):
    now = np.tile(mu, (end, 1))
    return now, (now.copy() if forecast else None), (now.copy() if forecast else None), {}


RUNNERS = {"static_kernel": run_static_kernel, "diag_kalman": run_diag_kalman,
           "gp_kalman": run_gp_kalman, "climatology": run_climatology}


# ================================================================================ search spaces

def _lu(rng, lo, hi):
    return float(math.exp(rng.uniform(math.log(lo), math.log(hi))))


def sample_config(method, i):
    rng = np.random.default_rng([SEED, sum(map(ord, method)), i])
    if method in OBELISK_ARMS:
        return {"D0": float(rng.uniform(0.05, 0.3)), "D1": float(rng.uniform(0.3, 0.65)),
                "dep": float(rng.uniform(0.05, 0.5)), "s_t": float(rng.uniform(0.05, 0.25)),
                "s_y": float(rng.uniform(0.3, 1.2)), "gamma": _lu(rng, 1e-3, 1.0),
                "th0": float(rng.uniform(0.0, 0.5)), "th1": float(rng.uniform(0.0, 1.0)),
                "eta": _lu(rng, 0.05, 5.0), "r": _lu(rng, 0.01, 2.0), "c": _lu(rng, 0.05, 5.0)}
    if method == "static_kernel":
        return {"ell": _lu(rng, 1.0, 20.0), "lam": _lu(rng, 1e-3, 10.0)}
    if method == "diag_kalman":
        return {"q": _lu(rng, 1e-4, 1.0), "r": _lu(rng, 1e-3, 1.0), "phi": float(rng.uniform(0.9, 1.0))}
    if method == "gp_kalman":
        return {"kind": str(rng.choice(["gp", "graph"])), "ell": _lu(rng, 1.0, 20.0),
                "knn": int(rng.integers(3, 9)), "eps": _lu(rng, 1e-3, 1.0), "nug": _lu(rng, 1e-3, 1.0),
                "q": _lu(rng, 1e-4, 1.0), "r": _lu(rng, 1e-3, 1.0), "phi": float(rng.uniform(0.9, 1.0))}
    return {}


# ================================================================================ evaluation

def run_method(method, prm, end, T, xy, mu, drops):
    """All three scenarios: no outage (forecasts), 20% and 40% clustered outages (nowcasts)."""
    out, extras = {}, {}
    for scen, drop in (("forecast", np.zeros_like(drops["out20"])), ("out20", drops["out20"]),
                       ("out40", drops["out40"])):
        args = (prm, T[:end], xy, mu, drop[:end], end, scen == "forecast")  # nothing past `end` is visible
        if method in OBELISK_ARMS:
            now, f1, f3, ex = run_obelisk(method, *args)
        else:
            now, f1, f3, ex = RUNNERS[method](*args)
        if scen == "forecast":
            out["f1"], out["f3"] = f1, f3
        else:
            out[scen] = now
        extras[scen] = ex
    return out, extras


def day_errors(method_out, T, drops, rng_bins):
    """Per-day (SSE, N) for each metric over the bin range."""
    lo, hi = rng_bins
    res = {}
    for m in METRICS:
        sse, cnt = [], []
        for d0 in range(lo, hi, BPD):
            d1 = d0 + BPD
            if m in FRACS:
                p = method_out[m][d0:d1]
                truth = T[d0:d1]
                mask = drops[m][d0:d1] & np.isfinite(truth)
            else:
                h = 1 if m == "f1" else 3
                p = method_out[m][d0 - h:d1 - h] if d0 - h >= 0 else np.vstack(
                    [np.full((h - d0, T.shape[1]), np.nan), method_out[m][:d1 - h]])
                truth = T[d0:d1]
                mask = np.isfinite(truth) & np.isfinite(p)
            e = (p - truth)[mask]
            sse.append(float(np.sum(e ** 2)))
            cnt.append(int(e.size))
        res[m] = {"sse": sse, "n": cnt}
    return res


def rmse(de, m, days=None):
    sse, n = np.array(de[m]["sse"]), np.array(de[m]["n"])
    if days is not None:
        sse, n = sse[days], n[days]
    return float(math.sqrt(sse.sum() / max(n.sum(), 1)))


def objective(de, days=None):
    return float(np.mean([rmse(de, m, days) for m in METRICS]))


_G = {}


def _init():
    T, xy = load()
    _G.update(T=T, xy=xy, mu=sensor_means(T),
              drops={k: outage_mask(T.shape, xy, f) for k, f in FRACS.items()})


def _job(args):
    method, i, prm, end, rng_bins = args
    t0 = time.time()
    try:
        out, extras = run_method(method, prm, end, _G["T"], _G["xy"], _G["mu"], _G["drops"])
        de = day_errors(out, _G["T"], _G["drops"], rng_bins)
        return {"method": method, "i": i, "prm": prm, "de": de, "J": objective(de), "extras": extras,
                "sec": time.time() - t0}
    except Exception as exc:  # a configuration that cannot be built (e.g. singular G) scores +inf
        return {"method": method, "i": i, "prm": prm, "J": float("inf"), "error": repr(exc),
                "sec": time.time() - t0}


def assert_valid(method, extras):
    """Gate every reported Obelisk result on the engine's own construction audit."""
    for scen, ex in extras.items():
        ok = ex["audit"]["valid_obelisk_run"]
        if method == "untied":
            continue  # untied writes outside reciprocal_update: by construction not an Obelisk run
        assert ok is True, f"{method}/{scen}: construction_audit invalid: {ex['audit']['missing']}"


def sha_file(p):
    return hashlib.sha256(Path(p).read_bytes()).hexdigest()


def bootstrap(de_a, de_b, n_days, metric=None):
    """Paired day-block bootstrap of RMSE(a) - RMSE(b) (or of the four-metric objective)."""
    rng = np.random.default_rng(SEED)
    diffs = np.empty(N_BOOT)
    for k in range(N_BOOT):
        days = rng.integers(0, n_days, n_days)
        if metric is None:
            diffs[k] = objective(de_a, days) - objective(de_b, days)
        else:
            diffs[k] = rmse(de_a, metric, days) - rmse(de_b, metric, days)
    point = objective(de_a) - objective(de_b) if metric is None else rmse(de_a, metric) - rmse(de_b, metric)
    lo, hi = np.percentile(diffs, [0.5, 99.5])
    return {"diff": point, "ci99": [float(lo), float(hi)]}


def gaussian_nll(de, m, sigma):
    sse, n = sum(de[m]["sse"]), sum(de[m]["n"])
    return float(0.5 * math.log(2 * math.pi * sigma ** 2) + sse / (2 * sigma ** 2 * max(n, 1)))


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--phase", choices=("dev", "test"), required=True)
    ap.add_argument("--configs", type=int, default=N_CONFIGS)
    ap.add_argument("--workers", type=int, default=max(1, (os.cpu_count() or 2) - 1))
    args = ap.parse_args()
    methods = OBELISK_ARMS + BASELINES
    res_path = HERE / "results.json"
    T, _ = load()
    data_sha = sha_file(GRID)

    if args.phase == "dev":
        jobs = []
        for m in methods:
            n_cfg = 1 if m == "climatology" else args.configs
            jobs += [(m, i, sample_config(m, i), TRAIN[1], TRAIN) for i in range(n_cfg)]
        t0 = time.time()
        ckpt = Path(os.environ.get("INTEL_CKPT", "/tmp/intel_lab_work/tuning.jsonl"))
        done = {}
        if ckpt.is_file():
            for line in ckpt.read_text().splitlines():
                r = json.loads(line)
                done[(r["method"], r["i"])] = r
        todo = [j for j in jobs if (j[0], j[1]) not in done or done[(j[0], j[1])]["prm"] != j[2]]
        with Pool(args.workers, initializer=_init) as pool, ckpt.open("a") as fh:
            for k, r in enumerate(pool.imap_unordered(_job, todo, chunksize=1)):
                done[(r["method"], r["i"])] = r
                fh.write(json.dumps(r, default=float) + "\n")
                fh.flush()
                print(f"[{k + 1}/{len(todo)}] {r['method']} #{r['i']} J={r['J']:.4f} {r['sec']:.0f}s", flush=True)
        tuned = [done[(j[0], j[1])] for j in jobs]
        best = {}
        for r in tuned:
            if r["method"] not in best or r["J"] < best[r["method"]]["J"]:
                best[r["method"]] = r
        with Pool(args.workers, initializer=_init) as pool:
            val = pool.map(_job, [(m, -1, best[m]["prm"], VAL[1], VAL) for m in methods], chunksize=1)
        val = {r["method"]: r for r in val}
        for m in OBELISK_ARMS:
            assert "error" not in val[m], val[m].get("error")
            assert_valid(m, val[m]["extras"])
        J = {m: val[m]["J"] for m in methods}
        gate = {"obelisk_J": J["obelisk"], "static_kernel_J": J["static_kernel"], "margin": GATE_MARGIN,
                "pass": J["obelisk"] <= J["static_kernel"] - GATE_MARGIN,
                "obelisk_H0_J": J["obelisk_H0"],
                "propagation_beats_H0": J["obelisk"] <= J["obelisk_H0"] - GATE_MARGIN}
        out = {"phase": "dev", "data_sha256": data_sha, "engine_sha256": ENGINE_SHA, "configs_per_method": args.configs,
               "wall_sec": time.time() - t0,
               "train_objective": {m: best[m]["J"] for m in methods},
               "selected": {m: best[m]["prm"] for m in methods},
               "tuning_errors": {m: sum(1 for r in tuned if r["method"] == m and "error" in r) for m in methods},
               "val": {m: {"J": J[m], **{k: rmse(val[m]["de"], k) for k in METRICS}} for m in methods},
               "val_day_errors": {m: val[m]["de"] for m in methods},
               "obelisk_extras_val": {m: val[m]["extras"] for m in OBELISK_ARMS},
               "gate_H0": gate}
        res_path.write_text(json.dumps(out, indent=1, default=float) + "\n")
        print(json.dumps({"val": out["val"], "gate_H0": gate}, indent=1, default=float))
        return

    # ---------------------------------------------------------------- test: once, sealed files only
    seal = (HERE / "seal.sha256").read_text().split("\n")
    for line in filter(None, seal):
        digest, name = line.split()
        assert sha_file(HERE / name) == digest, f"{name} changed since sealing"
    dev = json.loads(res_path.read_text())
    assert dev["phase"] == "dev" and dev["data_sha256"] == data_sha
    assert dev["engine_sha256"] == ENGINE_SHA, "obelisk_system.py changed since the dev phase"
    with Pool(args.workers, initializer=_init) as pool:
        test = pool.map(_job, [(m, -2, dev["selected"][m], TEST[1], TEST) for m in methods], chunksize=1)
    test = {r["method"]: r for r in test}
    for m in OBELISK_ARMS:
        assert "error" not in test[m], test[m].get("error")
        assert_valid(m, test[m]["extras"])
    n_days = (TEST[1] - TEST[0]) // BPD
    de = {m: test[m]["de"] for m in methods}
    comps = {}
    for b in ("static_kernel", "diag_kalman", "gp_kalman", "untied", "obelisk_H0", "climatology"):
        comps[b] = {"objective": bootstrap(de["obelisk"], de[b], n_days),
                    **{k: bootstrap(de["obelisk"], de[b], n_days, k) for k in METRICS}}
    nll = {m: {k: gaussian_nll(de[m], k, max(dev["val"][m][k], 1e-6)) for k in METRICS} for m in methods}
    out = dict(dev)
    out.update({"phase": "test",
                "test": {m: {"J": objective(de[m]), **{k: rmse(de[m], k) for k in METRICS}} for m in methods},
                "test_nll_dev_calibrated": nll, "test_day_errors": de,
                "test_obelisk_minus_rival": comps,
                "obelisk_extras_test": {m: test[m]["extras"] for m in OBELISK_ARMS}})
    res_path.write_text(json.dumps(out, indent=1, default=float) + "\n")
    print(json.dumps({"test": out["test"], "comparisons": comps}, indent=1, default=float))


if __name__ == "__main__":
    main()
