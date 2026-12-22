"""Part 2: the two-anchor spectral compass encoder. Agent-written 2026-11-09 for COMPASS-ENCODER.md.
Needs numpy (run with /Users/wrm/Developer/boyd-jeff/.venv/bin/python -B). The law's own code is imported read-only.

Nothing here is trained by optimisation. The encoder is read in closed form from the eigenvectors of a matrix that
commutes with the ring's shift once the channels are put in compass order: the law's lag-1 coupling (the likelihood
route), or the lag-1 linear predictor C1 C0^+ of a channel record (the moment route). No real record is read.

Conventions (the theory track's): n = 24 cells, cell j at angle 2 pi j / n; cell i is driven by cell i + 1 with weight
wf = wS + wK and by cell i - 1 with wb = wS - wK, so activity moves toward decreasing j (loop order) when wK > 0.
"""
import math
import sys

import numpy as np

THEORY = "/Users/wrm/Developer/billy/notes/model-update-20261109/py"
if THEORY not in sys.path:
    sys.path.insert(0, THEORY)

TWO_PI = 2 * math.pi


# ------------------------------------------------------------------------------------------ the law's coupling
def ring_coupling(n=24, wS=1.0, wK=0.5):
    """W[i, i+1] = wS + wK, W[i, i-1] = wS - wK: the law's lag-1 coupling in compass order (a circulant)."""
    W = np.zeros((n, n))
    for i in range(n):
        W[i, (i + 1) % n] += wS + wK
        W[i, (i - 1) % n] += wS - wK
    return W


def symbol(k, n=24, wS=1.0, wK=0.5):
    """Eigenvalue of W on the Fourier mode v_j = exp(2 pi i k j / n): 2 wS cos(phi_k) + 2 i wK sin(phi_k)."""
    ph = TWO_PI * k / n
    return 2 * wS * math.cos(ph) + 2j * wK * math.sin(ph)


def to_channels(M_cells, cell_of):
    """Channel c is cell cell_of[c]:  J[c, d] = W[cell_of[c], cell_of[d]]."""
    idx = np.asarray(cell_of)
    return M_cells[np.ix_(idx, idx)]


def lagged_order_couplings(n=24, kappa=1.0):
    """The order's retarded read as lagged couplings: cell i's decision for moment s + 1 reads cell j's firing at
    moment s - d(i, j), so the lag-l coupling (l >= 2) is kappa where ring distance d(i, j) = l - 1."""
    out = {}
    for lag in range(2, n // 2 + 2):
        A = np.zeros((n, n))
        for i in range(n):
            for j in range(n):
                d = abs(i - j) % n
                if min(d, n - d) == lag - 1:
                    A[i, j] = kappa
        out[lag] = A
    return out


# ------------------------------------------------------------------------------------------ the spectral read
def spectral_angles(J, skip_top=True):
    """Channel angles from the k = 1 eigenvector of a matrix that is a circulant in compass order.
    The constant vector is the k = 0 mode in any channel order, so the eigenvector nearest to it is set aside; of the
    rest, the eigenvalue of largest real part with Im > 0 is taken (for the law's coupling and for a wave's lag-1
    predictor that is the k = +1 or k = -1 mode). `skip_top` is kept for callers and no longer changes anything.
    Returns (angles in [0, 2 pi), the eigenvalue used, |components|). If the pair is real (no chiral part), the two
    real eigenvectors of the symmetric part are used and the eigenvalue returned is real."""
    n = J.shape[0]
    ones = np.ones(n) / math.sqrt(n)
    vals, vecs = np.linalg.eig(J)
    k0 = int(np.argmax(np.abs(ones @ vecs) / np.linalg.norm(vecs, axis=0)))
    rest = [k for k in range(n) if k != k0]
    top = max(vals[k].real for k in rest)
    scale = max(1.0, float(np.max(np.abs(vals))))
    cand = [k for k in rest if abs(vals[k].real - top) < 1e-6 * scale]
    if max(abs(vals[k].imag) for k in cand) < 1e-9 * scale:
        w, V = np.linalg.eigh((J + J.T) / 2)
        j0 = int(np.argmax(np.abs(ones @ V)))
        o = [k for k in np.argsort(-w) if k != j0]
        u = V[:, o[0]] + 1j * V[:, o[1]]
        return np.mod(np.angle(u), TWO_PI), complex(w[o[0]]), np.abs(u)
    k = max(cand, key=lambda q: vals[q].imag)
    u = vecs[:, k]
    return np.mod(np.angle(u), TWO_PI), complex(vals[k]), np.abs(u)


def circ_diff(a, b):
    return abs((a - b + math.pi) % TWO_PI - math.pi)


def anchor(angles, a, theta_a, b, theta_b):
    """Fix the rotation with anchor a, then the reflection with anchor b.
    Returns (anchored angles, reflected?, misfit at b for the kept solution, misfit at b for the rejected one).
    If theta_b - theta_a is 0 or pi the two misfits are equal: the second anchor cannot break the reflection."""
    plain = np.mod(angles - angles[a] + theta_a, TWO_PI)
    refl = np.mod(-(angles - angles[a]) + theta_a, TWO_PI)
    mp, mr = circ_diff(plain[b], theta_b), circ_diff(refl[b], theta_b)
    return (plain, False, mp, mr) if mp <= mr else (refl, True, mr, mp)


def to_cells(angles, n=24):
    return [int(round(a * n / TWO_PI)) % n for a in angles]


def encode(J, a, theta_a, b, theta_b, n=24, skip_top=True):
    """The whole encoder: spectral read, two anchors, rounding to cells, and the loop's direction.
    direction = +1 means the chiral weight is positive in the anchored frame (activity runs toward decreasing angle,
    the model's loop order outer -> input -> inner -> output); -1 the reverse; 0 if there is no chiral part."""
    ang, lam, mod = spectral_angles(J, skip_top)
    anchored, reflected, fit, alt = anchor(ang, a, theta_a, b, theta_b)
    s = 0 if abs(lam.imag) < 1e-9 * max(1.0, abs(lam)) else (1 if lam.imag > 0 else -1)
    direction = -s if reflected else s
    return {"angles": anchored, "cells": to_cells(anchored, n), "direction": direction, "eigenvalue": lam,
            "reflected": reflected, "misfit_b": fit, "misfit_b_other": alt, "moduli": mod}


def circulation(J, cells, n=24):
    """Net circulation of the antisymmetric part along the placed ring: sum over cells of J[i, i+1] - J[i+1, i], with
    channels put in compass order by `cells`. For the law's coupling it is 2 n wK: its sign is the loop's direction,
    read from n links at once instead of from one eigenvalue (the harmonic part of a Hodge decomposition)."""
    ch = {c: k for k, c in enumerate(cells)}                    # cell -> channel
    if len(ch) < n:
        return float("nan")
    return float(sum(J[ch[i], ch[(i + 1) % n]] - J[ch[(i + 1) % n], ch[i]] for i in range(n)))


# ------------------------------------------------------------------------------------------ stability (theorem E6)
def spectral_gap(n=24, wS=1.0, wK=0.5):
    """Distance from the k = 1 eigenvalue to the nearest other eigenvalue of W."""
    l1 = symbol(1, n, wS, wK)
    return min(abs(l1 - symbol(k, n, wS, wK)) for k in range(n) if k != 1)


def guaranteed_tolerance(n=24, wS=1.0, wK=0.5):
    """Largest spectral-norm error eps for which theorem E6 guarantees every channel lands in its own cell.
    Each component's angle is off by at most arcsin(sqrt(2 n) eps / (delta - eps)); a channel's angle is read against
    the anchor's, so two such errors add, and their sum must stay under half a cell:
    sqrt(2 n) eps / (delta - eps) < sin(pi / (2 n))."""
    delta, s = spectral_gap(n, wS, wK), math.sin(math.pi / (2 * n))
    return delta * s / (math.sqrt(2 * n) + s)


# ------------------------------------------------------------------------------------------ the order's ruler (E7)
def distances_from_lags(lagged):
    """Ring distance between channels read from the lag at which the retarded coupling is non-zero."""
    n = next(iter(lagged.values())).shape[0]
    D = np.zeros((n, n), dtype=int)
    for lag, A in lagged.items():
        D[np.abs(A) > 1e-12] = lag - 1
    return D


def ring_order_from_distances(D):
    """Walk the cycle of distance-1 pairs. Returns the channels in ring order from channel 0, in one of the two
    directions (a distance matrix cannot tell them apart)."""
    n = D.shape[0]
    nb = {c: [d for d in range(n) if D[c, d] == 1] for c in range(n)}
    order, prev, cur = [0], None, 0
    while len(order) < n:
        nxt = [d for d in nb[cur] if d != prev]
        prev, cur = cur, nxt[0]
        order.append(cur)
    return order


# ------------------------------------------------------------------------------------------ the moment route (E8)
def lag_predictor(X):
    """K = C1 C0^+ for a channel record X (moments x channels), means removed: x(s + 1) - m ~ K (x(s) - m)."""
    Z = np.asarray(X, dtype=float)
    Z = Z - Z.mean(axis=0)
    C0 = Z[:-1].T @ Z[:-1] / (len(Z) - 1)
    C1 = Z[1:].T @ Z[:-1] / (len(Z) - 1)
    return C1 @ np.linalg.pinv(C0, rcond=1e-10)


def simulate_cells(beta, chi, S, p_event, seed, n=24, amp=2.0, pi_law=None, load=0.0):
    """A moment record of the law (species M) with outside events at uniformly random cells: rotation-invariant
    driving. Returns an S x n array. pi_law: the theory track's endogenous persuadability (canon.PI_LAWS), or None
    for persuadability 1 everywhere."""
    import random

    from integrated_law import IntegratedField
    kw = {"pi_law": dict(pi_law)} if pi_law else {}
    f = IntegratedField(n=n, chi=chi, load=load, trigger=None, beta=beta, seed=seed, symmetric_poles=False, **kw)
    # pinned 2026-11-09 ~19:13 CST: the law before Billy's rulings of 18:08 (RECONCILIATION.md §7)
    rng = random.Random(seed + 77)
    for _ in range(S):
        if rng.random() < p_event:
            f.extra[(f.s, rng.randrange(n))] = amp
        f.step()
    return np.array(f.history["M"][1:])


def bucket(X, sizes):
    """Sum a moment record into windows of the given sizes (zero-size windows give empty rows)."""
    out, s = [], 0
    for N in sizes:
        out.append(X[s:s + N].sum(axis=0) if N else np.zeros(X.shape[1]))
        s += N
    return np.array(out)


# ------------------------------------------------------------------------------------------ rank of a coding (E1)
def coding_rank(angles, n=24):
    """Rank of the observation map from the n cells to the distinct positions a coding uses. The four-quadrant coding
    has rank 4; a coding that reaches every cell has rank n, and the cell record is then observed (N2 applies)."""
    used = sorted(set(to_cells(angles, n)))
    return len(used)
