"""Adversary, second look, tracker #226 (third part).  The worst-case fits (worst_case_table.py, fitted_state.py),
rerun at N = 16 and 32 with the owner's procedure, then judged more strictly:

  forecast table: the readings E found by the owner's alternating fit; the rule at each judging time is the owner's
    (a least-largest-error fit at that time); judged on grids of 16 (owner) and 64 points per 1/R.  Between grid
    points a rule must still exist: here the rule at an intermediate time is the linear interpolation of the rules at
    the two neighbouring points of the 16-per-1/R grid, and the error is measured on the 64-per-1/R grid.
  fitted state: the owner's fit (law fixed, encoding and reading fitted on 1 point per 1/R), judged on 4 (owner), 16
    and 64 points per 1/R.

Floating point.  Run:  python -B attack_fits.py   (a few minutes)
"""
import os
import sys

import numpy as np

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, '..', '..', '..', 'VERIFICATION'))
from finite import chain, readings, max_rate, trajectories, observability_matrix  # noqa: E402
import worst_case_table as wct  # noqa: E402
import fitted_state as fs  # noqa: E402


def table_readings(N, r, eps):
    W, T = wct.law('A', N)
    fit_rows, Y4, judge_rows = wct.tables('A', N)
    _, Vt = wct.mean_square_best(Y4, eps)
    E = Vt[:r].copy()
    history = []
    for it in range(60):
        U = np.stack([wct.least_largest_error(E.T, row)[0] for row in fit_rows])
        fits = [wct.least_largest_error(U, fit_rows[:, x]) for x in range(fit_rows.shape[1])]
        E = np.stack([f[0] for f in fits], axis=1)
        history.append(max(f[1] for f in fits))
        if history[-1] <= 0.8 * eps or (it >= 10 and history[-10] - history[-1] < 2e-4):
            break
    return W, T, E


def judge_table(N, r, eps):
    W, T, E = table_readings(N, r, eps)
    R = max_rate(W)
    steps = int(max(50, R * T))
    Y64 = trajectories(W, readings(N), T, 64 * steps)                       # 64 per 1/R
    Y16 = Y64[::4]
    rules = np.stack([[wct.least_largest_error(E.T, Y16[i, k])[0] for k in range(2)] for i in range(Y16.shape[0])])  # times x 2 x r
    err16 = float(np.max(np.abs(np.einsum('ikr,rx->ikx', rules, E) - Y16)))
    worst = 0.0
    for i in range(Y64.shape[0]):
        a, s = divmod(i, 4)
        if a >= rules.shape[0] - 1:
            rule = rules[-1]
        else:
            rule = (1 - s / 4) * rules[a] + (s / 4) * rules[a + 1]
        worst = max(worst, float(np.max(np.abs(rule @ E - Y64[i]))))
    return err16, worst


def judge_state(N, eps, r):
    W = chain(N, 2.0, 1.0, 2.0, 1.0, 1.0, 1.0)
    T = 2.0 * N
    s1 = int(max_rate(W) * T)
    Y4 = trajectories(W, readings(N), T, 4 * s1)
    Y1 = Y4[::4]
    cfull = readings(N)
    Vt = np.linalg.svd(observability_matrix(Y4, 1.0), full_matrices=False)[2]
    V = Vt[:r].T
    Ar = V.T @ W @ V
    Phi1 = fs.flows(Ar, T, s1)
    c, E = cfull @ V, V.T.copy()
    history = []
    for it in range(30):
        M = np.concatenate([np.einsum('r,irs->is', c[k], Phi1) for k in range(2)], axis=0)
        E = np.stack([fs.least_largest_error(M, np.concatenate([Y1[:, 0, x], Y1[:, 1, x]]))[0] for x in range(2 * N + 1)], axis=1)
        Z = np.einsum('irs,sx->ixr', Phi1, E).reshape(-1, r)
        fits = [fs.least_largest_error(Z, Y1[:, k, :].reshape(-1)) for k in range(2)]
        c = np.stack([f[0] for f in fits])
        history.append(max(f[1] for f in fits))
        if history[-1] <= 0.85 * eps or (it >= 6 and history[-6] - history[-1] < 3e-4):
            break
    out = []
    for per in (4, 16, 64):
        Y = trajectories(W, readings(N), T, per * s1)
        out.append(fs.worst(Y, fs.flows(Ar, T, per * s1), c, E))
    # a long run: the same state on 4 crossing times (its accuracy is claimed only on 2)
    return out, float(np.max(np.linalg.eigvals(Ar).real))


if __name__ == '__main__':
    for N, r5, r1 in ((16, 6, 10), (32, 7, 13)):
        for eps, r in ((0.05, r5), (0.01, r1)):
            e16, e64 = judge_table(N, r, eps)
            print(f"table N={N} eps={eps} r={r}: worst error on 16 per 1/R (owner's judge) {e16:.4f}; with interpolated rules "
                  f"on 64 per 1/R {e64:.4f}  [{'within eps' if e64 <= eps else 'ABOVE eps'}]", flush=True)
    for N, r5, r1 in ((16, 9, 12), (32, 12, 17)):
        for eps, r in ((0.05, r5), (0.01, r1)):
            errs, re = judge_state(N, eps, r)
            print(f"fitted state N={N} eps={eps} r={r}: worst error on 4, 16, 64 per 1/R: "
                  + ", ".join(f"{e:.4f}" for e in errs) + f"  [{'within eps' if max(errs) <= eps else 'ABOVE eps'}]; "
                  f"largest real part {re:+.1e}", flush=True)
