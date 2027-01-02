"""Statement F4 (computed): what an encoding, an autonomous state and a smaller or coarser board each cost.

tracker #226 (third part).  Agent-written 2026-11-14.  Floating point; these are computations, not proofs.
Candidate mathematics about the records' encoding; adopts nothing.

Chains on the depths -N..N (N = n - 1) of laws the same all along the surface, with the same totals at every depth:
  toward: total rate one depth toward the surface row;  away: one depth away;  two: two depths toward (paired move).
Accuracy eps means: from every unit amount, each side's amount is forecast within eps at every time of the horizon.

  encoding      the mean-square-best forecast table: the best r numbers in the mean-square sense (the first r right
                singular vectors of the finite-horizon observability operator) with the least-squares rule; the least r
                whose worst error is <= eps.  It is NOT the least forecast table: worst_case_table.py fits one for the
                worst case and needs far fewer numbers;
  projected     an autonomous linear state of r numbers: the law of the readings projected on those r directions; it
                is not a law of amounts (its rates of decay are complex: it oscillates).  fitted_state.py fits its
                encoding and reading for the worst case;
  coarser board ONE family of coarser boards: g depths merged into one, the totals divided by g.  That family has g
                times too much spread and is coarse next to the surface row; states_without_oscillation.py has the
                reviewer's better family (calibrated totals, the first depths kept), which needs about half as many;
  smaller board the same law cut at depth L (statement F1), which is meant for short horizons only.

Table F counts the singular values of the finite-horizon observability operator (Euclidean norm on the depth numbers,
root-mean-square over the horizon) above 0.1 and 0.01: the mean-square notion of approximate rank, which is not the
worst-case notion of the other tables.

Run:  python -B compare_states.py [quick]        (writes tables.txt; "quick" stops at N = 64)
"""
import math
import sys

import numpy as np

from finite import chain, readings, max_rate, trajectories, observability_matrix, cut_chain, clamp_matrix, model_trajectories
from check_delay import lemma_bound

QUICK = len(sys.argv) > 1 and sys.argv[1] == 'quick'
OUT = []
SV = {}                      # singular values kept for table F: SV[label][N]
A_NUMBERS = {}               # the numbers of table A (5%, 1%), reused by table D


def say(line=""):
    print(line, flush=True)
    OUT.append(line)


def grid(W, T):
    return int(max(200, 4 * max_rate(W) * T))


def encoding_errors(Y):
    """worst error of the best mean-square encoding with r numbers, for every r (index r), and the singular values"""
    A = observability_matrix(Y, 1.0)
    U, s, Vt = np.linalg.svd(A, full_matrices=False)
    C = Y @ Vt.T
    R = Y.copy()
    errs = [float(np.max(np.abs(R)))]
    for r in range(1, Vt.shape[0] + 1):
        R -= C[:, :, r - 1:r] * Vt[r - 1][None, None, :]
        errs.append(float(np.max(np.abs(R))))
    return errs, s, Vt


def least(errs, eps):
    return next((r for r, e in enumerate(errs) if e <= eps), None)


def projected_least(W, c, Y, Vt, T, steps, eps, start):
    for r in range(max(1, start - 3), Vt.shape[0] + 1):
        V = Vt[:r].T
        Yh = model_trajectories(V.T @ W @ V, c @ V, V.T, T, steps)
        if float(np.max(np.abs(Y - Yh))) <= eps:
            ev = np.linalg.eigvals(V.T @ W @ V)
            return r, float(np.max(np.abs(ev.imag))), float(np.max(ev.real))
    return None, None, None


def coarser_least(N, pars, Y, T, steps, eps):
    toward, away, so, si = pars
    best = 2 * N + 1
    for g in (1.02, 1.05, 1.1, 1.2, 1.35, 1.5, 2.0, 3.0):
        Lv = int(math.ceil(N / g))
        if Lv >= N:
            continue
        Wc = chain(Lv, toward / g, away / g, toward / g, away / g, so, si)
        enc = np.zeros((2 * Lv + 1, 2 * N + 1))
        for m in range(-N, N + 1):
            enc[int(np.sign(m) * math.ceil(abs(m) / g)) + Lv, m + N] = 1.0
        if float(np.max(np.abs(Y - model_trajectories(Wc, readings(Lv), enc, T, steps)))) <= eps:
            best = min(best, 2 * Lv + 1)
    return best


def main():
    Ns = (16, 32, 64) if QUICK else (16, 32, 64, 128, 256)
    say("Computed tables for statement F4 (floating point).  n = N + 1 bands; 'exact' is the least exact state, 2N + 1 numbers.")
    say()
    say("A. Steady transport toward the surface row (toward 2, away 1, surface row 1 and 1), horizon = two crossing times (2N/(a-b)).")
    say("   N   exact | mean-square-best table 5%  1% | projected state 5%  1%  (largest oscillation rate) | coarser board, totals divided by g, 5%  1% | proved bound for states without oscillation, 1%")
    pars = (2.0, 1.0, 1.0, 1.0)
    for N in Ns:
        W = chain(N, pars[0], pars[1], pars[0], pars[1], pars[2], pars[3])
        c = readings(N)
        T = 2.0 * N / (pars[0] - pars[1])
        steps = grid(W, T)
        Y = trajectories(W, c, T, steps)
        errs, s, Vt = encoding_errors(Y)
        SV.setdefault('toward the surface row (toward 2, away 1), two crossing times', {})[N] = s
        e5, e1 = least(errs, 0.05), least(errs, 0.01)
        A_NUMBERS[N] = (e5, e1)
        if N <= 128:
            p5, im5, _ = projected_least(W, c, Y, Vt, T, steps, 0.05, e5)
            p1, im1, _ = projected_least(W, c, Y, Vt, T, steps, 0.01, e1)
            proj = f"{p5:4d} {p1:4d}  ({im1:.2f})"
        else:
            proj = "   -    -        "
        c5, c1 = coarser_least(N, pars, Y, T, steps, 0.05), coarser_least(N, pars, Y, T, steps, 0.01)
        m = N - 6
        times = np.linspace(0, T, steps + 1)
        lb = (lemma_bound(Y[:, 0, N + m], times, 0.01) + 1) / 2
        say(f"  {N:4d} {2 * N + 1:5d} | {e5:8d} {e1:4d}   | {proj}                       | {c5:8d} {c1:4d}       | r >= {lb:.2f}")
    say()
    say("B. No net transport (toward 1, away 1), horizon N^2;  and transport away from the surface row (toward 1, away 2), horizon N^2.")
    say("   N   exact | no net transport: encoding 5%  1%, projected 5%  1% | away: encoding 5%  1%")
    for N in (16, 32, 64) if QUICK else (16, 32, 64, 128):
        row = f"  {N:4d} {2 * N + 1:5d} |"
        for pars2 in ((1.0, 1.0, 1.0, 1.0), (1.0, 2.0, 1.0, 1.0)):
            W = chain(N, pars2[0], pars2[1], pars2[0], pars2[1], pars2[2], pars2[3])
            c = readings(N)
            T = float(N * N)
            steps = int(min(40000, grid(W, T)))
            Y = trajectories(W, c, T, steps)
            errs, s, Vt = encoding_errors(Y)
            SV.setdefault('no net transport (1, 1), horizon N^2' if pars2[1] == 1.0 else 'away from the surface row (toward 1, away 2), horizon N^2', {})[N] = s
            e5, e1 = least(errs, 0.05), least(errs, 0.01)
            if pars2[1] == 1.0:
                if N <= 64:
                    p5, _, _ = projected_least(W, c, Y, Vt, T, steps, 0.05, e5)
                    p1, _, _ = projected_least(W, c, Y, Vt, T, steps, 0.01, e1)
                    row += f"            {e5:8d} {e1:4d}        {p5:4d} {p1:4d}       |"
                else:
                    row += f"            {e5:8d} {e1:4d}           -    -       |"
            else:
                row += f"   {e5:8d} {e1:4d}"
        say(row)
    say()
    say("C. With paired moves, the same along the surface (toward 1, two depths toward 1, away 1; speed 2), horizon = two crossing times (N).")
    say("   Beside it, single moves with the same speed (toward 3, away 1).")
    say("   N   exact | paired: encoding 5%  1% | single: encoding 5%  1%")
    for N in Ns:
        row = f"  {N:4d} {2 * N + 1:5d} |"
        for kind in ('paired', 'single'):
            W = chain(N, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0) if kind == 'paired' else chain(N, 3.0, 1.0, 3.0, 1.0, 1.0, 1.0)
            c = readings(N)
            T = float(N)
            steps = grid(W, T)
            Y = trajectories(W, c, T, steps)
            errs, s, Vt = encoding_errors(Y)
            SV.setdefault('paired moves (1, two 1, away 1), two crossing times' if kind == 'paired' else 'single moves of the same speed (toward 3, away 1), two crossing times', {})[N] = s
            row += f"      {least(errs, 0.05):8d} {least(errs, 0.01):4d}       |"
        say(row)
    say()
    say("D. Reuse: the projected state built on [0, 3 crossing times], then run without correction to 12 crossing times (law of table A).")
    say("   The first two r are the numbers of table A at 5% and 1%.  A positive real part is a rate that grows: such a state")
    say("   cannot be good for all later times as it stands.")
    say("   N   exact | r, worst error on [0, 12 crossings], largest real part of its rates")
    for N in (32, 64) if QUICK else (32, 64, 128):
        pars = (2.0, 1.0, 1.0, 1.0)
        W = chain(N, pars[0], pars[1], pars[0], pars[1], pars[2], pars[3])
        c = readings(N)
        Tc = N / (pars[0] - pars[1])
        sb = grid(W, 3 * Tc)
        errs, s, Vt = encoding_errors(trajectories(W, c, 3 * Tc, sb))
        st = grid(W, 12 * Tc)
        Yt = trajectories(W, c, 12 * Tc, st)
        row = f"  {N:4d} {2 * N + 1:5d} |"
        for r in A_NUMBERS[N] + (int(3.5 * math.sqrt(N)), int(4.5 * math.sqrt(N))):
            V = Vt[:r].T
            Ar = V.T @ W @ V
            e = float(np.max(np.abs(Yt - model_trajectories(Ar, c @ V, V.T, 12 * Tc, st))))
            row += f"  r={r}: {e:.3f} ({np.max(np.linalg.eigvals(Ar).real):+.0e})"
        say(row)
    say()
    say("E. The smaller board (statement F1) at short horizons, law of table A with N = 128 (257 numbers): the least cut L whose worst")
    say("   error is <= eps on [0, T], the numbers 2L + 1 it keeps, and the L that the bound of F1 guarantees.")
    say("   T    R T | eps 5%: L, numbers, guaranteed L | eps 1%: L, numbers, guaranteed L")
    N = 128
    W = chain(N, 2.0, 1.0, 2.0, 1.0, 1.0, 1.0)
    R = max_rate(W)
    for T in (1.0, 2.0, 4.0, 8.0, 16.0):
        steps = grid(W, T) * 4
        Y = trajectories(W, readings(N), T, steps)
        row = f"  {T:4.0f} {R * T:5.0f} |"
        for eps in (0.05, 0.01):
            Lmin = None
            for L in range(1, N):
                Yc = model_trajectories(np.array(cut_chain(W, N, L)), readings(L), clamp_matrix(N, L), T, steps)
                if float(np.max(np.abs(Y - Yc))) <= eps:
                    Lmin = L
                    break
            from scipy.stats import poisson
            Lg = next(L for L in range(1, 4000) if poisson.sf(L - 1, R * T) <= eps)
            row += f"      {Lmin:4d} {2 * Lmin + 1:5d} {Lg:6d}             |"
        say(row)
    say()
    say("F. Singular values of the finite-horizon observability operator (Euclidean norm on the depth numbers, root-mean-square over")
    say("   the horizon): how many exceed 0.1 and 0.01, and the largest.  At the fixed horizon 4 these counts do not change with N")
    say("   (check_horizon.py); at the horizons below they do.")
    for label, byN in SV.items():
        say(f"   {label}")
        say("      N   exact | above 0.1, above 0.01 | largest | count above 0.1 divided by sqrt(N)")
        for N in sorted(byN):
            sv = byN[N]
            c1, c2 = int(np.sum(sv > 0.1)), int(np.sum(sv > 0.01))
            say(f"   {N:4d} {2 * N + 1:5d} | {c1:8d} {c2:10d}   | {sv[0]:7.2f} | {c1 / math.sqrt(N):.2f}")
    say()
    say("G. The time grid.  Tables A to D and F sample time at 4 points per 1/R.  The numbers of table A on finer grids:")
    say("      N | points per 1/R: least r at 5%, at 1%; singular values above 0.1, above 0.01")
    for N in (16, 32, 64):
        W = chain(N, 2.0, 1.0, 2.0, 1.0, 1.0, 1.0)
        T = 2.0 * N
        row = f"   {N:4d} |"
        for mult in (4, 16, 48):
            Y = trajectories(W, readings(N), T, int(mult * max_rate(W) * T))
            errs, s, Vt = encoding_errors(Y)
            row += f"   {mult}: {least(errs, 0.05)}, {least(errs, 0.01)}; {int(np.sum(s > 0.1))}, {int(np.sum(s > 0.01))}   |"
        say(row)
    open('tables.txt', 'w').write("\n".join(OUT) + "\n")


if __name__ == '__main__':
    main()
