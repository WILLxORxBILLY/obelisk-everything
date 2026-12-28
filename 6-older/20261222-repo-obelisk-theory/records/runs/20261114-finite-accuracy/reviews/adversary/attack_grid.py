"""Adversary, tracker #226 (third part).  compare_states.py samples time at max(200, 4 R T) points, i.e. 4 points per
1/R; README says 12 to 20.  Does the least r of table A (mean-square-best encoding, worst error per unit amount) change
when the worst error is taken on a grid four and sixteen times finer?  Floating point.  Run: python -B attack_grid.py"""
import os, sys
import numpy as np
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', 'VERIFICATION'))
from finite import chain, readings, trajectories, observability_matrix, max_rate

def least_r(Y, eps):
    A = observability_matrix(Y, 1.0)
    _, s, Vt = np.linalg.svd(A, full_matrices=False)
    C = Y @ Vt.T
    R = Y.copy()
    for r in range(1, Vt.shape[0] + 1):
        R -= C[:, :, r - 1:r] * Vt[r - 1][None, None, :]
        if float(np.max(np.abs(R))) <= eps:
            return r, Vt
    return None, Vt

def worst_on(Y, Vt, r):
    V = Vt[:r]
    return float(np.max(np.abs(Y - (Y @ V.T) @ V)))

for N in (16, 32, 64):
    W = chain(N, 2.0, 1.0, 2.0, 1.0, 1.0, 1.0)
    T = 2.0 * N
    base = int(max(200, 4 * max_rate(W) * T))
    Y0 = trajectories(W, readings(N), T, base)
    out = []
    for eps in (0.05, 0.01):
        r0, Vt0 = least_r(Y0, eps)
        Yf = trajectories(W, readings(N), T, base * 16)
        # the same encoding (directions from the owner's grid), judged on the fine grid
        w = worst_on(Yf, Vt0, r0)
        r16, _ = least_r(Yf, eps)
        out.append(f"eps {eps}: owner's grid r={r0}; that encoding's worst error on a 16x finer grid {w:.4f}; least r on the fine grid {r16}")
    print(f"N={N} (grid {base} points, {base/(max_rate(W)*T):.1f} per 1/R): " + " | ".join(out))
