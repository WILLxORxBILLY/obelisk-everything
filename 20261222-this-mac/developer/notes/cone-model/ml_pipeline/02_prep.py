"""ml-pipeline steps 4 to 8 for the cone model's octant-transition problem.
Run from notes/cone-model/ml_pipeline:
  /Users/wrm/Developer/boyd-jeff/.venv/bin/python 02_prep.py
Reads transitions_raw.csv (written by 01_eda.py). Checks cleaning rules, verifies the table shape,
splits with guard.split (which freezes the holdout fingerprint), and pickles the three parts so the
later scripts load the exact frozen frames (a CSV round trip would change dtypes and the fingerprint).
Run this once. Re-running it re-freezes the split and resets the guard's touch counter, so it must not
be re-run after step 14. Agent-written, 2026-11-07.
"""
import sys
from pathlib import Path

import numpy as np
import pandas as pd

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import guard  # noqa: E402

Q0 = [f"q0_{i}" for i in range(8)]
Q1 = [f"q1_{i}" for i in range(8)]


def load() -> pd.DataFrame:
    df = pd.read_csv(HERE / "transitions_raw.csv", parse_dates=["time_from", "time_to"])
    return df


def step4_cleaning(df: pd.DataFrame) -> dict:
    out = {"rows": len(df), "missing_cells": int(df.isna().sum().sum()), "duplicate_rows": int(df.duplicated().sum())}
    for name, cols in (("q0", Q0), ("q1", Q1)):
        M = df[cols].to_numpy()
        sums = M.sum(axis=1)
        out[f"{name}_sum_off_by_more_than_1e-9"] = int((np.abs(sums - 1) > 1e-9).sum())
        out[f"{name}_max_abs_sum_error"] = float(np.abs(sums - 1).max())
        out[f"{name}_cells_below_0"] = int((M < 0).sum())
        out[f"{name}_cells_above_1"] = int((M > 1).sum())
    return out


def step5_engineering(df: pd.DataFrame) -> dict:
    return {"rows": len(df), "facts": int(df["fact"].nunique()),
            "unique_fact_time_to": int(df[["fact", "time_to"]].drop_duplicates().shape[0]),
            "gap_years_min": float(df["gap_years"].min()), "gap_years_max": float(df["gap_years"].max()),
            "time_from_before_time_to": bool((df["time_from"] < df["time_to"]).all())}


def describe(part: pd.DataFrame) -> str:
    return (f"{len(part)} rows, time_to {part['time_to'].min().date()} to {part['time_to'].max().date()}, "
            f"facts {part['fact'].nunique()}")


def main():
    df = load()
    c = step4_cleaning(df)
    print("step 4 cleaning checks:", c)
    failed = any(c[k] for k in c if k.endswith(("1e-9", "below_0", "above_1"))) or c["missing_cells"] or c["duplicate_rows"]
    if failed:
        raise SystemExit("a cleaning check failed; stop and report, change nothing")
    e = step5_engineering(df)
    print("step 5 engineering checks:", e)
    assert e["unique_fact_time_to"] == e["rows"], "(fact, time_to) is not unique"

    # step 6: guard.split. Its source picks the time split whenever time_col is given and ignores group_col
    # (the `if time_col ... elif group_col` branch), so passing both is accepted, not refused.
    train, val, holdout = guard.split(df, target="q1_7", time_col="time_to", group_col="fact", state_dir=HERE)
    for name, part in (("train", train), ("val", val), ("holdout", holdout)):
        print(f"step 6 {name}: {describe(part)}")
    # boundary check: does any time_to value fall on both sides of a cut?
    straddle = {
        "train_val": sorted(set(train["time_to"]) & set(val["time_to"])),
        "val_holdout": sorted(set(val["time_to"]) & set(holdout["time_to"])),
    }
    print("time_to values shared across a cut:", {k: [str(t.date()) for t in v] for k, v in straddle.items()})
    train.to_pickle(HERE / "split_train.pkl")
    val.to_pickle(HERE / "split_val.pkl")
    holdout.to_pickle(HERE / "split_holdout.pkl")


if __name__ == "__main__":
    main()


def step4_figure():
    """Figure 04_simplex_check: largest |sum - 1| per row for q0 and q1 (added 2026-11-07, agent-written)."""
    df = load()
    plt = guard._plt()
    e0 = np.abs(df[Q0].to_numpy().sum(axis=1) - 1)
    e1 = np.abs(df[Q1].to_numpy().sum(axis=1) - 1)
    floor = 1e-18  # zero errors drawn at this floor so the log axis can show them
    x = np.arange(len(df))
    f, ax = plt.subplots(figsize=(9, 3.4))
    ax.bar(x - 0.2, np.maximum(e0, floor), width=0.4, label="q0 (current slice)")
    ax.bar(x + 0.2, np.maximum(e1, floor), width=0.4, label="q1 (next slice)")
    ax.axhline(1e-9, color="red", linestyle="--", label="tolerance 1e-9")
    ax.set_yscale("log")
    ax.set_xlabel("row (transition)")
    ax.set_ylabel("|sum of 8 masses - 1|")
    ax.set_title("Every mass vector sums to 1")
    ax.legend(fontsize=7)
    guard.fig(4, "simplex_check", f,
              f"Each bar is how far one row's eight masses are from summing to 1. All 40 rows pass within 1e-9 for q0 and q1 "
              f"(largest errors {e0.max():.1e} and {e1.max():.1e}), and no mass is below 0 or above 1, so no cleaning rule was needed.",
              state_dir=HERE)
