"""Adversary, tracker #226 (third part).  F3 (d) says order "fails for a law whose paired move toward the surface
row is much faster than its single move" and "holds for the paired law of F4 (d)" (toward 1, two toward 1, away 1).
Here: the paired rate c is raised a little above the single rate (1.0); does the inside's amount from a unit amount
at depth -2 fall below that from depth -1 (a violation of F3 (a))?  Floating point.
Run:  python -B attack_order_edge.py"""
import os, sys
import numpy as np
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', 'VERIFICATION'))
from finite import chain, readings, trajectories
N = 20
for c in (1.0, 1.05, 1.2, 1.5, 2.0):
    W = chain(N, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, c, c)
    Y = trajectories(W, readings(N), 2.0, 400)
    viol_in = float(np.max(np.diff(Y[:, 1, :], axis=1)))      # inside's amount must not increase with x
    viol_out = float(np.max(-np.diff(Y[:, 0, :], axis=1)))    # outside's must not decrease
    print(f"paired rate {c:4.2f} (single 1): largest violation of F3 (a) on [0, 2]: inside {viol_in:.2e}, outside {viol_out:.2e}"
          f"  -> {'order kept' if max(viol_in, viol_out) <= 1e-12 else 'ORDER LOST'}")
