"""Steps 1-2 of the ml-pipeline record for the practice evaluation (agent-written 2026-11-09).

Reads the five practice movements' daily channels (read-only, from ../empirical-prep-20261109/data/), profiles the
stacked TRAINING window only (2017-01-01 .. 2022-12-31) and draws the EDA figures from training rows only, so that
nothing about the validation window (2023-01-01 .. 2025-12-22) is looked at before the pre-registration is frozen.
No held-out movement is named or read here. Nothing is fitted.

Run from notes/practice-evaluation-20261109/:
    /Users/wrm/Developer/boyd-jeff/.venv/bin/python -I -B py/profile_eda.py
"""
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
sys.path.insert(0, os.path.join(ROOT, "ml_pipeline"))
os.chdir(ROOT)

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
import numpy as np
import pandas as pd

import guard

DATA = os.path.join(ROOT, "..", "empirical-prep-20261109", "data")
MOVEMENTS = ["blm", "gun", "abortion", "immigration", "israel_palestine"]
TRAIN_END = "2022-12-31"

frames = []
for m in MOVEMENTS:
    df = pd.read_csv(os.path.join(DATA, "daily_%s.csv" % m), parse_dates=["date"])
    df["movement"] = m
    frames.append(df)
full = pd.concat(frames, ignore_index=True)
train = full[full["date"] <= TRAIN_END].reset_index(drop=True)

prof = guard.profile(train, target="M", time_col="date", group_col="movement")
print("profile:", prof["shape"], "leakage suspects:", prof["leakage_suspects"])
guard.eda_figures(train.drop(columns=["movement"]), target="M", time_col="date")

# Extra EDA figure: the training-window daily M and K per movement (log scale), with the dated Trig and Inst events.
f, axes = plt.subplots(5, 1, figsize=(11, 13), sharex=True)
for ax, m in zip(axes, MOVEMENTS):
    d = train[train["movement"] == m]
    ax.semilogy(d["date"], d["M"] + 1, lw=0.6, color="#3b6ea8", label="M + 1 (movement)")
    ax.semilogy(d["date"], d["K"] + 1, lw=0.6, color="#c0504d", alpha=0.8, label="K + 1 (counter)")
    for dt in d.loc[d["Trig"] > 0, "date"]:
        ax.axvline(dt, color="#e69f00", lw=0.6, alpha=0.7)
    for dt in d.loc[d["Inst"] > 0, "date"]:
        ax.axvline(dt, color="#4d4d4d", lw=0.6, ls=":", alpha=0.7)
    ax.set_title(m, loc="left", fontsize=10)
    ax.legend(loc="upper left", fontsize=7)
axes[-1].set_xlabel("date (training window only); orange lines: Trig days; grey dotted: Inst days")
f.tight_layout()
mx = {m: int(train.loc[train["movement"] == m, "M"].max()) for m in MOVEMENTS}
guard.fig(2, "daily_channels_train", f,
          "Daily movement (M) and counter (K) counts per practice movement in 2017-2022, log scale, with trigger and "
          "institutional days marked. Each movement has a few very large days (training maxima of M: %s) far above "
          "its typical day, so any bounded law needs a declared unit to map counts into firing shares." % mx)

# Weekday shares (training): the law has no weekday cycle, nor do the baselines.
f, ax = plt.subplots(figsize=(8, 4))
wd = {}
for m in MOVEMENTS:
    d = train[train["movement"] == m]
    s = d.groupby(d["date"].dt.dayofweek)["M"].sum()
    wd[m] = (s / s.sum()).round(3).tolist()
    ax.plot(range(7), s / s.sum(), marker="o", label=m)
ax.set_xticks(range(7))
ax.set_xticklabels(["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"])
ax.set_ylabel("share of training M events")
ax.legend(fontsize=8)
f.tight_layout()
guard.fig(2, "weekday_share_train", f,
          "Share of each movement's 2017-2022 protest events by weekday. Saturday is the peak for most movements; "
          "no candidate or baseline in this evaluation models the weekday cycle, so all of them pay for it alike.")

# Dispersion (training): variance / mean of daily M and K.
rows = []
for m in MOVEMENTS:
    d = train[train["movement"] == m]
    for c in ("M", "K"):
        rows.append((m, c, float(d[c].mean()), float(d[c].var()), float(d[c].var() / max(d[c].mean(), 1e-9)),
                     float((d[c] == 0).mean()), int(d[c].max())))
tab = pd.DataFrame(rows, columns=["movement", "channel", "mean", "var", "var_over_mean", "zero_share", "max"])
tab.to_csv(os.path.join(ROOT, "ml_pipeline", "train_dispersion.csv"), index=False)
print(tab.to_string(index=False))
