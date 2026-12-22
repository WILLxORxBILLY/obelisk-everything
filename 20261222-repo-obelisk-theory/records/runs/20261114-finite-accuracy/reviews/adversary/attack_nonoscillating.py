"""Adversary, tracker #226 (third part).  Attack on F4 (a) and on the RESULTS row "state without oscillation:
95 to 100 per cent of the exact number in the computations".

Question: is "a coarser board of the same kind needs nearly all the numbers" a property of states without
oscillation, or only of the one family of coarser boards that compare_states.py tries (g depths merged, the
link totals divided by g, the surface row unchanged)?  That family has the right drift but g times too much spread
per level, so it cannot make a sharp late front for any g > 1.

Two families of states WITHOUT oscillation are tried here, judged exactly as compare_states.py judges (per unit
amount, worst over every starting depth and every sampled time of [0, 2 crossing times]):

  (A) calibrated coarser boards: a law of links the same all along the surface (depth-dependent totals allowed, as
      in I3) on fewer bands: the first K depths of each side kept with the true totals, the rest merged g at a time
      with totals chosen so that drift AND spread per unit time match (a' - b' = v/g, a' + b' = (a+b)/g^2).
      A unit amount at depth m > K is put on the two neighbouring coarse levels in proportion (amounts as amounts).
      Its chain on depths is a birth-death chain: reversible, real rates, a Markov state.
  (B) the projection on the same r directions as the owner's "encoding", but orthogonal for the inner product
      sum e f / pi in which the chain is symmetric.  F2 (c) itself lists this as a state without oscillation.

Floating point.  Run:  python -B attack_nonoscillating.py
"""
import math
import os
import sys

import numpy as np

sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', 'VERIFICATION'))
from finite import chain, readings, trajectories, model_trajectories, observability_matrix  # noqa: E402

A_, B_, SO, SI = 2.0, 1.0, 1.0, 1.0
V_ = A_ - B_


def grid(W, T):
    return int(max(200, 4 * float(np.max(-np.diag(W))) * T))


def coarse_chain(N, K, g):
    """Levels 1..K: true depths.  Levels K+1..K+Lc: g depths each.  Returns (W on -Ltot..Ltot, Ltot, encoder)."""
    Lc = int(math.ceil((N - K) / g))
    Lt = K + Lc
    ap = 0.5 * (V_ / g + (A_ + B_) / g ** 2)
    bp = 0.5 * ((A_ + B_) / g ** 2 - V_ / g)
    if bp < 0:
        return None
    toward = {}
    away = {}
    for l in range(1, Lt + 1):
        if l <= K:
            toward[l], away[l] = A_, B_
        else:
            toward[l], away[l] = ap, bp
    # the step from the last fine depth K into the first coarse level: keep the true rate b
    W = chain(Lt, toward, away, toward, away, SO, SI)
    enc = np.zeros((2 * Lt + 1, 2 * N + 1))
    for m in range(-N, N + 1):
        am = abs(m)
        s = 1 if m > 0 else -1
        if am <= K:
            enc[m + Lt, m + N] = 1.0
        else:
            p = K + (am - K) / g
            lo = int(math.floor(p))
            hi = min(lo + 1, Lt)
            f = p - lo
            if lo == hi:
                f = 0.0
            enc[s * lo + Lt, m + N] += 1 - f
            enc[s * hi + Lt, m + N] += f
    return W, Lt, enc


def best_coarse(N, Y, T, steps, eps):
    best = (2 * N + 1, None)
    for K in (2, 4, 6, 8, 12, 16):
        for g in (1.5, 2.0, 2.5, 2.8, 2.95):
            if K >= N:
                continue
            out = coarse_chain(N, K, g)
            if out is None:
                continue
            W, Lt, enc = out
            err = float(np.max(np.abs(Y - model_trajectories(W, readings(Lt), enc, T, steps))))
            if err <= eps and 2 * Lt + 1 < best[0]:
                best = (2 * Lt + 1, (K, g, round(err, 4)))
    return best


def stationary(W):
    w, Vv = np.linalg.eig(W)
    p = np.real(Vv[:, np.argmin(np.abs(w))])
    return p / p.sum()


def pi_projection_least(W, c, Y, Vt, T, steps, eps, pi):
    d = W.shape[0]
    Pinv = np.diag(1.0 / pi)
    for r in range(1, d + 1):
        U = Vt[:r].T
        G = U.T @ Pinv @ U
        Ginv_UtPinv = np.linalg.solve(G, U.T @ Pinv)
        A = Ginv_UtPinv @ W @ U
        ev = np.linalg.eigvals(A)
        Yh = model_trajectories(A, c @ U, Ginv_UtPinv, T, steps)
        err = float(np.max(np.abs(Y - Yh)))
        if err <= eps:
            return r, float(np.max(np.abs(ev.imag))), err
    return None, None, None


def main():
    print("law: toward 2, away 1, surface row 1 and 1; horizon two crossing times 2N; accuracy per unit amount")
    print("  N  exact | owner's coarser 5% (tables.txt) | calibrated coarser board 5%: numbers (K, g, error) | "
          "pi-orthogonal projection 5%: r (largest |imag| of rates, error)")
    owner = {16: 33, 32: 63, 64: 123, 128: 245}
    for N in (16, 32, 64, 128):
        W = chain(N, A_, B_, A_, B_, SO, SI)
        c = readings(N)
        T = 2.0 * N / V_
        steps = grid(W, T)
        Y = trajectories(W, c, T, steps)
        cb = best_coarse(N, Y, T, steps, 0.05)
        if N <= 32:
            A = observability_matrix(Y, 1.0)
            _, _, Vt = np.linalg.svd(A, full_matrices=False)
            pi = stationary(W)
            pr = pi_projection_least(W, c, Y, Vt, T, steps, 0.05, pi)
            ptxt = f"{pr[0]} ({pr[1]:.1e}, {pr[2]:.3f})"
        else:
            ptxt = "(not run: the weights 1/pi span 2^%d)" % N
        print(f"  {N:3d} {2 * N + 1:5d} | {owner[N]:5d} | {cb[0]:5d} {cb[1]} | {ptxt}")
    return 0


if __name__ == '__main__':
    sys.exit(main())
