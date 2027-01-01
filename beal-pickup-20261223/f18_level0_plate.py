"""Plate P10 (atlas): the level-0 mass of the F18 chain against the reference, scaled by 2^m, near the budget 2m."""
import sys, io, contextlib
sys.set_int_max_str_digits(0)
import matplotlib; matplotlib.use("Agg")
import matplotlib.pyplot as plt
from f18_level0_obstruction import P0
from f18_process import pi_bounds
lo, hi = pi_bounds(3); C = (lo[0] + hi[0]) / 2
INK, MUTE, GOLD, BLUE, RED = "#1d2330", "#5a6475", "#d9a621", "#2d6cdf", "#c0392b"
fig, axs = plt.subplots(1, 2, figsize=(12, 4.4), sharey=True)
for ax, ms, title in ((axs[0], (10, 20, 40), "even m"), (axs[1], (11, 21, 41), "odd m")):
    for m, col in zip(ms, (GOLD, BLUE, INK)):
        S = list(range(-6, 4)); y = [float((P0(m, 2 * m + s) - C) * 2 ** m / C) for s in S]
        ax.plot(S, y, "o-", color=col, ms=4, lw=1.4, label=f"m = {m}")
    S = [x / 10 for x in range(-60, 31)]
    par = 0 if title == "even m" else 1
    pred = [1 - 2.0 ** (-round(s) + (1 if (round(s) + par) % 2 else 0)) / 3 for s in range(-6, 4)]
    ax.plot(range(-6, 4), pred, "_", color=RED, ms=18, mew=2, label="limit 1 - 2^(d - s)/3")
    ax.axhline(0, color=MUTE, lw=0.8); ax.axvline(-1 if title == "odd m" else 0, color=RED, lw=0.8, ls=":")
    ax.set_ylim(-5, 1.3); ax.set_xlabel("s = t - 2m (count minus the budget)"); ax.set_title(f"{title}: first count reaching pi_0 is {'2m' if title == 'even m' else '2m - 1'}", loc="left", fontsize=10.5, color=INK)
    ax.legend(frameon=False, fontsize=8, loc="lower right")
axs[0].set_ylabel("2^m (P_t(0) - pi_0) / pi_0")
fig.text(0.01, -0.06, "P_t(0) only grows with t (the chain is stochastically monotone), so a count law capped at T can dominate level 0 only if P_T(0) >= pi_0. d = 1 when t and m differ in parity (the -1/2 eigenvalue).", fontsize=8.8, color=MUTE)
fig.savefig("atlas-3d-20270101/plates/P10-f18-level0.png", dpi=220, bbox_inches="tight"); fig.savefig("atlas-3d-20270101/plates/P10-f18-level0.svg", bbox_inches="tight")
print("P10 written")
