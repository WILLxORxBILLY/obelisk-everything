"""Pictures for NOISY-FIELD-SIMULATION-RESULT.md, drawn from the saved output only. Usage: python -I fig_noise.py OUTDIR"""
import json
import os
import sys

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt

d = sys.argv[1]
ev = json.load(open(os.path.join(d, "evaluation.json")))
H = json.load(open(os.path.join(d, "histories-seed0.json")))
betas = ev["betas"]
SURF, INK, INK2, GRID = "#fcfcfb", "#0b0b0b", "#52514e", "#e4e3df"
SER = {"C1": "#2a78d6", "C2": "#eb6834", "C3": "#1baf7a"}
M_COL, K_COL = (0x2a / 255, 0x78 / 255, 0xd6 / 255), (0xeb / 255, 0x68 / 255, 0x34 / 255)
NAMES = {"C1": "C1 directed", "C2": "C2 undirected", "C3": "C3 directed, loaded"}
plt.rcParams.update({"font.size": 9, "axes.edgecolor": INK2, "axes.labelcolor": INK2, "xtick.color": INK2,
                     "ytick.color": INK2, "axes.titlecolor": INK, "figure.facecolor": SURF, "axes.facecolor": SURF})

# 1. space-time pictures, seed 0 of each trigger run
fig, axes = plt.subplots(3, len(betas), figsize=(3.0 * len(betas), 6.6), sharex=True, sharey=True, squeeze=False)
bg = tuple(int(SURF[i:i + 2], 16) / 255 for i in (1, 3, 5))
for r, c in enumerate(("C1", "C2", "C3")):
    for k, b in enumerate(betas):
        h = H[f"{c}|{b}"]
        T = len(h["M"])
        img = [[bg for _ in range(T)] for _ in range(24)]
        for s in range(T):
            for j in range(24):
                if h["K"][s][j]:
                    img[j][s] = K_COL
                if h["M"][s][j]:
                    img[j][s] = M_COL
        ax = axes[r][k]
        ax.imshow(img, aspect="auto", origin="lower", interpolation="nearest", extent=(-0.5, T - 0.5, -0.5, 23.5))
        ax.set_yticks([0, 6, 12, 18])
        ax.set_yticklabels(["outer 0", "output 6", "inner 12", "input 18"])
        if r == 0:
            ax.set_title(f"β = {b:g}")
        if k == 0:
            ax.set_ylabel(NAMES[c])
        if r == 2:
            ax.set_xlabel("moment")
        for sp in ax.spines.values():
            sp.set_visible(False)
fig.suptitle("The field law with noise: seed 0 of each run (blue movement, orange counter; loop order is downward)" + (" — run 2" if "S" in ev else ""),
             color=INK, fontsize=10)
fig.tight_layout()
fig.savefig(os.path.join(d, "noise-waves.png"), dpi=150)

# 2. direction power from the quadrant coding, by record length
W = [25, 50, 100, 200, 290]
fig, axes = plt.subplots(1, len(betas), figsize=(3.2 * len(betas), 3.2), sharey=True, squeeze=False)
for k, b in enumerate(betas):
    ax = axes[0][k]
    fr = ev["B"][str(float(b))]["B1"]["fractions"] if "B" in ev else ev["S"][str(float(b))]["S2_table"]
    ax.axhspan(0.4, 0.6, color=GRID, lw=0)
    ax.axhline(0.8, color=INK2, lw=0.8, ls=(0, (3, 3)))
    ends = []
    for c in ("C1", "C2", "C3"):
        ys = [fr[f"{c}|quad|{w}|1"]["loop"] for w in W]
        ax.plot(W, ys, color=SER[c], lw=2, marker="o", ms=4, label=NAMES[c])
        ends.append([ys[-1], c])
    ends.sort(reverse=True)
    for i in range(1, len(ends)):
        if ends[i - 1][0] - ends[i][0] < 0.08:
            ends[i][0] = ends[i - 1][0] - 0.08
    for y, c in ends:
        ax.annotate(c, (W[-1], y), xytext=(5, 0), textcoords="offset points", va="center", color=INK2,
                    annotation_clip=False)
    ax.set_xscale("log")
    ax.minorticks_off()
    ax.set_xticks(W)
    ax.set_xticklabels([str(w) for w in W])
    ax.set_ylim(-0.03, 1.03)
    ax.set_title(f"β = {b:g}")
    ax.set_xlabel("record length, moments")
    for side in ("top", "right"):
        ax.spines[side].set_visible(False)
axes[0][0].set_ylabel("share of runs read as loop order")
h, l = axes[0][0].get_legend_handles_labels()
fig.legend(h, l, frameon=False, loc="lower center", ncol=3, fontsize=8)
fig.suptitle("Reading direction from four quadrants per moment (dashed: 0.8; band: 0.4–0.6)" + (" — run 2, triggers placed at random in outer" if "S" in ev else ""), color=INK, fontsize=10)
fig.tight_layout(rect=(0, 0.07, 1, 1))
fig.savefig(os.path.join(d, "noise-power.png"), dpi=150)
print("ok")
