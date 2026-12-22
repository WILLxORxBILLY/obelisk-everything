"""Shared helpers for the cross-lane synthesis checks (07_NEW_INVESTIGATION/work).

Written independently of the lane code. Conventions follow #226 part 3 (finite-accuracy) so that its numbers
can be reproduced: depths -N..N, column-stochastic generator W with W[y, x] the rate x -> y, de/dt = W e,
outputs = amount at depths > 0 (outside) and < 0 (inside).

Everything here is floating point. Nothing here is a proof.
"""
import numpy as np
from scipy.linalg import expm


def depth_chain(N, toward_o, away_o, toward_i, away_i, s_o, s_i, two_o=None, two_i=None):
    """Birth-death chain on signed depths -N..N (index k = m + N). Rates may be scalars or callables m -> rate
    (m = 1..N). two_* : optional rate of a jump two depths toward the surface row (breaks nearest-neighbour)."""
    def f(v):
        if v is None:
            return None
        return v if callable(v) else (lambda m, v=v: float(v))
    to, ao, ti, ai, t2o, t2i = map(f, (toward_o, away_o, toward_i, away_i, two_o, two_i))
    K = 2 * N + 1
    W = np.zeros((K, K))

    def add(x, y, r):
        if r > 0:
            W[y + N, x + N] += r
            W[x + N, x + N] -= r
    add(0, 1, s_o)
    add(0, -1, s_i)
    for m in range(1, N + 1):
        add(m, m - 1, to(m))
        add(-m, -(m - 1), ti(m))
        if m < N:
            add(m, m + 1, ao(m))
            add(-m, -(m + 1), ai(m))
        if m >= 2 and t2o is not None:
            add(m, m - 2, t2o(m))
        if m >= 2 and t2i is not None:
            add(-m, -(m - 2), t2i(m))
    return W


def outputs(N):
    c = np.zeros((2, 2 * N + 1))
    c[0, N + 1:] = 1.0
    c[1, :N] = 1.0
    return c


def responses(W, c, T, steps):
    """Y[i, k, x]: output k at time t_i = i*T/steps from a unit amount at state x."""
    E = expm(W * (T / steps))
    Y = np.empty((steps + 1, c.shape[0], W.shape[0]))
    Y[0] = c
    for i in range(steps):
        Y[i + 1] = Y[i] @ E
    return Y


def trap_weights(steps, T):
    w = np.full(steps + 1, T / steps)
    w[0] = w[-1] = 0.5 * T / steps
    return w


def operator_L2(Y, T, chi=None):
    """Matrix of g -> (sum_x y_t(x) sqrt(chi_x) g_x)_{t,k} from l2(states) to L2([0,T]) x outputs."""
    steps = Y.shape[0] - 1
    w = trap_weights(steps, T)
    A = Y * np.sqrt(w)[:, None, None]
    A = A.reshape(-1, Y.shape[2])
    if chi is not None:
        A = A * np.sqrt(chi)[None, :]
    return A


def increments_tau(Y, T):
    """For a monotone (order-kept) response: tau_j = int_0^T (w_{t,j} + w'_{t,j-1}) dt over the cut index set
    j = -N..N+1 (array index j+N). w: outside increments in x, w': inside decrements; inside weight attached to
    cut j+1 (so both channels read cumulative counts C_j = amount at depth >= j). Also returns the most negative
    increment found (should be >= -1e-12 when order is kept)."""
    steps = Y.shape[0] - 1
    K = Y.shape[2]
    wt = trap_weights(steps, T)
    yo, yi = Y[:, 0, :], Y[:, 1, :]
    wo = np.empty_like(yo)
    wo[:, 0] = yo[:, 0]
    wo[:, 1:] = yo[:, 1:] - yo[:, :-1]
    wi = np.empty_like(yi)
    wi[:, -1] = yi[:, -1]
    wi[:, :-1] = yi[:, :-1] - yi[:, 1:]
    tau = np.zeros(K + 1)
    tau[:K] += wt @ wo
    tau[1:] += wt @ wi
    return tau, float(min(wo.min(), wi.min()))


def greedy_blocks(a, r):
    """Consecutive blocks of the index set; each block's 'minus part' (block without its top element) has
    a-mass <= sum(a)/r; returns list of (start, top) inclusive index pairs. Number of blocks <= r."""
    s = a.sum() / r * (1 + 1e-12)   # guard against round-off; the count argument needs only s >= sum/r
    blocks, start, acc = [], 0, 0.0
    n = len(a)
    j = 0
    while j < n:
        if acc + a[j] <= s and j < n - 1:
            acc += a[j]
            j += 1
        else:
            blocks.append((start, j))
            start, acc = j + 1, 0.0
            j += 1
    if start < n:
        blocks.append((start, n - 1))
    return blocks
