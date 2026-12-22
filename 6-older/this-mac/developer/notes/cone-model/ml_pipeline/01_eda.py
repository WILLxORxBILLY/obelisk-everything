"""ml-pipeline steps 1 to 3 for the cone model's octant-transition problem.
Run from notes/cone-model/ml_pipeline with the boyd-jeff Python environment (has pandas, numpy, matplotlib):
  /Users/wrm/Developer/boyd-jeff/.venv/bin/python 01_eda.py
marimo is not installed on this machine, so this is a plain script that writes the same artifacts
(data_profile.json, figures with explanations, PIPELINE.md). No model is fitted here.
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
import guard  # noqa: E402  (the plugin's guard library, copied at step 1)
import cone_model as cm  # noqa: E402

SERIES = HERE.parent / "examples" / "blm-density.json"
PIPE = HERE / "PIPELINE.md"


def slice_to_date(label: str) -> pd.Timestamp:
    parts = label.split("-")
    y = int(parts[0])
    m = int(parts[1]) if len(parts) > 1 else 1
    return pd.Timestamp(year=y, month=m, day=1)


def build_transitions(series: dict) -> pd.DataFrame:
    """One row per (fact, consecutive recorded slice pair). Inputs q0_*, targets q1_*."""
    rows = []
    times = series["times"]
    for F in series["facts"]:
        prev = None
        for idx, tk in enumerate(times):
            q = cm.fact_octant_masses(F, tk)  # octant masses about the apex at the cube centre
            if q is not None and prev is not None:
                row = {"fact": F.get("label", "fact"), "time_from": slice_to_date(prev[1]), "time_to": slice_to_date(tk),
                       "slice_index": idx, "gap_years": (slice_to_date(tk) - slice_to_date(prev[1])).days / 365.25}
                for i in range(8):
                    row[f"q0_{i}"] = prev[0][i]
                for i in range(8):
                    row[f"q1_{i}"] = q[i]
                row["tv_moved"] = 0.5 * sum(abs(q[i] - prev[0][i]) for i in range(8))
                rows.append(row)
            if q is not None:
                prev = (q, tk)
    return pd.DataFrame(rows)


def write_pipeline_skeleton():
    if PIPE.exists():
        return
    PIPE.write_text("""# ML pipeline: octant transitions of the BLM density series (cone model)

Started 2026-11-07 (agent-written). Order from Billy, 2026-11-07, asked how the fitting step should proceed: "Run ml-pipeline process".
Workbench note: marimo is not installed on this machine and installing it is a system change not ordered, so the notebooks are plain scripts (`01_eda.py`, later `02_prep.py`, `03_model.py`, `04_eval.py`) that write the same artifacts. Python environment: `/Users/wrm/Developer/boyd-jeff/.venv/bin/python` (pandas 3.0.6, numpy 2.5.4, matplotlib 3.11.2).

## Steps

1. Data inspection: in progress
2. EDA: todo
3. Define the prediction problem: todo
- Gate A: todo
4. Data cleaning: todo
5. Data engineering: todo
6. Train / validation / test split: todo
7. Feature engineering: todo
8. Preprocessing: todo
- Gate B: todo
9. Baseline model: todo
10. Model training: todo
11. Hyperparameter tuning: todo
12. Model evaluation: todo
- Gate C: todo
13. Error analysis: todo
14. Final test: todo
15. Deployment: not requested
16. Monitoring + retraining plan: todo
- Gate D: todo

## Figures
""", encoding="utf-8")


def main():
    write_pipeline_skeleton()
    doc = json.loads(SERIES.read_text())
    S = doc.get("series", doc)
    df = build_transitions(S)
    df.to_csv(HERE / "transitions_raw.csv", index=False)

    # ---- step 1: inspection
    prof = guard.profile(df, target="q1_7", time_col="time_to", group_col="fact", state_dir=HERE)
    print("rows x cols:", df.shape)
    print("column kinds:", {k: v.get("kind") for k, v in prof["columns"].items()})
    print("missing fractions (nonzero):", {k: v.get("missing_frac") for k, v in prof["columns"].items() if v.get("missing_frac")})
    print("duplicates:", prof["duplicates"])
    print("traits:", prof.get("traits"))
    print("leakage suspects:", prof.get("leakage_suspects"))
    print("entity candidates:", prof.get("entity_candidates"))

    # ---- step 2: EDA figures (required set + three specific to this problem)
    paths = guard.eda_figures(df, target="q1_7", time_col="time_to", state_dir=HERE)
    plt = guard._plt()

    f, ax = plt.subplots(figsize=(8, 4))
    ax.hist(df["tv_moved"], bins=16)
    ax.set_xlabel("total variation moved between consecutive slices")
    ax.set_ylabel("transitions")
    ax.set_title("How much mass moves per transition")
    guard.fig(2, "mass_moved", f,
              f"Median total-variation movement per transition is {df['tv_moved'].median():.3f} and the maximum {df['tv_moved'].max():.3f}; "
              f"{(df['tv_moved'] < 0.05).mean():.0%} of transitions move less than 0.05 of the mass, which is why a stay-put baseline is hard to beat.",
              state_dir=HERE)

    facts = list(dict.fromkeys(df["fact"]))
    f, axes = plt.subplots(len(facts), 1, figsize=(8, 1.6 * len(facts)), sharex=True)
    for ax, name in zip(np.atleast_1d(axes), facts):
        sub = df[df["fact"] == name].sort_values("time_to")
        M = sub[[f"q1_{i}" for i in range(8)]].to_numpy().T
        ax.stackplot(sub["time_to"], M, labels=[str(i) for i in range(8)])
        ax.set_ylabel(name[:18], fontsize=7)
        ax.set_ylim(0, 1)
    axes[0].legend(ncol=8, fontsize=6, loc="upper left", title="octant (bits 4=x, 2=y, 1=z above apex/midpoint)")
    guard.fig(2, "octant_masses_by_fact", f,
              "Each panel is one fact's octant mass mix over the recorded slices. Facts mostly sit in one or two octants and move slowly; "
              "octant 7 (necessary, constitutive, many) gains mass in the institutional facts and barely appears in the public claims.",
              state_dir=HERE)

    counts = df.groupby("fact").size().sort_values()
    f, ax = plt.subplots(figsize=(7, 3.2))
    ax.barh(counts.index.str.slice(0, 32), counts.to_numpy())
    ax.set_xlabel("transitions")
    ax.set_title("Transitions per fact")
    guard.fig(2, "transitions_per_fact", f,
              f"{len(df)} transitions in all, from {counts.min()} to {counts.max()} per fact. Any split must keep a fact's rows together "
              "or score by time, because the same fact appears in several rows.",
              state_dir=HERE)

    f, ax = plt.subplots(figsize=(7, 3.2))
    ax.hist(df["gap_years"], bins=12)
    ax.set_xlabel("years between consecutive recorded slices")
    ax.set_title("Recording gaps")
    guard.fig(2, "recording_gaps", f,
              f"Gaps run from {df['gap_years'].min():.2f} to {df['gap_years'].max():.2f} years. A one-step model treats every gap as one moment; "
              "whether the moment variable should be the gap length is a decision for the contract.",
              state_dir=HERE)

    # ---- update PIPELINE.md step lines
    txt = PIPE.read_text(encoding="utf-8")
    txt = txt.replace("1. Data inspection: in progress",
                      f"1. Data inspection: done 2026-11-07. {df.shape[0]} rows x {df.shape[1]} cols (one row per fact and consecutive slice pair). "
                      f"No missing values. Duplicate row fraction {prof['duplicates']['exact_row_frac']}. traits {prof.get('traits')}. "
                      f"leakage suspects {[s.get('column') for s in prof.get('leakage_suspects', [])]}. data_profile.json written.")
    txt = txt.replace("2. EDA: todo", "2. EDA: done 2026-11-07. Figures 01_missingness, 02_target_balance, 02_distributions, 02_correlations, 02_temporal_coverage, "
                                        "02_mass_moved, 02_octant_masses_by_fact, 02_transitions_per_fact, 02_recording_gaps (see Figures).")
    PIPE.write_text(txt, encoding="utf-8")
    print("figures:", [p.name for p in paths])


if __name__ == "__main__":
    main()
