"""Two-port Gaussian readings, compressed without losing the likelihood.

Sum port and difference port, centered, with variances ``V+ = a + q`` and ``V- = a - q``.
The normalized contrast is ``r = q / a``, with ``|r| < 1``.

Two facts are exact and do different jobs.

- A comparison of two squared readings on each side is a coin with ``P(plus wins) = (1 + r) / 2``.
  Ordinary binary entropy cannot tell ``r`` from ``-r``. The signed score against the fixed references
  ``1/4`` and ``3/4`` equals ``r log2(3)``, which can.
- The sums of squares ``(U, V)``, or equivalently the fraction ``R = U / (U + V)`` and the total
  ``S = U + V``, are sufficient for every candidate ``(a, q)``. Keeping only ``R`` retains
  ``m / (m + 1)`` of the contrast information once ``a`` is an unknown nuisance.

The coactivity-only overhead in ``coactivity_overhead`` uses ``q`` and drops the common level ``a``.
At balance the full equal-split pair has Fisher ``(q'**2 + a'**2) / (2 a**2)`` per reading, and the
best single port is still at least as informative as that pair. At zero coupling the comparison is
the local Fisher ratio against the best direction in the whole space. Dropping ``a`` leaves a
worst-case leading coefficient ``(3 + 2*sqrt(2)) / 4``. Keeping ``(R, S)`` changes that coefficient
to ``1`` and does not remove the quadratic cost: ``R < eta**2 + 2`` and the excess over ``eta**2``
tends to ``2`` ([``theory/acquisition/full-pair-ceiling.md``]). A third mode pushes the ratio above
``1 + eta**2`` for every ``eta > 2*sqrt(2)``. The ``-4*sqrt(2)/eta`` term is that branch, not the
next term of the supremum.
"""
from __future__ import annotations

import math
from typing import Sequence, Tuple

import numpy as np

LOG2_3 = math.log2(3.0)


def plus_win_probability(contrast: float) -> float:
    """``P(U > V) = (1 + r) / 2`` for two squared readings on each side.

    ``U`` and ``V`` are each a ``chi^2_2`` times the port variance, hence exponential.
    For independent exponentials the larger mean wins with probability ``mean / (sum of means)``.
    """
    if not -1.0 < contrast < 1.0:
        raise ValueError("the contrast r = q/a must lie in (-1, 1)")
    return (1.0 + contrast) / 2.0


def signed_reference_contrast(probability: float) -> float:
    """``D_2(Bern(p) || Bern(1/4)) - D_2(Bern(p) || Bern(3/4)) = (2p - 1) log2(3)``.

    With ``p = (1 + r) / 2`` this equals ``r log2(3)``. The sign is the side and the
    magnitude is the contrast. Binary entropy is not required: this map is already a bijection.
    """
    if not 0.0 <= probability <= 1.0:
        raise ValueError("a probability lies in [0, 1]")
    return (2.0 * probability - 1.0) * LOG2_3


def bit_score(plus_won: bool) -> float:
    """One comparison: ``+log2(3)`` if plus wins, ``-log2(3)`` if minus wins.

    The average of these scores estimates the signed contrast.
    """
    return LOG2_3 if plus_won else -LOG2_3


def binary_entropy(probability: float) -> float:
    """Shannon entropy of a coin, in bits. ``H_2(p) = H_2(1 - p)``."""
    if probability <= 0.0 or probability >= 1.0:
        return 0.0
    return -(probability * math.log2(probability) + (1.0 - probability) * math.log2(1.0 - probability))


def entropy_deficit(contrast: float) -> float:
    """``1 - H_2((1 + r) / 2)``. Even in ``r``, and ``r^2 / (2 ln 2) + O(r^4)`` near balance."""
    return 1.0 - binary_entropy(plus_win_probability(contrast))


def energy_totals(plus: Sequence[float], minus: Sequence[float]) -> Tuple[float, float, int]:
    """``(U, V, m)`` from the same number of centered readings on each port."""
    plus = np.asarray(plus, dtype=float)
    minus = np.asarray(minus, dtype=float)
    if plus.ndim != 1 or minus.ndim != 1 or plus.size != minus.size or plus.size < 1:
        raise ValueError("the two ports need the same positive number of readings")
    if not np.all(np.isfinite(plus)) or not np.all(np.isfinite(minus)):
        raise ValueError("readings must be finite")
    return float(np.dot(plus, plus)), float(np.dot(minus, minus)), int(plus.size)


def fraction_and_total(plus_energy: float, minus_energy: float) -> Tuple[float, float]:
    """``R = U / (U + V)``, ``S = U + V``. Inverse: ``U = R S``, ``V = (1 - R) S``."""
    if plus_energy < 0.0 or minus_energy < 0.0:
        raise ValueError("sums of squares are nonnegative")
    total = plus_energy + minus_energy
    if total <= 0.0:
        raise ValueError("a zero total has no fraction")
    return plus_energy / total, total


def gaussian_energy_loglik(plus_energy: float, minus_energy: float, count: int,
                           plus_variance: float, minus_variance: float) -> float:
    """Log likelihood of ``count`` centered readings on each port, through the sums of squares only."""
    if count < 1 or plus_variance <= 0.0 or minus_variance <= 0.0:
        raise ValueError("count and variances must be positive")
    def side(energy: float, variance: float) -> float:
        return -0.5 * count * math.log(2.0 * math.pi * variance) - energy / (2.0 * variance)
    return side(plus_energy, plus_variance) + side(minus_energy, minus_variance)


def contrast_estimate(plus_energy: float, minus_energy: float, count: int) -> float:
    """Unbiased estimate of ``q``: ``(U - V) / (2 m)``. An equal detector floor cancels in ``U - V``."""
    if count < 1:
        raise ValueError("count must be positive")
    return (plus_energy - minus_energy) / (2.0 * count)


def variance_interval(energy: float, count: int, tail: float) -> Tuple[float, float]:
    """Exact equal-tailed interval for one Gaussian variance, from ``energy / chi^2_count``."""
    if not 0.0 < tail < 0.5:
        raise ValueError("tail must lie in (0, 1/2)")
    if energy < 0.0 or count < 1:
        raise ValueError("energy and count must be nonnegative and positive")
    from scipy.stats import chi2
    # P(chi2_{tail} <= U/v <= chi2_{1-tail}) = 1 - 2 tail, so v is between U/upper and U/lower.
    lower = float(chi2.ppf(tail, count))
    upper = float(chi2.ppf(1.0 - tail, count))
    return energy / upper, energy / lower


def contrast_interval(plus_energy: float, minus_energy: float, count: int, level: float = 0.95
                      ) -> Tuple[float, float]:
    """Bonferroni interval for ``q = (V+ - V-) / 2``.

    Each variance is estimated at ``(1 + level) / 2``, so the coverage is at least ``level``.
    It is wider than a joint interval that spends the whole error budget.
    """
    if not 0.0 < level < 1.0:
        raise ValueError("level must lie in (0, 1)")
    tail = (1.0 - level) / 4.0
    lo_plus, hi_plus = variance_interval(plus_energy, count, tail)
    lo_minus, hi_minus = variance_interval(minus_energy, count, tail)
    return 0.5 * (lo_plus - hi_minus), 0.5 * (hi_plus - lo_minus)


def efficient_contrast_information(count: int, contrast: float) -> float:
    """Fisher information for ``r`` in ``m`` readings per port, when the common scale is unknown.

    ``m / (1 - r^2)^2``. At ``r = 0`` the unknown scale costs nothing and this equals ``m``.
    """
    if count < 1 or not -1.0 < contrast < 1.0:
        raise ValueError("count must be positive and the contrast must lie in (-1, 1)")
    return count / (1.0 - contrast * contrast) ** 2


def fraction_information(count: int, contrast: float) -> float:
    """Fisher information in the fraction ``R`` alone: ``m^2 / ((m + 1) (1 - r^2)^2)``."""
    if count < 1 or not -1.0 < contrast < 1.0:
        raise ValueError("count must be positive and the contrast must lie in (-1, 1)")
    return count * count / ((count + 1.0) * (1.0 - contrast * contrast) ** 2)


def retained_fraction(count: int) -> float:
    """``F(R) / F_efficient = m / (m + 1)``, for every contrast."""
    if count < 1:
        raise ValueError("count must be positive")
    return count / (count + 1.0)


def comparison_bit_information(contrast: float) -> float:
    """Fisher information for ``r`` in one plus-versus-minus bit, from two readings on each side.

    ``p = (1 + r) / 2`` and ``dp/dr = 1/2``, so ``F = 1 / (1 - r^2)``. At balance this is half
    the efficient information ``m = 2`` of the four readings.
    """
    if not -1.0 < contrast < 1.0:
        raise ValueError("the contrast must lie in (-1, 1)")
    return 1.0 / (1.0 - contrast * contrast)


def entropy_slope(variance: float, variance_derivative: float) -> float:
    """Derivative of ``(1/2) log(2 π e V)`` in nats."""
    if variance <= 0.0:
        raise ValueError("variance must be positive")
    return variance_derivative / (2.0 * variance)


def fisher_from_entropy_slope(slope: float) -> float:
    """``F = 2 (h')^2`` for one centered Gaussian reading whose variance depends on one parameter."""
    return 2.0 * slope * slope


def balance_overheads(operator_slope: float, contrast_slope: float, common_slope: float) -> Tuple[float, float]:
    """Coactivity-only and full-pair overheads at a balanced point, against the best port.

    At balance every port has the same variance, ``h+' - h-' = q' / a`` and ``h+' + h-' = a' / a``.
    The best port has slope ``x_1 / (2 a)``. Then

        L_q = x_1^2 / q'^2,        L_pair = x_1^2 / (q'^2 + a'^2).

    ``a'^2 + q'^2 <= x_1^2``, so both are at least 1 and the pair is the smaller overhead.
    ``operator_slope``, ``contrast_slope`` and ``common_slope`` are ``x_1``, ``q'`` and ``a'``.
    """
    if contrast_slope == 0.0 and common_slope == 0.0:
        raise ValueError("both slopes are zero, so the coupling is locally invisible")
    coactivity_only = (operator_slope / contrast_slope) ** 2 if contrast_slope != 0.0 else math.inf
    full_pair = operator_slope ** 2 / (contrast_slope ** 2 + common_slope ** 2)
    return coactivity_only, full_pair


def port_slopes(derivative: np.ndarray, first: np.ndarray, second: np.ndarray) -> Tuple[float, float, float]:
    """``(x_1, q', a')`` at ``g = 0`` from ``C'``, for orthonormal ports ``first`` and ``second``.

    ``q' = Re(e† C' f)`` and ``a' = (e† C' e + f† C' f) / 2``. ``x_1`` is the operator norm of ``C'``.
    """
    derivative = 0.5 * (derivative + derivative.conj().T)
    contrast = float(np.real(np.vdot(first, derivative @ second)))
    common = 0.5 * float(np.real(np.vdot(first, derivative @ first) + np.vdot(second, derivative @ second)))
    ev = np.linalg.eigvalsh(derivative)
    operator = max(abs(float(ev[0])), abs(float(ev[-1])))
    return operator, contrast, common


def zero_coupling_derivative(levels: Sequence[float], first: np.ndarray, second: np.ndarray) -> np.ndarray:
    """Hermitian solution ``X`` of ``X + i[G, X] = e f† + f e†`` for ``G = diag(levels)``."""
    theta = np.asarray(levels, dtype=float)
    first = np.asarray(first, dtype=complex)
    second = np.asarray(second, dtype=complex)
    if abs(np.vdot(first, second)) > 1e-9 or abs(np.linalg.norm(first) - 1.0) > 1e-9 or abs(np.linalg.norm(second) - 1.0) > 1e-9:
        raise ValueError("first and second must be orthonormal")
    template = np.outer(first, second.conj()) + np.outer(second, first.conj())
    return template / (1.0 + 1j * (theta[:, None] - theta[None, :]))


def full_pair_ratio(levels: Sequence[float], first: np.ndarray, second: np.ndarray) -> float:
    """``R(G, e, f) = 4 ||X||_op^2 / ((Tr X^2)^2 + (Tr(P X))^2)`` at zero coupling."""
    derivative = zero_coupling_derivative(levels, first, second)
    operator, contrast, common = port_slopes(derivative, first, second)
    _coactivity_only, full_pair = balance_overheads(operator, contrast, common)
    return full_pair


def pauli_port_coordinates(derivative: np.ndarray, first: np.ndarray, second: np.ndarray
                           ) -> Tuple[float, float, float, float, float]:
    """Pauli coordinates ``(m_0, m_x, m_y, m_z, ||P X P||_op)`` of ``M = P X P`` on ``span{e, f}``.

    In the sum/difference port basis ``u_± = (e ± f) / sqrt(2)``, ``M`` has diagonal ``m_0 ± m_x``
    and off-diagonal cross-port coherence ``u_+† X u_- = m_z + i m_y``.
    """
    derivative = 0.5 * (derivative + derivative.conj().T)
    x_ee = float(np.real(np.vdot(first, derivative @ first)))
    x_ff = float(np.real(np.vdot(second, derivative @ second)))
    x_ef = complex(np.vdot(first, derivative @ second))
    m_0 = 0.5 * (x_ee + x_ff)
    m_z = 0.5 * (x_ee - x_ff)
    m_x = float(x_ef.real)
    m_y = float(-x_ef.imag)
    plane_op = abs(m_0) + math.sqrt(m_x * m_x + m_y * m_y + m_z * m_z)
    return m_0, m_x, m_y, m_z, plane_op


def declared_plane_upper(eta: float) -> float:
    """Proved upper bound ``1 + eta^2 + (1 + eta^2)/(2 + eta^2) < 2 + eta^2`` on ``4 ||PXP||_op^2 / Den``."""
    if eta < 0.0:
        raise ValueError("eta must be nonnegative")
    s = 1.0 + eta * eta
    return s + s / (1.0 + s)


def full_space_dimension_bound(eta: float, dim: int) -> float:
    """Proved unconditional bound ``R(G, e, f) <= 2 (n - 1) / n * (1 + eta^2) < 2 (1 + eta^2)``."""
    if eta < 0.0 or dim < 2:
        raise ValueError("eta must be nonnegative and dim >= 2")
    return 2.0 * (dim - 1.0) / dim * (1.0 + eta * eta)


def zero_diagonal_witness(eta: float, s_sq: float) -> Tuple[np.ndarray, np.ndarray, np.ndarray]:
    """Three-mode zero-diagonal witness on ``G = diag(-eta/2, 0, eta/2)`` with ``s^2 in (0, 1)``.

    ``e = (1, 0, 1)^T / sqrt(2)``, ``f = (i c / sqrt(2), s, -i c / sqrt(2))^T`` with ``c = sqrt(1 - s^2)``.
    At ``eta = 5, s^2 = 1/200`` this certifies ``R(G, e, f) = 26.0196282998... > 26``.
    """
    if eta <= 0.0 or not 0.0 < s_sq < 1.0:
        raise ValueError("eta must be positive and s_sq in (0, 1)")
    s = math.sqrt(s_sq)
    c = math.sqrt(1.0 - s_sq)
    levels = np.array([-0.5 * eta, 0.0, 0.5 * eta], dtype=float)
    inv_rt2 = 1.0 / math.sqrt(2.0)
    first = np.array([inv_rt2, 0.0, inv_rt2], dtype=complex)
    second = np.array([1j * c * inv_rt2, s, -1j * c * inv_rt2], dtype=complex)
    return levels, first, second


def zero_diagonal_invariants(eta: float, s_sq: float) -> Tuple[float, float, float]:
    """Closed-form ``(Tr(X^2), (Tr(P X))^2, det(X)^2)`` of ``zero_diagonal_witness(eta, s_sq)``."""
    c_sq = 1.0 - s_sq
    e2 = eta * eta
    tr_x2 = 2.0 * c_sq / (1.0 + e2) + 8.0 * s_sq / (4.0 + e2)
    tr_px_sq = 9.0 * c_sq * (s_sq ** 2) * (e2 ** 3) / ((1.0 + e2) ** 2 * (4.0 + e2) ** 2)
    det_sq = 16.0 * c_sq * (s_sq ** 2) * (e2 ** 3) / ((1.0 + e2) ** 2 * (4.0 + e2) ** 4)
    return tr_x2, tr_px_sq, det_sq


def asymptotic_three_mode_witness(eta: float) -> Tuple[np.ndarray, np.ndarray, np.ndarray]:
    """Analytic ``n = 3`` family achieving ``R(G, e, f) = eta^2 + 2 - 4 sqrt(2) / eta + O(eta^-2)``."""
    if eta <= 2.0 * math.sqrt(2.0):
        raise ValueError("the asymptotic three-mode branch requires eta > 2 sqrt(2)")
    alpha = (2.0 ** -0.25) * (eta ** -1.5)
    beta = -(2.0 ** 0.25) * (eta ** -1.5)
    inv_rt2 = 1.0 / math.sqrt(2.0)
    e0 = np.array([inv_rt2, 0.0, inv_rt2], dtype=complex)
    f0 = np.array([1j * inv_rt2, 0.0, -1j * inv_rt2], dtype=complex)
    sa = math.sqrt(1.0 - alpha * alpha)
    first = sa * e0 + np.array([0.0, alpha, 0.0], dtype=complex)
    second_raw = f0 + np.array([0.0, beta, 0.0], dtype=complex) - (alpha * beta / sa) * e0
    second = second_raw / np.linalg.norm(second_raw)
    levels = np.array([-0.5 * eta, 0.0, 0.5 * eta], dtype=float)
    return levels, first, second
