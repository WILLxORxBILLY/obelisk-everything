"""Orientation design and half-circle contrast Parseval energy module.

Implements the exact half-circle contrast operator:
    D_mu(theta) = \\int_{S^1} sgn(cos(phi - theta)) mu(dphi)
and the Parseval odd-harmonic energy identity:
    (1 / pi) \\int_0^pi D_mu(theta)^2 dtheta = (8 / pi^2) \\sum_{n odd, >= 1} |mu_hat(n)|^2 / n^2.

Checks the identities proved in theory/acquisition/orientation-design-invariance.md:
1. Invariance Theorem: An orientation design xi produces a rotation-invariant expected
   squared contrast for all measures mu iff xi mod pi is uniform (Fourier xi_hat(2k) = 0 for all k != 0).
2. Orthogonal Pair Failure Witness: p(phi) = (1 + eps*(cos(phi) + 3*cos(3*phi))) / (2*pi)
   has zero contrast at theta = 0 and theta = pi/2, and nonzero contrast at pi/4.
3. Antipodal Symmetry Blind Class: Any antipodally symmetric measure (R_pi mu = mu)
   has D_mu(theta) = 0 identically for all theta.
"""

from __future__ import annotations

import math
import operator
from typing import Callable, Sequence, Tuple


def sgn(x: float) -> float:
    """Standard signum function with sgn(0) = 0."""
    if x > 0.0:
        return 1.0
    elif x < 0.0:
        return -1.0
    return 0.0


def half_circle_contrast(
    density_fn: Callable[[float], float], theta: float, n_steps: int = 4000
) -> float:
    """Approximate D_mu(theta) by paired midpoint quadrature on the positive semicircle.

    Integrate p(phi) - p(phi + pi) for theta-pi/2 < phi < theta+pi/2.
    This avoids sampling the sign discontinuities and keeps antipodal points
    paired even when n_steps is odd. The evaluation count is n_steps rounded
    up to an even integer; density_fn receives angles in [0, 2*pi).
    """
    n_steps = operator.index(n_steps)
    if n_steps <= 0:
        raise ValueError("n_steps must be a positive integer")
    if not math.isfinite(theta):
        raise ValueError("theta must be finite")
    n_pairs = (n_steps + 1) // 2
    dphi = math.pi / n_pairs
    start = theta % math.tau - math.pi / 2.0

    def paired_density(i: int) -> float:
        phi = (start + (i + 0.5) * dphi) % math.tau
        return density_fn(phi) - density_fn((phi + math.pi) % math.tau)

    return dphi * math.fsum(paired_density(i) for i in range(n_pairs))


def mean_squared_contrast(
    density_fn: Callable[[float], float], n_thetas: int = 400, n_steps: int = 2000
) -> float:
    """Compute the uniform-axis contrast energy (1 / pi) \\int_0^pi D_mu(theta)^2 dtheta."""
    dtheta = math.pi / n_thetas
    acc_sq = 0.0
    for j in range(n_thetas):
        theta = (j + 0.5) * dtheta
        c = half_circle_contrast(density_fn, theta, n_steps=n_steps)
        acc_sq += (c * c) * dtheta
    return acc_sq / math.pi


def parseval_odd_harmonic_energy(
    odd_harmonic_weights: Sequence[Tuple[int, float, float]]
) -> float:
    """Compute analytical Parseval energy (8 / pi^2) \\sum_{n odd} |mu_hat(n)|^2 / n^2.

    odd_harmonic_weights is a sequence of tuples (n, a_n, b_n) where
    p(phi) = (1 / (2*pi)) * (1 + \\sum (a_n cos(n phi) + b_n sin(n phi))).
    Then |mu_hat(n)|^2 = (a_n^2 + b_n^2) / 4.
    """
    acc = 0.0
    for n, a_n, b_n in odd_harmonic_weights:
        if n % 2 != 1 or n < 1:
            raise ValueError(f"Harmonic degree n must be a positive odd integer, got {n}")
        mu_hat_sq = (a_n * a_n + b_n * b_n) / 4.0
        acc += mu_hat_sq / (n * n)
    return (8.0 / (math.pi * math.pi)) * acc


def orthogonal_witness_density(eps: float) -> Callable[[float], float]:
    """Return probability density p(phi) = (1 + eps * (cos(phi) + 3*cos(3*phi))) / (2*pi).

    Admissible for |eps| < 1/4 (guaranteeing p(phi) > 0 everywhere).
    """
    if abs(eps) >= 0.25:
        raise ValueError(f"Admissibility requires |eps| < 1/4 to ensure nonnegativity, got {eps}")

    def p(phi: float) -> float:
        return (1.0 + eps * (math.cos(phi) + 3.0 * math.cos(3.0 * phi))) / (2.0 * math.pi)

    return p


def orthogonal_witness_analytical_contrast(theta: float, eps: float) -> float:
    """Analytical contrast D(theta) = (2*eps / pi) * (cos(theta) - cos(3*theta))."""
    return (2.0 * eps / math.pi) * (math.cos(theta) - math.cos(3.0 * theta))


def quadrupole_density(eps: float) -> Callable[[float], float]:
    """Return antipodally symmetric density p(phi) = (1 + eps * cos(2*phi)) / (2*pi).

    Admissible for |eps| < 1. All odd harmonics vanish; D_mu(theta) = 0 identically.
    """
    if abs(eps) >= 1.0:
        raise ValueError(f"Admissibility requires |eps| < 1, got {eps}")

    def p(phi: float) -> float:
        return (1.0 + eps * math.cos(2.0 * phi)) / (2.0 * math.pi)

    return p
