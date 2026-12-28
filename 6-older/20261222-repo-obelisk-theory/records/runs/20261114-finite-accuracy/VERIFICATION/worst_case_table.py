"""Statement F4 (computed): a forecast table fitted for the worst case needs far fewer numbers than the mean-square-best one.

tracker #226 (third part).  Agent-written 2026-11-14.  Floating point; a computation, not a proof.  Candidate
mathematics about the records' encoding; adopts nothing.

A forecast table (an encoding) with r numbers is r readings of the pattern at time 0 and, for every time, a fixed
linear rule.  Its accuracy is the worst error over unit amounts and times.  `compare_states.py` takes the r best
readings in the mean-square sense with the least-squares rule.  Here the readings and the rule are fitted for the worst
case instead: starting from the mean-square-best readings, the rule (for fixed readings) and the readings (for a fixed
rule) are refitted in turn, each fit being a small linear programme (least largest error).  For the readings found,
the error reported is that of the best rule at every time of a time grid FOUR times finer than the one used for the
fit.  The least r is sought by bisection between 2 and the mean-square-best number, so it is the least r at which
this procedure succeeds: an upper bound on the least number of numbers of a forecast table, not the least.  The
bisection takes for granted that the fit succeeds at every r above the least one at which it succeeds; the sizes it
tried are printed while it runs.

Laws (the chains on depths of laws the same all along the surface, as in compare_states.py):
  A  toward the surface row 2, away 1, horizon two crossing times (2N)
  B  no net transport (1, 1), horizon N^2
  C  with paired moves (toward 1, two depths toward 1, away 1), horizon two crossing times (N)
  F  the law of A at the fixed horizon 4

Run:  python -B worst_case_table.py                      (N = 16, 32, 64; about twenty-five minutes; writes worst_case_tables.txt)
      python -B worst_case_table.py A:128 out.txt        (chosen laws and sizes, e.g. "A:128" or "A:16,32 C:16"; writes out.txt;
                                                          A:128 takes about an hour)
"""
import sys
import time

import numpy as np
from scipy.optimize import linprog

from finite import chain, readings, max_rate, trajectories, observability_matrix

OUT = []


def say(line=""):
    print(line, flush=True)
    OUT.append(line)


def least_largest_error(A, y):
    """min over u of max |y - A u|; returns (u, that largest error)."""
    m, r = A.shape
    cost = np.zeros(r + 1)
    cost[-1] = 1.0
    ones = np.ones((m, 1))
    res = linprog(cost, A_ub=np.block([[A, -ones], [-A, -ones]]), b_ub=np.concatenate([y, -y]),
                  bounds=[(None, None)] * r + [(0, None)], method='highs')
    return res.x[:r], float(res.x[-1])


def law(mode, N):
    if mode == 'A':
        return chain(N, 2.0, 1.0, 2.0, 1.0, 1.0, 1.0), 2.0 * N
    if mode == 'B':
        return chain(N, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0), float(N * N)
    if mode == 'C':
        return chain(N, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0), float(N)
    return chain(N, 2.0, 1.0, 2.0, 1.0, 1.0, 1.0), 4.0


def tables(mode, N):
    """Rows (time, side) by depths: on the fitting grid (one point per 1/R), on the grid of compare_states.py (four per
    1/R) and on the judging grid (sixteen per 1/R)."""
    W, T = law(mode, N)
    R = max_rate(W)
    steps = int(max(50, R * T))
    Y16 = trajectories(W, readings(N), T, 16 * steps)
    flat = lambda Y: Y.reshape(-1, Y.shape[2])
    return flat(Y16[::16]), Y16[::4], flat(Y16)


def mean_square_best(Y4, eps):
    """As in compare_states.py: the least r for which the first r right singular vectors, with the least-squares
    rule, have worst error <= eps on the grid of four points per 1/R; and those singular vectors."""
    Vt = np.linalg.svd(observability_matrix(Y4, 1.0), full_matrices=False)[2]
    full = Y4.reshape(-1, Y4.shape[2])
    C = full @ Vt.T
    resid = full.copy()
    for r in range(1, Vt.shape[0] + 1):
        resid -= np.outer(C[:, r - 1], Vt[r - 1])
        if float(np.max(np.abs(resid))) <= eps:
            return r, Vt
    return Vt.shape[0], Vt


def fit(fit_rows, judge_rows, Vt, r, eps, rounds=60):
    """Alternate the two fits from the mean-square-best readings; return the worst error on the judging grid."""
    E = Vt[:r].copy()                                                             # r x depths
    history = []
    for it in range(rounds):
        U = np.stack([least_largest_error(E.T, row)[0] for row in fit_rows])       # rows x r
        fits = [least_largest_error(U, fit_rows[:, x]) for x in range(fit_rows.shape[1])]
        E = np.stack([f[0] for f in fits], axis=1)
        history.append(max(f[1] for f in fits))
        if history[-1] <= 0.8 * eps or (it >= 10 and history[-10] - history[-1] < 2e-4):
            break
    return max(least_largest_error(E.T, row)[1] for row in judge_rows), len(history)


def least_r(mode, N, eps):
    fit_rows, Y4, judge_rows = tables(mode, N)
    r_ms, Vt = mean_square_best(Y4, eps)
    lo, hi = 1, r_ms                                                               # hi is known to work only for the least-squares rule
    best = None
    tried = {}
    while hi - lo > 1:
        mid = (lo + hi) // 2
        err, rounds = fit(fit_rows, judge_rows, Vt, mid, eps)
        tried[mid] = (err, rounds)
        if err <= eps:
            hi, best = mid, (mid, err)
        else:
            lo = mid
    if best is None:
        err, rounds = fit(fit_rows, judge_rows, Vt, hi, eps)
        tried[hi] = (err, rounds)
        best = (hi, err) if err <= eps else (None, err)
    return r_ms, best, tried


def main():
    names = {'A': "toward the surface row 2, away 1; horizon two crossing times",
             'C': "paired moves (toward 1, two depths toward 1, away 1); horizon two crossing times",
             'B': "no net transport (1, 1); horizon N^2",
             'F': "toward the surface row 2, away 1; fixed horizon 4"}
    spec = [a for a in sys.argv[1:] if ':' in a]
    outname = next((a for a in sys.argv[1:] if ':' not in a), 'worst_case_tables.txt')
    say("Forecast tables fitted for the worst case (floating point).  'exact' is the least exact state, 2N + 1 numbers.")
    say("'mean-square-best' is the number of compare_states.py; 'worst-case fit' is the least r at which the alternating fit")
    say("succeeds, with its worst error over unit amounts and over a time grid of sixteen points per 1/R.")
    say()
    if spec:
        plan = [(a.split(':')[0], names[a.split(':')[0]], tuple(int(v) for v in a.split(':')[1].split(','))) for a in spec]
    else:
        plan = [('A', names['A'], (16, 32, 64)), ('C', names['C'], (16, 32, 64)), ('B', names['B'], (16, 32)),
                ('F', names['F'], (16, 32, 64))]
    for mode, name, Ns in plan:
        say(f"{mode}. {name}")
        say("      N   exact | 5%: mean-square-best, worst-case fit (its error) | 1%: mean-square-best, worst-case fit (its error)")
        for N in Ns:
            row = f"   {N:4d} {2 * N + 1:5d} |"
            for eps in (0.05, 0.01):
                t0 = time.time()
                r_ms, (r, err), tried = least_r(mode, N, eps)
                row += f"   {r_ms:6d} {('%d' % r) if r else 'none':>8s} ({err:.4f})                  |"
                print(f"      [{mode} N={N} eps={eps}: tried {sorted(tried.items())} in {time.time() - t0:.0f}s]", flush=True)
            say(row)
        say()
    open(outname, 'w').write("\n".join(OUT) + "\n")


if __name__ == '__main__':
    main()
