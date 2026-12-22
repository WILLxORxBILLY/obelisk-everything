"""The noisy field law read as a kinetic Ising network (a stochastic binary recurrent neural network): its exact
log-likelihood, gradient, Hessian and Fisher information in the natural parameters, computed from an OBSERVED
cell-level record (both species, every cell, every moment). Agent-written 2026-11-09. Standard library only.

Natural parameters (what a record can identify):
    eta = beta * margin = sum_k theta_k x_k
    theta = (b*wS, b*wK, b*(G - theta0), b*kappa_E, b*kappa_K, b*phi, b*trigger)
    x     = (a(i+1)+a(i-1), a(i+1)-a(i-1), 1, newly read order content [M], newly read movement content [K],
             -h, trigger indicator [M]),  h_i(s) = sum_{u<s} (1 - 1/tau_F)^(s-1-u) a_i(u)
with wS = (wf + wb)/2 and wK = (wf - wb)/2. Only eligible decisions (no firing of that species at that cell in the
last R moments) enter. Nothing here fits anything: it evaluates the likelihood and its derivatives at given values.

Billy's rulings of 18:08 CST, wired in on his order of 19:27 CST, 2026-11-09 (DECISIONS.md; agent-written):
- symmetric_poles=True (the default): the movement answers newly read counter content, kappa_MK n_K, as the counter
  answers movement content. Feature 4 then carries newly read movement content for K and newly read counter content
  for M, under one parameter beta*kappa_K (kappa_MK = kappa_K, the law's default). separate_MK=True gives the movement's
  answer its own 8th parameter beta*kappa_MK, last. symmetric_poles=False is the law before 18:08: feature 4 is zero
  for M, exactly as before.
- quadrant_constants=True: the one baseline beta*(G - theta) becomes four, [E, S, I, O] (outer, input, inner,
  output), and feature 2 becomes the 1-hot indicator of the cell's quadrant (four entries in its place). False (the
  default) keeps the single baseline.
- A trigger may name its species, (moment, cell[, amplitude[, X]]); without X it enters M.
Layout (indices): [b*wS, b*wK, baseline(s), b*kappa_E, b*kappa_K, b*phi, b*trigger(, b*kappa_MK)].
Not carried: links of longer range (nearest neighbours only) and the calendar relaxation between windows.
"""
import math

from field_law import per_cell, quadrant_cells, ring_dist

NAMES = ["beta*wS", "beta*wK", "beta*(G-theta)", "beta*kappa_E", "beta*kappa_K", "beta*phi", "beta*trigger"]
SECTORS = ("E", "S", "I", "O")
_QUAD = quadrant_cells(24)
SECTOR_OF = {c: k for k, nm in enumerate(SECTORS) for c in _QUAD[nm]}     # cell -> index 0..3 of E, S, I, O


def names(quadrant_constants=False, separate_MK=False):
    out = NAMES[:2] + (["beta*(G-theta)_" + q for q in SECTORS] if quadrant_constants else [NAMES[2]]) + NAMES[3:]
    return out + (["beta*kappa_MK"] if separate_MK else [])


def natural_params(beta, chi, load, theta=0.9, kappa_E=0.05, kappa_K=0.5, phi=0.15, trig=2.0, w=1.0,
                   quadrant_constants=False, separate_MK=False, kappa_MK=None):
    """The true natural parameters of the law. With quadrant_constants, load and theta may be scalars or [E, S, I, O]
    (or any form field_law.per_cell takes, if constant within each quadrant)."""
    if quadrant_constants:
        Gc, tc = per_cell(load, 24, "load"), per_cell(theta, 24, "theta")
        base = []
        for nm in SECTORS:
            vals = {Gc[c] - tc[c] for c in _QUAD[nm]}
            if len(vals) != 1:
                raise ValueError("G - theta is not constant within quadrant " + nm)
            base.append(beta * vals.pop())
    else:
        base = [beta * (load - theta)]
    out = [beta * w, beta * w * chi] + base + [beta * kappa_E, beta * kappa_K, beta * phi, beta * trig]
    if separate_MK:
        out.append(beta * (kappa_K if kappa_MK is None else kappa_MK))
    return out


def trigger_species(trigger):
    return trigger[3] if trigger and len(trigger) > 3 else "M"


def features(X, i, up, dn, new_all_i, new_M_i, new_K_i, h_i, tr, pi_i=None, symmetric_poles=True,
             quadrant_constants=False, separate_MK=False):
    """One decision's feature vector, shared by decisions, decisions_pi and quadrant_inference so they cannot drift.
    up, dn: the (gated, if pi) exchange from i + 1 and i - 1; tr: 1.0 if the trigger enters species X at (s, i).
    pi_i: the cell's gate (decisions_pi and the endogenous filter), scaling order content and the trigger."""
    if pi_i is None:
        a_all = new_all_i if X == "M" else 0.0
        a_M = new_M_i if X == "K" else 0.0
        a_K = new_K_i if (X == "M" and symmetric_poles) else 0.0
        t = tr
    else:
        a_all = pi_i * new_all_i if X == "M" else 0.0
        a_M = pi_i * new_M_i if X == "K" else 0.0
        a_K = pi_i * new_K_i if (X == "M" and symmetric_poles) else 0.0
        t = pi_i * tr
    if quadrant_constants:
        q = SECTOR_OF[i]
        base = [1.0 if k == q else 0.0 for k in range(4)]
    else:
        base = [1.0]
    if separate_MK:
        return [up + dn, up - dn] + base + [a_all, a_M, -h_i, t, a_K]
    return [up + dn, up - dn] + base + [a_all, a_K if X == "M" else a_M, -h_i, t]


def decisions(history, trigger=None, R=3, tau_F=100.0, n=24, symmetric_poles=True, quadrant_constants=False,
              separate_MK=False):
    """Every eligible firing decision in the record, in the simulator's order (moment s, species M then K, cell i):
    a list of (features x, outcome y). Computed from the record alone. symmetric_poles=False is the law before
    18:08 (pass it for records of that law)."""
    M, K = history["M"], history["K"]
    T = len(M) - 1
    d = 1 - 1 / tau_F
    dep_all = [[M[u][j] + K[u][j] for j in range(n)] for u in range(T + 1)]
    out = []
    h = {"M": [0.0] * n, "K": [0.0] * n}
    for s in range(T):
        new_all = [sum(dep_all[s - ring_dist(i, j, n)][j] for j in range(n) if s - ring_dist(i, j, n) >= 0) for i in range(n)]
        new_M = [sum(M[s - ring_dist(i, j, n)][j] for j in range(n) if s - ring_dist(i, j, n) >= 0) for i in range(n)]
        new_K = ([sum(K[s - ring_dist(i, j, n)][j] for j in range(n) if s - ring_dist(i, j, n) >= 0) for i in range(n)]
                 if symmetric_poles else [0.0] * n)
        for X, A in (("M", M), ("K", K)):
            for i in range(n):
                if any(A[u][i] for u in range(max(0, s - R + 1), s + 1)):
                    continue
                up, dn = A[s][(i + 1) % n], A[s][(i - 1) % n]
                trig = 1.0 if (X == trigger_species(trigger) and trigger and s == trigger[0] and i == trigger[1]) else 0.0
                x = features(X, i, up, dn, new_all[i], new_M[i], new_K[i], h[X][i], trig, None, symmetric_poles,
                             quadrant_constants, separate_MK)
                out.append((x, A[s + 1][i]))
        for X, A in (("M", M), ("K", K)):
            h[X] = [h[X][i] * d + A[s][i] for i in range(n)]
    return out


def softplus(z):
    return z + math.log1p(math.exp(-z)) if z > 0 else math.log1p(math.exp(z))


def sig(z):
    return 1 / (1 + math.exp(-z)) if z >= 0 else math.exp(z) / (1 + math.exp(z))


def loglik(theta, D):
    return sum(y * sum(t * v for t, v in zip(theta, x)) - softplus(sum(t * v for t, v in zip(theta, x))) for x, y in D)


def grad(theta, D):
    g = [0.0] * len(theta)
    for x, y in D:
        r = y - sig(sum(t * v for t, v in zip(theta, x)))
        for k, v in enumerate(x):
            g[k] += r * v
    return g


def hessian(theta, D):
    p = len(theta)
    H = [[0.0] * p for _ in range(p)]
    for x, _ in D:
        s = sig(sum(t * v for t, v in zip(theta, x)))
        w = s * (1 - s)
        for a in range(p):
            if x[a]:
                for b in range(p):
                    H[a][b] -= w * x[a] * x[b]
    return H


def sym_eigenvalues(A, sweeps=100):
    """Eigenvalues of a small symmetric matrix by cyclic Jacobi rotations."""
    n = len(A)
    A = [row[:] for row in A]
    for _ in range(sweeps):
        off = sum(A[i][j] ** 2 for i in range(n) for j in range(n) if i != j)
        if off < 1e-24:
            break
        for p in range(n):
            for q in range(p + 1, n):
                if abs(A[p][q]) < 1e-300:
                    continue
                th = (A[q][q] - A[p][p]) / (2 * A[p][q])
                t = (1 if th >= 0 else -1) / (abs(th) + math.sqrt(th * th + 1))
                c = 1 / math.sqrt(t * t + 1)
                s = t * c
                for k in range(n):
                    akp, akq = A[k][p], A[k][q]
                    A[k][p], A[k][q] = c * akp - s * akq, s * akp + c * akq
                for k in range(n):
                    apk, aqk = A[p][k], A[q][k]
                    A[p][k], A[q][k] = c * apk - s * aqk, s * apk + c * aqk
    return sorted(A[i][i] for i in range(n))


# ------------------------------------------------------------------ the quadrant coding as an observation operator
QUAD_OF = {}
for _q, _cells in (("outer", [21, 22, 23, 0, 1, 2]), ("output", [3, 4, 5, 6, 7, 8]), ("inner", [9, 10, 11, 12, 13, 14]),
                   ("input", [15, 16, 17, 18, 19, 20])):
    for _j in _cells:
        QUAD_OF[_j] = _q
QV = {"outer": 1 + 0j, "output": 1j, "inner": -1 + 0j, "input": -1j}
PSI = [QV[QUAD_OF[j]] for j in range(24)]            # the quadrant lean is sum_j a_j PSI[j]


def dft(v, n=24):
    return [sum(v[j] * complex(math.cos(-2 * math.pi * k * j / n), math.sin(-2 * math.pi * k * j / n)) for j in range(n))
            for k in range(n)]


# ------------------------------------------------------------------ endogenous persuadability (LAW-AS-NETWORK §8)
class Dual:
    """Forward-mode derivative: value and one directional derivative (real-time recurrent learning in miniature)."""
    __slots__ = ("v", "d")

    def __init__(self, v, d=0.0):
        self.v, self.d = float(v), float(d)

    def _c(o):
        return o if isinstance(o, Dual) else Dual(o)

    def __add__(a, b):
        b = Dual._c(b); return Dual(a.v + b.v, a.d + b.d)
    __radd__ = __add__

    def __sub__(a, b):
        b = Dual._c(b); return Dual(a.v - b.v, a.d - b.d)

    def __rsub__(a, b):
        return Dual._c(b) - a

    def __mul__(a, b):
        b = Dual._c(b); return Dual(a.v * b.v, a.d * b.v + a.v * b.d)
    __rmul__ = __mul__

    def __neg__(a):
        return Dual(-a.v, -a.d)


def dexp(x):
    if isinstance(x, Dual):
        e = math.exp(x.v)
        return Dual(e, e * x.d)
    return math.exp(x)


def pi_update(pi, pi_law, lit, new_all, ext, hsum, phi):
    """One moment of the persuadability law at every cell, as integrated_law.IntegratedField.update_pi computes it:
    lit[i] lit neighbours (both species), new_all[i] newly read order content, ext[i] outside events, hsum[i] = h_M + h_K
    (the fatigue traces; fatigue is phi times the trace). Shared by decisions_pi and by the particle filter's
    endogenous-pi option, so that the two cannot drift apart. Values may be Dual."""
    form = pi_law.get("excitation", "multiplicative")
    order = pi_law.get("order", "close_then_open")
    P0 = pi_law["pi0"]
    pi0s = per_cell(P0, len(pi), "pi0") if isinstance(P0, (list, tuple)) else None    # Ruling 3: per cell
    out = []
    for i in range(len(pi)):
        pi0 = pi0s[i] if pi0s else P0
        if form == "multiplicative":
            E = (lit[i] + ext[i]) * (1 + pi_law["kappa_pi"] * new_all[i])
        elif form == "additive":
            E = lit[i] + pi_law["kappa_pi"] * new_all[i] + ext[i]
        else:
            raise ValueError(form)
        close = dexp(-1 * pi_law["gamma"] * (phi * hsum[i]))
        if order == "close_then_open":
            pr = pi[i] * close
            pr = pr + pi_law["lam"] * (pi0 - pr)
            out.append(pr + (1 - dexp(-1 * pi_law["alpha"] * E)) * (1 - pr))
        elif order == "open_then_close":
            pa = pi[i] + (1 - dexp(-1 * pi_law["alpha"] * E)) * (1 - pi[i])
            pb = pa * close
            out.append(pb + pi_law["lam"] * (pi0 - pb))
        else:
            raise ValueError(order)
    return out


def decisions_pi(history, pi_law, trigger=None, R=3, tau_F=100.0, phi=0.15, n=24, symmetric_poles=True,
                 quadrant_constants=False, separate_MK=False):
    """Eligible decisions of the integrated law with endogenous persuadability, from the record alone. pi is
    recomputed by the same recursion the law uses (pi_update: close on fatigue, relax to the baseline, open on
    excitation, in the law's order and excitation form); pi_law values may be Dual, which carries d(features)/d(that
    parameter) exactly. Returns (x, y) pairs whose x may hold Duals. symmetric_poles=False is the law before 18:08."""
    M, K = history["M"], history["K"]
    T = len(M) - 1
    d = 1 - 1 / tau_F
    dep_all = [[M[u][j] + K[u][j] for j in range(n)] for u in range(T + 1)]
    h = {"M": [0.0] * n, "K": [0.0] * n}
    P0 = pi_law["pi0"]
    pi = per_cell(P0, n, "pi0") if isinstance(P0, (list, tuple)) else [P0] * n
    out = []
    for s in range(T):
        new_all = [sum(dep_all[s - ring_dist(i, j, n)][j] for j in range(n) if s - ring_dist(i, j, n) >= 0) for i in range(n)]
        new_M = [sum(M[s - ring_dist(i, j, n)][j] for j in range(n) if s - ring_dist(i, j, n) >= 0) for i in range(n)]
        new_K = ([sum(K[s - ring_dist(i, j, n)][j] for j in range(n) if s - ring_dist(i, j, n) >= 0) for i in range(n)]
                 if symmetric_poles else [0.0] * n)
        lit = [sum(A[s][(i + dd) % n] for A in (M, K) for dd in (1, -1)) for i in range(n)]
        ext = [trigger[2] if (trigger and s == trigger[0] and i == trigger[1]) else 0.0 for i in range(n)]
        pi = pi_update(pi, pi_law, lit, new_all, ext, [h["M"][i] + h["K"][i] for i in range(n)], phi)
        g = [pi[i] * pi[(i + 1) % n] for i in range(n)]
        for X, A in (("M", M), ("K", K)):
            for i in range(n):
                if any(A[u][i] for u in range(max(0, s - R + 1), s + 1)):
                    continue
                up, dn = g[i] * A[s][(i + 1) % n], g[(i - 1) % n] * A[s][(i - 1) % n]
                trig = 1.0 if (X == trigger_species(trigger) and trigger and s == trigger[0] and i == trigger[1]) else 0.0
                x = features(X, i, up, dn, new_all[i], new_M[i], new_K[i], h[X][i], trig, pi[i], symmetric_poles,
                             quadrant_constants, separate_MK)
                out.append((x, A[s + 1][i]))
        for X, A in (("M", M), ("K", K)):
            h[X] = [h[X][i] * d + A[s][i] for i in range(n)]
    return out


def loglik_dual(theta, D):
    """log L for features that may carry Duals; returns a Dual (value, derivative)."""
    tot = Dual(0.0)
    for x, y in D:
        eta = Dual(0.0)
        for t, v in zip(theta, x):
            eta = eta + t * v
        sp = eta.v + math.log1p(math.exp(-eta.v)) if eta.v > 0 else math.log1p(math.exp(eta.v))
        tot = tot + Dual(y * eta.v - sp, (y - sig(eta.v)) * eta.d)
    return tot


def plain(D):
    return [([v.v if isinstance(v, Dual) else v for v in x], y) for x, y in D]
