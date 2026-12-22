"""Statement F4 (computed): two families of states without oscillation, found by the reviewer.

tracker #226 (third part).  Agent-written 2026-11-14.  Floating point; a computation, not a proof.  Candidate
mathematics about the records' encoding; adopts nothing.

The first version of the tables tried one family of coarser boards (g depths merged, the totals divided by g) and
reported that a coarser board needs nearly all the numbers of the exact state.  That was a statement about that
family only; the reviewer showed it (reviews/adversary.md, finding 1; reviews/adversary/attack_nonoscillating.py).
The two families here are the reviewer's, rebuilt in this folder so that the numbers can be rerun with the tables:

  calibrated coarser board   a law of links the same all along the surface on fewer bands: the first K depths of each
                             side keep the true totals; beyond them g depths are merged into one level, with totals
                             chosen so that both the drift and the spread per unit time match
                             (a' - b' = (a - b)/g,  a' + b' = (a + b)/g^2).  A unit amount at a deep depth is split
                             between the two neighbouring levels, so amounts are encoded as amounts.  Its chain moves
                             one level at a time: a Markov state, reversible, with real rates.
  weighted projection        the law of the readings projected on the first r mean-square directions, orthogonally
                             for the inner product (sum of e f / pattern at rest) in which the chain is symmetric: a
                             state with real rates that is not a law of amounts.  Run for N <= 32 only (the weights
                             span 2^N).

Law: toward the surface row 2, away 1, surface row 1 and 1 (table A); horizon two crossing times; accuracy per unit
amount on the time grid of compare_states.py.  The search over (K, g) is a grid; the numbers are the least found.

Run:  python -B states_without_oscillation.py          (N = 16, 32, 64, 128; a few minutes; writes states_without_oscillation.txt)
      python -B states_without_oscillation.py full     (adds N = 256 at 5 per cent; about twenty minutes more)
"""
import math
import sys
import time

import numpy as np

from finite import chain, readings, max_rate, trajectories, model_trajectories, observability_matrix

A_, B_, SO, SI = 2.0, 1.0, 1.0, 1.0
V_ = A_ - B_
OUT = []


def say(line=""):
    print(line, flush=True)
    OUT.append(line)


def coarse_chain(N, K, g):
    """Levels 1..K are the true depths; beyond them each level stands for g depths.  Returns (chain, levels per
    side, encoding matrix), or None if the calibrated away-rate would be negative."""
    Lt = K + int(math.ceil((N - K) / g))
    ap = 0.5 * (V_ / g + (A_ + B_) / g ** 2)
    bp = 0.5 * ((A_ + B_) / g ** 2 - V_ / g)
    if bp < 0:
        return None
    toward = {l: (A_ if l <= K else ap) for l in range(1, Lt + 1)}
    away = {l: (B_ if l <= K else bp) for l in range(1, Lt + 1)}
    W = chain(Lt, toward, away, toward, away, SO, SI)
    enc = np.zeros((2 * Lt + 1, 2 * N + 1))
    for m in range(-N, N + 1):
        am, s = abs(m), (1 if m > 0 else -1)
        if am <= K:
            enc[m + Lt, m + N] = 1.0
        else:
            p = K + (am - K) / g
            lo = int(math.floor(p))
            hi = min(lo + 1, Lt)
            f = 0.0 if lo == hi else p - lo
            enc[s * lo + Lt, m + N] += 1 - f
            enc[s * hi + Lt, m + N] += f
    return W, Lt, enc


def least_calibrated(N, Y, T, steps, eps):
    best = (2 * N + 1, None)
    for K in (2, 4, 6, 8, 12, 16, 20, 24, 32):
        if K >= N:
            continue
        for g10 in range(29, 10, -1):                           # g = 2.9, 2.8, .., 1.1: the coarsest first; stop at the first success for this K
            g = g10 / 10.0
            out = coarse_chain(N, K, g)
            if out is None:
                continue
            W, Lt, enc = out
            if 2 * Lt + 1 >= best[0]:
                break
            err = float(np.max(np.abs(Y - model_trajectories(W, readings(Lt), enc, T, steps))))
            if err <= eps:
                best = (2 * Lt + 1, (K, g, round(err, 4)))
                break
    return best


def least_weighted_projection(W, c, Y, T, steps, eps):
    w, Vv = np.linalg.eig(W)
    pi = np.real(Vv[:, np.argmin(np.abs(w))])
    pi = pi / pi.sum()
    Vt = np.linalg.svd(observability_matrix(Y, 1.0), full_matrices=False)[2]
    Pinv = np.diag(1.0 / pi)
    for r in range(1, W.shape[0] + 1):
        U = Vt[:r].T
        enc = np.linalg.solve(U.T @ Pinv @ U, U.T @ Pinv)
        A = enc @ W @ U
        err = float(np.max(np.abs(Y - model_trajectories(A, c @ U, enc, T, steps))))
        if err <= eps:
            return r, float(np.max(np.abs(np.linalg.eigvals(A).imag))), err
    return None, None, None


def main():
    full = len(sys.argv) > 1 and sys.argv[1] == 'full'
    say("States without oscillation (floating point).  Law of table A (toward 2, away 1), two crossing times, accuracy per unit amount.")
    say("'exact' is the least exact state, 2N + 1 numbers.  The calibrated coarser board is given with (K, g, its error).")
    say()
    say("      N   exact | calibrated coarser board 5%          | 1%                                 | weighted projection 5% (largest imaginary part of its rates, error)")
    for N in (16, 32, 64, 128, 256) if full else (16, 32, 64, 128):
        W = chain(N, A_, B_, A_, B_, SO, SI)
        c = readings(N)
        T = 2.0 * N / V_
        steps = int(max(200, 4 * max_rate(W) * T))
        Y = trajectories(W, c, T, steps)
        t0 = time.time()
        b5 = least_calibrated(N, Y, T, steps, 0.05)
        b1 = least_calibrated(N, Y, T, steps, 0.01) if N <= 128 else (None, None)
        if N <= 32:
            r, im, err = least_weighted_projection(W, c, Y, T, steps, 0.05)
            proj = f"{r} ({im:.0e}, {err:.3f})"
        else:
            proj = "not run"
        say(f"   {N:4d} {2 * N + 1:5d} | {b5[0]:4d} {str(b5[1]):26s} ({100 * b5[0] / (2 * N + 1):.0f}%) | "
            + (f"{b1[0]:4d} {str(b1[1]):26s} ({100 * b1[0] / (2 * N + 1):.0f}%)" if b1[0] else "   -" + " " * 33) + f" | {proj}")
        print(f"      [N={N}: {time.time() - t0:.0f}s]", flush=True)
    open('states_without_oscillation.txt', 'w').write("\n".join(OUT) + "\n")


if __name__ == '__main__':
    main()
