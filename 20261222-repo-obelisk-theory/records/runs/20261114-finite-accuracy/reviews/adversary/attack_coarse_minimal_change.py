"""Adversary, tracker #226 (third part).  The owner's coarser board (compare_states.py, coarser_least) with ONE change:
the link totals per level are a' = (v/g + (a+b)/g^2)/2 and b' = ((a+b)/g^2 - v/g)/2 (drift and spread per unit time
both those of the true law), instead of a/g and b/g (right drift, g times the spread).  Same g values plus a few,
same encoding (depth m -> level sign(m) ceil(|m|/g)), surface row unchanged, same judgement (worst error per unit
amount over every depth and every sampled time of two crossing times).  Floating point.
Run:  python -B attack_coarse_minimal_change.py"""
import math, os, sys
import numpy as np
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', 'VERIFICATION'))
from finite import chain, readings, trajectories, model_trajectories, max_rate

a, b, so, si = 2.0, 1.0, 1.0, 1.0
v = a - b
for N in (32, 64, 128, 256):
    W = chain(N, a, b, a, b, so, si)
    T = 2.0 * N / v
    steps = int(max(200, 4 * max_rate(W) * T))
    Y = trajectories(W, readings(N), T, steps)
    rows = []
    best = {'owner': 2 * N + 1, 'calibrated': 2 * N + 1}
    for g in (1.02, 1.05, 1.1, 1.2, 1.35, 1.5, 2.0, 2.5, 2.9):
        Lv = int(math.ceil(N / g))
        enc = np.zeros((2 * Lv + 1, 2 * N + 1))
        for m in range(-N, N + 1):
            enc[int(np.sign(m) * math.ceil(abs(m) / g)) + Lv, m + N] = 1.0
        for name, (ap, bp) in (('owner', (a / g, b / g)), ('calibrated', ((v / g + (a + b) / g ** 2) / 2, ((a + b) / g ** 2 - v / g) / 2))):
            if bp < 0:
                continue
            Wc = chain(Lv, ap, bp, ap, bp, so, si)
            err = float(np.max(np.abs(Y - model_trajectories(Wc, readings(Lv), enc, T, steps))))
            if err <= 0.05:
                best[name] = min(best[name], 2 * Lv + 1)
            if name == 'calibrated':
                rows.append(f"g={g}: {2*Lv+1} numbers, error {err:.3f}")
    print(f"N={N} (exact {2*N+1}): owner's family at 5%: {best['owner']}; the same family with calibrated totals at 5%: "
          f"{best['calibrated']} ({100*best['calibrated']/(2*N+1):.0f} per cent)")
    print("    calibrated, every g: " + "; ".join(rows))
