"""Adversary, second look, tracker #226 (third part).  RESULTS case 2: "the same depth is cut into finer bands, the time
allowed is fixed, and amounts are carried toward the surface at a steady speed".  Table A (toward 2, away 1, horizon 2N)
is that case only if the spread per band is held fixed, i.e. the physical spread vanishes as the bands get finer
(a + b and a - b both grow like N).  If instead the physical spread is fixed (a - b = N: one crossing per unit time;
a + b = 2 D N^2 with D = 0.05), same depth, same time allowed (2 crossings), same surface-row ratio, what do the
owner's own measures give?  Mean-square-best table at 5 and 1 per cent (compare_states.encoding_errors, per unit
amount) and singular values above 0.1 and 0.01.  Floating point.  Run:  python -B attack_case2_scaling.py"""
import os, sys
import numpy as np
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', '..', 'VERIFICATION'))
from finite import chain, readings, trajectories, max_rate
from compare_states import encoding_errors, least
Dphys = 0.05
print("fixed physical spread D = 0.05 (a - b = N, a + b = 2 D N^2), horizon 2:")
for N in (16, 32, 64, 128):
    a = (2 * Dphys * N * N + N) / 2.0
    b = (2 * Dphys * N * N - N) / 2.0
    W = chain(N, a, b, a, b, a / 2, a / 2)
    T = 2.0
    steps = int(max(200, 4 * max_rate(W) * T))
    Y = trajectories(W, readings(N), T, steps)
    errs, s, _ = encoding_errors(Y)
    print(f"  N={N:4d} exact {2*N+1:4d}: (a+b)/(a-b) = {(a+b)/(a-b):5.1f}; mean-square-best table 5%: {least(errs, 0.05)}, 1%: {least(errs, 0.01)}; "
          f"singular values above 0.1: {int(np.sum(s > 0.1))}, above 0.01: {int(np.sum(s > 0.01))}", flush=True)
