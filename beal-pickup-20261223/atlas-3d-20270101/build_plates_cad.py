"""Plates (matplotlib) and CAD meshes (trimesh) from atlas-data.json."""
import json, math, os, itertools
import numpy as np
import matplotlib; matplotlib.use("Agg")
import matplotlib.pyplot as plt
import trimesh
from fractions import Fraction as Fr
D = json.load(open("atlas-data.json")); os.makedirs("plates", exist_ok=True); os.makedirs("cad", exist_ok=True)
plt.rcParams.update({"font.family": "DejaVu Sans", "font.size": 10.5, "axes.spines.top": False, "axes.spines.right": False})
INK, MUTE, GOLD, BLUE, RED, GREEN, GREY = "#1d2330", "#5a6475", "#d9a621", "#2d6cdf", "#c0392b", "#1e8a4c", "#aab2c0"
def save(fig, name):
    fig.savefig(f"plates/{name}.png", dpi=220, bbox_inches="tight"); fig.savefig(f"plates/{name}.svg", bbox_inches="tight"); plt.close(fig)
# P1 record cost
C = D["costs"]; keys = ["E36", "E67", "E96", "E99", "E100", "U36", "U67", "U96", "U99", "U100"]
fig, ax = plt.subplots(figsize=(8.2, 4.6))
N = np.array([C[k]["N"] for k in keys]); bits = np.array([C[k]["bits"] for k in keys]); sb = np.array([math.log2(C[k]["best_signed_patterns"]) for k in keys])
xs = np.logspace(1, 4, 200); ax.plot(xs, np.log2(xs + 1), color=GREY, lw=1.2, label="log2(N + 1)")
ax.scatter(N, bits, s=60, color=INK, zorder=3, label="record needed to say which excursion (bits)")
ax.scatter(N, sb, s=60, marker="D", color=GOLD, zorder=3, label="most a fixed sign convention can carry (bits)")
OFF = {"E99": (-34, 6), "U36": (6, -12), "U67": (-34, 6), "E100": (6, -12)}
for k, n, y in zip(keys, N, bits): ax.annotate(k, (n, y), xytext=OFF.get(k, (5, 4)), textcoords="offset points", fontsize=8.5, color=MUTE)
ax.axhline(0, color=BLUE, lw=1, ls="--"); ax.text(11, 0.25, "inverse-signed undo: 0 bits (every sign restored)", color=BLUE, fontsize=8.5)
ax.set_xscale("log"); ax.set_xlabel("number of excursions N (five install + five undo turns)"); ax.set_ylabel("bits")
ax.set_title("The reversible excursion keeps no record of itself", loc="left", fontsize=12.5, color=INK)
ax.legend(frameon=False, fontsize=8.8, loc="upper left"); save(fig, "P1-record-cost")
# P2 history fibres
F = D["fibres"]; L = sorted(int(k) for k in F)
fig, ax = plt.subplots(figsize=(7.2, 4.2))
ax.plot(L, [F[str(l)]["bits needed to retrieve the word from its literal image (exact, pigeonhole)"] for l in L], "o-", color=INK, label="extra bits to retrieve the word")
ax.plot(L, [math.log2(F[str(l)]["literal classes"]) for l in L], "s--", color=GOLD, label="log2(literal classes)")
ax.set_xlabel("word length ℓ (alphabet U, V; all-one chart)"); ax.set_ylabel("bits"); ax.legend(frameon=False)
ax.set_title("No readout retrieves the actual history (ℓ − 1 bits for 2 ≤ ℓ ≤ 10)", loc="left", fontsize=12, color=INK); save(fig, "P2-history-fibres")
# P3 guard law
gs = D["guard"]["pair_stats"]
labels = {"disjoint or same actor | grades and signs agree": "disjoint slots or same actor:\ngrades and signs agree",
          "same target | actors commute | signs agree": "same target, commuting actors:\ngrades and signs agree",
          "one writes the other's actor | grades differ": "one writes the other's actor:\ngrades differ"}
vals = [gs[k] for k in labels] + [0.9]
fig, ax = plt.subplots(figsize=(8.2, 3.8))
bars = ax.barh(list(labels.values()) + ["same target, anticommuting actors:\nnever both allowed (guard)"], vals, color=[GREEN, GREEN, GREY, RED])
ax.set_xscale("log"); ax.set_xlabel("pairs of writes allowed in both orders (log scale)")
for bar, v in zip(bars, vals): ax.text(bar.get_width() * 1.15, bar.get_y() + bar.get_height() / 2, f"{int(v):,}" if v >= 1 else "0", va="center", fontsize=9)
ax.set_title("Guarded writes cannot record their own order (about 27.5 million pairs, no violation)", loc="left", fontsize=11.5, color=INK); save(fig, "P3-guard-law")
# P4 B16 order of agreement
P = D["b16"]
fig, ax = plt.subplots(figsize=(8.2, 4.2))
M = np.zeros((len(P), 8))
for r, p in enumerate(P):
    A, B = p["A"], p["B"]
    for j in range(1, 9):
        d = Fr(sum(a ** j for a in A), len(A)) - Fr(sum(x ** j for x in B), len(B))
        M[r, j - 1] = 0 if d == 0 else 1
im = ax.imshow(M, cmap=matplotlib.colors.ListedColormap([GREEN, RED]), aspect="auto", vmin=0, vmax=1)
ax.set_xticks(range(8)); ax.set_xticklabels([f"mean {j}" for j in range(1, 9)], fontsize=8.5)
ax.set_yticks(range(len(P))); ax.set_yticklabels([f"m = {p['m']}" for p in P])
ax.set_title("B16 partners (Lean-checked): power means equal (green) through 6; the first difference", loc="left", fontsize=11.2, color=INK)
save(fig, "P4-b16-agreement")
# P5 cross matrices
fig, axs = plt.subplots(4, 4, figsize=(6.2, 6.2))
for k, c in enumerate(D["cross"]):
    a = axs[k // 4][k % 4]; col = {"silent": "#e4e7ec", "phase": "#f6d77a", "mixed": "#bcd3f5"}[c["class"]]
    a.set_facecolor(col); a.set_xticks([]); a.set_yticks([])
    for (r, cc), v in zip([(0, 0), (0, 1), (1, 0), (1, 1)], c["M"]): a.text(0.3 + 0.4 * cc, 0.7 - 0.4 * r, str(v), ha="center", va="center", fontsize=13, transform=a.transAxes)
fig.suptitle("Order of two contacts: silent (grey), one retained sign (gold), read by ordinary readouts (blue)", fontsize=10.5, x=0.02, ha="left")
save(fig, "P5-cross-matrices")
# P6 excursion anatomy (E96)
run = D["runs"]["E96"]; S = set(D["square"]["S"]); Hs = set(D["square"]["H"])
cls = np.array([[2 if g in Hs else 1 if g in S else 0 for g in st["grades"]] for st in run["steps"]])
fig, ax = plt.subplots(figsize=(8.2, 3.6))
ax.imshow(cls.T, cmap=matplotlib.colors.ListedColormap(["#eef1f6", BLUE, GOLD]), aspect="auto", vmin=0, vmax=2)
for t, st in enumerate(run["steps"]):
    for k, g in enumerate(st["grades"]):
        ax.text(t, k, str(g), ha="center", va="center", fontsize=7, color=INK)
        if st["signA"][k] == 1: ax.add_patch(plt.Rectangle((t - 0.5, k - 0.5), 1, 1, fill=False, ec=RED, lw=1.6))
ax.set_xticks(range(11)); ax.set_xticklabels([str(t) for t in range(11)]); ax.set_yticks(range(9)); ax.set_yticklabels([f"slot {k}" for k in range(9)])
ax.set_xlabel("turn (0 = start, 5 = hold point, 10 = back)")
ax.set_title("Excursion E, h = 96: grades per slot (gold: axis H, blue: edge S); red box: sign negated under a uniform turn", loc="left", fontsize=10.3, color=INK)
save(fig, "P6-excursion-anatomy")
# P7 source price through the excursion (E5, E6)
import os as _os
JP = json.load(open(_os.path.join(_os.path.dirname(_os.path.abspath(__file__)), "..", "joint-excursion-20270101", "joint_price.json")))
fig, (a1, a2) = plt.subplots(1, 2, figsize=(10.5, 4.2), gridspec_kw={"width_ratios": [1, 1.6]})
a1.bar(["refused by the guard\n(one linear read)", "pass every guard\n(3-dim subspace)"], [8, 7], color=[GREEN, RED])
a1.set_ylabel("substituted sources h + z (of 15)"); a1.set_title("E5: what the excursion's guard catches", loc="left", fontsize=10.5, color=INK)
for x, v in enumerate([8, 7]): a1.text(x, v + 0.2, str(v), ha="center")
kk = list(JP); bound = [JP[k]["information bound, source + history (bits)"] for k in kk]
rec = [C[k]["bits"] for k in kk]
a2.bar(range(len(kk)), [1] * len(kk), color=GREEN, label="1 read supplied by the guard")
a2.bar(range(len(kk)), [3] * len(kk), bottom=[1] * len(kk), color=BLUE, label="3 paid trusted reads")
a2.bar(range(len(kk)), rec, bottom=[4] * len(kk), color=GOLD, label="record bits (which excursion)")
a2.plot(range(len(kk)), bound, "k_", markersize=22, mew=2, label="information bound log2(16(N+1))")
a2.set_xticks(range(len(kk))); a2.set_xticklabels(kk, rotation=45, fontsize=8.5); a2.set_ylabel("bits")
a2.set_title("E6: the joint price is additive and sharp (up to rounding)", loc="left", fontsize=10.5, color=INK); a2.legend(frameon=False, fontsize=8, loc="upper left")
save(fig, "P7-source-price")
# P8 symmetric short lists: class laws over residues mod 30 (section 45)
TRIP = list(itertools.combinations_with_replacement(range(30), 3))
fig, axs = plt.subplots(1, 3, figsize=(15, 4.6), gridspec_kw={"width_ratios": [1.25, 1, 1]}); fig.subplots_adjust(wspace=0.32)
ms = ["26", "33", "34", "39", "71"]; cats = [("pass all three laws", GOLD, lambda k: k == 0), ("fail the cube-root law", INK, lambda k: k & 2),
        ("fail only parity", BLUE, lambda k: k == 1), ("fail the fifth-root law, not the cube root", RED, lambda k: (k & 4) and not k & 2)]
bottom = np.zeros(len(ms))
for name, col, f in cats:
    v = np.array([sum(1 for c in D["sym"][m] if f(int(c))) for m in ms]); axs[0].bar(ms, v, bottom=bottom, color=col, label=name); bottom += v
axs[0].set_ylabel("residue triples (a1 ≤ a2 ≤ a3) mod 30"); axs[0].set_xlabel("length m")
axs[0].set_title("Symmetric short lists: which class laws hold", loc="left", fontsize=10.5, color=INK); axs[0].legend(frameon=False, fontsize=8, loc="upper center", bbox_to_anchor=(0.5, -0.17), ncol=2)
for ax, m in ((axs[1], "33"), (axs[2], "34")):
    G2 = np.full((30, 30), np.nan)
    for (a1, a2, a3), c in zip(TRIP, D["sym"][m]):
        if a1 == 0: G2[a3, a2] = 0 if c == "0" else (3 if int(c) & 2 else 1 if c == "1" else 2)
    from matplotlib.colors import ListedColormap
    ax.imshow(G2, origin="lower", cmap=ListedColormap([GOLD, BLUE, RED, "#e6e9ef"]), vmin=-0.5, vmax=3.5)
    ax.set_xlabel("a2"); ax.set_ylabel("a3"); ax.set_title(f"m = {m}, slice a1 = 0\ngold: passes · blue: parity fails · grey: cube root fails", loc="left", fontsize=9.5, color=INK)
fig.text(0.01, -0.24, "At 26 and 33 the cube-root law leaves symmetric lists only in one class mod 3; B is then forced into the same class, the pair reduces by 3, and descent ends at the trivial pair: no symmetric partner. Controls 39 and 71 pass.", fontsize=9, color=MUTE)
save(fig, "P8-symmetric-class-laws")
# P9 cancellation order against forced 3-adic depth (section 46)
CD = json.load(open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "b16_cancellation_depth.json")))
Js = sorted(int(k) for k in CD); g = [CD[str(J)]["forced v3(N)"] for J in Js]; ph = [CD[str(J)]["phase readout alone"] for J in Js]
fig, ax = plt.subplots(figsize=(8.6, 4.2))
ax.step(Js, g, where="mid", color=GOLD, lw=2.6, label="all power sums up to order J (exact, residue level)")
ax.step(Js, ph, where="mid", color=BLUE, lw=2, ls="--", label="phase readout at a cube root of 1 alone: ceil(J/2)")
first = True
for J, a, b in zip(Js, g, ph):
    if a > b:
        ax.add_patch(plt.Rectangle((J - 0.5, b), 1, a - b, color=RED, alpha=0.18, label="what the phase readout loses" if first else None)); first = False
ax.scatter([6], [4], s=120, facecolor="none", edgecolor=RED, lw=1.6, zorder=5); ax.annotate("J = 6 (B16 at p = 7): 81 | N, Lean-checked", (6, 4), xytext=(-150, 22), textcoords="offset points", fontsize=8.5, color=INK, arrowprops=dict(arrowstyle="-", color=MUTE))
ax.set_xlabel("cancellation order J (equal power means up to order J)"); ax.set_ylabel("forced 3-adic valuation of N")
ax.set_title("A in one class mod 3, B's other entries in one other class: how divisible their number N must be", loc="left", fontsize=10, color=INK)
ax.legend(frameon=False, fontsize=8.5, loc="upper left"); ax.set_xticks(Js); ax.set_yticks(range(0, max(g) + 2)); ax.set_ylim(0, max(g) + 1.5)
save(fig, "P9-cancellation-depth")
# ---------- CAD meshes
def sphere(c, r, col):
    m = trimesh.creation.icosphere(subdivisions=3, radius=r); m.apply_translation(c); m.visual.vertex_colors = col; return m
def rod(p, q, r, col):
    p, q = np.asarray(p, float), np.asarray(q, float)
    m = trimesh.creation.cylinder(radius=r, segment=[p, q], sections=24); m.visual.vertex_colors = col; return m
def export(parts, name):
    mesh = trimesh.util.concatenate(parts); mesh.export(f"cad/{name}.glb"); mesh.export(f"cad/{name}.stl"); return mesh
gold, blue, grey, red, green, white, ink = [217, 166, 33, 255], [45, 108, 223, 255], [170, 178, 192, 255], [192, 57, 43, 255], [30, 138, 76, 255], [240, 240, 240, 255], [29, 35, 48, 255]
# K5 / 4-simplex: orthonormal basis of the hyperplane sum = 0 in R^5, then a fixed 3D view
E5 = np.eye(5) - 0.2; Q, _ = np.linalg.qr(E5[:, :4]); coords4 = E5 @ Q
R = np.linalg.qr(np.array([[1, .3, .2, .1], [.2, 1, .4, .3], [.1, .2, 1, .5], [.3, .1, .2, 1]]))[0]
V3 = (coords4 @ R)[:, :3] * 3.0
parts = [sphere(V3[i], 0.28, gold) for i in range(5)]
for i, j in itertools.combinations(range(5), 2):
    parts.append(rod(V3[i], V3[j], 0.06, blue)); parts.append(sphere((V3[i] + V3[j]) / 2, 0.12, blue))
export(parts, "selected-square-K5")
# tesseract of cross matrices
verts = np.array(list(itertools.product((0, 1), repeat=4)), float) - 0.5
R4 = np.linalg.qr(np.array([[1, .5, .2, .7], [.3, 1, .6, .1], [.4, .2, 1, .5], [.6, .3, .2, 1]]))[0]
V4 = verts @ R4; P3 = V4[:, :3] / (2.2 - V4[:, 3:4]) * 4.0
parts = [sphere(P3[k], 0.16, {"silent": grey, "phase": gold, "mixed": blue}[D["cross"][k]["class"]]) for k in range(16)]
for a, c in itertools.combinations(range(16), 2):
    if np.sum(np.abs(verts[a] - verts[c])) == 1: parts.append(rod(P3[a], P3[c], 0.025, grey))
export(parts, "cross-matrix-tesseract")
# moment curve with the m = 47 partner
p47 = next(p for p in P if p["m"] == 47)
curve = [np.array([t, t * t, t ** 3]) * 3 for t in np.linspace(-1.05, 1.05, 90)]
parts = [rod(curve[k], curve[k + 1], 0.02, grey) for k in range(len(curve) - 1)]
from collections import Counter
for t, n in Counter(p47["tA"]).items(): parts.append(sphere(np.array([t, t * t, t ** 3]) * 3, 0.09 + 0.03 * n, gold))
for t, n in Counter(p47["tB"]).items(): parts.append(sphere(np.array([t, t * t, t ** 3]) * 3, 0.05 + 0.015 * n, blue))
parts.append(sphere(np.array(p47["centroid"][:3]) * 3, 0.14, white))
export(parts, "b16-moment-curve-m47")
# bank graph at the hold point (E96)
st = run["steps"][5]; ang = np.linspace(0, 2 * np.pi, 10)[:9]
pos = np.c_[3 * np.cos(ang), 3 * np.sin(ang), 0.6 * np.sin(3 * ang)]
parts = [sphere(pos[k], 0.25, gold if st["grades"][k] in Hs else blue if st["grades"][k] in S else grey) for k in range(9)]
for a, c in itertools.combinations(range(9), 2):
    if st["adj"][a][c]: parts.append(rod(pos[a], pos[c], 0.03, ink))
export(parts, "bank-graph-E96-hold")
# section 45: passing residue triples at m = 33 as voxels, inside the tetrahedron a1 <= a2 <= a3
parts = []
for (a1, a2, a3), c in zip(TRIP, D["sym"]["33"]):
    if c == "0":
        bx = trimesh.creation.box(extents=[0.8, 0.8, 0.8]); bx.apply_translation([a1, a3, a2]); bx.visual.vertex_colors = gold; parts.append(bx)
T = [np.array(v, float) for v in ([0, 0, 0], [0, 29, 0], [0, 29, 29], [29, 29, 29])]
for i, j in itertools.combinations(range(4), 2): parts.append(rod(T[i], T[j], 0.12, grey))
export(parts, "b16-symmetric-m33-voxels")
# E5: the silent shifts as a tesseract (green: refused by the guard; red: the blind 3-dim subspace)
pts = D["shift"]["points"]; verts = np.array([p["c"] for p in pts], float) - 0.5
V4 = verts @ R4; P3 = V4[:, :3] / (2.2 - V4[:, 3:4]) * 4.0
parts = [sphere(P3[k], 0.12 if pts[k]["kind"] == "zero" else 0.18, {"zero": grey, "refused": green, "blind": red}[pts[k]["kind"]]) for k in range(16)]
for a, c in itertools.combinations(range(16), 2):
    if np.sum(np.abs(verts[a] - verts[c])) == 1:
        same = pts[a]["c"][3] == pts[c]["c"][3]; parts.append(rod(P3[a], P3[c], 0.03 if same else 0.015, (green if pts[a]["c"][3] else red) if same else grey))
export(parts, "source-shift-tesseract")
print("plates:", sorted(os.listdir("plates"))); print("cad:", sorted(os.listdir("cad")))
