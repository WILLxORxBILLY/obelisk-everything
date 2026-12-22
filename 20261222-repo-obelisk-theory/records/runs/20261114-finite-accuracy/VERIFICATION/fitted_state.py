"""Statement F4 (computed): a state that runs by itself, fitted for the worst case.

tracker #226 (third part).  Agent-written 2026-11-14.  Floating point; a computation, not a proof.  Candidate
mathematics about the records' encoding; adopts nothing.

The projected state of compare_states.py has r numbers z with the law dz/dt = A z, A = V^T W V (the law of the
readings restricted to the first r mean-square directions V), the encoding z(0) = V^T e and the reading c V.  Here the
law A is kept and the other two parts are fitted for the worst case over unit amounts and times: how a pattern is
turned into the r numbers (E), and the fixed reading of the numbers that gives the two forecasts (c).  Each fit is a
linear programme (least largest error); the two are alternated.  The state stays a state: one law, one fixed
reading, nothing chosen afresh at later times.  The error reported is on a time grid four times finer than the grid
of the fit.  The least r is sought downward from the projected state's number, so it is the least r at which this
procedure succeeds: an upper bound on the least number of numbers of a state with this law, not the least over all
states.

Law: toward the surface row 2, away 1, surface row 1 and 1 (table A); horizon two crossing times (2N).

Run:  python -B fitted_state.py           (N = 16, 32, 64; about two minutes; writes fitted_state.txt)
      python -B fitted_state.py full      (adds N = 128 at 5 per cent; about ten minutes more)
"""
import sys
import time

import numpy as np
from scipy.linalg import expm
from scipy.optimize import linprog

from finite import chain, readings, max_rate, trajectories, observability_matrix

OUT = []


def say(line=""):
    print(line, flush=True)
    OUT.append(line)


def least_largest_error(A, y):
    m, r = A.shape
    cost = np.zeros(r + 1)
    cost[-1] = 1.0
    ones = np.ones((m, 1))
    res = linprog(cost, A_ub=np.block([[A, -ones], [-A, -ones]]), b_ub=np.concatenate([y, -y]),
                  bounds=[(None, None)] * r + [(0, None)], method='highs')
    return res.x[:r], float(res.x[-1])


def flows(Ar, T, steps):
    """e^{t_i A_r} for t_i = i T / steps."""
    E1 = expm(Ar * (T / steps))
    out = [np.eye(Ar.shape[0])]
    for _ in range(steps):
        out.append(E1 @ out[-1])
    return np.stack(out)


def worst(Y, Phi, c, E):
    return float(np.max(np.abs(Y - np.einsum('kr,irs,sx->ikx', c, Phi, E))))


def fitted(N, eps):
    W = chain(N, 2.0, 1.0, 2.0, 1.0, 1.0, 1.0)
    T = 2.0 * N
    s1 = int(max_rate(W) * T)
    Y4 = trajectories(W, readings(N), T, 4 * s1)
    Y1 = Y4[::4]
    cfull = readings(N)
    Vt = np.linalg.svd(observability_matrix(Y4, 1.0), full_matrices=False)[2]

    def projected_error(r):
        V = Vt[:r].T
        return worst(Y4, flows(V.T @ W @ V, T, 4 * s1), cfull @ V, V.T)
    r_proj = next(r for r in range(1, 2 * N + 2) if projected_error(r) <= eps)
    best = (r_proj, projected_error(r_proj), None)
    for r in range(r_proj - 1, 1, -1):
        V = Vt[:r].T
        Ar = V.T @ W @ V
        Phi1, Phi4 = flows(Ar, T, s1), flows(Ar, T, 4 * s1)
        c, E = cfull @ V, V.T.copy()
        history = []
        for it in range(30):
            M = np.concatenate([np.einsum('r,irs->is', c[k], Phi1) for k in range(2)], axis=0)
            E = np.stack([least_largest_error(M, np.concatenate([Y1[:, 0, x], Y1[:, 1, x]]))[0] for x in range(2 * N + 1)], axis=1)
            Z = np.einsum('irs,sx->ixr', Phi1, E).reshape(-1, r)
            fits = [least_largest_error(Z, Y1[:, k, :].reshape(-1)) for k in range(2)]
            c = np.stack([f[0] for f in fits])
            history.append(max(f[1] for f in fits))
            if history[-1] <= 0.85 * eps or (it >= 6 and history[-6] - history[-1] < 3e-4):
                break
        err = worst(Y4, Phi4, c, E)
        if err > eps:
            break
        best = (r, err, float(np.max(np.linalg.eigvals(Ar).real)))
    return r_proj, best


def main():
    full = len(sys.argv) > 1 and sys.argv[1] == 'full'
    say("A state that runs by itself, fitted for the worst case (floating point).  Law of table A, two crossing times.")
    say("'projected' is the number of compare_states.py; 'fitted' keeps the projected law and fits the encoding and the")
    say("reading; in brackets its worst error (time grid of four points per 1/R) and the largest real part of its rates.")
    say()
    say("      N   exact | 5%: projected, fitted (error, largest real part) | 1%: projected, fitted (error, largest real part)")
    for N in (16, 32, 64, 128) if full else (16, 32, 64):
        row = f"   {N:4d} {2 * N + 1:5d} |"
        for eps in (0.05, 0.01):
            if N == 128 and eps == 0.01:
                row += "        -        -"
                continue
            t0 = time.time()
            r_proj, (r, err, re) = fitted(N, eps)
            row += f"   {r_proj:6d} {r:6d} ({err:.4f}, {('%+.0e' % re) if re is not None else 'as projected'})      |"
            print(f"      [N={N} eps={eps}: {time.time() - t0:.0f}s]", flush=True)
        say(row)
    open('fitted_state.txt', 'w').write("\n".join(OUT) + "\n")


if __name__ == '__main__':
    main()
