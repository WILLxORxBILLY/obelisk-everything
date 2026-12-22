"""Geometric sampling laws and exact volume factorizations for the Obelisk cone.

Under the canonical Euclidean volume dV = r dr dtheta dD:
- Exterior domain C_ext = {0 < D < r < 1, 0 <= theta < 2*pi}:
    u = D/r = exp(-l) => dV = r^2 dr dtheta du
    Uniform volume sampling => u ~ Uniform(0, 1) => l = -log(D/r) ~ Exponential(1).
- Interior domain C_int = {0 < r < D < 1, 0 <= theta < 2*pi}:
    t = log(D/r) => dV = D^2 exp(-2t) dD dtheta dt
    Uniform volume sampling => t ~ Exponential(2).
- Reflection Phi(r, theta, D) = (D, theta, r) maps exterior points to interior points with t = l.
    Reflected exterior has t ~ Exponential(1).
- Exact relative entropy:
    D_KL(nu || mu_I) = 1 - log(2) nats.
    D_KL(mu_I || nu) = log(2) - 1/2 nats.
- Optimal Bayes discrimination threshold t* = log(2) yields exact 5/8 (62.5%) per-sample accuracy.

Python stdlib only.
"""

import math
from fractions import Fraction
from numbers import Real
from typing import Tuple

from .canon_model import Point, TWO_PI, InvalidCoordinateError, OutOfDomainError


def exterior_volume() -> float:
    """Exact exterior cell volume: 2*pi/3."""
    return 2 * math.pi / 3.0


def interior_volume() -> float:
    """Exact interior cell volume: pi/3."""
    return math.pi / 3.0


def exterior_log_separation(r: float, h: float) -> float:
    """Logarithmic relational length l = -log(D/r) = log(r/D) for exterior points 0 < D < r < 1."""
    D = 1.0 - h
    if not (0.0 < D < r < 1.0):
        raise OutOfDomainError("exterior_log_separation requires 0 < 1-h < r < 1, got r=%r, h=%r (D=%r)" % (r, h, D))
    return math.log(r / D)


def interior_log_separation(r: float, h: float) -> float:
    """Logarithmic relational length t = log(D/r) for interior points 0 < r < D < 1."""
    D = 1.0 - h
    if not (0.0 < r < D < 1.0):
        raise OutOfDomainError("interior_log_separation requires 0 < r < 1-h < 1, got r=%r, h=%r (D=%r)" % (r, h, D))
    return math.log(D / r)


def forward_kl_divergence() -> float:
    """Exact KL divergence D_KL(nu || mu_I) = 1 - log(2) nats."""
    return 1.0 - math.log(2.0)


def reverse_kl_divergence() -> float:
    """Exact reverse KL divergence D_KL(mu_I || nu) = log(2) - 1/2 nats."""
    return math.log(2.0) - 0.5


def bayes_threshold() -> float:
    """Exact optimal decision boundary for equal priors: t* = log(2)."""
    return math.log(2.0)


def bayes_accuracy() -> float:
    """Exact per-sample Bayes classification accuracy: 5/8 = 0.625."""
    return 0.625


def sample_exterior_point(rng) -> Tuple[Point, float]:
    """Sample a point uniformly from the exterior cell volume C_ext.

    Returns (Point(r, theta, h), l) where l = -log(D/r) ~ Exponential(1).
    Algorithm using factorized volume dV = (3*r^2 dr) * (dtheta / 2*pi) * du:
      1. r = U_1^(1/3)
      2. theta = 2*pi * U_2
      3. u = U_3 ~ Uniform(0, 1)
      4. D = r * u, h = 1 - D
      5. l = -log(u)
    """
    u1 = rng.random()
    u2 = rng.random()
    u3 = rng.random()

    r = math.pow(u1, 1.0 / 3.0)
    theta = TWO_PI * u2
    u = u3
    D = r * u
    h = 1.0 - D
    l = -math.log(u)
    return Point(r, theta, h), l


def sample_interior_point(rng) -> Tuple[Point, float]:
    """Sample a point uniformly from the interior cell volume C_int.

    Returns (Point(r, theta, h), t) where t = log(D/r) ~ Exponential(2).
    Algorithm using factorized volume dV = (3*D^2 dD) * (dtheta / 2*pi) * (2*e^(-2t) dt):
      1. D = U_1^(1/3)
      2. theta = 2*pi * U_2
      3. t = -0.5 * log(U_3) ~ Exponential(2)
      4. r = D * exp(-t)
      5. h = 1 - D
    """
    u1 = rng.random()
    u2 = rng.random()
    u3 = rng.random()

    D = math.pow(u1, 1.0 / 3.0)
    theta = TWO_PI * u2
    t = -0.5 * math.log(u3)
    r = D * math.exp(-t)
    h = 1.0 - D
    return Point(r, theta, h), t
