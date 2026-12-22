"""Hidden-state inference for quadrant records (LAW-AS-NETWORK.md N4, now built). Agent-written 2026-11-09, on Billy's
message of 14:26. Standard library only. Nothing here fits anything: it evaluates, at given parameters, an estimate of
log p(record) and of the score E[grad log L_complete | record] (Fisher's identity).

The record: for each moment s = 1..T, the number of movement and of counter firings in each group of cells (by default
the four declared quadrants). The law is the noisy field law of kinetic_ising (natural parameters theta, pi = 1).

The filter is fully adapted to exact counts. Given a particle's past, the cells' firings at s + 1 are independent
Bernoulli trials with p_i = sigma(theta . x_i). So:
  - the probability of the observed count in a group is a Poisson-binomial probability (computed exactly by recursion);
  - a configuration is drawn exactly from the law conditioned on that count (conditional Bernoulli sampling);
  - the particle's weight is multiplied by the product of those probabilities, which does not depend on the draw
    (the optimal proposal);
  - each particle carries its accumulated complete-record score along its path; resampling copies paths with it.
The weighted mean of the carried scores estimates E[score | record]; the running product of mean incremental weights
estimates p(record). With each cell its own group the draw is forced, and both are exact.

Billy's rulings of 18:08 CST, wired in on his order of 19:27 CST, 2026-11-09 (agent-written): particle_filter takes
symmetric_poles (default True: the movement answers newly read counter content, kinetic_ising feature 4 or the 8th
parameter with separate_MK), quadrant_constants (four baselines [E, S, I, O]) and separate_MK, and builds every
feature vector with kinetic_ising.features, as decisions and decisions_pi do. The score has len(theta) components.
symmetric_poles=False is the law before 18:08, exactly as before. stats (a dict, optional) receives the number of
particles that lost all weight ("dead") and whether the record lost every particle ("failed").
"""
import math
import random

from field_law import per_cell, ring_dist
from kinetic_ising import features, pi_update, sig, trigger_species

QUADS = [[21, 22, 23, 0, 1, 2], [3, 4, 5, 6, 7, 8], [9, 10, 11, 12, 13, 14], [15, 16, 17, 18, 19, 20]]
N_CELLS = 24
NEAR = [[(j, ring_dist(i, j, N_CELLS)) for j in range(N_CELLS)] for i in range(N_CELLS)]


def counts(history, groups=QUADS):
    """The record: per moment s >= 1, {X: [count per group]}."""
    T = len(history["M"]) - 1
    return [None] + [{X: [sum(history[X][s][j] for j in grp) for grp in groups] for X in "MK"} for s in range(1, T + 1)]


def conditional_sample(ps, n, rng, qs=None, inclusion=False):
    """Draw exactly n successes from independent Bernoulli(ps), with the law conditioned on the total. qs are the
    failure probabilities, passed separately (q = sigma(-eta)) so that a near-certain cell keeps its true, tiny chance
    of not firing instead of 1 - p rounding to 0. Returns (P(total = n), the 0/1 draw[, inclusion probabilities
    P(y_k = 1 | total = n)])."""
    L = len(ps)
    qs = qs if qs is not None else [1 - p for p in ps]
    if n > L or n < 0:
        return (0.0, None, None) if inclusion else (0.0, None)
    tail = [[0.0] * (n + 1) for _ in range(L + 1)]       # tail[k][m] = P(cells k.. give exactly m)
    tail[L][0] = 1.0
    for k in range(L - 1, -1, -1):
        p, q = ps[k], qs[k]
        for m in range(n + 1):
            tail[k][m] = q * tail[k + 1][m] + (p * tail[k + 1][m - 1] if m > 0 else 0.0)
    Z = tail[0][n]
    if Z <= 0:
        return (0.0, None, None) if inclusion else (0.0, None)
    draw, m = [], n
    for k in range(L):
        if m == 0:
            draw.extend([0] * (L - k))
            break
        on = ps[k] * tail[k + 1][m - 1] / tail[k][m]
        if rng.random() < on:
            draw.append(1)
            m -= 1
        else:
            draw.append(0)
    if not inclusion:
        return Z, draw
    head = [[0.0] * (n + 1) for _ in range(L + 1)]       # head[k][m] = P(cells ..k-1 give exactly m)
    head[0][0] = 1.0
    for k in range(L):
        p, q = ps[k], qs[k]
        for m in range(n + 1):
            head[k + 1][m] = q * head[k][m] + (p * head[k][m - 1] if m > 0 else 0.0)
    incl = []
    for k in range(L):
        others = sum(head[k][a_] * tail[k + 1][n - 1 - a_] for a_ in range(n)) if n >= 1 else 0.0
        incl.append(ps[k] * others / Z)
    return Z, draw, incl


class Particle:
    __slots__ = ("M", "K", "hM", "hK", "score", "window", "pi")

    def __init__(self, pi=None, P=7):
        self.M, self.K = [[0] * N_CELLS], [[0] * N_CELLS]
        self.hM, self.hK = [0.0] * N_CELLS, [0.0] * N_CELLS
        self.score = [0.0] * P
        self.window = []                                # the last steps' score increments (fixed-lag smoothing)
        self.pi = pi                                    # endogenous persuadability, carried along the path (or None)

    def copy(self):
        q = Particle.__new__(Particle)
        q.M, q.K = list(self.M), list(self.K)          # rows are never mutated, so sharing them is safe
        q.hM, q.hK, q.score = list(self.hM), list(self.hK), list(self.score)
        q.window = [list(v) for v in self.window]
        q.pi = list(self.pi) if self.pi is not None else None
        return q


def particle_filter(record, theta, N=128, trigger=(10, 0), R=3, tau_F=100.0, groups=QUADS, seed=0, lag=None, rb=False,
                    pi_law=None, pi_phi=0.15, symmetric_poles=True, quadrant_constants=False, separate_MK=False,
                    stats=None):
    """Returns (log p(record) estimate, score estimate).
    pi_law=None: the law with pi = 1 (the record of 14:26 to 15:56, unchanged). pi_law=dict(...): endogenous
    persuadability (LAW-AS-NETWORK §8, in the law's order and excitation form). Each particle carries its own pi along its
    path; it is a fixed function of that particle's hidden history, recomputed by kinetic_ising.pi_update exactly as
    decisions_pi recomputes it from a full record, with the gate's fatigue phi = pi_phi held fixed (pi-E4: for fixed
    gate constants the complete-record likelihood is N2's). The features are then decisions_pi's: exchange through
    g = pi_i pi_(i+1), order content and the trigger scaled by pi_i. trigger must carry its amplitude, (s, cell, amp),
    since the gate is opened by it.
    lag=None: path-space smoothing (each particle's whole accumulated score). lag=L: fixed-lag smoothing; the step-t
    increment is averaged over the particles alive at t + L (weights at t + L), then locked in.
    rb=True: each step's increment uses the exact inclusion probabilities given the step's count, sum (pi_i - p_i) x_i,
    in place of the drawn sum (y_i - p_i) x_i. That is the score of p(y_t | x_{t-1}) alone; see LAW-AS-NETWORK §10.
    symmetric_poles, quadrant_constants, separate_MK: as in kinetic_ising.decisions; theta must have that layout."""
    rng = random.Random(seed)
    d = 1 - 1 / tau_F
    T = len(record) - 1
    if pi_law and (not trigger or len(trigger) < 3):
        raise ValueError("with pi_law the trigger must carry its amplitude: (moment, cell, amplitude)")
    PP = len(theta)
    want = 7 + (3 if quadrant_constants else 0) + (1 if separate_MK else 0)
    if PP != want:
        raise ValueError("theta has %d components; this layout needs %d" % (PP, want))
    tX = trigger_species(trigger)
    if stats is not None:
        stats.update(dead=0, failed=False)
    if pi_law:
        P0 = pi_law["pi0"]
        pi_start = per_cell(P0, N_CELLS, "pi0") if isinstance(P0, (list, tuple)) else [P0] * N_CELLS
    parts = [Particle(pi=list(pi_start) if pi_law else None, P=PP) for _ in range(N)]
    W = [1.0 / N] * N
    logZ = 0.0
    locked = [0.0] * PP
    for s in range(T):
        incs = []
        for k, P in enumerate(parts):
            if W[k] == 0.0:                              # a particle that could not produce the record: weight stays 0
                incs.append(0.0)
                P.window.append([0.0] * PP)
                continue
            M, K = P.M, P.K
            dep = lambda u, j: (M[u][j] + K[u][j]) if u >= 0 else 0
            new_all = [sum(dep(s - dd, j) for j, dd in NEAR[i]) for i in range(N_CELLS)]
            new_M = [sum(M[s - dd][j] for j, dd in NEAR[i] if s - dd >= 0) for i in range(N_CELLS)]
            new_K = ([sum(K[s - dd][j] for j, dd in NEAR[i] if s - dd >= 0) for i in range(N_CELLS)]
                     if symmetric_poles else [0.0] * N_CELLS)
            if pi_law:
                lit = [sum(A[s][(i + dd) % N_CELLS] for A in (M, K) for dd in (1, -1)) for i in range(N_CELLS)]
                ext = [trigger[2] if (trigger and s == trigger[0] and i == trigger[1]) else 0.0 for i in range(N_CELLS)]
                P.pi = pi_update(P.pi, pi_law, lit, new_all, ext, [P.hM[i] + P.hK[i] for i in range(N_CELLS)], pi_phi)
                pi = P.pi
                gl = [pi[i] * pi[(i + 1) % N_CELLS] for i in range(N_CELLS)]
            inc = 1.0
            step = [0.0] * PP
            rows = {}
            for X, A, h in (("M", M, P.hM), ("K", K, P.hK)):
                row = [0] * N_CELLS
                for gi, grp in enumerate(groups):
                    cells, ps, qs, xs = [], [], [], []
                    for i in grp:
                        if any(A[u][i] for u in range(max(0, s - R + 1), s + 1)):
                            continue
                        tr = 1.0 if (X == tX and trigger and s == trigger[0] and i == trigger[1]) else 0.0
                        if pi_law:
                            up = gl[i] * A[s][(i + 1) % N_CELLS]
                            dn = gl[(i - 1) % N_CELLS] * A[s][(i - 1) % N_CELLS]
                            x = features(X, i, up, dn, new_all[i], new_M[i], new_K[i], h[i], tr, pi[i],
                                         symmetric_poles, quadrant_constants, separate_MK)
                        else:
                            up, dn = A[s][(i + 1) % N_CELLS], A[s][(i - 1) % N_CELLS]
                            x = features(X, i, up, dn, new_all[i], new_M[i], new_K[i], h[i], tr, None,
                                         symmetric_poles, quadrant_constants, separate_MK)
                        eta = sum(t * v for t, v in zip(theta, x))
                        cells.append(i)
                        ps.append(sig(eta))
                        qs.append(sig(-eta))
                        xs.append(x)
                    out = conditional_sample(ps, record[s + 1][X][gi], rng, qs=qs, inclusion=rb)
                    Z, draw = out[0], out[1]
                    inc *= Z
                    if Z == 0.0:
                        break
                    weights = out[2] if rb else draw
                    for i, p, q, x, y, w in zip(cells, ps, qs, xs, draw, weights):
                        row[i] = y
                        r = (w - p) if rb else (q if y else -p)
                        for c in range(PP):
                            step[c] += r * x[c]
                if inc == 0.0:
                    break
                rows[X] = row
            incs.append(inc)
            if inc == 0.0 and stats is not None:
                stats["dead"] += 1                       # a particle with weight that could not produce this step
            P.window.append(step)
            for c in range(PP):
                P.score[c] += step[c]
            if inc > 0.0:
                M.append(rows["M"])
                K.append(rows["K"])
                P.hM = [P.hM[i] * d + M[s][i] for i in range(N_CELLS)]
                P.hK = [P.hK[i] * d + K[s][i] for i in range(N_CELLS)]
        tot = sum(w * a for w, a in zip(W, incs))
        if tot <= 0.0:
            if stats is not None:
                stats["failed"] = True
            return -math.inf, None
        logZ += math.log(tot)
        W = [w * a / tot for w, a in zip(W, incs)]
        if lag is not None and len(parts[0].window) > lag:  # lock in the increment of step s - lag
            for c in range(PP):
                locked[c] += sum(w * P.window[0][c] for w, P in zip(W, parts))
            for P in parts:
                P.window.pop(0)
        ess = 1.0 / sum(w * w for w in W)
        if ess < N / 2:                                  # systematic resampling, paths and scores with them
            u0, c, j, new = rng.random() / N, W[0], 0, []
            for m in range(N):
                u = u0 + m / N
                while u > c and j < N - 1:
                    j += 1
                    c += W[j]
                new.append(parts[j].copy())
            parts, W = new, [1.0 / N] * N
    if lag is None:
        score = [sum(w * P.score[c] for w, P in zip(W, parts)) for c in range(PP)]
    else:
        score = [locked[c] + sum(w * sum(v[c] for v in P.window) for w, P in zip(W, parts)) for c in range(PP)]
    return logZ, score
