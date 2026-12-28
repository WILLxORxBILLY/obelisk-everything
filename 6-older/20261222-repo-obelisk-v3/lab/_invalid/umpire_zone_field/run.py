"""Umpire zone field benchmark runner (protocol.md): tune on 2024, gate H0, one look at 2025.

2026 is not touched here; it is scored only after `python3 tools/seal.py lab/umpire_zone_field`.
The gradient-boosted-trees baseline (protocol section 5.5) is not run yet: the repo's ml-pipeline
hook blocks library model fitting until ML_PIPELINE_ENFORCE=0 is set in the Claude Code settings.

Run: PYTHONPATH=. .venv/bin/python -I lab/umpire_zone_field/run.py [--budget 48]
"""
from __future__ import annotations

import argparse
import json
import math
import sys
import time
from pathlib import Path

import numpy as np

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import zone_model as zm  # noqa: E402

DATA = Path("/private/tmp/obelisk-umpire-zone-field")
HOSTS = {"cone45": zm.CONE45, "cone30": zm.CONE30, "cone60": zm.CONE60, "twin": zm.TWIN, "slab": zm.SLAB}
RIVALS = ["cone30", "cone60", "twin", "slab"]
BASELINES = ["kernel", "tile", "face_shift"]


def logu(rng, lo, hi):
    return float(math.exp(rng.uniform(math.log(lo), math.log(hi))))


def sample_geo(rng, static=False):
    a = float(rng.uniform(0.5, 0.8))
    return {"a_star": a, "kappa": float(rng.uniform(0.4, min(1.2, a / 0.4 - 0.05))),
            "alpha": float(rng.choice([0.0, 0.5, 1.0, 1.5, 2.0])), "width": logu(rng, 0.6, 1.6),
            "gamma": logu(rng, 1e-4, 0.1), "c_pitch": logu(rng, 1e-4, 0.05),
            "eta": logu(rng, 0.005, 0.5), "r_obs": logu(rng, 0.1, 10.0),
            "lam": 0.0 if static else logu(rng, 1e-5, 0.05), "th1": 0.0 if static else logu(rng, 1e-4, 0.5)}


def sample_kernel(rng, tile_only=False):
    return {"eta": logu(rng, 0.005, 0.5), "sig_p": 0.0 if tile_only else float(rng.uniform(0.3, 6.0)),
            "sig_b": 0.0 if tile_only else float(rng.uniform(0.3, 4.0)),
            "ret_pitch": float(rng.uniform(0.99, 1.0)), "ret_day": float(rng.uniform(0.9, 1.0))}


def sample_face(rng):
    return {"p0": logu(rng, 0.01, 1.0), "q_day": logu(rng, 1e-5, 1e-2), "q_pitch": logu(rng, 1e-6, 1e-3)}


SAMPLERS = {**{h: (lambda r: sample_geo(r)) for h in HOSTS}, "cone45_static": lambda r: sample_geo(r, static=True),
            "kernel": sample_kernel, "tile": lambda r: sample_kernel(r, tile_only=True), "face_shift": sample_face}


def run_geo(d, seq, base, host, p, cache):
    key = (host.name, round(p["a_star"], 6), round(p["kappa"], 6), p["alpha"], round(p["width"], 6))
    if key not in cache:
        cells = zm.layout(p["a_star"], p["kappa"], p["alpha"], width_scale=p["width"])
        ops = zm.operators(cells, host)
        feat = zm.features(d, cells, host, ops, p["a_star"], p["kappa"])
        mu, V = np.linalg.eigh(ops["L"])
        cache.clear()
        cache[key] = (feat @ V, mu, ops["cond_G"])
    fe, mu, _ = cache[key]
    return zm.run_field_arm(d, seq, base, fe, mu, p)


def predict_arm(arm, d, seq, base, p, cache):
    if arm in HOSTS or arm == "cone45_static":
        return run_geo(d, seq, base, HOSTS["cone45" if arm == "cone45_static" else arm], p, cache)
    if arm in ("kernel", "tile"):
        return zm.run_kernel_reader(d, seq, base, p)
    if arm == "face_shift":
        return zm.run_face_shift(d, seq, base, p)
    if arm == "league":
        return 1 / (1 + np.exp(-base))
    raise KeyError(arm)


def tune(arm, d, seq, base, budget, seed=20261122):
    rng = np.random.default_rng(seed + sum(map(ord, arm)))
    best, trials, cache = None, [], {}
    for _ in range(budget):
        p = SAMPLERS[arm](rng)
        score = zm.brier_by_umpire(d, predict_arm(arm, d, seq, base, p, cache))[0]
        trials.append({"params": p, "brier": score})
        if best is None or score < best[1]:
            best = (p, score)
    return {"best_params": best[0], "dev_brier": best[1], "n_configs": budget, "trials": trials}


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--budget", type=int, default=48)
    args = ap.parse_args()
    t0 = time.time()
    d23, d24, d25 = (zm.load_season(str(DATA / f"calls_{y}.npz")) for y in (2023, 2024, 2025))
    beta23, beta24 = zm.fit_league(d23), zm.fit_league(d24)
    base24, base25 = zm.league_logit(d24, beta23), zm.league_logit(d25, beta24)
    seq24, seq25 = zm.umpire_sequences(d24), zm.umpire_sequences(d25)
    arms = ["cone45", "cone45_static"] + RIVALS + BASELINES

    dev = {"league": {"dev_brier": zm.brier_by_umpire(d24, 1 / (1 + np.exp(-base24)))[0]}}
    for arm in arms:
        ta = time.time()
        dev[arm] = tune(arm, d24, seq24, base24, args.budget)
        print(f"[dev 2024] {arm:14s} Brier {dev[arm]['dev_brier']:.5f}  ({args.budget} configs, {time.time()-ta:.0f}s)", flush=True)
    gate = dev["cone45"]["dev_brier"] <= dev["cone45_static"]["dev_brier"] - 1e-4
    print(f"[gate H0] propagation {dev['cone45']['dev_brier']:.5f} vs static {dev['cone45_static']['dev_brier']:.5f}: "
          f"{'PASS' if gate else 'FAIL'}", flush=True)

    look, per = {}, {}
    for arm in ["league"] + arms:
        pred = predict_arm(arm, d25, seq25, base25, dev[arm].get("best_params"), {})
        look[arm], per[arm] = zm.brier_by_umpire(d25, pred)
        print(f"[2025 look] {arm:14s} Brier {look[arm]:.5f}", flush=True)
    best_base = min(BASELINES, key=lambda a: look[a])
    level = 1 - 0.01 / 5  # 99%, Bonferroni over the 5 primary comparisons
    comps = {f"cone45 - {r}": zm.paired_bootstrap(per["cone45"], per[r], level=level) for r in RIVALS}
    comps[f"cone45 - {best_base} (best baseline)"] = zm.paired_bootstrap(per["cone45"], per[best_base], level=level)
    comps["cone45 - cone45_static"] = zm.paired_bootstrap(per["cone45"], per["cone45_static"])
    for k, v in comps.items():
        print(f"[2025 look] {k:38s} {v['mean_diff']:+.5f} [{v['lo']:+.5f}, {v['hi']:+.5f}]  "
              f"cone better for {v['a_better_umpires']}/{v['n']} umpires", flush=True)

    out = {"budget": args.budget, "gate_H0_pass": bool(gate), "dev_2024": dev, "look_2025": look,
           "comparisons_2025": comps, "best_baseline_2025": best_base, "elapsed_s": time.time() - t0,
           "not_run": {"gbt": "blocked by the ml-pipeline hook until ML_PIPELINE_ENFORCE=0"},
           "note": "2025 is the single pre-registered look; 2026 is sealed and untouched."}
    (HERE / "results_dev_and_2025.json").write_text(json.dumps(out, indent=2) + "\n")


if __name__ == "__main__":
    main()
