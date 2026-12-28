"""
track5_lib.py -- T5 helpers on top of trunk_model.py in this same folder (read-only import, never
edited).  Candidate mathematics, scratch work, adopts nothing.  Final copy of OUT/work/t5/t5_lib.py
revised after independent review: the import path changed, and the disagreement D was moved
into one function (track5_exp.disagreement) so that its definition can be checked.

Picture throughout (the records' trunk, an instrument fixture): AMOUNTS sent by places outside
the cone; each place's sending LANDS on the surface bands (by the landing table K: two points, or
a Shadow profile, the agents' reading of a what-if, not a ruling) and the bands REPLY (stores per
unit of surface, reply shared out among feeders).  Each place MOVES by relaxation toward its
answer (the records' answer law); the cone lands and replies.

State of the records' continuous-time trunk (Lean WholeSystemFlow.field, as in trunk_model.run):
    full state  X = (e, sigma)          e in R^P (P = n(n+1)/2 places), sigma in R^n (stores)
    summary     Z = (A, sigma)          A = K^T (a*e) in R^n: amounts arriving at each band
                                        (arrivals per unit of surface I = A/area)
    hidden part h = Pi (a*e)            Pi = orthogonal projector on ker K^T (in amount space u=a*e)
    (A, h) <-> u is a linear bijection when K has full column rank: u = K (K^T K)^-1 A + h.
"""
import math
import os
import sys
import numpy as np

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import trunk_model as tm  # noqa: E402


class Setup:
    """One trunk with its hidden-part machinery and batched drifts."""

    def __init__(self, n, kind, kappa=1.0, lam=0.75, weights="axis"):
        self.T = tm.Trunk(n, kind, kappa, lam, weights)
        T = self.T
        self.n, self.kind, self.kappa, self.lam = n, kind, kappa, lam
        self.K, self.KT, self.a, self.area, self.feed = T.K, T.KT, T.a, T.area, T.feed
        self.P = len(T.a)
        # orthonormal basis of ker K^T (amount space)
        U, s, Vt = np.linalg.svd(self.K, full_matrices=True)
        r = int(np.sum(s > 1e-12 * s[0]))
        self.rank = r
        self.N = U[:, r:]                      # (P, P-r) basis of ker K^T
        self.R = U[:, :r]                      # basis of range K

    # ---------- maps ----------
    def Z_of(self, e, sigma):
        """e (..., P), sigma (..., n) -> A (..., n), sigma."""
        return (e * self.a) @ self.K, sigma

    def hidden(self, e):
        """coefficients of the hidden part of u = a*e in the kernel basis (..., P-r)."""
        return (e * self.a) @ self.N

    def b_of(self, A, sigma, drive):
        r = np.clip(sigma, 0.0, 1.0)
        return np.maximum((r * A / self.feed) @ self.KT + drive, 0.0)

    def full_drift(self, e, sigma, gamma, tau, drive):
        """batched: e (M,P), sigma (M,n), gamma (M,1) or scalar, tau (P,), drive (P,) or scalar."""
        A = (e * self.a) @ self.K
        b = self.b_of(A, sigma, drive)
        de = tau * (gamma * b / (1.0 + b) - e)
        r = np.clip(sigma, 0.0, 1.0)
        ds = self.kappa * (1.0 - r) * A / self.area - self.lam * sigma
        return de, ds

    def Z_drift(self, A, sigma, gamma, tau0, drive):
        """closed law of Z when every place has rate tau0 (P1)."""
        b = self.b_of(A, sigma, drive)
        dA = tau0 * (gamma * ((self.a * (b / (1.0 + b))) @ self.K) - A)
        r = np.clip(sigma, 0.0, 1.0)
        ds = self.kappa * (1.0 - r) * A / self.area - self.lam * sigma
        return dA, ds

    # ---------- resting map on amounts (with drive) ----------
    def psi(self, A):
        A = np.maximum(A, 0.0)
        return self.kappa * A * A / (self.kappa * A + self.lam * self.area)

    def dpsi(self, A):
        A = np.maximum(A, 0.0)
        den = self.kappa * A + self.lam * self.area
        return self.kappa * A * (self.kappa * A + 2.0 * self.lam * self.area) / den ** 2

    def G(self, A, d):
        b = np.maximum(self.K @ (self.psi(A) / self.feed) + d, 0.0)
        return self.KT @ (self.a * (b / (1.0 + b)))

    def jacG(self, A, d):
        b = np.maximum(self.K @ (self.psi(A) / self.feed) + d, 0.0)
        dphi = 1.0 / (1.0 + b) ** 2
        M = (self.KT * (self.a * dphi)[None, :]) @ self.K
        return M * (self.dpsi(A) / self.feed)[None, :]

    def rest_sigma(self, A):
        I = np.maximum(A, 0.0) / self.area
        return self.kappa * I / (self.kappa * I + self.lam)

    def rest_e(self, A, gamma, d):
        b = np.maximum(self.K @ (self.psi(A) / self.feed) + d, 0.0)
        return gamma * b / (1.0 + b)

    def Zjac(self, A, sigma, gamma, tau0, d, h=1e-7):
        """Jacobian of the closed Z law (2n x 2n), central differences."""
        z0 = np.concatenate([A, sigma]); n = self.n
        J = np.empty((2 * n, 2 * n))
        for k in range(2 * n):
            zp = z0.copy(); zm = z0.copy()
            hk = h * max(1.0, abs(z0[k]))
            zp[k] += hk; zm[k] -= hk
            fp = np.concatenate(self.Z_drift(zp[:n], zp[n:], gamma, tau0, d))
            fm = np.concatenate(self.Z_drift(zm[:n], zm[n:], gamma, tau0, d))
            J[:, k] = (fp - fm) / (2 * hk)
        return J


def em_batch(S, e0, s0, gamma_fn, t_end, dt, tau, drive, noise, seed, stride=1, t0=0.0,
             stop_fn=None, record=True):
    """Batched Euler-Maruyama of the full trunk law (same field as trunk_model.run).
    e0 (M,P), s0 (M,n); gamma_fn(t) -> scalar or (M,1); noise per coordinate per sqrt(time).
    Noise is drawn as rng.standard_normal((M, P+n)) per step, so M=1 reproduces trunk_model.run's
    stream exactly.  Returns dict t (T,), e (T,M,P) [if record], A (T,M,n), sigma (T,M,n)."""
    rng = np.random.default_rng(seed)
    e = np.array(e0, float, copy=True); s = np.array(s0, float, copy=True)
    M, P = e.shape; n = s.shape[1]
    m = int(round((t_end - t0) / dt))
    ts, Es, As, Ss = [], [], [], []
    sq = math.sqrt(dt)
    for k in range(m + 1):
        t = t0 + k * dt
        if k % stride == 0:
            ts.append(t)
            As.append((e * S.a) @ S.K); Ss.append(s.copy())
            if record:
                Es.append(e.copy())
            if stop_fn is not None and stop_fn(t, e, s):
                break
        if k == m:
            break
        g = gamma_fn(t)
        de, ds = S.full_drift(e, s, g, tau, drive)
        if noise > 0:
            xi = rng.standard_normal((M, P + n))
            e = e + dt * de + noise * sq * xi[:, :P]
            s = s + dt * ds + noise * sq * xi[:, P:]
        else:
            e = e + dt * de; s = s + dt * ds
    out = {"t": np.array(ts), "A": np.array(As), "sigma": np.array(Ss)}
    if record:
        out["e"] = np.array(Es)
    return out


def rk4_full(S, e0, s0, gamma, T_end, dt, tau, drive, stride=1):
    """deterministic RK4 of the full law (batched)."""
    e = np.array(e0, float, copy=True); s = np.array(s0, float, copy=True)
    m = int(round(T_end / dt)); As = [(e * S.a) @ S.K]; Ss = [s.copy()]
    for k in range(m):
        k1 = S.full_drift(e, s, gamma, tau, drive)
        k2 = S.full_drift(e + 0.5 * dt * k1[0], s + 0.5 * dt * k1[1], gamma, tau, drive)
        k3 = S.full_drift(e + 0.5 * dt * k2[0], s + 0.5 * dt * k2[1], gamma, tau, drive)
        k4 = S.full_drift(e + dt * k3[0], s + dt * k3[1], gamma, tau, drive)
        e = e + dt / 6 * (k1[0] + 2 * k2[0] + 2 * k3[0] + k4[0])
        s = s + dt / 6 * (k1[1] + 2 * k2[1] + 2 * k3[1] + k4[1])
        if (k + 1) % stride == 0:
            As.append((e * S.a) @ S.K); Ss.append(s.copy())
    return np.array(As), np.array(Ss), e, s


def rk4_Z(S, A0, s0, gamma, T_end, dt, tau0, drive, stride=1):
    A = np.array(A0, float, copy=True); s = np.array(s0, float, copy=True)
    m = int(round(T_end / dt)); As = [A.copy()]; Ss = [s.copy()]
    for k in range(m):
        k1 = S.Z_drift(A, s, gamma, tau0, drive)
        k2 = S.Z_drift(A + 0.5 * dt * k1[0], s + 0.5 * dt * k1[1], gamma, tau0, drive)
        k3 = S.Z_drift(A + 0.5 * dt * k2[0], s + 0.5 * dt * k2[1], gamma, tau0, drive)
        k4 = S.Z_drift(A + dt * k3[0], s + dt * k3[1], gamma, tau0, drive)
        A = A + dt / 6 * (k1[0] + 2 * k2[0] + 2 * k3[0] + k4[0])
        s = s + dt / 6 * (k1[1] + 2 * k2[1] + 2 * k3[1] + k4[1])
        if (k + 1) % stride == 0:
            As.append(A.copy()); Ss.append(s.copy())
    return np.array(As), np.array(Ss)


# ---------------- continuation of resting states ----------------
def continue_branch(S, d, A0, g0, dg_dir, g_min, g_max, ds=0.02, max_steps=4000, amp_min=1e-4):
    """Pseudo-arclength continuation of F(A, g) = g G(A; d) - A = 0 in R^(n+1), with A scaled by
    feed (x = A/feed, so a level sending is x = const).  Starts at the solution (A0, g0), initial
    direction in g given by dg_dir (+1 / -1).  Stops when g leaves [g_min, g_max] or the max
    sending falls below amp_min.  Returns list of (g, A, perron, maxsend)."""
    n = S.n; f = S.feed

    def F(x, g):
        A = x * f
        return (g * S.G(A, d) - A) / f

    def J(x, g):
        A = x * f
        Jg = (g * S.jacG(A, d) - np.eye(n))          # dF_A/dA
        JA = Jg * f[None, :] / f[:, None]             # chain to x, row scale
        Jgam = S.G(A, d) / f
        return JA, Jgam

    x = A0 / f; g = g0
    # tangent
    JA, Jgam = J(x, g)
    tx = np.linalg.solve(JA, -Jgam)
    t = np.concatenate([tx, [1.0]]); t *= dg_dir / np.linalg.norm(t) * np.sign(t[-1])
    out = []
    for step in range(max_steps):
        A = x * f
        pr = float(np.max(np.abs(np.linalg.eigvals(g * S.jacG(A, d)))))
        e = S.rest_e(A, g, d)
        out.append((g, A.copy(), pr, float(e.max())))
        if g < g_min or g > g_max or e.max() < amp_min:
            break
        # predictor
        y = np.concatenate([x, [g]]) + ds * t
        # corrector (Newton on [F; t.(y - y_pred)] )
        yp = y.copy()
        ok = False
        for it in range(30):
            xx, gg = y[:n], y[n]
            JA, Jgam = J(xx, gg)
            Fv = F(xx, gg)
            Mx = np.zeros((n + 1, n + 1)); Mx[:n, :n] = JA; Mx[:n, n] = Jgam; Mx[n, :] = t
            rhs = -np.concatenate([Fv, [t @ (y - yp)]])
            dy = np.linalg.solve(Mx, rhs)
            y = y + dy
            if np.max(np.abs(dy)) < 1e-12 * max(1.0, np.max(np.abs(y))):
                ok = True
                break
        if not ok:
            ds *= 0.5
            if ds < 1e-6:
                break
            continue
        # new tangent: null vector of [JA Jgam], oriented along t
        xx, gg = y[:n], y[n]
        JA, Jgam = J(xx, gg)
        Mx = np.zeros((n + 1, n + 1)); Mx[:n, :n] = JA; Mx[:n, n] = Jgam; Mx[n, :] = t
        tn = np.linalg.solve(Mx, np.concatenate([np.zeros(n), [1.0]]))
        tn /= np.linalg.norm(tn)
        if tn @ t < 0:
            tn = -tn
        t = tn
        x, g = xx, gg
        x = np.maximum(x, 0.0)
    return out


def folds(branch):
    """gains where g turns along the branch (sign change of successive dg)."""
    gs = np.array([b[0] for b in branch])
    dg = np.diff(gs)
    idx = np.where(np.sign(dg[1:]) * np.sign(dg[:-1]) < 0)[0] + 1
    return [(int(i), float(gs[i])) for i in idx]


def refine_fold(S, d, A_guess, g_guess):
    """Solve F = 0, det-free fold condition via extended system F=0, J v = 0, |v|=1 (Newton,
    numerical Jacobian of the extended system).  Returns g_fold, A_fold."""
    n = S.n; f = S.feed
    JA0 = S.jacG(A_guess, d) * g_guess - np.eye(n)
    w, V = np.linalg.eig(JA0)
    k = np.argmin(np.abs(w)); v = np.real(V[:, k]); v /= np.linalg.norm(v)
    y = np.concatenate([A_guess / f, v, [g_guess]])

    def H(y):
        x = y[:n]; v = y[n:2 * n]; g = y[-1]
        A = x * f
        F = (g * S.G(A, d) - A) / f
        Jx = (g * S.jacG(A, d) - np.eye(n)) * f[None, :] / f[:, None]
        return np.concatenate([F, Jx @ v, [v @ v - 1.0]])

    for it in range(60):
        h0 = H(y)
        Jm = np.empty((len(y), len(y)))
        for k in range(len(y)):
            hk = 1e-7 * max(1.0, abs(y[k]))
            yp = y.copy(); yp[k] += hk; ym = y.copy(); ym[k] -= hk
            Jm[:, k] = (H(yp) - H(ym)) / (2 * hk)
        dy = np.linalg.lstsq(Jm, -h0, rcond=None)[0]
        y = y + dy
        if np.max(np.abs(dy)) < 1e-12:
            break
    return float(y[-1]), y[:n] * f, float(np.max(np.abs(H(y))))


# ---------------- Tikhonov least-squares forecaster family ----------------
# One estimator family for every description: Tikhonov-regularised linear least squares on the
# features [x, x^2] (each column standardised), the penalty picked from a fixed grid on the last
# 20% of the training rows.  Plain linear algebra (SVD), deterministic.
TIK_GRID = 10.0 ** np.arange(-6, 4)


def _quad(X):
    X = np.atleast_2d(X)
    return np.hstack([X, X * X])


def tikhonov_build(X, y):
    F = _quad(X)
    mu = F.mean(0); sd = F.std(0) + 1e-12
    Fs = (F - mu) / sd
    ym = float(y.mean()); yc = y - ym
    m = len(y); k = int(0.8 * m)
    Ut, st, Vt = np.linalg.svd(Fs[:k], full_matrices=False)
    uty = Ut.T @ yc[:k]
    best = None
    for lam in TIK_GRID * k:
        w = Vt.T @ (st / (st ** 2 + lam) * uty)
        err = np.mean((Fs[k:] @ w - yc[k:]) ** 2)
        if best is None or err < best[0]:
            best = (err, lam)
    lam = best[1] * m / k
    U2, s2, V2 = np.linalg.svd(Fs, full_matrices=False)
    w = V2.T @ (s2 / (s2 ** 2 + lam) * (U2.T @ yc))
    return {"mu": mu, "sd": sd, "w": w, "ym": ym, "lam": lam}


def tikhonov_apply(model, X):
    return ((_quad(X) - model["mu"]) / model["sd"]) @ model["w"] + model["ym"]


def em_path(S, e0, s0, gamma_fn, t_end, dt, tau, drive, noise, seed, t0=0.0):
    """Euler-Maruyama returning the final full state and the path of total sending Y(t) and of
    A(t) (every step).  Same noise stream convention as em_batch."""
    rng = np.random.default_rng(seed)
    e = np.array(e0, float, copy=True); s = np.array(s0, float, copy=True)
    M, P = e.shape; n = s.shape[1]; m = int(round(t_end / dt)); sq = math.sqrt(dt)
    As = [(e * S.a) @ S.K]
    for k in range(m):
        t = t0 + k * dt
        de, ds = S.full_drift(e, s, gamma_fn(t), tau, drive)
        if noise > 0:
            xi = rng.standard_normal((M, P + n))
            e = e + dt * de + noise * sq * xi[:, :P]; s = s + dt * ds + noise * sq * xi[:, P:]
        else:
            e = e + dt * de; s = s + dt * ds
        As.append((e * S.a) @ S.K)
    return e, s, np.array(As)
