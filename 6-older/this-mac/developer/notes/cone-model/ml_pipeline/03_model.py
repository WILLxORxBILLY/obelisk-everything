"""ml-pipeline steps 9 to 12 for the cone model's octant-transition problem.
Run from notes/cone-model/ml_pipeline:
  /Users/wrm/Developer/boyd-jeff/.venv/bin/python 03_model.py
Loads the frozen split pickled by 02_prep.py (guard.split is never called here). Everything is fitted on
train and scored on validation; the holdout is not loaded. Writes baselines_val.json, runs_log.csv,
best_model.json and figure 12_validation_comparison. Agent-written, 2026-11-07.
"""
import csv
import json
import math
import random
import sys
from pathlib import Path

import numpy as np
import pandas as pd

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE.parent / "py"))
import guard  # noqa: E402
import cone_model as cm  # noqa: E402
import wave_facet as wf  # noqa: E402

Q0 = [f"q0_{i}" for i in range(8)]
Q1 = [f"q1_{i}" for i in range(8)]
RESTARTS = [4, 8, 16, 32]
ITERS = [200, 400, 800, 1600]
P_ITERS = [1000, 3000, 6000]  # the pooled operator's search has iterations only, no restarts


def pairs_of(df: pd.DataFrame):
    return [(list(r[Q0]), list(r[Q1])) for _, r in df.iterrows()]


def gap_triples_of(df: pd.DataFrame):
    return [(list(r[Q0]), list(r[Q1]), float(r["gap_years"])) for _, r in df.iterrows()]


def scores(rows, f) -> dict:
    """rows: (q0, q1) or (q0, q1, gap); f(q0, gap) -> predicted q1.
    Primary: squared error summed over 8 components, mean per transition. Secondary: mean total variation."""
    se, tv = [], []
    for r in rows:
        q0, q1 = r[0], r[1]
        gap = r[2] if len(r) > 2 else 1.0
        y = f(q0, gap)
        se.append(sum((y[j] - q1[j]) ** 2 for j in range(8)))
        tv.append(0.5 * sum(abs(y[j] - q1[j]) for j in range(8)))
    return {"mean_sq_err": float(np.mean(se)), "mean_tv": float(np.mean(tv)), "n": len(rows)}


def fit_wave_gap(triples, restarts=8, iters=400, lr=0.05, seed=0):
    """Copy of wave_facet.fit (kind='quantum'), same search, except each pair is evolved with s = its gap in years."""
    rng = random.Random(seed)
    best = (math.inf, None)

    def loss(t):
        e = 0.0
        for q0, q1, s in triples:
            y = wf.predict(q0, t, s)
            e += sum((y[j] - q1[j]) ** 2 for j in range(8))
        return e

    for _ in range(restarts):
        th = [rng.uniform(-1.5, 1.5) for _ in range(6)]
        cur = loss(th)
        step = lr
        for _ in range(iters):
            g = []
            for k in range(6):
                t2 = th[:]
                t2[k] += 1e-5
                g.append((loss(t2) - cur) / 1e-5)
            gn = math.sqrt(sum(x * x for x in g)) or 1.0
            cand = [th[k] - step * g[k] / gn for k in range(6)]
            cl = loss(cand)
            if cl < cur:
                th, cur = cand, cl
                step = min(step * 1.2, 0.5)
            else:
                step *= 0.5
                if step < 1e-7:
                    break
        if cur < best[0]:
            best = (cur, th)
    return best[1], best[0]


def main():
    train = pd.read_pickle(HERE / "split_train.pkl")
    val = pd.read_pickle(HERE / "split_val.pkl")
    tp, vp = pairs_of(train), pairs_of(val)
    tg, vg = gap_triples_of(train), gap_triples_of(val)

    # ---- step 9: baselines
    I, U = cm.identity_P(), cm.uniform_P()
    base = {"identity": scores(vp, lambda q, s: cm.step(q, I)), "uniform": scores(vp, lambda q, s: cm.step(q, U))}
    (HERE / "baselines_val.json").write_text(json.dumps(base, indent=2))
    ident = base["identity"]["mean_sq_err"]
    print("baselines:", base)

    # ---- steps 10 and 11: every run logged (step 10 = the default search setting, step 11 = the grid)
    runs = []

    def log(cand, restarts, iters, params, train_sse, sc, step):
        row = {"step": step, "candidate": cand, "restarts": restarts, "iters": iters,
               "train_sum_sq_err": train_sse, "val_mean_sq_err": sc["mean_sq_err"], "val_mean_tv": sc["mean_tv"],
               "val_ratio_to_identity": sc["mean_sq_err"] / ident, "params": json.dumps(params)}
        runs.append(row)
        print(f"step {step} {cand} r={restarts} it={iters} val_mse={sc['mean_sq_err']:.5f} ratio={row['val_ratio_to_identity']:.3f}")

    for restarts in RESTARTS:
        for iters in ITERS:
            step = 10 if (restarts, iters) == (8, 400) else 11
            p, e = wf.fit(tp, "quantum", restarts=restarts, iters=iters)
            log("wave facet (s=1)", restarts, iters, p, e, scores(vp, lambda q, s, p=p: wf.predict(q, p)), step)
            p, e = wf.fit(tp, "classical", restarts=restarts, iters=iters)
            log("classical per-axis chain", restarts, iters, p, e,
                scores(vp, lambda q, s, p=p: wf.classical_predict(q, p)), step)
            p, e = fit_wave_gap(tg, restarts=restarts, iters=iters)
            log("wave facet (s=gap_years)", restarts, iters, p, e, scores(vg, lambda q, s, p=p: wf.predict(q, p, s)), step)
    for iters in P_ITERS:
        step = 10 if iters == 3000 else 11
        P, unused = cm.estimate_P(tp, iters=iters)
        log("pooled 8x8 operator", 1, iters, P, cm.sq_error(tp, P), scores(vp, lambda q, s, P=P: cm.step(q, P)), step)

    with open(HERE / "runs_log.csv", "w", newline="") as f:
        w = csv.DictWriter(f, fieldnames=list(runs[0].keys()))
        w.writeheader()
        w.writerows(runs)

    log_df = pd.DataFrame(runs)
    default = log_df[log_df["step"] == 10].set_index("candidate")
    tuned = log_df.loc[log_df.groupby("candidate")["val_mean_sq_err"].idxmin()].set_index("candidate")
    best_name = tuned["val_mean_sq_err"].idxmin()
    best = tuned.loc[best_name]
    chosen = {"candidate": best_name, "restarts": int(best["restarts"]), "iters": int(best["iters"]),
              "params": json.loads(best["params"]), "val_mean_sq_err": float(best["val_mean_sq_err"]),
              "val_mean_tv": float(best["val_mean_tv"]), "val_ratio_to_identity": float(best["val_ratio_to_identity"]),
              "identity_val_mean_sq_err": ident, "chosen_before_holdout": True}
    (HERE / "best_model.json").write_text(json.dumps(chosen, indent=2))
    summary = {"default": default[["restarts", "iters", "val_mean_sq_err", "val_mean_tv", "val_ratio_to_identity"]].to_dict("index"),
               "tuned": tuned[["restarts", "iters", "val_mean_sq_err", "val_mean_tv", "val_ratio_to_identity"]].to_dict("index"),
               "baselines": base, "chosen": best_name}
    (HERE / "validation_summary.json").write_text(json.dumps(summary, indent=2, default=float))
    print(json.dumps(summary, indent=2, default=float))

    # ---- step 12: figure
    plt = guard._plt()
    names = ["identity", "uniform"] + list(tuned.index)
    mse = [base["identity"]["mean_sq_err"], base["uniform"]["mean_sq_err"]] + list(tuned["val_mean_sq_err"])
    ratios = [m / ident for m in mse]
    f, ax = plt.subplots(figsize=(9, 4))
    bars = ax.bar(range(len(names)), ratios, color=["grey", "grey"] + ["C0"] * len(tuned))
    ax.axhline(1.0, color="red", linestyle="--", label="identity (stay-put) = 1")
    ax.set_yscale("log")
    ax.set_xticks(range(len(names)))
    ax.set_xticklabels([n.replace(" (", "\n(") for n in names], fontsize=7)
    ax.set_ylabel("validation MSE / identity MSE (log)")
    ax.set_title("Validation error relative to stay-put (8 transitions; candidates at their best tuned setting)")
    for b, r, m in zip(bars, ratios, mse):
        ax.text(b.get_x() + b.get_width() / 2, b.get_height() * 1.05, f"{r:.2f}\n({m:.4f})", ha="center", fontsize=7)
    ax.legend(fontsize=7)
    beats = [n for n, r in zip(names[2:], ratios[2:]) if r < 1]
    guard.fig(12, "validation_comparison", f,
              f"Each bar is a model's mean squared error on the 8 validation transitions divided by stay-put's ({ident:.4f}); raw errors in brackets. "
              f"Best is {best_name} at {chosen['val_ratio_to_identity']:.2f}. "
              + (f"Below 1 (beats stay-put): {', '.join(beats)}." if beats else "No candidate beats stay-put on validation.")
              + " With 8 transitions these ratios are noisy, and tuning picked the setting on this same validation set.",
              state_dir=HERE)


if __name__ == "__main__":
    main()
