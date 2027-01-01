# Figure for Theorem H and Proposition D'. Values computed with paper 03's Theorem 1 (restated as ratio_U).
# (Importing ureduce runs its own check first.)
import numpy as np
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
from scipy.linalg import sqrtm
from ureduce import ratio_U
rng = np.random.default_rng(99)
BLUE, ORANGE, INK, INK2, GRID = '#257de0', '#f47230', '#191919', '#666666', '#e6e6e6'
plt.rcParams.update({'font.size': 9, 'text.color': INK, 'axes.labelcolor': INK, 'axes.edgecolor': INK2,
                     'xtick.color': INK2, 'ytick.color': INK2, 'svg.fonttype': 'none'})
def antis(n, s):
    A = rng.normal(size=(n, n)); A = A - A.T; return A / np.linalg.norm(A, 2) * s
def stratum_X0(mA, mB):
    a, b = 2 * mA, 2 * mB
    U1, _ = np.linalg.qr(rng.normal(size=(a, a))); U2, _ = np.linalg.qr(rng.normal(size=(b, b)))
    k = min(a, b); sv = np.where(rng.uniform(size=k) < 0.5, 1 - rng.uniform(0, 0.3, k) ** 2, rng.uniform(0, 1, k))
    S = np.zeros((a, b)); S[range(k), range(k)] = sv; C = U1 @ S @ U2.T
    D = np.real(sqrtm(np.eye(b) - C.T @ C)); W = D @ antis(b, rng.uniform(0, 1)) @ D; W = (W - W.T) / 2
    return np.block([[np.zeros((a, a)), C], [-C.T, W]])
pts = []
for (mA, mB) in ((1, 1), (2, 2), (3, 2), (2, 3)):
    for t in range(150):
        G = stratum_X0(mA, mB); a = 2 * mA; Y = G[:a, a:]; W = G[a:, a:]; P = Y.T @ Y
        d = np.linalg.norm(P - P @ P) + np.linalg.norm(W @ P); g = -0.5 * np.log(ratio_U(G, mA, mB)[0])
        pts.append((d, g))
pts = np.array(pts)
fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(9.6, 4.0), dpi=100)
ax1.scatter(pts[:, 0], pts[:, 1], s=14, color=BLUE, alpha=0.55, linewidths=0, label='random states with A maximally mixed (600)')
fr = np.array([(0.05, 0.0011), (0.10, 0.0042), (0.20, 0.0146)])
ax1.plot(fr[:, 0], fr[:, 1], '-o', color=ORANGE, lw=2, ms=7, mec='white', mew=2, label='least GM$_2$ found at distance ≥ δ (constrained search)')
xx = np.logspace(-3, 0.3, 50); ax1.plot(xx, 0.35 * xx**2, '--', color=INK2, lw=1)
ax1.text(3e-2, 1.2e-5, '0.35 δ$^2$ (reference line)', color=INK2, ha='left', va='center', fontsize=8)
ax1.set_xscale('log'); ax1.set_yscale('log'); ax1.set_xlim(1e-3, 2.2); ax1.set_ylim(1e-7, 40)
ax1.set_xlabel('distance from the zero set, δ = ‖P − P²‖ + ‖WP‖   (P = YᵀY)'); ax1.set_ylabel('GM$_2$')
ax1.set_title('Theorem H: with A maximally mixed, GM$_2$ = 0 only on the zero set', fontsize=9.5, loc='left')
ax1.text(2.0, 1.5e-7, 'δ = 0: the two-party-decomposable states\n(GM$_2$ = 0; 52 state-vector cases, |GM$_2$| ≤ 3·10$^{-15}$)', color=INK2, fontsize=8, va='bottom', ha='right')
ax1.grid(True, which='major', color=GRID, lw=0.6); ax1.set_axisbelow(True); ax1.legend(loc='upper left', frameon=False, fontsize=8)
for s in ('top', 'right'): ax1.spines[s].set_visible(False)
eps = np.logspace(-3.5, -0.3, 30); lo = np.inf
for r in range(40):
    a, b = 2 * rng.integers(1, 4), 2 * rng.integers(1, 4)
    X = antis(a, rng.uniform(0, 0.9)); W = antis(b, rng.uniform(0, 0.9)); Y0 = rng.normal(size=(a, b)); Y0 /= np.linalg.norm(Y0)
    L = np.linalg.inv(np.eye(a) - X); Rr = np.linalg.inv(np.eye(b) + W); ys = []
    for e in eps:
        Y = e * Y0; G = np.block([[X, Y], [-Y.T, W]])
        if np.linalg.norm(G, 2) >= 1: ys.append(np.nan); continue
        q = 0.5 * np.trace(Y.T @ L @ Y @ Rr); g = -0.5 * np.log(ratio_U(G, a // 2, b // 2)[0]); ys.append(g / q); lo = min(lo, q / e**2)
    ax2.plot(eps, ys, color=BLUE, lw=1.2, alpha=0.6)
ax2.axhline(1, color=INK2, lw=1, ls='--'); ax2.text(1e-3, 0.995, 'GM$_2$ = Q(Y)', color=INK2, va='top', fontsize=8)
ax2.set_xscale('log'); ax2.set_xlabel('size of the A–B correlation, ‖Y‖$_F$ (X, W fixed)'); ax2.set_ylabel('GM$_2$ / Q(Y)')
ax2.set_title("Proposition D′: GM$_2$ → Q(Y) ≥ 0 as Y → 0 (40 random rays)", fontsize=9.5, loc='left')
ax2.grid(True, which='major', color=GRID, lw=0.6); ax2.set_axisbelow(True)
for s in ('top', 'right'): ax2.spines[s].set_visible(False)
fig.text(0.01, 0.005, 'Computed with paper 03\'s Theorem 1 (restated), which agrees with state vectors to 1e-15; script checks/zeroset_fig.py. Q(Y) = ½ tr(Yᵀ(I−X)⁻¹Y(I+W)⁻¹).', fontsize=7, color=INK2)
fig.tight_layout(rect=(0, 0.03, 1, 1))
fig.savefig('../figures/gm2_zero_set.svg'); fig.savefig('../figures/gm2_zero_set.png', dpi=200)
print('figure written; %d scatter points; min GM2 = %.2e at delta = %.3f; smallest Q/|Y|^2 over rays = %.3f' % (len(pts), pts[:, 1].min(), pts[np.argmin(pts[:, 1]), 0], lo))
