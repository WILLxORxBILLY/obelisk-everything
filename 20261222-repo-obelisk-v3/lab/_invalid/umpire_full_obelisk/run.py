"""Full-construction Obelisk umpire test. Stages:

  place : learn placement heights h(context) and kappa on 2023 (R-027), league log-loss on held-out 2023 calls
  build : cells from the 2023 expression space, exact 3D operators, the league field (prior state)
  dev   : tune each arm's online parameters on 2024 with an equal random-search budget
  look  : score every arm once on 2025 with the 2024 settings (paired bootstrap over umpires)

Run: PYTHONPATH=. .venv/bin/python lab/umpire_full_obelisk/run.py [place|build|dev|look|all]
"""
from __future__ import annotations

import json
import sys
import time
from pathlib import Path

import numpy as np

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import model as M  # noqa: E402
import baselines as BL  # noqa: E402

M_CELLS = 96
SEED = 20261122
BUDGET = 12
CACHE = Path("/private/tmp/obelisk-umpire-full-obelisk")
CACHE.mkdir(exist_ok=True)

ARMS = {
    "obelisk_full": dict(phase=True, gate=True, persistent=True),
    "no_phase": dict(phase=False, gate=True, persistent=True),
    "no_propagation": dict(phase=True, gate=True, persistent=True, freeze=True),
    "no_gate": dict(phase=True, gate=False, persistent=True),
    "write_once": dict(phase=True, gate=True, persistent=False),
}


def jdump(name, obj):
    (HERE / name).write_text(json.dumps(obj, indent=1, default=float) + "\n")


def stage_place():
    t0 = time.time()
    d = M.load(2023)
    y = d["strike"].astype(float)
    rng = np.random.default_rng(SEED)
    sub = rng.choice(len(y), 40000, replace=False)
    dd = {k: v[sub] for k, v in d.items()}
    ys = y[sub]
    tr, te = slice(0, 30000), slice(30000, 40000)

    def score(H, kappa):
        st = M.sites(dd, H, kappa)
        con = M.Construction(M.kmeans_cells(st, M_CELLS, seed=1))
        rows = con.rows(st, dd["inside"])
        fit = M.fit_league_field(rows[tr], dd["inside"][tr], ys[tr])
        z = rows[te] @ fit["a"] + np.where(dd["inside"][te], fit["c"][0], fit["c"][1])
        return M.logloss(1 / (1 + np.exp(-z)), ys[te])

    H, kappa = np.full(6, 0.6), 1.0
    best = score(H, kappa)
    log = [{"H": H.tolist(), "kappa": kappa, "logloss": best}]
    for sweep in range(2):
        for kap in (0.6, 0.8, 1.0, 1.3):
            s = score(H, kap)
            log.append({"H": H.tolist(), "kappa": kap, "logloss": s})
            if s < best:
                best, kappa = s, kap
        for c in range(6):
            for val in (0.35, 0.5, 0.65, 0.8, 0.9):
                trial = H.copy()
                trial[c] = val
                s = score(trial, kappa)
                log.append({"H": trial.tolist(), "kappa": kappa, "logloss": s})
                if s < best:
                    best, H = s, trial
            print(f"[{time.time() - t0:5.0f}s] sweep {sweep} context {c}: H={np.round(H, 2).tolist()} kappa={kappa} logloss={best:.5f}", flush=True)
    out = {"heights_by_context": H.tolist(), "context_order": "count_bucket*2 + stand_left (pitcher/even/hitter x R/L)",
           "kappa": kappa, "heldout_logloss_2023": best, "search_log": log}
    jdump("placement.json", out)
    return out


def stage_build():
    pl = json.loads((HERE / "placement.json").read_text())
    H, kappa = np.array(pl["heights_by_context"]), pl["kappa"]
    d = M.load(2023)
    st = M.sites(d, H, kappa)
    cells = M.kmeans_cells(st, M_CELLS, seed=1)
    con = M.Construction(cells)
    rows = con.rows(st, d["inside"])
    fit = M.fit_league_field(rows, d["inside"], d["strike"].astype(float))
    np.savez(CACHE / "build.npz", a=fit["a"], c=fit["c"],
             cells=np.array([[c.a, c.b, c.theta] for c in cells]))
    info = {"m": M_CELLS, "rank": con.rank, "cond_G": float(np.linalg.cond(con.G)),
            "wide_span_cells": int(sum(c.span > np.log(2) for c in cells)),
            "departures": [c.a - c.b for c in cells], "spans": [c.span for c in cells]}
    jdump("build.json", info)
    return info


def load_build():
    pl = json.loads((HERE / "placement.json").read_text())
    b = np.load(CACHE / "build.npz")
    cells = [M.SmoothCell(a=float(a), b=float(bb), theta=float(t)) for a, bb, t in b["cells"]]
    con = M.Construction(cells)
    return con, {"a": b["a"], "c": b["c"]}, np.array(pl["heights_by_context"]), pl["kappa"]


def prepare(year, con, H, kappa):
    d = M.load(year)
    st = M.sites(d, H, kappa)
    rows = con.rows(st, d["inside"])
    home = con.home_cell(st, d["inside"])
    seq = M.sequences(d)
    return d, rows, home, seq


def sample_params(rng):
    return dict(gamma=10 ** rng.uniform(-4, -1), lam=10 ** rng.uniform(-5, -1), th=10 ** rng.uniform(-4, 0),
                q=10 ** rng.uniform(-7, -3), p0=10 ** rng.uniform(-3.5, -1), c_pitch=10 ** rng.uniform(-4, -1),
                eta=10 ** rng.uniform(-3.5, -1))


def run_arm(name, flags, prm, con, league, d, rows, home, seq, telemetry=None):
    p = dict(prm)
    p.update({k: v for k, v in flags.items() if k != "freeze"})
    if flags.get("freeze"):
        p["lam"], p["th"] = 0.0, 0.0
    pred, _ = M.run_online(con, league, rows, d["inside"], home, d["strike"].astype(float), seq, p, telemetry)
    return pred


def per_umpire(pred, d):
    y = d["strike"].astype(float)
    out = {}
    for u in np.unique(d["umpire"]):
        s = d["umpire"] == u
        out[int(u)] = float(np.mean((pred[s] - y[s]) ** 2))
    return out


DEV_UMPIRES = 30


def subset(d, rows, home, keep):
    m = np.isin(d["umpire"], keep)
    ds = {k: v[m] for k, v in d.items()}
    return ds, rows[m], home[m], M.sequences(ds), m


def stage_dev():
    con, league, H, kappa = load_build()
    dfull, rfull, hfull, _ = prepare(2024, con, H, kappa)
    keep = np.random.default_rng(SEED).choice(np.unique(dfull["umpire"]), DEV_UMPIRES, replace=False)
    d, rows, home, seq, mask = subset(dfull, rfull, hfull, keep)
    y = d["strike"].astype(float)
    res = {}
    t0 = time.time()
    rng = np.random.default_rng(SEED)
    configs = [sample_params(rng) for _ in range(BUDGET)]
    for name, flags in ARMS.items():
        trials = []
        for prm in configs:  # the same sampled configurations for every arm
            pred = run_arm(name, flags, prm, con, league, d, rows, home, seq)
            trials.append({"params": prm, "brier": M.brier(pred, y), "logloss": M.logloss(pred, y)})
        best = min(trials, key=lambda t: t["brier"])
        res[name] = {"best": best, "trials": trials}
        print(f"[{time.time() - t0:5.0f}s] {name}: dev Brier {best['brier']:.5f}", flush=True)
    static = 1 / (1 + np.exp(-(rows @ league["a"] + np.where(d["inside"], league["c"][0], league["c"][1]))))
    res["league_field_static"] = {"best": {"brier": M.brier(static, y), "logloss": M.logloss(static, y)}}
    for name, fn in BL.BASELINES.items():
        trials = []
        for prm in BL.sample(name, rng, BUDGET):
            pred = fn(dfull, prm)[mask]
            trials.append({"params": prm, "brier": M.brier(pred, y), "logloss": M.logloss(pred, y)})
        best = min(trials, key=lambda t: t["brier"])
        res[name] = {"best": best, "trials": trials}
        print(f"[{time.time() - t0:5.0f}s] {name}: dev Brier {best['brier']:.5f}", flush=True)
    res["dev_umpires"] = [int(k) for k in keep]
    jdump("dev_2024.json", res)
    return res


def bootstrap(a, b, n=5000, seed=SEED):
    keys = sorted(set(a) & set(b))
    diff = np.array([a[k] - b[k] for k in keys])
    rng = np.random.default_rng(seed)
    bs = np.array([diff[rng.integers(0, len(diff), len(diff))].mean() for _ in range(n)])
    return {"mean_diff": float(diff.mean()), "lo99": float(np.quantile(bs, 0.005)), "hi99": float(np.quantile(bs, 0.995)),
            "a_better": int(np.sum(diff < 0)), "n": len(diff)}


def stage_look():
    con, league, H, kappa = load_build()
    dev = json.loads((HERE / "dev_2024.json").read_text())
    d, rows, home, seq = prepare(2025, con, H, kappa)
    y = d["strike"].astype(float)
    scores, preds, tel = {}, {}, {}
    for name, flags in ARMS.items():
        tel[name] = {}
        preds[name] = run_arm(name, flags, dev[name]["best"]["params"], con, league, d, rows, home, seq, tel[name])
    preds["league_field_static"] = 1 / (1 + np.exp(-(rows @ league["a"] + np.where(d["inside"], league["c"][0], league["c"][1]))))
    for name, fn in BL.BASELINES.items():
        preds[name] = fn(d, dev[name]["best"]["params"])
    for name, p in preds.items():
        scores[name] = {"brier": M.brier(p, y), "logloss": M.logloss(p, y)}
    per = {k: per_umpire(p, d) for k, p in preds.items()}
    comps = {f"obelisk_full - {k}": bootstrap(per["obelisk_full"], per[k]) for k in preds if k != "obelisk_full"}
    out = {"scores_2025": scores, "comparisons_umpire_paired": comps, "telemetry": tel}
    jdump("look_2025.json", out)
    np.savez_compressed(CACHE / "preds_2025.npz", **preds)
    for k, v in scores.items():
        print(f"{k:22s} Brier {v['brier']:.5f}  logloss {v['logloss']:.5f}")
    for k, v in comps.items():
        print(f"{k:40s} {v['mean_diff']:+.6f} [{v['lo99']:+.6f}, {v['hi99']:+.6f}] full better {v['a_better']}/{v['n']}")
    return out


if __name__ == "__main__":
    stage = sys.argv[1] if len(sys.argv) > 1 else "all"
    for s in (["place", "build", "dev", "look"] if stage == "all" else [stage]):
        print(f"== {s}", flush=True)
        {"place": stage_place, "build": stage_build, "dev": stage_dev, "look": stage_look}[s]()
