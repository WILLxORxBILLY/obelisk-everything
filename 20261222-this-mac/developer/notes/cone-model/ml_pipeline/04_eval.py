"""ml-pipeline steps 13 and 14 for the cone model's octant-transition problem.
Run from notes/cone-model/ml_pipeline, once, after 03_model.py:
  /Users/wrm/Developer/boyd-jeff/.venv/bin/python 04_eval.py errors   # step 13 (validation only)
  /Users/wrm/Developer/boyd-jeff/.venv/bin/python 04_eval.py final    # step 14 (the single holdout touch)
The candidate is read from best_model.json, chosen on validation by 03_model.py before the holdout is loaded.
Agent-written, 2026-11-07.
"""
import json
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
CHOSEN = json.loads((HERE / "best_model.json").read_text())


def predict_row(q0, gap):
    name, p = CHOSEN["candidate"], CHOSEN["params"]
    if name == "wave facet (s=1)":
        return wf.predict(q0, p)
    if name == "wave facet (s=gap_years)":
        return wf.predict(q0, p, gap)
    if name == "classical per-axis chain":
        return wf.classical_predict(q0, p)
    if name == "pooled 8x8 operator":
        return cm.step(q0, p)
    raise ValueError(name)


def identity_row(q0, gap):
    return list(q0)


def per_row_sq_err(df, f):
    out = []
    for _, r in df.iterrows():
        y = f(list(r[Q0]), float(r["gap_years"]))
        out.append(sum((y[j] - r[Q1[j]]) ** 2 for j in range(8)))
    return np.array(out)


def step13():
    val = pd.read_pickle(HERE / "split_val.pkl")
    val = val.assign(err_model=per_row_sq_err(val, predict_row), err_identity=per_row_sq_err(val, identity_row))
    by_fact = val.groupby("fact")[["err_model", "err_identity"]].mean()
    by_period = val.groupby(val["time_to"].dt.date)[["err_model", "err_identity"]].mean()
    print("per row:\n", val[["fact", "time_to", "err_model", "err_identity"]].to_string())
    print("by fact:\n", by_fact.to_string())
    print("by period:\n", by_period.to_string())
    (HERE / "errors_val.json").write_text(json.dumps({
        "rows": val[["fact", "time_to", "err_model", "err_identity"]].astype({"time_to": str}).to_dict("records"),
        "by_fact": by_fact.to_dict("index"), "by_period": {str(k): v for k, v in by_period.to_dict("index").items()}},
        indent=2))
    plt = guard._plt()
    f, axes = plt.subplots(1, 2, figsize=(11, 3.8), gridspec_kw={"width_ratios": [3, 1]})
    y = np.arange(len(by_fact))
    axes[0].barh(y - 0.2, by_fact["err_model"], height=0.4, label=CHOSEN["candidate"])
    axes[0].barh(y + 0.2, by_fact["err_identity"], height=0.4, label="identity (stay-put)")
    axes[0].set_yticks(y)
    axes[0].set_yticklabels([s[:34] for s in by_fact.index], fontsize=7)
    axes[0].set_xlabel("validation squared error per transition")
    axes[0].legend(fontsize=7)
    axes[0].set_title("By fact")
    x = np.arange(len(by_period))
    axes[1].bar(x - 0.2, by_period["err_model"], width=0.4)
    axes[1].bar(x + 0.2, by_period["err_identity"], width=0.4)
    axes[1].set_xticks(x)
    axes[1].set_xticklabels([str(k) for k in by_period.index], fontsize=7)
    axes[1].set_title("By slice")
    wins = int((by_fact["err_model"] < by_fact["err_identity"]).sum())
    worst = val.loc[val["err_model"].idxmax()]
    guard.fig(13, "errors_by_fact", f,
              f"Validation error of {CHOSEN['candidate']} against stay-put, per fact and per slice. It is lower than stay-put for "
              f"{wins} of {len(by_fact)} facts. The worst single transition is {worst['fact']} to {worst['time_to'].date()} "
              f"(error {worst['err_model']:.4f} against stay-put {worst['err_identity']:.4f}); a few large moves dominate the mean.",
              state_dir=HERE)


def step14():
    holdout = pd.read_pickle(HERE / "split_holdout.pkl")

    def predict_fn(features: pd.DataFrame):
        return np.array([predict_row(list(r[Q0]), float(r["gap_years"]))[7] for _, r in features.iterrows()])

    def mse_q1_7(y_true, y_pred):
        return float(np.mean((np.asarray(y_true) - np.asarray(y_pred)) ** 2))

    score = guard.final_test(predict_fn, holdout, target="q1_7", metric_fn=mse_q1_7,
                             state_dir=HERE, pipeline_md=HERE / "PIPELINE.md")
    # same step, same single touch: the full eight-component error for the chosen candidate and for identity
    m = per_row_sq_err(holdout, predict_row)
    i = per_row_sq_err(holdout, identity_row)
    tv = lambda f: float(np.mean([0.5 * sum(abs(a - b) for a, b in zip(f(list(r[Q0]), float(r["gap_years"])), r[Q1]))
                                  for _, r in holdout.iterrows()]))
    q17_ident = float(np.mean((holdout["q1_7"] - holdout["q0_7"]) ** 2))
    res = {"candidate": CHOSEN["candidate"], "n": len(holdout), "guard_mse_q1_7": score, "identity_mse_q1_7": q17_ident,
           "model_mean_sq_err_8": float(m.mean()), "identity_mean_sq_err_8": float(i.mean()),
           "ratio_to_identity_8": float(m.mean() / i.mean()), "model_mean_tv": tv(predict_row), "identity_mean_tv": tv(identity_row),
           "per_row": [{"fact": r["fact"], "time_to": str(r["time_to"].date()), "err_model": float(a), "err_identity": float(b)}
                       for (_, r), a, b in zip(holdout.iterrows(), m, i)]}
    (HERE / "holdout_result.json").write_text(json.dumps(res, indent=2))
    print(json.dumps(res, indent=2))


if __name__ == "__main__":
    {"errors": step13, "final": step14}[sys.argv[1]]()
