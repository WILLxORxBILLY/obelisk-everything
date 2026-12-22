"""Local sampling overhead of sum/difference coactivity reconstruction against the best single port.

Model (``theory/acquisition/coactivity-overhead-bound.md``): orthonormal ``e, f``, ``T = e f^H + f e^H``,
``K_g = k0 I - g T``, a known Hermitian ``H`` whose spectral diameter is at most ``2 h``, and the
stationary covariance ``(K_g + iH) C + C (K_g - iH) = 2 k0 c I``. One fresh copy gives one reading
``Y_b ~ N(0, b^H C b + nu)``. With ``q = Re(e^H C f)`` and
``F_* = (1/2) sup_b [b^H C' b / (b^H C b + nu)]^2``,

    L(g) = 2 [ (I_e + I_f)/2 + nu ]^2  F_*(g) / q'(g)^2

is the delta-method variance of the optimally allocated sum/difference estimator times the best
one-port Fisher information. ``L >= 1`` always. It depends on the controls only through
``g / k0``, ``H / k0`` and ``mu = nu / c``.

This file holds the exact evaluator, the closed forms proved in the note, and the explicit
families that show which of them are sharp. ``C_INF`` is the contrast-only large-gap coefficient.
The full pair, which also keeps the total, has leading worst-case coefficient ``1`` and excess
``2`` over ``eta**2`` (``theory/acquisition/full-pair-ceiling.md``). Nothing here estimates
anything from readings; that is ``coactivity_acquisition.py``, which inverts the coactivity
identity and does not consume the total.
"""
from __future__ import annotations

import math
from typing import Dict, Tuple

import numpy as np
from scipy.linalg import eigh, solve_continuous_lyapunov

C_INF = (3.0 + 2.0 * math.sqrt(2.0)) / 4.0
"""``((1 + sqrt 2) / 2)^2``: the sharp large-``h / k0`` constant at ``g = 0`` (Theorem 3)."""

ETA_CRIT = 2.0 * math.sqrt(2.0)
"""``h / k0`` above which a third mode beats the two-mode law at ``g = 0`` (Theorem 2a)."""


# --------------------------------------------------------------------------------------------
# Exact evaluation
# --------------------------------------------------------------------------------------------

def coupling_template(e: np.ndarray, f: np.ndarray) -> np.ndarray:
    e = np.asarray(e, dtype=complex)
    f = np.asarray(f, dtype=complex)
    if abs(np.vdot(e, f)) > 1e-9 or abs(np.linalg.norm(e) - 1) > 1e-9 or abs(np.linalg.norm(f) - 1) > 1e-9:
        raise ValueError("e and f must be orthonormal")
    return np.outer(e, f.conj()) + np.outer(f, e.conj())


def stationary_pair(H: np.ndarray, g: float, e: np.ndarray, f: np.ndarray, *,
                    k0: float = 1.0, c: float = 1.0) -> Tuple[np.ndarray, np.ndarray, np.ndarray]:
    """``(T, C_g, dC_g/dg)`` from two Lyapunov solves. Requires ``|g| < k0``."""
    if not abs(g) < k0:
        raise ValueError("the stationary law needs |g| < k0")
    H = np.asarray(H, dtype=complex)
    n = H.shape[0]
    T = coupling_template(e, f)
    A = k0 * np.eye(n) - g * T + 1j * H
    C = solve_continuous_lyapunov(A, 2.0 * k0 * c * np.eye(n, dtype=complex))
    C = 0.5 * (C + C.conj().T)
    dC = solve_continuous_lyapunov(A, T @ C + C @ T)
    dC = 0.5 * (dC + dC.conj().T)
    return T, C, dC


def overhead(H: np.ndarray, g: float, e: np.ndarray, f: np.ndarray, *, nu: float,
             k0: float = 1.0, c: float = 1.0) -> Dict[str, object]:
    """The overhead ``L(g)`` and its three ingredients, with the best port."""
    e = np.asarray(e, dtype=complex)
    f = np.asarray(f, dtype=complex)
    _T, C, dC = stationary_pair(H, g, e, f, k0=k0, c=c)
    n = C.shape[0]
    q_prime = float(np.real(np.vdot(e, dC @ f)))
    intensity = 0.5 * float(np.real(np.vdot(e, C @ e) + np.vdot(f, C @ f)))
    lam, vec = eigh(dC, C + nu * np.eye(n))
    k = int(np.argmax(np.abs(lam)))
    port = vec[:, k] / np.linalg.norm(vec[:, k])
    fisher = 0.5 * float(lam[k]) ** 2
    value = 2.0 * (intensity + nu) ** 2 * fisher / q_prime ** 2
    return {"L": value, "q_prime": q_prime, "mean_intensity": intensity, "fisher": fisher,
            "port": port, "C": C, "dC": dC}


def overhead_at_zero(levels: np.ndarray, e: np.ndarray, f: np.ndarray, *, k0: float = 1.0) -> float:
    """``L(0)`` when ``H = diag(levels)`` and ``e, f`` are given in that eigenbasis.

    At ``g = 0``: ``C = c I`` and ``C' = (c / k0) X`` with ``X_jl = T_jl / (1 + i (w_j - w_l) / (2 k0))``,
    so ``L(0) = ( ||X||_op / (||X||_F^2 / 2) )^2``. Neither ``c`` nor ``nu`` enters.
    """
    w = np.asarray(levels, dtype=float) / k0
    T = coupling_template(e, f)
    X = T / (1.0 + 0.5j * (w[:, None] - w[None, :]))
    ev = np.linalg.eigvalsh(X)
    top = max(abs(float(ev[0])), abs(float(ev[-1])))
    return (top / (0.5 * float(np.sum(np.abs(X) ** 2)))) ** 2


# --------------------------------------------------------------------------------------------
# Theorem 1: two modes
# --------------------------------------------------------------------------------------------

def phi(x: float, mu: float) -> float:
    """``(1+x)(1+mu(1-x^2)) / ((1+x^2)(1+mu(1-x)))`` on ``0 <= x < 1``; ``mu = inf`` allowed."""
    if not 0.0 <= x < 1.0:
        raise ValueError("phi needs 0 <= x < 1")
    if math.isinf(mu):
        return (1.0 + x) ** 2 / (1.0 + x * x)
    return (1.0 + x) * (1.0 + mu * (1.0 - x * x)) / ((1.0 + x * x) * (1.0 + mu * (1.0 - x)))


def two_mode_rho(H2: np.ndarray, *, k0: float = 1.0) -> float:
    """``rho`` of a 2x2 ``H`` written in the ``(e, f)`` basis:

    ``rho^2 = 1 + [ (H_ee - H_ff)^2 / 4 + (Im H_ef)^2 ] / [ k0^2 + (Re H_ef)^2 ]``.
    """
    H2 = np.asarray(H2, dtype=complex)
    detune = 0.25 * float(np.real(H2[0, 0] - H2[1, 1])) ** 2 + float(np.imag(H2[0, 1])) ** 2
    return math.sqrt(1.0 + detune / (k0 * k0 + float(np.real(H2[0, 1])) ** 2))


def two_mode_overhead(g: float, rho: float, mu: float, *, k0: float = 1.0) -> float:
    """Exact ``L(g)`` of any two-mode instance: ``rho^2 phi(|g| / (k0 rho), mu)^2``."""
    return (rho * phi(abs(g) / (k0 * rho), mu)) ** 2


def two_mode_law(g: float, h: float, nu: float, *, k0: float = 1.0, c: float = 1.0) -> float:
    """Largest two-mode overhead under spectral diameter ``2 h``: ``rho = sqrt(1 + h^2 / k0^2)``."""
    return two_mode_overhead(g, math.sqrt(1.0 + (h / k0) ** 2), nu / c, k0=k0)


def commuting_overhead(g: float, *, noise: str = "infinite", k0: float = 1.0) -> float:
    """Overhead when ``[H, T] = 0``, any dimension. The spectrum of ``H`` cancels.

    Zero noise: ``((1+γ)/(1+γ²))²``. Infinite noise: ``((1+γ)²/(1+γ²))²``, with ``γ = |g|/k0``.
    Every finite noise ratio sits between them, so the value is strictly less than 4.
    """
    x = abs(g) / k0
    if not 0.0 <= x < 1.0:
        raise ValueError("commuting overhead needs |g| < k0")
    if noise == "zero":
        return ((1.0 + x) / (1.0 + x * x)) ** 2
    if noise == "infinite":
        return ((1.0 + x) ** 2 / (1.0 + x * x)) ** 2
    raise ValueError("noise must be 'zero' or 'infinite'")


def ancilla_wall(h: float, *, k0: float = 1.0) -> float:
    """Infinite-noise overhead of ``ancilla_family`` as ``g → k₀``.

    ``16 (4η⁴ + 3η² + 1 + √(16η⁶ + 17η⁴ + 6η² + 1))² / (9η⁴ + 8η² + 4)²``,
    ``η = h/k₀``. Equals 4 at ``η = 0`` and stays under ``5(1+η²)``.
    """
    if h < 0.0:
        raise ValueError("h must be nonnegative")
    z = (h / k0) ** 2
    rad = math.sqrt(((16.0 * z + 17.0) * z + 6.0) * z + 1.0)
    num = (4.0 * z + 3.0) * z + 1.0 + rad
    den = (9.0 * z + 8.0) * z + 4.0
    return 16.0 * num * num / (den * den)


def two_mode_uniform(g_star: float, h: float, nu: float, *, k0: float = 1.0, c: float = 1.0,
                     grid: int = 4001) -> float:
    """``max over |g| <= g_star`` of the two-mode law (a one-dimensional maximum)."""
    return max(two_mode_law(float(g), h, nu, k0=k0, c=c) for g in np.linspace(0.0, g_star, grid))


# --------------------------------------------------------------------------------------------
# Theorem 3: g = 0, every dimension
# --------------------------------------------------------------------------------------------

def zero_coupling_upper(h: float, *, k0: float = 1.0) -> float:
    """``U(s) = max_{0<=t<=1} (s + t^2) min{(1+t)^2, s + t^2} / (1 + t^2)^2`` with ``s = 1 + h^2/k0^2``.

    ``L(0) <= U(s)`` for every dimension and every admissible ``H``. ``s <= U(s) <= min(s^2, 2s,
    C_INF (s + 1))`` and ``U(s) / s -> C_INF``.
    """
    s = 1.0 + (h / k0) ** 2
    t = np.linspace(0.0, 1.0, 200001)
    vals = (s + t * t) * np.minimum((1.0 + t) ** 2, s + t * t) / (1.0 + t * t) ** 2
    return float(vals.max())


def zero_coupling_dimension_bound(h: float, n: int, *, k0: float = 1.0) -> float:
    """``L(0) <= 2 (n-1)/n (1 + h^2/k0^2)``; equality is attained for ``n = 2``."""
    return 2.0 * (n - 1) / n * (1.0 + (h / k0) ** 2)


def second_variation(h: float, level: float, *, k0: float = 1.0) -> float:
    """Largest eigenvalue of the per-mode second variation of ``log L(0)`` at the two-mode optimum.

    Adding a mode at ``H``-eigenvalue ``level`` in ``(-h, h)`` with tail amplitudes ``(e_j, f_j)``
    changes ``log L(0)`` by ``2 Q(e_j, f_j) + O(4)``. The returned number is ``2 lambda_max(Q)``,
    the best rate per unit ``|e_j|^2 + |f_j|^2``. It is positive exactly when
    ``(h^2 - level^2) / (4 k0^2) > 2``.
    """
    d_e, d_f, omega = _second_variation_form(h, level, k0)
    return 2.0 * (0.5 * (d_e + d_f) + math.sqrt(0.25 * (d_e - d_f) ** 2 + 0.25 * abs(omega) ** 2))


def _second_variation_form(h: float, level: float, k0: float) -> Tuple[float, float, complex]:
    """``Q(e_j, f_j) = d_e |e_j|^2 + d_f |f_j|^2 + Re(omega e_j conj(f_j))`` (note, section 3)."""
    a, th = 0.5 * h / k0, 0.5 * level / k0
    s = 1.0 + 4.0 * a * a
    tau = a * a - th * th
    d_e = 0.5 * (1.0 - s / (1.0 + (th - a) ** 2))
    d_f = 0.5 * (1.0 - s / (1.0 + (th + a) ** 2))
    return d_e, d_f, math.sqrt(s) * tau / complex(1.0 - tau, -2.0 * a)


def three_mode_family(h: float, eps: float, level: float = 0.0, *, k0: float = 1.0
                      ) -> Tuple[np.ndarray, np.ndarray, np.ndarray]:
    """``H = diag(-h, level, h)`` with ``e, f`` leaning by ``eps`` into the middle level (Theorem 2a).

    The lean ``(e_j, f_j)`` is the best direction of the second variation, scaled so that
    ``|e_j|^2 + |f_j|^2 = 2 eps^2``. Returns ``(levels, e, f)`` with exactly orthonormal ``e, f``, and
    ``log L(0) = log(1 + eta^2) + 2 second_variation(h, level) eps^2 + O(eps^4)``. At ``level = 0``
    the rate is ``2 eta^2 (sqrt(1 + eta^2) - 3) / (4 + eta^2)``.
    """
    d_e, d_f, omega = _second_variation_form(h, level, k0)
    form = np.array([[d_e, 0.5 * np.conj(omega)], [0.5 * omega, d_f]], dtype=complex)
    _, vec = np.linalg.eigh(form)
    ej, fj = math.sqrt(2.0) * eps * vec[:, -1]
    cross = np.conj(ej) * fj                      # sum_j conj(e_j) f_j, cancelled at second order
    e = np.array([1.0, ej, -0.5 * np.conj(cross)], dtype=complex)
    f = np.array([-0.5 * cross, fj, 1.0], dtype=complex)
    return np.array([-h, level, h]), e / np.linalg.norm(e), f / np.linalg.norm(f)


def comb_family(h: float, m: int, t: float = math.sqrt(2.0) - 1.0, *, k0: float = 1.0
                ) -> Tuple[np.ndarray, np.ndarray, np.ndarray]:
    """Extremal family for ``g = 0`` and large ``h / k0`` (Theorem 3).

    Levels ``-h``, ``+h`` and ``m`` equally spaced levels in ``[-h/2, h/2]``. With
    ``p = t / sqrt(1 + h^2/k0^2)``,
    ``e ~ |-> + (p/2)|+> + sqrt(p/m) sum_j |j>`` and ``f ~ |+> + (p/2)|-> - sqrt(p/m) sum_j |j>``,
    which are exactly orthogonal and share the norm ``1 + p/2``.
    """
    if m < 1:
        raise ValueError("the comb needs at least one middle level")
    eta = h / k0
    p = t / math.sqrt(1.0 + eta * eta)
    middle = np.linspace(-0.5 * h, 0.5 * h, m) if m > 1 else np.array([0.0])
    levels = np.concatenate(([-h], middle, [h]))
    e = np.zeros(m + 2)
    f = np.zeros(m + 2)
    e[0], e[-1], e[1:-1] = 1.0, 0.5 * p, math.sqrt(p / m)
    f[-1], f[0], f[1:-1] = 1.0, 0.5 * p, -math.sqrt(p / m)
    norm = 1.0 + 0.5 * p
    return levels, e / norm, f / norm


def comb_lower_bound(h: float, m: int, t: float = math.sqrt(2.0) - 1.0, *, k0: float = 1.0) -> float:
    """Proved lower bound on ``L(0)`` of ``comb_family`` (test port ``(|-> + conj(phi)|+>)/sqrt 2``)."""
    eta = h / k0
    s = 1.0 + eta * eta
    p = t / math.sqrt(s)
    # Spacing of the middle levels measured in G = H / (2 k0); sum_{jl} kappa_jl <= m (1 + pi^2 / (3 d^2)).
    cross = 1.0 if m == 1 else 1.0 + math.pi ** 2 / (3.0 * (0.5 * eta / (m - 1)) ** 2)
    num = (1.0 + 0.5 * p) ** 2 * (t + 1.0 + 0.25 * p * p)
    den = (t * t + (1.0 + 0.25 * p * p) ** 2 + 2.0 * t * math.sqrt(s) / (1.0 + eta * eta / 16.0)
           + 2.0 * t * t * cross / m)
    return s * (num / den) ** 2


# --------------------------------------------------------------------------------------------
# Theorem 2b: a soft-mode ancilla beats two modes at g != 0
# --------------------------------------------------------------------------------------------

def ancilla_family(h: float) -> Tuple[np.ndarray, np.ndarray, np.ndarray]:
    """Three modes ``(u_+, u_-, w)``: ``H = h (u_+ w^H + w u_+^H)``; ``u_-`` is left alone.

    Eigenvalues ``-h, 0, h``. Returns ``(H, e, f)`` with ``e, f = (u_+ +- u_-)/sqrt 2``.
    """
    H = np.zeros((3, 3), dtype=complex)
    H[0, 2] = H[2, 0] = h
    up = np.array([1.0, 0.0, 0.0], dtype=complex)
    um = np.array([0.0, 1.0, 0.0], dtype=complex)
    return H, (up + um) / math.sqrt(2.0), (up - um) / math.sqrt(2.0)


# --------------------------------------------------------------------------------------------
# Theorem 4: every g, every dimension
# --------------------------------------------------------------------------------------------

def beta_squared(x: float) -> float:
    """``||C'||_F^2 <= beta^2 q'`` in units ``k0 = c = 1`` with ``x = |g| / k0``: ``2 (1+x)^2 / (1-x)^3``."""
    return 2.0 * (1.0 + x) ** 2 / (1.0 - x) ** 3


def q_prime_lower(g: float, h: float, *, k0: float = 1.0, c: float = 1.0) -> float:
    """``q'(g) >= (c / k0) / ( (1+x) [ (1+x)^2 + eta^2 + x eta ] )``, ``x = |g|/k0``, ``eta = h/k0``."""
    x, eta = abs(g) / k0, h / k0
    return (c / k0) / ((1.0 + x) * ((1.0 + x) ** 2 + eta * eta + x * eta))


def universal_upper(g: float, h: float, nu: float, *, k0: float = 1.0, c: float = 1.0) -> float:
    """Dimension-free bound on ``L(g)`` for every admissible ``H``. Equals ``2 (1 + eta^2)`` at ``g = 0``.

    ``2 (1+x)^5 (1+mu(1-x))^2 / ((1-x)^5 (1+mu(1+x))^2) * [(1+x)^2 + eta^2 + x eta]``. It has the
    exact order ``1 + h^2/k0^2`` for fixed ``|g|/k0 < 1``. It is far from sharp in ``|g|/k0``.
    """
    x, eta, mu = abs(g) / k0, h / k0, nu / c
    floor = (1.0 + x) * (1.0 + mu * (1.0 - x)) / ((1.0 - x) * (1.0 + mu * (1.0 + x)))
    return floor ** 2 * beta_squared(x) * (1.0 + x) * ((1.0 + x) ** 2 + eta * eta + x * eta)


def zero_coupling_spectrum(levels: np.ndarray, e: np.ndarray, f: np.ndarray, *,
                           k0: float = 1.0) -> Dict[str, float]:
    """Spectrum of ``X`` at ``g = 0``, and the only window in which ``L(0)`` can exceed ``1 + η²``.

    ``levels`` are eigenvalues of ``H``. Then ``G = H / (2 k0)`` has gap ``η`` at most the
    diameter of ``levels`` divided by ``2 k0``, and ``X_jl = T_jl / (1 + i (θ_j − θ_l))``.
    With ``λ = ‖X‖_op``, ``y = Tr(X²)`` and ``s = 1 + η²``:

    - if ``λ ≤ 1/√s``, or ``λ ≥ 2/√s``, or the smallest eigenvalue of ``X`` is ``≤ −1/√s``,
      then ``4 λ² / y² ≤ s``;
    - a ratio above ``s`` forces ``1/√s < λ < 2/√s``, every other eigenvalue in ``(−1/√s, λ)``,
      and ``y < 2 λ / √s``.

    ``c_P = Tr(P X)`` is reported so the full-pair ratio
    ``R = 4 λ² / (y² + c_P²)`` can be compared on the same instance:
    ``R > s`` if and only if ``L/s − 1 > (c_P / y)²``.
    """
    w = np.asarray(levels, dtype=float) / k0
    eta = 0.5 * float(w.max() - w.min()) if len(w) else 0.0
    s = 1.0 + eta * eta
    T = coupling_template(e, f)
    X = T / (1.0 + 0.5j * (w[:, None] - w[None, :]))
    X = 0.5 * (X + X.conj().T)
    ev_raw = np.linalg.eigvalsh(X)
    mu_min = float(ev_raw[0])
    ev = ev_raw
    # Orient the norm-achieving eigenvalue to be positive. The opposite-sign
    # test must not reuse that same eigenvalue.
    if abs(float(ev[0])) > abs(float(ev[-1])):
        ev = -ev[::-1]
    lam = float(ev[-1])
    opposite = float(ev[0])
    y = float(np.real(np.trace(X @ X)))
    c_p = float(np.real(np.vdot(e, X @ e) + np.vdot(f, X @ f)))
    sqrt_s = math.sqrt(s)
    forced = lam <= 1.0 / sqrt_s or lam >= 2.0 / sqrt_s or opposite <= -1.0 / sqrt_s
    return {
        "eta": eta, "s": s, "lambda": lam, "mu_min": mu_min, "y": y, "c_P": c_p,
        "L": 4.0 * lam * lam / y / y, "forced": float(forced),
    }


def random_hamiltonian(n: int, h: float, rng: np.random.Generator) -> np.ndarray:
    """A random Hermitian matrix whose spectral diameter is exactly ``2 h``."""
    Z = rng.normal(size=(n, n)) + 1j * rng.normal(size=(n, n))
    H = Z + Z.conj().T
    ev = np.linalg.eigvalsh(H)
    spread = float(ev[-1] - ev[0])
    return H * (2.0 * h / spread) if spread > 0 else H
