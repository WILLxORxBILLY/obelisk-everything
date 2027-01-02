"""The persistent constraint field, as built in the shared conversation's third answer.

Interior: one field x on the span V of the cells' interior modes. Its coefficients are on the
orthonormal tile basis of `cone.py`, so x is an explicit field behind Gamma.

Exterior: at each fixed cell i, the evidence it retains (n_i observations with sum s_i), its
return r_i = <phi_i, x>, and its emission e_i, which it writes back through its own footprint.

Gaussian law, with w_i = n_i / R_i, u_i = s_i / R_i and W = diag(w):

    r = B* x,    e = u - W r,    dx/dt = -lam x + B e

Binary law, with a fixed logit baseline b_i per cell and s_i successes in n_i trials:

    e_i = s_i - n_i sigmoid(b_i + r_i),    dx/dt = -lam x + B e

Two clocks. An arrival changes the evidence once (`observe`). Relaxation reconciles the field
with the evidence it already has (`relax_local`). Relaxing longer adds no evidence.
"""
import numpy as np
from scipy.linalg import cholesky, expm
from scipy.special import expit
from scipy.stats import norm


def _steps(duration, dt):
    """Number of steps of about dt that cover duration exactly."""
    ratio = duration / dt
    return max(1, int(round(ratio)) if abs(ratio - round(ratio)) < 1e-9 else int(np.ceil(ratio)))


# ---------------------------------------------------------------- Gaussian law

class GaussianField:
    """Retained evidence at the cells, a shared interior field, and the reciprocal loop."""

    def __init__(self, B, lam=1.0, R=1.0):
        self.B = np.asarray(B, dtype=float)
        self.T, self.N = self.B.shape
        self.lam = float(lam)
        self.R = np.broadcast_to(np.asarray(R, dtype=float), (self.N,)).copy()
        self.n = np.zeros(self.N)
        self.s = np.zeros(self.N)
        self.x = np.zeros(self.T)
        # Each cell touches only the interior addresses behind its own footprint.
        self._idx = [np.flatnonzero(self.B[:, i]) for i in range(self.N)]
        self._val = [self.B[self._idx[i], i] for i in range(self.N)]

    # The arrival clock: evidence changes once per genuine observation.
    def observe(self, i, y):
        self.n[i] += 1.0
        self.s[i] += float(y)

    @property
    def w(self):
        return self.n / self.R

    @property
    def u(self):
        return self.s / self.R

    # The loop, cell by cell: read your own return, compare it with your evidence, write back.
    def emissions(self, x):
        r = np.array([self._val[i] @ x[self._idx[i]] for i in range(self.N)])
        return self.u - self.w * r, r

    def rhs_local(self, x, source=None):
        e, _ = self.emissions(x)
        out = -self.lam * x
        for i in range(self.N):
            if e[i] != 0.0:
                out[self._idx[i]] += e[i] * self._val[i]
        if source is not None:
            out = out + source
        return out

    def stiffness(self):
        return float(np.max(np.linalg.eigvalsh(self.Q())))

    def relax_local(self, duration, x0=None, dt=None, record_every=None, source=None):
        """Integrate the local loop with fourth-order Runge-Kutta. Returns the final field and,
        if asked, a record of (time, field, returns, emissions) along the way."""
        x = (self.x if x0 is None else np.asarray(x0, dtype=float)).copy()
        if dt is None:
            dt = min(0.01, 0.2 / self.stiffness())
        steps = _steps(duration, dt)
        dt = duration / steps
        record = []
        for k in range(steps + 1):
            if record_every and k % record_every == 0:
                e, r = self.emissions(x)
                record.append((k * dt, x.copy(), r, e))
            if k == steps:
                break
            k1 = self.rhs_local(x, source)
            k2 = self.rhs_local(x + 0.5 * dt * k1, source)
            k3 = self.rhs_local(x + 0.5 * dt * k2, source)
            k4 = self.rhs_local(x + dt * k3, source)
            x = x + dt * (k1 + 2 * k2 + 2 * k3 + k4) / 6
        self.x = x
        return x, record

    # Closed forms, used only to check the loop.
    def Q(self):
        return self.lam * np.eye(self.T) + (self.B * self.w) @ self.B.T

    def equilibrium(self):
        """m = Q^-1 B u and P = Q^-1: the Gaussian posterior mean and covariance."""
        Q = self.Q()
        P = np.linalg.inv(Q)
        P = 0.5 * (P + P.T)
        return P @ (self.B @ self.u), P

    def exact(self, x0, t):
        """dx/dt = -Q (x - m) has x(t) = m + exp(-Q t) (x0 - m)."""
        m, _ = self.equilibrium()
        return m + expm(-self.Q() * t) @ (np.asarray(x0, dtype=float) - m)

    def energy(self, x, ys=None):
        """lam/2 |x|^2 + sum_i (n_i w-weighted squared residuals), up to a constant.

        With sufficient statistics, sum_k (y_ik - r_i)^2 / (2 R_i) equals
        (n_i r_i^2 - 2 s_i r_i) / (2 R_i) plus a constant that does not depend on x."""
        r = self.B.T @ x
        return 0.5 * self.lam * x @ x + np.sum((self.n * r * r - 2 * self.s * r) / (2 * self.R))

    def gradient(self, x):
        r = self.B.T @ x
        return self.lam * x - self.B @ (self.u - self.w * r)


def gram(B):
    return B.T @ B


def return_rhs(r, K, lam, u, w):
    """The exact return dynamics: dr/dt = -lam r + K (u - W r), on the cells alone."""
    return -lam * r + K @ (u - w * r)


def relax_returns(r0, K, lam, u, w, duration, dt):
    steps = _steps(duration, dt)
    dt = duration / steps
    r = np.asarray(r0, dtype=float).copy()
    out = [r.copy()]
    for _ in range(steps):
        k1 = return_rhs(r, K, lam, u, w)
        k2 = return_rhs(r + 0.5 * dt * k1, K, lam, u, w)
        k3 = return_rhs(r + 0.5 * dt * k2, K, lam, u, w)
        k4 = return_rhs(r + dt * k3, K, lam, u, w)
        r = r + dt * (k1 + 2 * k2 + 2 * k3 + k4) / 6
        out.append(r.copy())
    return r, out


def sequential_posterior(B, lam, R, observations):
    """Independent inference: one rank-one Kalman update per observation, in tile space."""
    B = np.asarray(B, dtype=float)
    T, N = B.shape
    R = np.broadcast_to(np.asarray(R, dtype=float), (N,))
    m = np.zeros(T)
    P = np.eye(T) / lam
    for i, y in observations:
        h = B[:, i]
        Ph = P @ h
        S = h @ Ph + R[i]
        k = Ph / S
        m = m + k * (y - h @ m)
        P = P - np.outer(k, Ph)
        P = 0.5 * (P + P.T)
    return m, P


# ---------------------------------------------------------------- what the exterior can read

def exterior_belief(B, m, P):
    """mu = B* m and Sigma = B* P B: the joint belief about the returns."""
    return B.T @ m, B.T @ P @ B


def reconstruct(B, mu, Sigma):
    """On V, with L = B K^+, the exterior belief returns the interior one: m = L mu, P_V = L Sigma L*."""
    L = B @ np.linalg.pinv(gram(B))
    return L @ mu, L @ Sigma @ L.T


def projector(B):
    """The orthogonal projector onto V = span of the modes."""
    return B @ np.linalg.pinv(gram(B)) @ B.T


def transfer(mu, Sigma, R, i):
    """For a new observation at cell i: gain to every cell, expected squared-error reduction
    there, and information gained about the field, in bits."""
    S = Sigma[i, i] + R
    gain = Sigma[:, i] / S
    reduction = Sigma[:, i] ** 2 / S
    bits = 0.5 * np.log2(1.0 + Sigma[i, i] / R)
    return gain, reduction, bits


def gain_benefit(g, cross, S):
    """Expected improvement from applying gain g: 2 g E[err_j nu] - g^2 E[nu^2]."""
    return 2.0 * g * cross - g * g * S


def decision_probability(mu_j, var_j, threshold):
    """p = Phi((mu_j - theta) / sqrt(Sigma_jj)): the probability that cell j's reading exceeds theta."""
    return norm.cdf((mu_j - threshold) / np.sqrt(var_j))


def gaussian_entropy_bits(P):
    """Differential entropy of N(., P) in bits, up to the constant that cancels in differences."""
    L = cholesky(0.5 * (P + P.T), lower=True)
    return np.sum(np.log(np.diag(L))) / np.log(2.0)


# ---------------------------------------------------------------- binary law

class BinaryField:
    """Retained successes and trials at the cells; the field is a regularized logistic MAP."""

    def __init__(self, B, lam=1.0, baseline=0.0):
        self.B = np.asarray(B, dtype=float)
        self.T, self.N = self.B.shape
        self.lam = float(lam)
        self.b = np.broadcast_to(np.asarray(baseline, dtype=float), (self.N,)).copy()
        self.n = np.zeros(self.N)
        self.s = np.zeros(self.N)
        self.x = np.zeros(self.T)

    def observe(self, i, y):
        self.n[i] += 1.0
        self.s[i] += float(y)

    def emissions(self, x):
        r = self.B.T @ x
        return self.s - self.n * expit(self.b + r), r

    def rhs(self, x):
        e, _ = self.emissions(x)
        return -self.lam * x + self.B @ e

    def loss(self, x):
        """lam/2 |x|^2 + sum_i [n_i log(1 + exp(b_i + r_i)) - s_i (b_i + r_i)]."""
        z = self.b + self.B.T @ x
        return 0.5 * self.lam * x @ x + np.sum(self.n * np.logaddexp(0.0, z) - self.s * z)

    def hessian(self, x):
        z = self.b + self.B.T @ x
        p = expit(z)
        return self.lam * np.eye(self.T) + (self.B * (self.n * p * (1 - p))) @ self.B.T

    def relax(self, duration, x0=None, dt=0.01):
        x = (self.x if x0 is None else np.asarray(x0, dtype=float)).copy()
        steps = _steps(duration, dt)
        dt = duration / steps
        for _ in range(steps):
            k1 = self.rhs(x)
            k2 = self.rhs(x + 0.5 * dt * k1)
            k3 = self.rhs(x + 0.5 * dt * k2)
            k4 = self.rhs(x + dt * k3)
            x = x + dt * (k1 + 2 * k2 + 2 * k3 + k4) / 6
        self.x = x
        return x

    def newton(self, x0=None, tol=1e-14, max_iter=100):
        """Damped Newton: halve a step until the loss does not rise, so it cannot diverge."""
        x = np.zeros(self.T) if x0 is None else np.asarray(x0, dtype=float).copy()
        value = self.loss(x)
        for _ in range(max_iter):
            step = np.linalg.solve(self.hessian(x), self.rhs(x))  # rhs = -grad loss
            t = 1.0
            while self.loss(x + t * step) > value and t > 1e-12:
                t *= 0.5
            x = x + t * step
            value = self.loss(x)
            if np.max(np.abs(t * step)) < tol:
                break
        return x

    def proximal_step(self, x, tau):
        """One implicit step: argmin over z of loss(z) + |z - x|^2 / (2 tau), by Newton."""
        z = x.copy()
        for _ in range(100):
            grad = -self.rhs(z) + (z - x) / tau
            step = np.linalg.solve(self.hessian(z) + np.eye(self.T) / tau, -grad)
            z = z + step
            if np.max(np.abs(step)) < 1e-15:
                break
        return z


# ---------------------------------------------------------------- comparators

def write_once(B, lam_retain, gain, observations, exposure=1.0, baseline=None, binary=False):
    """The earlier loop: each arrival writes its residual once, through its own footprint,
    and old observations never emit again. This keeps the corrections, not the constraints.

    During one unit of exposure the arriving cell reads continuously and writes
    gain * (y - its prediction); for the Gaussian case its return relaxes toward y.
    """
    B = np.asarray(B, dtype=float)
    T, N = B.shape
    b = np.zeros(N) if baseline is None else np.asarray(baseline, dtype=float)
    x = np.zeros(T)
    for i, y in observations:
        x = lam_retain * x
        phi = B[:, i]
        steps = 200
        dt = exposure / steps
        for _ in range(steps):
            r = phi @ x
            pred = expit(b[i] + r) if binary else r
            x = x + dt * gain * (y - pred) * phi
    return x


def overlap_recurrence(K, lam_retain, gain, observations, baseline):
    """The earlier loop on the cells alone: r_{t+1} = lam r_t + K a_t, with a nonlinear emission."""
    N = K.shape[0]
    r = np.zeros(N)
    for i, y in observations:
        a = gain * (y - expit(baseline[i] + r[i]))
        r = lam_retain * r + K[:, i] * a
    return r


def explicit_once(B, lam_retain, gain, observations, baseline):
    """The same earlier loop on the explicit field, for comparison with `overlap_recurrence`."""
    T, N = B.shape
    x = np.zeros(T)
    for i, y in observations:
        a = gain * (y - expit(baseline[i] + B[:, i] @ x))
        x = lam_retain * x + B[:, i] * a
    return B.T @ x
