"""Helpers for the finite-accuracy computations.  tracker #226 (third part).

Agent-written 2026-11-14.  Floating point (numpy, scipy).  Candidate mathematics about the records' encoding;
adopts nothing.

The objects are the chains that the second part proved to be the least exact states:
  - for a law of links the same all along the surface: the chain on the depths -N..N (N = n - 1), in which an
    amount moves one depth at a time;
  - for the level laws of I9 (links and paired moves): the chain on the levels of each half and the surface row,
    again one step at a time (2D + 3 states, D = floor((n-2)/2));
  - for the exact paired examples: the chain on the depths with steps +1, -1, -2 on each half.
State index k = m + N for depth (or signed level) m.  Column convention as in the second part: W[y][x] is the rate
from x to y, de/dt = W e.  Readings are rows.  The two outputs are the amounts on the two halves.
"""
import numpy as np
from scipy.linalg import expm


def chain(N, toward_o, away_o, toward_i, away_i, s_o, s_i, two_o=None, two_i=None):
    """The chain on depths -N..N.  toward_o[m], away_o[m] for m = 1..N: rates from depth m to m-1 and to m+1 (away at
    depth N is ignored); toward_i[m], away_i[m] for m = 1..N: from depth -m to -(m-1) and to -(m+1); s_o, s_i: from
    the surface row to depth 1 and to depth -1.  two_o[m], two_i[m] (m = 2..N), if given: rates two depths toward the
    surface row (the paired move).  Scalars are broadcast."""
    def arr(v):
        if v is None:
            return None
        if np.isscalar(v):
            return {m: float(v) for m in range(1, N + 1)}
        return {m: float(v[m]) for m in v} if isinstance(v, dict) else {m: float(v[m - 1]) for m in range(1, N + 1)}
    to, ao, ti, ai, tw_o, tw_i = arr(toward_o), arr(away_o), arr(toward_i), arr(away_i), arr(two_o), arr(two_i)
    d = 2 * N + 1
    W = np.zeros((d, d))

    def add(x, y, r):
        if r:
            W[y + N, x + N] += r
            W[x + N, x + N] -= r
    add(0, 1, s_o)
    add(0, -1, s_i)
    for m in range(1, N + 1):
        add(m, m - 1, to[m])
        add(-m, -(m - 1), ti[m])
        if m < N:
            add(m, m + 1, ao[m])
            add(-m, -(m + 1), ai[m])
        if m >= 2 and tw_o is not None and m in tw_o:
            add(m, m - 2, tw_o[m])
        if m >= 2 and tw_i is not None and m in tw_i:
            add(-m, -(m - 2), tw_i[m])
    return W


def readings(N):
    """The two outputs: the amount on the outside (depths > 0) and on the inside (depths < 0)."""
    c = np.zeros((2, 2 * N + 1))
    c[0, N + 1:] = 1.0
    c[1, :N] = 1.0
    return c


def max_rate(W):
    return float(np.max(-np.diag(W)))


def trajectories(W, c, T, steps):
    """Y[i, k, x] = (c e^{t_i W})[k, x] for t_i = i T / steps, i = 0..steps: the outputs from a unit amount on x."""
    E = expm(W * (T / steps))
    Y = np.empty((steps + 1, c.shape[0], W.shape[0]))
    Y[0] = c
    for i in range(steps):
        Y[i + 1] = Y[i] @ E
    return Y


def observability_matrix(Y, T):
    """The finite-horizon observability operator, discretised: rows are (time, output), columns the states; the
    Euclidean norm of a column is the root-mean-square over [0, T] of the outputs from a unit amount on that state
    (trapezoid rule)."""
    steps = Y.shape[0] - 1
    w = np.full(steps + 1, 1.0 / steps)
    w[0] = w[-1] = 0.5 / steps
    A = Y * np.sqrt(w)[:, None, None]
    return A.reshape(-1, Y.shape[2])


def singular_values(W, c, T, steps):
    Y = trajectories(W, c, T, steps)
    return np.linalg.svd(observability_matrix(Y, T), compute_uv=False), Y


def rank_above(s, eps):
    return int(np.sum(s > eps))


def poisson_tail(theta, k):
    """P(Poisson(theta) > k)."""
    from scipy.stats import poisson
    return float(poisson.sf(k, theta))


def cut_chain(W, N, L):
    """The chain cut at depth L: depths beyond +-L are put on +-L.  A move from a depth inside the cut to a depth beyond
    it is redirected to +-L; the moves of depth +-L itself to deeper depths are dropped.  This is the chain of the
    same kind of law on a board with L + 1 bands.  Works for exact (Fraction) and float matrices."""
    zero = W[0][0] * 0
    d = 2 * L + 1
    out = [[zero for _ in range(d)] for _ in range(d)]
    clamp = lambda m: max(-L, min(L, m))
    for m in range(-L, L + 1):
        for m2 in range(-N, N + 1):
            if m2 == m:
                continue
            r = W[m2 + N][m + N]
            if r == 0:
                continue
            t = clamp(m2)
            if t == m:
                continue
            out[t + L][m + L] += r
            out[m + L][m + L] -= r
    return out


def clamp_matrix(N, L):
    """The encoding for the cut chain: the amount at depth m is put at depth max(-L, min(L, m))."""
    E = np.zeros((2 * L + 1, 2 * N + 1))
    for m in range(-N, N + 1):
        E[max(-L, min(L, m)) + L, m + N] = 1.0
    return E


def model_trajectories(A, cr, Z0, T, steps):
    """Outputs cr e^{tA} Z0 on the same grid as `trajectories`: [time, output, column of Z0]."""
    E = expm(np.asarray(A, dtype=float) * (T / steps))
    out = np.empty((steps + 1, cr.shape[0], Z0.shape[1]))
    Z = np.array(Z0, dtype=float)
    for i in range(steps + 1):
        out[i] = cr @ Z
        Z = E @ Z
    return out


class Tally:
    """Collects check results; a planted error counts as caught when its check fails."""

    def __init__(self, title):
        self.title = title
        self.rows = []

    def check(self, name, ok, detail=""):
        self.rows.append((bool(ok), False))
        print(f"  [{'ok' if ok else 'FAIL'}] {name}" + (f"  ({detail})" if detail else ""))
        return bool(ok)

    def planted(self, name, passed_with_error):
        self.rows.append((not passed_with_error, True))
        print(f"  [{'caught' if not passed_with_error else 'MISSED'}] planted error: {name}")

    def summary(self):
        checks = [r for r in self.rows if not r[1]]
        plants = [r for r in self.rows if r[1]]
        print(f"{self.title}: {sum(r[0] for r in checks)} of {len(checks)} checks pass; "
              f"{sum(r[0] for r in plants)} of {len(plants)} planted errors caught")
        return all(r[0] for r in self.rows)
