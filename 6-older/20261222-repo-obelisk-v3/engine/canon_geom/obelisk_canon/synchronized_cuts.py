"""Finite checks for one parity family and one 4-angle family.

The tests establish three facts about these families. They do not prove a general
Fourier ceiling, fresh-query equivalence for every adaptive protocol, or that the
product statistic is minimal sufficient.
"""

from __future__ import annotations

import itertools
import math
from collections import defaultdict
from typing import Dict, List, Sequence, Tuple


def half_circle_cut(angle: float, phi: float) -> int:
    """Return 1 if angle is in the half-open arc [phi, phi + pi) mod 2pi, else 0."""
    return int((angle - phi) % (2.0 * math.pi) < math.pi)


def discrete_cut_eighths(angle_eighths: int, phi_eighths: int) -> int:
    """Cut indicator where a full turn is 8 units (angles in 0..7).

    Returns 1 if (angle - phi) % 8 < 4, else 0.
    """
    return int((angle_eighths - phi_eighths) % 8 < 4)


def binary_parity_joint_distribution(m: int, theta: float) -> Tuple[List[Tuple[int, ...]], List[float]]:
    """Return state vectors and probabilities for m-bit parity family with parameter theta in [-1, 1].

    P_theta(x) = 2^(-m) * (1 + theta * prod(x_i)), where x_i in {-1, 1}.
    """
    states = list(itertools.product((-1, 1), repeat=m))
    probs = [(1.0 + theta * math.prod(x)) / (2.0 ** m) for x in states]
    return states, probs


def quarter_angle_parity_joint_distribution(
    m: int, theta: float
) -> Tuple[List[Tuple[int, ...]], List[float]]:
    """Return state vectors (in eighth-turns: 0, 2, 4, 6) and probabilities for the 4-angle parity family.

    The 4 angles correspond to 0, pi/2, pi, 3pi/2.
    The second-harmonic contrast is f(a) = +1 if a in {0, 4} (0, pi) else -1 (pi/2, 3pi/2).
    P_theta(u) = 4^(-m) * (1 + theta * prod(f(u_i))).
    """
    quarter_angles = (0, 2, 4, 6)
    states = list(itertools.product(quarter_angles, repeat=m))
    probs = []
    for x in states:
        f_prod = math.prod(1 if a in (0, 4) else -1 for a in x)
        probs.append((1.0 + theta * f_prod) / (4.0 ** m))
    return states, probs


def marginal_distribution(
    states: Sequence[Tuple[int, ...]], probs: Sequence[float], indices: Sequence[int]
) -> Dict[Tuple[int, ...], float]:
    """Compute the marginal distribution over the specified coordinate indices."""
    out: Dict[Tuple[int, ...], float] = defaultdict(float)
    for x, w in zip(states, probs):
        sub_x = tuple(x[i] for i in indices)
        out[sub_x] += w
    return dict(out)


def shannon_entropy(probs: Sequence[float]) -> float:
    """Compute Shannon entropy H(P) in nats."""
    return -sum(p * math.log(p) for p in probs if p > 0.0)


def conditional_mutual_information_endpoints(
    states: Sequence[Tuple[int, ...]], probs: Sequence[float], m: int
) -> float:
    """Compute conditional mutual information I(X_1; X_m | X_2, ..., X_{m-1}) in nats.

    Formula: H(X_{1..m-1}) + H(X_{2..m}) - H(X_{1..m}) - H(X_{2..m-1}).
    """
    if m <= 2:
        # For m=2, this is unconditional mutual information I(X_1; X_2) = H(X_1) + H(X_2) - H(X_1, X_2)
        h1 = shannon_entropy(list(marginal_distribution(states, probs, (0,)).values()))
        h2 = shannon_entropy(list(marginal_distribution(states, probs, (1,)).values()))
        h12 = shannon_entropy(list(marginal_distribution(states, probs, (0, 1)).values()))
        return h1 + h2 - h12

    h_prefix = shannon_entropy(list(marginal_distribution(states, probs, tuple(range(m - 1))).values()))
    h_suffix = shannon_entropy(list(marginal_distribution(states, probs, tuple(range(1, m))).values()))
    h_full = shannon_entropy(list(marginal_distribution(states, probs, tuple(range(m))).values()))
    h_interior = shannon_entropy(list(marginal_distribution(states, probs, tuple(range(1, m - 1))).values()))
    return h_prefix + h_suffix - h_full - h_interior


def binary_endpoint_cmi_formula(theta: float) -> float:
    """Theoretical endpoint conditional mutual information g(theta) in nats.

    g(theta) = 1/2*(1+theta)*log(1+theta) + 1/2*(1-theta)*log(1-theta).
    """
    val = 0.0
    for v in ((1.0 + theta) / 2.0, (1.0 - theta) / 2.0):
        if v > 0.0:
            val += v * math.log(2.0 * v)
    return val


def synchronized_cut_histogram(
    states: Sequence[Tuple[int, ...]],
    probs: Sequence[float],
    phi_eighths: Sequence[int],
) -> Dict[Tuple[int, ...], float]:
    """Compute the joint distribution of simultaneous cuts at orientations phi_eighths."""
    hist: Dict[Tuple[int, ...], float] = defaultdict(float)
    for x, w in zip(states, probs):
        bits = tuple(discrete_cut_eighths(a, phi) for a, phi in zip(x, phi_eighths))
        hist[bits] += w
    return dict(hist)


def decode_retained_quarter_contrast(bit_at_0: int, bit_at_2: int) -> int:
    """Decode the second-harmonic contrast f(a) from 2 retained cuts at 0 and pi/2 (eighth-turns 0 and 2).

    Formula: f(a) = -(2 * b_0 - 1) * (2 * b_2 - 1).
    Returns +1 for a in {0, 4} (angles 0, pi) and -1 for a in {2, 6} (angles pi/2, 3pi/2).
    """
    s0 = 2 * bit_at_0 - 1
    s2 = 2 * bit_at_2 - 1
    return -s0 * s2


def required_sample_size_parity(
    m: int,
    theta_min: float,
    error_delta: float,
    coordinate_error: float = 0.0,
) -> int:
    """Value of ceil(8 log(2/delta) / (a^2 theta_min^2)).

    Here a = (1 - 2 * coordinate_error)^m. The tests check this arithmetic.
    They do not derive a confidence bound.
    """
    a = (1.0 - 2.0 * coordinate_error) ** m
    if a * theta_min <= 0.0:
        raise ValueError("Attenuation or theta_min must be positive")
    numerator = 8.0 * math.log(2.0 / error_delta)
    denominator = (a * theta_min) ** 2
    return math.ceil(numerator / denominator)
