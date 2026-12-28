"""Two homodyne readings, one port, and the sign of a hidden coupling.

The proof is [`theory/acquisition/temporal-fold.md`](../../theory/acquisition/temporal-fold.md).

The generator is the bridge split on two modes. ``T = |1><2| + |2><1|``,

    A(g) = k I - g T + i Ω T.

The product of the off-diagonal entries is ``(g - iΩ)²``, whose imaginary part
``-2gΩ`` flips with ``g``. The stationary law of either mode does not.

A homodyne at the first mode uses the engine's passive tap: retained power
``ζ``, output ``y = √(1-ζ) Q + ξ`` with ``Q = √2 Re(e^{-iφ} α₁)`` and vacuum
``ξ ~ N(0, 1/2)``. The tap multiplies the retained mode by ``√ζ`` before the
wait. At phase ``0`` the regression of the later reading on the first is even
in ``g``. At phase ``π/2`` it is odd. If ``Ω = 0`` the odd part is identically
zero: a sign flip of the hidden mode cannot be told from a sign flip of ``g``.

Conditional on ``g``, the calibrated sum and difference are independent Gaussian
ports. Two independent episodes supply the two values per port for the
squared-energy comparison coin. ``P(plus wins | g) = (1 + r_g) / 2`` with
``r_{-g} = -r_g``.
"""
from __future__ import annotations

import math

import numpy as np
from scipy.linalg import expm, solve_continuous_lyapunov

from engine.coherent_bridge.probability_fold import binary_entropy, plus_win_probability

_T = np.array([[0.0, 1.0], [1.0, 0.0]], dtype=complex)


def generator(damping: float, coupling: float, mixing: float) -> np.ndarray:
    """``A = k I - g T + i Ω T`` on the two modes."""
    if damping <= 0.0:
        raise ValueError("damping k must be positive")
    return damping * np.eye(2, dtype=complex) - coupling * _T + 1j * mixing * _T


def stationary_covariance(damping: float, coupling: float, mixing: float) -> np.ndarray:
    """Solution of ``A C + C A† = I``. The (1, 1) entry is even in ``g``."""
    drive = np.eye(2, dtype=complex)
    return solve_continuous_lyapunov(generator(damping, coupling, mixing), drive)


def temporal_regression(
    coupling: float,
    *,
    damping: float = 1.0,
    mixing: float = 1.0,
    zeta: float = 0.5,
    delay: float = 1.0,
    phase: float = math.pi / 2,
) -> dict:
    """Regression of the second homodyne on the first, and the fold coin.

    ``kappa`` is ``E[Y_later | Y_first = y] / y``. ``correlation`` is the
    correlation of the two readings. Both hypotheses share the marginal
    variance of ``Y_first``, so a single reading has no information about
    the sign.
    """
    if not 0.0 <= zeta < 1.0:
        raise ValueError("retained power zeta must lie in [0, 1)")
    if delay < 0.0:
        raise ValueError("delay must be nonnegative")
    covariance = stationary_covariance(damping, coupling, mixing)
    level = float(np.real(covariance[0, 0]))
    gain = math.sqrt(1.0 - zeta)
    variance_first = (1.0 - zeta) * level + 0.5
    slope = gain * covariance[:, 0] / math.sqrt(2.0) / variance_first
    retained = np.diag([math.sqrt(zeta), 1.0]).astype(complex)
    propagated = expm(-generator(damping, coupling, mixing) * delay) @ retained @ slope
    kappa = gain * math.sqrt(2.0) * float(np.real(np.exp(-1j * phase) * propagated[0]))
    tapped = covariance.copy()
    scale = math.sqrt(zeta)
    tapped[0, 0] *= zeta
    tapped[0, 1] *= scale
    tapped[1, 0] *= scale
    flow = generator(damping, coupling, mixing)
    propagator = expm(-flow * delay)
    evolved = (
        propagator @ tapped @ propagator.conj().T
        + covariance
        - propagator @ covariance @ propagator.conj().T
    )
    variance_later = (1.0 - zeta) * float(np.real(evolved[0, 0])) + 0.5
    covariance_readings = kappa * variance_first
    correlation = covariance_readings / math.sqrt(variance_first * variance_later)
    return {
        "kappa": kappa,
        "variance_first": variance_first,
        "variance_later": variance_later,
        "correlation": correlation,
        "plus_win_probability": plus_win_probability(correlation),
    }


def score_temporal_sign(readings: np.ndarray, magnitude: float = 0.2) -> dict:
    """Score independent (phase-zero, phase-pi/2) tap pairs under the calibrated sign hypotheses.

    Each row starts at stationarity, with retention 1/2 and delay 1.
    Returns log likelihood odds for positive coupling and its posterior under equal priors.
    """
    pairs = np.asarray(readings, dtype=float)
    if pairs.ndim != 2 or pairs.shape[1] != 2 or not len(pairs) or not np.all(np.isfinite(pairs)):
        raise ValueError("readings must be a nonempty array of finite first/later pairs")
    if not math.isfinite(magnitude) or not 0.0 < magnitude < 1.0:
        raise ValueError("coupling magnitude must lie in (0, 1) at unit damping")
    law = temporal_regression(magnitude)
    rho = law["correlation"]
    first = pairs[:, 0] / math.sqrt(law["variance_first"])
    later = pairs[:, 1] / math.sqrt(law["variance_later"])
    odds = 2.0 * rho / (1.0 - rho * rho) * float(first @ later)
    if not math.isfinite(odds):
        raise ValueError("readings exceed the numerical range of the likelihood")
    exp_negative_abs = math.exp(-abs(odds))
    posterior = (1.0 if odds >= 0.0 else exp_negative_abs) / (1.0 + exp_negative_abs)
    return {
        "log_odds_positive": odds,
        "posterior_positive": posterior,
        "posterior_entropy_bits": binary_entropy(posterior),
        "episodes": len(pairs),
        "homodyne_readings": int(pairs.size),
    }
