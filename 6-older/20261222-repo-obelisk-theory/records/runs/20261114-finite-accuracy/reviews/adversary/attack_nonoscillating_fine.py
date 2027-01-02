"""Adversary, tracker #226 (third part).  A finer search of the calibrated coarser boards of
attack_nonoscillating.py (same family, same judgement), at N = 64, 128, 256.  Floating point.
Run:  python -B attack_nonoscillating_fine.py"""
import sys
import numpy as np
from attack_nonoscillating import chain, readings, trajectories, model_trajectories, coarse_chain, grid, A_, B_, SO, SI, V_

for N in (64, 128, 256):
    W = chain(N, A_, B_, A_, B_, SO, SI)
    T = 2.0 * N / V_
    steps = grid(W, T)
    Y = trajectories(W, readings(N), T, steps)
    best = (2 * N + 1, None)
    for K in (4, 6, 8, 10, 12, 16, 20, 24):
        for g in np.arange(1.8, 3.0, 0.1):
            out = coarse_chain(N, K, float(g))
            if out is None:
                continue
            Wc, Lt, enc = out
            if 2 * Lt + 1 >= best[0]:
                continue
            err = float(np.max(np.abs(Y - model_trajectories(Wc, readings(Lt), enc, T, steps))))
            if err <= 0.05:
                best = (2 * Lt + 1, (K, round(float(g), 2), round(err, 4)))
    print(f"N={N}: exact {2*N+1}; owner's coarser board at 5%: {dict([(64,123),(128,245),(256,489)])[N]}; "
          f"calibrated coarser board at 5%: {best[0]} numbers ({100*best[0]/(2*N+1):.0f} per cent of exact), (K, g, error) = {best[1]}")
