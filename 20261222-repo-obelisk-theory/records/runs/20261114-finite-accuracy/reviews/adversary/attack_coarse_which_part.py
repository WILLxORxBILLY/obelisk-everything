"""Adversary, tracker #226 (third part).  Which part of the calibrated coarser board of attack_nonoscillating.py
does the work: the fine depths near the surface row, or splitting a deep amount between two levels?  Same law and
judgement; N = 128; the encoding is either the split (amounts as amounts on two neighbouring levels) or the owner's
rounding (to the level that contains the depth).  Floating point.  Run:  python -B attack_coarse_which_part.py"""
import math
import numpy as np
from attack_nonoscillating import chain, readings, trajectories, model_trajectories, coarse_chain, grid, A_, B_, SO, SI, V_

N = 128
W = chain(N, A_, B_, A_, B_, SO, SI)
T = 2.0 * N / V_
steps = grid(W, T)
Y = trajectories(W, readings(N), T, steps)
for K, g in ((0, 2.5), (16, 2.5), (16, 1.0001), (24, 2.8)):
    if K == 0:
        Kx = 1
    else:
        Kx = K
    Wc, Lt, enc = coarse_chain(N, Kx, g)
    err_split = float(np.max(np.abs(Y - model_trajectories(Wc, readings(Lt), enc, T, steps))))
    enc_r = np.zeros_like(enc)
    for m in range(-N, N + 1):
        am = abs(m); s = 1 if m > 0 else -1
        lev = am if am <= Kx else Kx + int(math.ceil((am - Kx) / g))
        lev = min(lev, Lt)
        enc_r[s * lev + Lt, m + N] = 1.0
    err_round = float(np.max(np.abs(Y - model_trajectories(Wc, readings(Lt), enc_r, T, steps))))
    print(f"K={Kx:2d} fine depths, g={g}: {2*Lt+1} numbers; worst error with the split {err_split:.3f}, with rounding {err_round:.3f}")
