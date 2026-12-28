"""One passive homodyne of a qubit port driven by ``H = g V``.

``V`` is the two-qubit Tavis–Cummings coupling to one cavity mode. The tap is
the temporal-fold homodyne: retained power ``ζ``, quadrature phase ``φ``, and
vacuum noise ``1/2``. The cavity stays in the state between the two readings.

On a real initial state every phase-``0`` record is independent of the sign:
conjugation preserves ``σ_x`` and sends the coupling to its opposite. On the
vacuum the same symmetry fixes the trajectory, so every qubit instrument is
blind, and so is the cavity quadrature alone. ``σ_y`` together with the sign
of the cavity quadrature ``X`` is not: ``vacuum_cavity_sign`` is that coin. A
real coherent state is not fixed by that symmetry. Its phase-``π/2`` mean is
odd, the lag slope is even, and a second reading of the same port still adds
sign information. ``settled_sigma_y`` is that mean as the exact block
series, and half of it is the tap at retained power ``1/2``.
``sigma_y_correlation`` reduces to the vacuum coin at amplitude ``0``.
``quadrature_sign_law`` reads ``σ_y`` together with the sign of ``X``.
``signed_quadrature_ratio`` is the log likelihood of the product ``z = s X``,
and ``signed_quadrature_performance`` compares it with the sign-only coin.
``joint_quadrature_ratio`` is the log likelihood of the pair ``(s, X)``
before that product.
Photons below ``n_max`` are evolved exactly and ``mean_error`` bounds the
Poisson tail. This is not the two-mode bridge in ``temporal_fold``.
"""

from __future__ import annotations

import math

import numpy as np


def _space(n_max: int) -> tuple[list[tuple[int, int, int]], dict[tuple[int, int, int], int], np.ndarray]:
    basis = [(a, b, n) for n in range(n_max + 1) for a in (0, 1) for b in (0, 1)]
    index = {state: i for i, state in enumerate(basis)}
    dimension = len(basis)
    coupling = np.zeros((dimension, dimension), dtype=complex)
    for (a, b, n), column in index.items():
        if n >= 1:
            lowered = math.sqrt(n)
            if a == 0:
                coupling[index[(1, b, n - 1)], column] += lowered
            if b == 0:
                coupling[index[(a, 1, n - 1)], column] += lowered
        if n + 1 <= n_max:
            raised = math.sqrt(n + 1)
            if a == 1:
                coupling[index[(0, b, n + 1)], column] += raised
            if b == 1:
                coupling[index[(a, 0, n + 1)], column] += raised
    coupling = 0.5 * (coupling + coupling.conj().T)
    return basis, index, coupling


def _evolve(state: np.ndarray, angle: float, eigenvalues: np.ndarray, vectors: np.ndarray) -> np.ndarray:
    phases = np.exp(-1j * angle * eigenvalues)
    return ((vectors * phases) @ vectors.conj().T) @ state


def _quadrature_basis(phase: float) -> dict[int, np.ndarray]:
    matrix = np.array(
        [
            [0.0, np.exp(-1j * phase) / math.sqrt(2.0)],
            [np.exp(1j * phase) / math.sqrt(2.0), 0.0],
        ],
        dtype=complex,
    )
    values, vectors = np.linalg.eigh(matrix)
    out: dict[int, np.ndarray] = {}
    for sign in (+1, -1):
        column = int(np.argmin(np.abs(values - sign / math.sqrt(2.0))))
        out[sign] = vectors[:, column]
    return out


def _project(
    state: np.ndarray,
    index: dict[tuple[int, int, int], int],
    component: np.ndarray,
) -> tuple[float, np.ndarray | None]:
    raw = np.zeros_like(state)
    for (a, b, n), i in index.items():
        amplitude = state[i]
        if amplitude == 0.0:
            continue
        weight = amplitude * np.conj(component[b])
        for port in (0, 1):
            raw[index[(a, port, n)]] += weight * component[port]
    probability = float(np.vdot(raw, raw).real)
    if probability < 1e-18:
        return 0.0, None
    return probability, raw / math.sqrt(probability)


def _sign_bits(excited_probability: float, gain: float) -> float:
    """Mutual information of a fair sign and one noisy quadrature reading."""
    if abs(excited_probability - 0.5) < 1e-15:
        return 0.0
    center = gain / math.sqrt(2.0)
    scale = math.sqrt(0.5)

    def density(outcome: np.ndarray, positive: float) -> np.ndarray:
        upper = np.exp(-0.5 * ((outcome - center) / scale) ** 2)
        lower = np.exp(-0.5 * ((outcome + center) / scale) ** 2)
        return (positive * upper + (1.0 - positive) * lower) / (scale * math.sqrt(2.0 * math.pi))

    grid = np.linspace(-12.0, 12.0, 48001)
    step = float(grid[1] - grid[0])
    positive = density(grid, excited_probability)
    negative = positive[::-1]
    average = 0.5 * (positive + negative)

    def entropy(law: np.ndarray) -> float:
        kept = law > 0.0
        return float(-np.sum(law[kept] * np.log2(law[kept])) * step)

    return entropy(average) - entropy(positive)


def _poisson_tail(mean_photons: float, first_omitted: int) -> float:
    """Upper bound on the Poisson mass of ``n ≥ first_omitted``."""
    if mean_photons == 0.0 or first_omitted <= 0:
        return 0.0
    if mean_photons >= first_omitted + 1:
        return 1.0
    log_term = -mean_photons + first_omitted * math.log(mean_photons)
    for k in range(1, first_omitted + 1):
        log_term -= math.log(k)
    # The next ratios are at most mean/(first_omitted+1), so the tail is a geometric series.
    # The factor 2 covers the rounding of this one term.
    ratio = mean_photons / (first_omitted + 1)
    return 2.0 * math.exp(log_term) / (1.0 - ratio)


def passive_port_sign(
    coupling: float,
    *,
    alpha: float = 1.0,
    zeta: float = 0.5,
    phase: float = math.pi / 2,
    time: float = 1.0,
    delay: float = 1.0,
    n_max: int = 20,
) -> dict[str, float]:
    """Settled homodyne of qubit ``B`` and the lag slope, at both signs of ``g``.

    Photons ``0 .. n_max-1`` are evolved exactly: the space keeps the one extra
    photon they can create. ``mean_error`` bounds the omitted tail. ``kappa`` is
    ``Cov(Y₁, Y₂) / Var(Y₁)`` with the cavity kept through the wait.
    """
    if not 0.0 <= zeta < 1.0:
        raise ValueError("retained power zeta must lie in [0, 1)")
    if n_max < 2:
        raise ValueError("n_max must keep the photon created by one application of V")
    _basis, index, coupling_operator = _space(n_max)
    eigenvalues, vectors = np.linalg.eigh(coupling_operator)
    quadratures = _quadrature_basis(phase)
    initial = np.zeros(len(index), dtype=complex)
    weight = math.exp(-0.5 * abs(alpha) ** 2)
    for n in range(n_max):
        initial[index[(0, 1, n)]] = weight * (alpha**n) / math.sqrt(math.factorial(n))
    gain = math.sqrt(1.0 - zeta)
    tail = _poisson_tail(abs(alpha) ** 2, n_max)
    # |Q| ≤ 1/√2, so the omitted piece moves the quadrature by at most √(2ε) + ε/√2.
    quadrature_error = math.sqrt(2.0 * tail) + tail / math.sqrt(2.0)

    def one_sign(sign: int) -> dict[str, float]:
        angle = sign * coupling * time
        later = sign * coupling * delay
        state = _evolve(initial, angle, eigenvalues, vectors)
        probabilities: dict[int, float] = {}
        conditional: dict[int, float] = {}
        for outcome in (+1, -1):
            probability, posterior = _project(state, index, quadratures[outcome])
            probabilities[outcome] = probability
            if posterior is None:
                conditional[outcome] = 0.0
                continue
            carried = _evolve(posterior, later, eigenvalues, vectors)
            second = {
                nxt: _project(carried, index, quadratures[nxt])[0] for nxt in (+1, -1)
            }
            conditional[outcome] = (second[+1] - second[-1]) / math.sqrt(2.0)
        mean_q = (probabilities[+1] - probabilities[-1]) / math.sqrt(2.0)
        mean_second = sum(probabilities[s] * conditional[s] for s in (+1, -1))
        product = sum(
            probabilities[s] * (s / math.sqrt(2.0)) * conditional[s] for s in (+1, -1)
        )
        covariance = product - mean_q * mean_second
        variance_q = 0.5 - mean_q**2
        variance_y = gain**2 * variance_q + 0.5
        return {
            "mean": gain * mean_q,
            "variance": variance_y,
            "kappa": gain**2 * covariance / variance_y,
            "positive_probability": probabilities[+1],
        }

    positive = one_sign(+1)
    negative = one_sign(-1)
    return {
        "mean_plus": positive["mean"],
        "mean_minus": negative["mean"],
        "variance": positive["variance"],
        "kappa_plus": positive["kappa"],
        "kappa_minus": negative["kappa"],
        "sign_bits": _sign_bits(positive["positive_probability"], gain),
        "mean_error": gain * quadrature_error,
    }


def _trajectory(
    alpha: float,
    phase: float,
    n_max: int,
) -> tuple[dict[tuple[int, int, int], int], np.ndarray, np.ndarray, np.ndarray, dict[int, np.ndarray]]:
    _basis, index, coupling_operator = _space(n_max)
    eigenvalues, vectors = np.linalg.eigh(coupling_operator)
    initial = np.zeros(len(index), dtype=complex)
    weight = math.exp(-0.5 * abs(alpha) ** 2)
    for n in range(n_max):
        initial[index[(0, 1, n)]] = weight * (alpha**n) / math.sqrt(math.factorial(n))
    return index, eigenvalues, vectors, initial, _quadrature_basis(phase)


def parity_conjugate(
    state: np.ndarray,
    index: dict[tuple[int, int, int], int],
) -> np.ndarray:
    """Photon parity composed with complex conjugation."""
    out = np.zeros_like(state)
    for (_a, _b, n), i in index.items():
        out[i] = ((-1) ** n) * np.conj(state[i])
    return out


def two_reading_law(
    coupling: float,
    *,
    alpha: float = 1.0,
    phase: float = math.pi / 2,
    time: float = 1.0,
    delay: float = 1.0,
    n_max: int = 20,
) -> dict[tuple[int, int], float]:
    """Ideal quadrature probabilities at ``+coupling``.

    The initial photons stop at ``n_max - 2``, so both evolutions stay inside
    the space. The opposite coupling is the reflection of this table when the
    initial amplitudes are real and the quadrature is ``σ_y``.
    """
    if n_max < 2:
        raise ValueError("n_max must keep the two photons the record can create")
    index, eigenvalues, vectors, initial, quadratures = _trajectory(alpha, phase, n_max)
    initial[index[(0, 1, n_max - 1)]] = 0.0
    state = _evolve(initial, coupling * time, eigenvalues, vectors)
    law: dict[tuple[int, int], float] = {}
    for first in (+1, -1):
        probability, posterior = _project(state, index, quadratures[first])
        if posterior is None:
            for second in (+1, -1):
                law[(first, second)] = 0.0
            continue
        carried = _evolve(posterior, coupling * delay, eigenvalues, vectors)
        for second in (+1, -1):
            later, _unused = _project(carried, index, quadratures[second])
            law[(first, second)] = probability * later
    return law


def _mixture_bits(
    law: dict[tuple[int, int], float],
    gain: float,
    *,
    half_width: float = 6.0,
    points: int = 801,
) -> tuple[float, float]:
    """Passive-tap informations of one reading and of the pair.

    Each ideal outcome ``±1`` sits at ``±gain/√2`` and the meter adds an
    independent ``N(0, 1/2)`` to each reading. The opposite sign is the
    reflection of ``law`` through the origin.
    """
    keys = [(first, second) for first in (+1, -1) for second in (+1, -1)]
    reflected = {key: law[(-key[0], -key[1])] for key in keys}
    center = gain / math.sqrt(2.0)
    grid = np.linspace(-half_width, half_width, points)
    step = float(grid[1] - grid[0])
    first_axis, second_axis = np.meshgrid(grid, grid, indexing="ij")

    def density(table: dict[tuple[int, int], float]) -> np.ndarray:
        acc = np.zeros_like(first_axis)
        for outcome_1, outcome_2 in keys:
            acc += table[(outcome_1, outcome_2)] * np.exp(
                -((first_axis - center * outcome_1) ** 2 + (second_axis - center * outcome_2) ** 2)
            )
        return acc / math.pi

    def entropy(values: np.ndarray) -> float:
        kept = values > 0.0
        return float(-np.sum(values[kept] * np.log2(values[kept])) * step * step)

    positive = density(law)
    negative = density(reflected)
    pair = entropy(0.5 * (positive + negative)) - 0.5 * (entropy(positive) + entropy(negative))

    def marginal(table: dict[tuple[int, int], float]) -> np.ndarray:
        upper = table[(1, 1)] + table[(1, -1)]
        lower = table[(-1, 1)] + table[(-1, -1)]
        return (upper * np.exp(-((grid - center) ** 2)) + lower * np.exp(-((grid + center) ** 2))) / math.sqrt(
            math.pi
        )

    def entropy_1d(values: np.ndarray) -> float:
        kept = values > 0.0
        return float(-np.sum(values[kept] * np.log2(values[kept])) * step)

    one_positive = marginal(law)
    one_negative = marginal(reflected)
    one = entropy_1d(0.5 * (one_positive + one_negative)) - 0.5 * (
        entropy_1d(one_positive) + entropy_1d(one_negative)
    )
    return one, pair


def vacuum_cavity_sign(angle: float) -> dict[str, float]:
    """One shot of the vacuum: ``σ_y`` on the open qubit and the sign of ``X``.

    ``φ = angle √2``. The correlation ``⟨σ_y X⟩ = (1 + cos φ) sin φ / 2`` is odd.
    The probability that ``σ_y = +`` lines up with ``X > 0`` (and ``σ_y = −`` with
    ``X < 0``) is ``1/2 + (1 + cos φ) sin φ / (2 √π)``. Qubit-only records and the
    cavity quadrature alone are even in the angle.
    """
    phi = angle * math.sqrt(2.0)
    sine = math.sin(phi)
    cosine = math.cos(phi)
    correlation = (1.0 + cosine) * sine / 2.0
    agree = 0.5 + (1.0 + cosine) * sine / (2.0 * math.sqrt(math.pi))
    agree = min(1.0, max(0.0, agree))
    if agree in (0.0, 1.0):
        bits = 0.0
    else:
        bits = 1.0 + agree * math.log2(agree) + (1.0 - agree) * math.log2(1.0 - agree)
    return {"correlation": correlation, "agree": agree, "bits": bits}


def excitation_block(photons: int, angle: float) -> dict[tuple[int, int, int], complex]:
    """Where ``|01, photons⟩`` goes under ``e^{-i angle V}``.

    The block has frequency ``√(4 photons + 2)``. ``|D⟩`` is the part of
    ``|01⟩`` that ``V`` does not move.
    """
    if photons < 0:
        raise ValueError("photon number must be non-negative")
    frequency = math.sqrt(4 * photons + 2)
    phase = angle * frequency
    cosine = math.cos(phase)
    sine = math.sin(phase)
    out = {
        (0, 1, photons): (cosine + 1.0) / 2.0,
        (1, 0, photons): (cosine - 1.0) / 2.0,
        (0, 0, photons + 1): -1j * sine * math.sqrt(photons + 1) / frequency,
    }
    if photons >= 1:
        out[(1, 1, photons - 1)] = -1j * sine * math.sqrt(photons) / frequency
    return out


def settled_sigma_y(amplitude: float, angle: float, order: int = 40) -> dict[str, float]:
    """Exact ``⟨σ_y⟩`` of a real coherent cavity, as a finite sum plus a tail.

    ``|01, n⟩`` stays in the block of frequency ``ω_n = √(4n+2)``. The mean is
    odd in the angle and its slope at zero is ``2 amplitude``. The terms past
    ``order`` are bounded by ``remainder``.
    """
    if order < 1:
        raise ValueError("order must include the first photon")
    mean_photons = amplitude * amplitude
    total = 0.0
    weight = math.exp(-mean_photons) * amplitude
    for n in range(1, order + 1):
        high = math.sqrt(4 * n + 2.0)
        low = math.sqrt(4 * n - 2.0)
        phi_high = angle * high
        phi_low = angle * low
        bracket = (1.0 + math.cos(phi_high)) * math.sin(phi_low) / low
        bracket += (1.0 - math.cos(phi_low)) * math.sin(phi_high) / high
        total += weight * bracket
        weight *= mean_photons / n
    if amplitude == 0.0 or mean_photons >= order + 1:
        remainder = 0.0 if amplitude == 0.0 else abs(amplitude)
    else:
        # weight is the first omitted coefficient. Later ones shrink by at most mean/(order+1).
        ratio = mean_photons / (order + 1)
        omitted = abs(weight) / (1.0 - ratio)
        remainder = 4.0 * omitted / math.sqrt(4 * order + 2.0)
    return {"value": total, "remainder": remainder}


def sigma_y_correlation(amplitude: float, angle: float, order: int = 40) -> float:
    """``⟨σ_y X⟩`` with ``X = (a + a†)/√2``.

    At amplitude ``0`` this is the vacuum formula. It is odd in the angle.
    """
    if order < 2:
        raise ValueError("order must keep two photon steps")
    weights = [math.exp(-0.5 * amplitude * amplitude)]
    for n in range(order + 3):
        weights.append(weights[-1] * amplitude / math.sqrt(n + 1))

    def frequency(photons: int) -> float:
        return math.sqrt(4 * photons + 2.0)

    total = 0.0
    for n in range(order):
        high = frequency(n)
        phase = angle * high
        bright = weights[n] * (1.0 + math.cos(phase)) / 2.0
        dark = weights[n] * math.sin(phase) * math.sqrt(n + 1) / high
        total += 2.0 * bright * dark * math.sqrt(n + 1)
    for n in range(1, order):
        low = frequency(n - 1)
        phase_low = angle * low
        dark = weights[n - 1] * math.sin(phase_low) * math.sqrt(n) / low
        high = frequency(n + 1)
        phase_high = angle * high
        bright = weights[n + 1] * (1.0 + math.cos(phase_high)) / 2.0
        total += 2.0 * bright * dark * math.sqrt(n + 1)
    for n in range(order):
        phase = angle * frequency(n)
        partner = weights[n] * (math.cos(phase) - 1.0) / 2.0
        upper = frequency(n + 2)
        phase_upper = angle * upper
        excited = weights[n + 2] * math.sin(phase_upper) * math.sqrt(n + 2) / upper
        total += -2.0 * partner * excited * math.sqrt(n + 1)
        high = frequency(n + 1)
        phase_high = angle * high
        shared = weights[n + 1] * math.sin(phase_high) * math.sqrt(n + 1) / high
        lowered = weights[n + 1] * (math.cos(phase_high) - 1.0) / 2.0
        total += -2.0 * lowered * shared * math.sqrt(n + 1)
    return total / math.sqrt(2.0)


def _half_line_overlap(left: int, right: int, cache: dict[tuple[int, int], float]) -> float:
    """∫ from 0 to ∞ of two number-state wavefunctions.

    Same parity is δ/2. Opposite parity is the odd Gaussian moment of the
    Hermite product, divided by the number-state normalization.
    """
    if left > right:
        left, right = right, left
    key = (left, right)
    if key in cache:
        return cache[key]
    if (left + right) % 2 == 0:
        value = 0.5 if left == right else 0.0
    else:
        product = _hermite_product(left, right)
        moment = 0
        for power, coefficient in enumerate(product):
            if coefficient == 0 or power % 2 == 0:
                continue
            moment += coefficient * math.factorial((power - 1) // 2)
        scale = math.sqrt(math.pi * (2 ** (left + right)) * math.factorial(left) * math.factorial(right))
        value = (moment / 2) / scale
    cache[key] = value
    return value


def _hermite_product(left: int, right: int) -> list[int]:
    left_coeffs = _hermite(left)
    right_coeffs = _hermite(right)
    product = [0] * (left + right + 1)
    for power, coefficient in enumerate(left_coeffs):
        for other, other_coefficient in enumerate(right_coeffs):
            product[power + other] += coefficient * other_coefficient
    return product


_HERMITE: dict[int, list[int]] = {0: [1], 1: [0, 2]}


def _hermite(order: int) -> list[int]:
    if order not in _HERMITE:
        previous = _hermite(order - 1)
        older = _hermite(order - 2)
        current = [0] * (order + 1)
        for power, coefficient in enumerate(previous):
            current[power + 1] += 2 * coefficient
        for power, coefficient in enumerate(older):
            current[power] -= 2 * (order - 1) * coefficient
        _HERMITE[order] = current
    return _HERMITE[order]


def quadrature_sign_law(amplitude: float, angle: float, order: int = 28) -> dict[str, float]:
    """``σ_y`` on the open qubit together with the sign of the cavity quadrature.

    Initial photons below ``order`` are evolved by the exact blocks. Conjugation
    flips the qubit and leaves ``X``, so the opposite coupling flips the qubit
    label. ``agree`` is the probability that ``+`` lines up with ``X > 0``.
    """
    if order < 1:
        raise ValueError("order must keep the vacuum block")
    dimension = order + 2
    amplitudes = {(port_a, port_b): np.zeros(dimension, dtype=complex) for port_a in (0, 1) for port_b in (0, 1)}
    weight = math.exp(-0.5 * amplitude * amplitude)
    for photons in range(order):
        for (port_a, port_b, level), value in excitation_block(photons, angle).items():
            amplitudes[(port_a, port_b)][level] += weight * value
        weight *= amplitude / math.sqrt(photons + 1)
    ground = amplitudes[(0, 0)]
    excited = amplitudes[(0, 1)]
    other = amplitudes[(1, 0)]
    raised = amplitudes[(1, 1)]
    dark = (1j * ground).real
    bright = excited.real
    other_dark = (1j * raised).real
    packs = {
        1: ((bright + dark) / math.sqrt(2.0), (other.real - other_dark) / math.sqrt(2.0)),
        -1: ((bright - dark) / math.sqrt(2.0), (other.real + other_dark) / math.sqrt(2.0)),
    }
    overlaps: dict[tuple[int, int], float] = {}

    def positive_half(vectors: tuple[np.ndarray, np.ndarray]) -> float:
        total = 0.0
        for coefficients in vectors:
            present = [i for i, entry in enumerate(coefficients) if entry != 0.0]
            for row in present:
                for column in present:
                    total += coefficients[row] * coefficients[column] * _half_line_overlap(row, column, overlaps)
        return total

    plus_high = positive_half(packs[1])
    minus_high = positive_half(packs[-1])
    plus = float(sum(np.dot(vector, vector) for vector in packs[1]))
    minus = float(sum(np.dot(vector, vector) for vector in packs[-1]))
    law = {
        "plus_positive": plus_high,
        "plus_negative": plus - plus_high,
        "minus_positive": minus_high,
        "minus_negative": minus - minus_high,
    }
    agree = law["plus_positive"] + law["minus_negative"]
    qubit = plus
    law["agree"] = agree
    law["qubit_positive"] = qubit
    law["qubit_bits"] = _biased_bit(qubit)
    law["joint_bits"] = _four_bits(law)
    law["agree_bits"] = _biased_bit(agree)
    return law


def vacuum_signed_factor(angle: float) -> tuple[float, float, float]:
    """Polynomial factor of the vacuum density of ``z = s X``.

    ``f(z) = π^{-1/2} e^{-z²} (constant + quadratic z² + linear z)``.
    The opposite angle replaces ``z`` by ``−z``.
    """
    phase = angle * math.sqrt(2.0)
    sine = math.sin(phase)
    return (1.0 - 0.5 * sine * sine, sine * sine, (1.0 + math.cos(phase)) * sine)


def vacuum_signed_density(angle: float, outcomes: np.ndarray) -> np.ndarray:
    constant, quadratic, linear = vacuum_signed_factor(angle)
    outcomes = np.asarray(outcomes, dtype=float)
    factor = constant + quadratic * outcomes**2 + linear * outcomes
    return np.exp(-(outcomes**2)) * factor / math.sqrt(math.pi)


def vacuum_signed_cdf(angle: float, outcome: float) -> float:
    """Exact distribution function of the vacuum signed quadrature."""
    _constant, quadratic, linear = vacuum_signed_factor(angle)
    gaussian = math.exp(-(outcome**2))
    return 0.5 * (1.0 + math.erf(outcome)) - gaussian * (quadratic * outcome + linear) / (
        2.0 * math.sqrt(math.pi)
    )


def signed_quadrature_ratio(
    amplitude: float,
    angle: float,
    outcomes: np.ndarray,
    order: int = 24,
) -> np.ndarray:
    """``log f_{+angle}(z) / f_{-angle}(z)`` for observations of ``z = s X``.

    The Gaussian factor cancels. For a real amplitude the opposite angle is
    complex conjugation, which flips the qubit and leaves the cavity quadrature,
    so ``f_{-angle}(z) = f_{+angle}(−z)``.
    """
    outcomes = np.asarray(outcomes, dtype=float)
    if amplitude == 0.0:
        constant, quadratic, linear = vacuum_signed_factor(angle)
        ahead = constant + quadratic * outcomes**2 + linear * outcomes
        behind = constant + quadratic * outcomes**2 - linear * outcomes
        return np.log(ahead / behind)
    factor = _signed_factor(amplitude, angle, outcomes, order)
    reflected = _signed_factor(amplitude, angle, -outcomes, order)
    return np.log(factor / reflected)


def signed_quadrature_performance(
    amplitude: float,
    angle: float,
    shots: tuple[int, ...] = (1, 4, 16),
    order: int = 24,
) -> dict[str, float]:
    """Information per shot, and the error of the likelihood sum after ``shots``.

    The coin is ``sign(z)``. Its error is the exact binomial tail. The full
    likelihood adds ``log f(z)/f(−z)`` across independent preparations.
    """
    coin = quadrature_sign_law(0.0 if amplitude == 0.0 else amplitude, angle, order=max(order, 2))
    report: dict[str, float] = {
        "bits": _signed_bits(amplitude, angle, order),
        "coin_bits": coin["agree_bits"],
        "coin_probability": coin["agree"],
    }
    for count, failure in _coin_errors(coin["agree"], shots).items():
        report[f"coin_error_{count}"] = failure
    for count, failure in _likelihood_errors(amplitude, angle, shots, order).items():
        report[f"error_{count}"] = failure
    return report


def _signed_factor(amplitude: float, angle: float, outcomes: np.ndarray, order: int) -> np.ndarray:
    """``e^{z²} f(z)`` from the block amplitudes. ``f`` is the density of ``s X``."""
    coefficients = _quadrature_coefficients(amplitude, angle, order)
    outcomes = np.asarray(outcomes, dtype=float)
    return (
        _number_field(outcomes, coefficients[0]) ** 2
        + _number_field(outcomes, coefficients[1]) ** 2
        + _number_field(-outcomes, coefficients[2]) ** 2
        + _number_field(-outcomes, coefficients[3]) ** 2
    )


def _quadrature_coefficients(amplitude: float, angle: float, order: int) -> np.ndarray:
    dimension = order + 2
    amplitudes = {(port_a, port_b): np.zeros(dimension, dtype=complex) for port_a in (0, 1) for port_b in (0, 1)}
    weight = math.exp(-0.5 * amplitude * amplitude)
    for photons in range(order):
        for (port_a, port_b, level), value in excitation_block(photons, angle).items():
            amplitudes[(port_a, port_b)][level] += weight * value
        weight *= amplitude / math.sqrt(photons + 1)
    dark = (1j * amplitudes[(0, 0)]).real
    bright = amplitudes[(0, 1)].real
    other = amplitudes[(1, 0)].real
    other_dark = (1j * amplitudes[(1, 1)]).real
    root = math.sqrt(2.0)
    return np.stack(
        [
            (bright + dark) / root,
            (other - other_dark) / root,
            (bright - dark) / root,
            (other + other_dark) / root,
        ]
    )


def _number_field(outcomes: np.ndarray, coefficients: np.ndarray) -> np.ndarray:
    """Number-state wavefunctions with the Gaussian factor removed."""
    previous = np.full(outcomes.shape, math.pi**-0.25, dtype=float)
    current = math.pi**-0.25 * math.sqrt(2.0) * outcomes
    total = coefficients[0] * previous
    if len(coefficients) > 1:
        total = total + coefficients[1] * current
    for level in range(1, len(coefficients) - 1):
        nxt = (
            math.sqrt(2.0 / (level + 1)) * outcomes * current
            - math.sqrt(level / (level + 1)) * previous
        )
        total = total + coefficients[level + 1] * nxt
        previous, current = current, nxt
    return total


def _signed_bits(amplitude: float, angle: float, order: int, nodes: int = 160) -> float:
    from numpy.polynomial.hermite import hermgauss

    nodes_x, weights = hermgauss(nodes)
    if amplitude == 0.0:
        constant, quadratic, linear = vacuum_signed_factor(angle)
        factor = constant + quadratic * nodes_x**2 + linear * nodes_x
        reflected = constant + quadratic * nodes_x**2 - linear * nodes_x
        normalizer = math.sqrt(math.pi)
        log_density = (-(nodes_x**2) + np.log(factor) - math.log(normalizer)) / math.log(2.0)
        even = 0.5 * (factor + reflected)
        log_mixture = (-(nodes_x**2) + np.log(even) - math.log(normalizer)) / math.log(2.0)
        measure = weights / normalizer
    else:
        factor = _signed_factor(amplitude, angle, nodes_x, order)
        reflected = _signed_factor(amplitude, angle, -nodes_x, order)
        log_density = (-(nodes_x**2) + np.log(factor)) / math.log(2.0)
        even = 0.5 * (factor + reflected)
        log_mixture = (-(nodes_x**2) + np.log(even)) / math.log(2.0)
        measure = weights
    entropy = -float(np.sum(measure * factor * log_density))
    mixture = -float(np.sum(measure * even * log_mixture))
    return mixture - entropy


def _coin_errors(probability: float, shots: tuple[int, ...]) -> dict[int, float]:
    failures: dict[int, float] = {}
    for count in shots:
        term = (1.0 - probability) ** count
        error = 0.0
        for wins in range(count + 1):
            if 2 * wins < count:
                error += term
            elif 2 * wins == count:
                error += 0.5 * term
            if wins < count:
                term *= (count - wins) / (wins + 1) * probability / (1.0 - probability)
        failures[count] = error
    return failures


def _likelihood_errors(
    amplitude: float,
    angle: float,
    shots: tuple[int, ...],
    order: int,
) -> dict[int, float]:
    if amplitude == 0.0:
        ratios = _vacuum_ratio_sample(angle, 20001)
        failures = _convolve_errors(ratios, tuple(count for count in shots if count > 1))
        failures[1] = vacuum_signed_cdf(angle, 0.0)
        return {count: failures[count] for count in shots}
    grid = np.linspace(-14.0, 14.0, 80001)
    factor = _signed_factor(amplitude, angle, grid, order)
    reflected = _signed_factor(amplitude, angle, -grid, order)
    density = np.exp(-(grid**2)) * factor
    step = float(grid[1] - grid[0])
    weights = np.full(density.shape, step)
    weights[0] *= 0.5
    weights[-1] *= 0.5
    wrong = float(np.sum(weights[factor < reflected] * density[factor < reflected]))
    total = float(np.sum(weights * density))
    cumulative = np.cumsum(weights * density)
    cumulative /= cumulative[-1]
    quantiles = (np.arange(40001) + 0.5) / 40001
    sampled = np.interp(quantiles, cumulative, grid)
    ratio = signed_quadrature_ratio(amplitude, angle, sampled, order)
    failures = _convolve_errors(ratio, tuple(count for count in shots if count > 1), bins=4096)
    failures[1] = wrong / total
    return {count: failures[count] for count in shots}


def _vacuum_ratio_sample(angle: float, count: int) -> np.ndarray:
    constant, quadratic, linear = vacuum_signed_factor(angle)
    probabilities = (np.arange(count) + 0.5) / count
    low = np.full(count, -12.0)
    high = np.full(count, 12.0)
    for _ in range(48):
        mid = 0.5 * (low + high)
        cdf = (
            0.5 * (1.0 + np.vectorize(math.erf)(mid))
            - np.exp(-(mid**2)) * (quadratic * mid + linear) / (2.0 * math.sqrt(math.pi))
        )
        low = np.where(cdf < probabilities, mid, low)
        high = np.where(cdf < probabilities, high, mid)
    outcomes = 0.5 * (low + high)
    ahead = constant + quadratic * outcomes**2 + linear * outcomes
    behind = constant + quadratic * outcomes**2 - linear * outcomes
    return np.log(ahead / behind)


def _convolve_errors(ratios: np.ndarray, shots: tuple[int, ...], bins: int = 4096) -> dict[int, float]:
    if not shots:
        return {}
    span = float(np.max(np.abs(ratios))) * 1.001
    edges = np.linspace(-span, span, bins + 1)
    width = float(edges[1] - edges[0])
    centers = 0.5 * (edges[:-1] + edges[1:])
    index = np.clip(np.digitize(ratios, edges) - 1, 0, bins - 1)
    histogram = np.bincount(index, minlength=bins).astype(float)
    histogram /= histogram.sum()
    current = histogram
    left = float(centers[0])
    failures: dict[int, float] = {}
    for count in range(1, max(shots) + 1):
        if count > 1:
            current = np.convolve(current, histogram)
            left += float(centers[0])
        if count in shots:
            values = left + np.arange(current.size) * width
            negative = values < -0.5 * width
            tie = np.abs(values) <= 0.5 * width
            failures[count] = float(current[negative].sum() + 0.5 * current[tie].sum())
    return failures


def joint_quadrature_ratio(
    amplitude: float,
    angle: float,
    signs: np.ndarray,
    quadratures: np.ndarray,
    order: int = 24,
) -> np.ndarray:
    """``log p(s, x) / p(−s, x)`` for the pair before the product ``z = s X``.

    Conjugation flips the qubit and leaves ``X``, so the opposite angle has
    density ``p(−s, x)``. On the vacuum ``p(−s, x) = p(s, −x)``, and this
    ratio is the signed-quadrature ratio of ``z``.
    """
    signs = np.asarray(signs, dtype=float)
    quadratures = np.asarray(quadratures, dtype=float)
    if amplitude == 0.0:
        return signed_quadrature_ratio(0.0, angle, signs * quadratures)
    plus, minus = _channel_factors(amplitude, angle, quadratures, order)
    numerator = np.where(signs > 0.0, plus, minus)
    denominator = np.where(signs > 0.0, minus, plus)
    return np.log(numerator / denominator)


def joint_quadrature_performance(
    amplitude: float,
    angle: float,
    shots: tuple[int, ...] = (1, 4, 16),
    order: int = 24,
) -> dict[str, float]:
    """Information in ``(s, X)`` and the error of its likelihood sum.

    ``product_bits`` and ``product_error_*`` are the signed quadrature on the
    same preparation. The decision record is ``log p(s, x) − log p(−s, x)``.
    """
    product = signed_quadrature_performance(amplitude, angle, shots, order)
    report: dict[str, float] = {
        "bits": _joint_bits(amplitude, angle, order),
        "product_bits": product["bits"],
    }
    for count in shots:
        report[f"product_error_{count}"] = product[f"error_{count}"]
    if amplitude == 0.0:
        for count in shots:
            report[f"error_{count}"] = product[f"error_{count}"]
        return report
    for count, failure in _joint_errors(amplitude, angle, shots, order).items():
        report[f"error_{count}"] = failure
    return report


def _channel_factors(
    amplitude: float,
    angle: float,
    outcomes: np.ndarray,
    order: int,
) -> tuple[np.ndarray, np.ndarray]:
    """Polynomial factors of ``p(s = +1, x)`` and ``p(s = −1, x)``."""
    coefficients = _quadrature_coefficients(amplitude, angle, order)
    outcomes = np.asarray(outcomes, dtype=float)
    plus = _number_field(outcomes, coefficients[0]) ** 2 + _number_field(outcomes, coefficients[1]) ** 2
    minus = _number_field(outcomes, coefficients[2]) ** 2 + _number_field(outcomes, coefficients[3]) ** 2
    return plus, minus


def _joint_bits(amplitude: float, angle: float, order: int, nodes: int = 180) -> float:
    from numpy.polynomial.hermite import hermgauss

    if amplitude == 0.0:
        return _signed_bits(0.0, angle, order, nodes)
    nodes_x, weights = hermgauss(nodes)
    plus, minus = _channel_factors(amplitude, angle, nodes_x, order)
    mixture = 0.5 * (plus + minus)
    log_mixture = (-(nodes_x**2) + np.log(mixture)) / math.log(2.0)

    def contribution(factor: np.ndarray) -> float:
        log_density = (-(nodes_x**2) + np.log(factor)) / math.log(2.0)
        return float(np.sum(weights * factor * (log_density - log_mixture)))

    return contribution(plus) + contribution(minus)


def _joint_errors(
    amplitude: float,
    angle: float,
    shots: tuple[int, ...],
    order: int,
) -> dict[int, float]:
    grid = np.linspace(-14.0, 14.0, 80001)
    plus, minus = _channel_factors(amplitude, angle, grid, order)
    density_plus = np.exp(-(grid**2)) * plus
    density_minus = np.exp(-(grid**2)) * minus
    step = float(grid[1] - grid[0])
    weights = np.full(grid.shape, step)
    weights[0] *= 0.5
    weights[-1] *= 0.5
    wrong = float(
        np.sum(weights[plus < minus] * density_plus[plus < minus])
        + np.sum(weights[minus < plus] * density_minus[minus < plus])
    )
    total = float(np.sum(weights * (density_plus + density_minus)))
    ratio_plus = np.log(np.maximum(plus, 1e-300) / np.maximum(minus, 1e-300))
    ordered = np.argsort(np.concatenate([ratio_plus, -ratio_plus]))
    masses = np.concatenate([weights * density_plus, weights * density_minus])[ordered]
    ratios = np.concatenate([ratio_plus, -ratio_plus])[ordered]
    cumulative = np.cumsum(masses)
    cumulative /= cumulative[-1]
    quantiles = (np.arange(40001) + 0.5) / 40001
    sampled = np.interp(quantiles, cumulative, ratios)
    failures = _convolve_errors(sampled, tuple(count for count in shots if count > 1))
    failures[1] = wrong / total
    return {count: failures[count] for count in shots}


def preparation_budget(
    amplitude: float = 1.0,
    angle: float = 0.2,
    budget: int = 64,
    seed: int = 0,
    trials: int = 200,
) -> dict[str, float]:
    """Labeled preparations that calibrate the binned readout, and one shared budget.

    Thirty-two equal bins on ``[-4, 4]`` plus two tails. A half-count is added
    to every bin. Calibration shots are split equally between the two known
    signs. ``budget`` counts those shots and the unknown-sign shots together.
    """
    grid = np.linspace(-14.0, 14.0, 20001)
    plus, minus = _channel_factors(amplitude, angle, grid, 24)
    density_plus = np.exp(-(grid**2)) * plus
    density_minus = np.exp(-(grid**2)) * minus
    step = float(grid[1] - grid[0])
    weights = np.full(grid.shape, step)
    weights[0] *= 0.5
    weights[-1] *= 0.5
    product = density_plus + density_minus[::-1]
    edges = np.concatenate([np.array([-np.inf]), np.linspace(-4.0, 4.0, 33), np.array([np.inf])])
    bin_index = np.digitize(grid, edges[1:-1])
    bin_count = len(edges) - 1

    def binned(density: np.ndarray) -> np.ndarray:
        return np.array(
            [float(np.sum(weights[bin_index == b] * density[bin_index == b])) for b in range(bin_count)]
        )

    joint_plus = binned(density_plus)
    joint_minus = binned(density_minus)
    joint_atoms = np.concatenate([joint_plus, joint_minus])
    joint_atoms /= joint_atoms.sum()
    joint_opposite = np.concatenate([joint_minus, joint_plus])
    joint_opposite /= joint_opposite.sum()
    product_atoms = binned(product)
    product_atoms /= product_atoms.sum()
    product_opposite = product_atoms[::-1]

    def repeated_error(ratio: np.ndarray, truth: np.ndarray, count: int) -> float:
        if count == 1:
            return float(truth[ratio < 0.0].sum() + 0.5 * truth[np.abs(ratio) < 1e-15].sum())
        span = max(float(np.max(np.abs(ratio))) * 1.02, 1e-3)
        bins = 2048
        bin_edges = np.linspace(-span, span, bins + 1)
        width = float(bin_edges[1] - bin_edges[0])
        centers = 0.5 * (bin_edges[:-1] + bin_edges[1:])
        index = np.clip(np.digitize(ratio, bin_edges) - 1, 0, bins - 1)
        histogram = np.zeros(bins)
        np.add.at(histogram, index, truth)
        histogram /= histogram.sum()
        size = 1
        while size < (count + 1) * bins:
            size *= 2
        buffer = np.zeros(size)
        buffer[:bins] = histogram
        distribution = np.clip(np.fft.ifft(np.fft.fft(buffer) ** count).real, 0.0, None)
        distribution /= distribution.sum()
        values = count * centers[0] + np.arange(size) * width
        negative = values < -0.5 * width
        tie = np.abs(values) <= 0.5 * width
        return float(distribution[negative].sum() + 0.5 * distribution[tie].sum())

    def plug_in(count_positive: np.ndarray, count_negative: np.ndarray) -> np.ndarray:
        positive = (count_positive + 0.5) / (count_positive.sum() + 0.5 * len(count_positive))
        negative = (count_negative + 0.5) / (count_negative.sum() + 0.5 * len(count_negative))
        return np.log(positive / negative)

    known_joint = np.log(np.maximum(joint_atoms, 1e-18) / np.maximum(joint_opposite, 1e-18))
    known_product = np.log(np.maximum(product_atoms, 1e-18) / np.maximum(product_opposite, 1e-18))
    generator = np.random.default_rng(seed)

    def mean_error(each: int, test_count: int, kind: str) -> tuple[float, float]:
        values = []
        for _ in range(trials):
            if kind == "joint":
                ratio = plug_in(
                    generator.multinomial(each, joint_atoms),
                    generator.multinomial(each, joint_opposite),
                )
                values.append(repeated_error(ratio, joint_atoms, test_count))
            else:
                ratio = plug_in(
                    generator.multinomial(each, product_atoms),
                    generator.multinomial(each, product_opposite),
                )
                values.append(repeated_error(ratio, product_atoms, test_count))
        array = np.array(values)
        return float(array.mean()), float(array.std() / math.sqrt(trials))

    one_shot: dict[int, tuple[float, float]] = {}
    for each in (32, 64, 128, 256, 512, 1024):
        one_shot[2 * each] = (
            mean_error(each, 1, "joint"),
            mean_error(each, 1, "product"),
        )
    # The shared budget uses its own draws. Sixteen calibration shots leave
    # the rest for decisions; forty-eight leave sixteen.
    generator = np.random.default_rng(seed + 1)
    held_trials = trials
    trials = 40
    short_joint, short_joint_error = mean_error(8, budget - 16, "joint")
    short_product, short_product_error = mean_error(8, budget - 16, "product")
    long_joint, long_joint_error = mean_error(24, budget - 48, "joint")
    long_product, long_product_error = mean_error(24, budget - 48, "product")
    trials = held_trials
    return {
        "bins": float(bin_count),
        "ceiling_joint": repeated_error(known_joint, joint_atoms, 1),
        "ceiling_product": repeated_error(known_product, product_atoms, 1),
        "calibration_shots": 512.0,
        "at_256_joint": one_shot[256][0][0],
        "at_256_product": one_shot[256][1][0],
        "at_512_joint": one_shot[512][0][0],
        "at_512_joint_stderr": one_shot[512][0][1],
        "at_512_product": one_shot[512][1][0],
        "at_512_product_stderr": one_shot[512][1][1],
        "at_2048_joint": one_shot[2048][0][0],
        "at_2048_product": one_shot[2048][1][0],
        "budget": float(budget),
        "short_joint": short_joint,
        "short_joint_stderr": short_joint_error,
        "short_product": short_product,
        "short_product_stderr": short_product_error,
        "long_joint": long_joint,
        "long_joint_stderr": long_joint_error,
        "long_product": long_product,
        "long_product_stderr": long_product_error,
    }


def branch_correction_budget(
    amplitude: float = 1.0,
    angle: float = 0.2,
    budget: int = 128,
    seed: int = 0,
    repetitions: int = 30,
) -> dict[str, float]:
    """Learn only the branch correction, shrunk toward the product rule.

    The learned quantities are, in each bin of ``z = s X``, the conditional
    probabilities ``π_+(s = +1 | bin)`` and ``π_−(s = +1 | bin)``. The product
    log likelihood ratio is not learned. A weight ``α`` in
    ``{0, 1/4, 1/2, 3/4, 1}`` mixes each probability with the pooled value;
    ``α = 0`` is the product rule. ``α`` is chosen by the log score of the
    known sign on a separate selection set. Fit shots, selection shots, and
    decision shots add to ``budget``.

    Each repetition draws an independent fit and selection. The error of a
    frozen rule is the exact tail of its likelihood sum, not one noisy call.
    The reported bar is the standard error of that error across repetitions.
    The product baseline spends the whole budget on decisions.
    """
    if budget < 4:
        raise ValueError("the budget must cover one fit and one selection shot of each sign")
    grid = np.linspace(-14.0, 14.0, 20001)
    plus, minus = _channel_factors(amplitude, angle, grid, 24)
    density_plus = np.exp(-(grid**2)) * plus
    density_minus = np.exp(-(grid**2)) * minus
    step = float(grid[1] - grid[0])
    weights = np.full(grid.shape, step)
    weights[0] *= 0.5
    weights[-1] *= 0.5
    product_density = density_plus + density_minus[::-1]
    product_ratio = np.log(np.maximum(product_density, 1e-300) / np.maximum(product_density[::-1], 1e-300))
    edges = np.concatenate([np.array([-np.inf]), np.linspace(-4.0, 4.0, 9), np.array([np.inf])])
    bin_count = len(edges) - 1
    bin_of = np.digitize(grid, edges[1:-1])
    bin_of_negative = np.digitize(-grid, edges[1:-1])
    positive_mass = float((weights * density_plus).sum())
    positive_cdf = np.cumsum(weights * density_plus)
    positive_cdf /= positive_cdf[-1]
    negative_cdf = np.cumsum(weights * density_minus)
    negative_cdf /= negative_cdf[-1]
    decision_masses = np.concatenate([weights * density_plus, weights * density_minus])
    shrinkage = (0.0, 0.25, 0.5, 0.75, 1.0)
    generator = np.random.default_rng(seed)

    def repeated_error(values: np.ndarray, masses: np.ndarray, count: int) -> float:
        span = max(float(np.max(np.abs(values))) * 1.02, 1e-3)
        bins = 1024
        bin_edges = np.linspace(-span, span, bins + 1)
        width = float(bin_edges[1] - bin_edges[0])
        centers = 0.5 * (bin_edges[:-1] + bin_edges[1:])
        index = np.clip(np.digitize(values, bin_edges) - 1, 0, bins - 1)
        histogram = np.zeros(bins)
        np.add.at(histogram, index, masses)
        histogram /= histogram.sum()
        size = 1
        while size < (count + 1) * bins:
            size *= 2
        buffer = np.zeros(size)
        buffer[:bins] = histogram
        distribution = np.clip(np.fft.ifft(np.fft.fft(buffer) ** count).real, 0.0, None)
        distribution /= distribution.sum()
        coordinate = count * centers[0] + np.arange(size) * width
        negative = coordinate < -0.5 * width
        tie = np.abs(coordinate) <= 0.5 * width
        return float(distribution[negative].sum() + 0.5 * distribution[tie].sum())

    def draw(count: int, flip: bool) -> tuple[np.ndarray, np.ndarray, np.ndarray, np.ndarray]:
        positive_count = int(generator.binomial(count, positive_mass))
        negative_count = count - positive_count
        positive_x = (
            np.interp(generator.random(positive_count), positive_cdf, grid)
            if positive_count
            else np.empty(0)
        )
        negative_x = (
            np.interp(generator.random(negative_count), negative_cdf, grid)
            if negative_count
            else np.empty(0)
        )
        qubit = np.concatenate([np.ones(positive_count), -np.ones(negative_count)])
        quadrature = np.concatenate([positive_x, negative_x])
        if flip:
            qubit = -qubit
        signed = qubit * quadrature
        ahead = np.interp(signed, grid, product_density)
        behind = np.interp(-signed, grid, product_density)
        ratio = np.log(np.maximum(ahead, 1e-300) / np.maximum(behind, 1e-300))
        return qubit, signed, ratio, np.full(count, -1.0 if flip else 1.0)

    def evaluate(fit_each: int, select_each: int) -> tuple[float, float, float]:
        decisions = budget - 2 * fit_each - 2 * select_each
        weights_chosen = []
        errors = []
        for _ in range(repetitions):
            counts = np.zeros((2, 2, bin_count))
            for hypothesis, flip in ((0, False), (1, True)):
                qubit, signed, _ratio, _label = draw(fit_each, flip)
                bins_hit = np.digitize(signed, edges[1:-1])
                for branch, value in ((0, 1.0), (1, -1.0)):
                    counts[hypothesis, branch] += np.bincount(bins_hit[qubit == value], minlength=bin_count)
            beta = 0.5
            conditional = np.zeros((2, bin_count))
            for hypothesis in (0, 1):
                conditional[hypothesis] = (counts[hypothesis, 0] + beta) / (
                    counts[hypothesis].sum(axis=0) + 2.0 * beta
                )
            pooled = (counts[:, 0].sum(axis=0) + beta) / (counts.sum(axis=(0, 1)) + 2.0 * beta)
            selected = [draw(select_each, False), draw(select_each, True)]
            qubit = np.concatenate([item[0] for item in selected])
            signed = np.concatenate([item[1] for item in selected])
            ratio = np.concatenate([item[2] for item in selected])
            label = np.concatenate([item[3] for item in selected])
            best_weight, best_score, tables = 0.0, -np.inf, None
            for weight in shrinkage:
                mixed = (1.0 - weight) * pooled + weight * conditional
                positive_table = np.log(np.maximum(mixed[0], 1e-12)) - np.log(np.maximum(mixed[1], 1e-12))
                negative_table = np.log(np.maximum(1.0 - mixed[0], 1e-12)) - np.log(
                    np.maximum(1.0 - mixed[1], 1e-12)
                )
                bins_hit = np.digitize(signed, edges[1:-1])
                branch = np.where(qubit > 0.0, positive_table[bins_hit], negative_table[bins_hit])
                score = float((-np.logaddexp(0.0, -(label * (ratio + branch)))).sum())
                if score > best_score + 1e-12 or (
                    abs(score - best_score) <= 1e-12 and weight < best_weight
                ):
                    best_weight, best_score = weight, score
                    tables = (positive_table, negative_table)
            positive_table, negative_table = tables
            statistic = np.concatenate(
                [
                    product_ratio + positive_table[bin_of],
                    product_ratio[::-1] + negative_table[bin_of_negative],
                ]
            )
            weights_chosen.append(best_weight)
            errors.append(repeated_error(statistic, decision_masses, decisions))
        error_array = np.array(errors)
        return (
            float(np.mean(weights_chosen)),
            float(error_array.mean()),
            float(error_array.std() / math.sqrt(repetitions)),
        )

    minimum_weight, minimum_error, minimum_bar = evaluate(1, 1)
    wider_weight, wider_error, wider_bar = evaluate(8, 8)
    return {
        "product_error_128": repeated_error(product_ratio, weights * product_density, budget),
        "exact_joint_error_124": repeated_error(
            np.concatenate([np.log(np.maximum(density_plus, 1e-300) / np.maximum(density_minus, 1e-300)),
                             -np.log(np.maximum(density_plus, 1e-300) / np.maximum(density_minus, 1e-300))]),
            decision_masses,
            budget - 4,
        ),
        "minimum_error": minimum_error,
        "minimum_bar": minimum_bar,
        "minimum_weight": minimum_weight,
        "wider_error": wider_error,
        "wider_bar": wider_bar,
        "wider_weight": wider_weight,
        "decisions_after_minimum": float(budget - 4),
        "decisions_after_wider": float(budget - 32),
    }


def oracle_reuse_boundary(
    amplitude: float = 1.0,
    angle: float = 0.2,
    point_counts: tuple[int, ...] = (20001, 40001),
    bin_counts: tuple[int, ...] = (1024, 2048, 4096),
) -> dict[str, float]:
    """Joint decisions at 123 and 124 shots against the product at 128.

    Every quadrature grid in ``point_counts`` is paired with every histogram
    size in ``bin_counts``. The quoted value is the finest pair. The spread is
    the largest absolute change of that value across the pairs.
    """
    columns = {123: [], 124: [], 128: []}
    for points in point_counts:
        _grid, weights, density_plus, density_minus, product_density, product_ratio = _quadrature_laws(
            amplitude, angle, points
        )
        del _grid
        joint_ratio = np.log(np.maximum(density_plus, 1e-300) / np.maximum(density_minus, 1e-300))
        joint_values = np.concatenate([joint_ratio, -joint_ratio])
        joint_masses = np.concatenate([weights * density_plus, weights * density_minus])
        product_masses = weights * product_density
        for bins in bin_counts:
            columns[123].append(_fft_sum_error(joint_values, joint_masses, 123, bins))
            columns[124].append(_fft_sum_error(joint_values, joint_masses, 124, bins))
            columns[128].append(_fft_sum_error(product_ratio, product_masses, 128, bins))
    joint_123 = columns[123][-1]
    joint_124 = columns[124][-1]
    product_128 = columns[128][-1]
    spread_123 = max(columns[123]) - min(columns[123])
    spread_124 = max(columns[124]) - min(columns[124])
    spread_128 = max(columns[128]) - min(columns[128])
    loses = min(a - b for a, b in zip(columns[123], columns[128]))
    wins = min(b - a for a, b in zip(columns[124], columns[128]))
    return {
        "joint_123": joint_123,
        "joint_124": joint_124,
        "product_128": product_128,
        "spread_123": spread_123,
        "spread_124": spread_124,
        "spread_128": spread_128,
        "loss_margin": loses,
        "win_margin": wins,
        "resolved": float(loses > 0.0 and wins > 0.0),
    }


def reused_branch_correction(
    amplitude: float = 1.0,
    angle: float = 0.2,
    targets: tuple[int, ...] = (1, 8, 16, 32),
    budget_per_target: int = 128,
    fit_each: int = 8,
    select_each: int = 8,
    seed: int = 0,
    repetitions: int = 30,
) -> dict[str, float]:
    """One calibration, reused for ``M`` targets, against one product budget.

    The generator, amplitude, and angle are fixed. Fit and selection are run
    once per repetition and charged once. The total number of preparations is
    ``budget_per_target * M``. Each target receives an equal share of what
    remains after calibration. The product rule is not learned and spends the
    whole budget on decisions, ``budget_per_target`` shots on every target.

    The conditional decision risk is the exact error of the frozen rule. The
    bars are the standard error of that risk across independent calibrations.
    """
    _grid, weights, density_plus, density_minus, product_density, product_ratio = _quadrature_laws(
        amplitude, angle
    )
    grid = _grid
    edges = np.concatenate([np.array([-np.inf]), np.linspace(-4.0, 4.0, 9), np.array([np.inf])])
    bin_count = len(edges) - 1
    bin_of = np.digitize(grid, edges[1:-1])
    bin_of_negative = np.digitize(-grid, edges[1:-1])
    positive_mass = float((weights * density_plus).sum())
    positive_cdf = np.cumsum(weights * density_plus)
    positive_cdf /= positive_cdf[-1]
    negative_cdf = np.cumsum(weights * density_minus)
    negative_cdf /= negative_cdf[-1]
    decision_masses = np.concatenate([weights * density_plus, weights * density_minus])
    shrinkage = (0.0, 0.25, 0.5, 0.75, 1.0)
    calibration = 2 * fit_each + 2 * select_each
    generator = np.random.default_rng(seed)
    product_error = _fft_sum_error(product_ratio, weights * product_density, budget_per_target, 2048)
    risks = {count: [] for count in targets}
    chosen = []

    def draw(count: int, flip: bool) -> tuple[np.ndarray, np.ndarray, np.ndarray, np.ndarray]:
        positive_count = int(generator.binomial(count, positive_mass))
        negative_count = count - positive_count
        positive_x = (
            np.interp(generator.random(positive_count), positive_cdf, grid) if positive_count else np.empty(0)
        )
        negative_x = (
            np.interp(generator.random(negative_count), negative_cdf, grid) if negative_count else np.empty(0)
        )
        qubit = np.concatenate([np.ones(positive_count), -np.ones(negative_count)])
        quadrature = np.concatenate([positive_x, negative_x])
        if flip:
            qubit = -qubit
        signed = qubit * quadrature
        ahead = np.interp(signed, grid, product_density)
        behind = np.interp(-signed, grid, product_density)
        ratio = np.log(np.maximum(ahead, 1e-300) / np.maximum(behind, 1e-300))
        return qubit, signed, ratio, np.full(count, -1.0 if flip else 1.0)

    for _ in range(repetitions):
        counts = np.zeros((2, 2, bin_count))
        for hypothesis, flip in ((0, False), (1, True)):
            qubit, signed, _ratio, _label = draw(fit_each, flip)
            bins_hit = np.digitize(signed, edges[1:-1])
            for branch, value in ((0, 1.0), (1, -1.0)):
                counts[hypothesis, branch] += np.bincount(bins_hit[qubit == value], minlength=bin_count)
        beta = 0.5
        conditional = np.zeros((2, bin_count))
        for hypothesis in (0, 1):
            conditional[hypothesis] = (counts[hypothesis, 0] + beta) / (
                counts[hypothesis].sum(axis=0) + 2.0 * beta
            )
        pooled = (counts[:, 0].sum(axis=0) + beta) / (counts.sum(axis=(0, 1)) + 2.0 * beta)
        selected = [draw(select_each, False), draw(select_each, True)]
        qubit = np.concatenate([item[0] for item in selected])
        signed = np.concatenate([item[1] for item in selected])
        ratio = np.concatenate([item[2] for item in selected])
        label = np.concatenate([item[3] for item in selected])
        best_weight, best_score, tables = 0.0, -np.inf, None
        for weight in shrinkage:
            mixed = (1.0 - weight) * pooled + weight * conditional
            positive_table = np.log(np.maximum(mixed[0], 1e-12)) - np.log(np.maximum(mixed[1], 1e-12))
            negative_table = np.log(np.maximum(1.0 - mixed[0], 1e-12)) - np.log(
                np.maximum(1.0 - mixed[1], 1e-12)
            )
            bins_hit = np.digitize(signed, edges[1:-1])
            branch = np.where(qubit > 0.0, positive_table[bins_hit], negative_table[bins_hit])
            score = float((-np.logaddexp(0.0, -(label * (ratio + branch)))).sum())
            if score > best_score + 1e-12 or (abs(score - best_score) <= 1e-12 and weight < best_weight):
                best_weight, best_score = weight, score
                tables = (positive_table, negative_table)
        positive_table, negative_table = tables
        chosen.append(best_weight)
        statistic = np.concatenate(
            [
                product_ratio + positive_table[bin_of],
                product_ratio[::-1] + negative_table[bin_of_negative],
            ]
        )
        for count in targets:
            remaining = budget_per_target * count - calibration
            decisions = remaining // count
            risks[count].append(_fft_sum_error(statistic, decision_masses, decisions, 1024))
    report: dict[str, float] = {
        "calibration_shots": float(calibration),
        "product_error": product_error,
        "mean_weight": float(np.mean(chosen)),
        "earned_any": 0.0,
    }
    for count in targets:
        sample = np.array(risks[count])
        report[f"mean_{count}"] = float(sample.mean())
        report[f"bar_{count}"] = float(sample.std() / math.sqrt(repetitions))
        report[f"median_{count}"] = float(np.median(sample))
        report[f"low_{count}"] = float(np.quantile(sample, 0.1))
        report[f"high_{count}"] = float(np.quantile(sample, 0.9))
        if sample.mean() < product_error:
            report["earned_any"] = 1.0
    return report


def _quadrature_laws(
    amplitude: float,
    angle: float,
    points: int = 20001,
) -> tuple[np.ndarray, np.ndarray, np.ndarray, np.ndarray, np.ndarray, np.ndarray]:
    grid = np.linspace(-14.0, 14.0, points)
    plus, minus = _channel_factors(amplitude, angle, grid, 24)
    density_plus = np.exp(-(grid**2)) * plus
    density_minus = np.exp(-(grid**2)) * minus
    step = float(grid[1] - grid[0])
    weights = np.full(grid.shape, step)
    weights[0] *= 0.5
    weights[-1] *= 0.5
    product_density = density_plus + density_minus[::-1]
    product_ratio = np.log(np.maximum(product_density, 1e-300) / np.maximum(product_density[::-1], 1e-300))
    return grid, weights, density_plus, density_minus, product_density, product_ratio


def _fft_sum_error(values: np.ndarray, masses: np.ndarray, count: int, bins: int) -> float:
    span = max(float(np.max(np.abs(values))) * 1.02, 1e-3)
    bin_edges = np.linspace(-span, span, bins + 1)
    width = float(bin_edges[1] - bin_edges[0])
    centers = 0.5 * (bin_edges[:-1] + bin_edges[1:])
    index = np.clip(np.digitize(values, bin_edges) - 1, 0, bins - 1)
    histogram = np.zeros(bins)
    np.add.at(histogram, index, masses)
    histogram /= histogram.sum()
    size = 1
    while size < (count + 1) * bins:
        size *= 2
    buffer = np.zeros(size)
    buffer[:bins] = histogram
    distribution = np.clip(np.fft.ifft(np.fft.fft(buffer) ** count).real, 0.0, None)
    distribution /= distribution.sum()
    coordinate = count * centers[0] + np.arange(size) * width
    negative = coordinate < -0.5 * width
    tie = np.abs(coordinate) <= 0.5 * width
    return float(distribution[negative].sum() + 0.5 * distribution[tie].sum())


def _biased_bit(probability: float) -> float:
    """Information in a fair sign when the opposite sign carries probability ``1 - p``."""
    if probability in (0.0, 1.0) or abs(probability - 0.5) < 1e-15:
        return 0.0
    return 1.0 + probability * math.log2(probability) + (1.0 - probability) * math.log2(1.0 - probability)


def _four_bits(law: dict[str, float]) -> float:
    keys = ("plus_positive", "plus_negative", "minus_positive", "minus_negative")
    # Conjugation flips the qubit and preserves the sign of X.
    reflected = (
        law["minus_positive"],
        law["minus_negative"],
        law["plus_positive"],
        law["plus_negative"],
    )
    direct = tuple(law[key] for key in keys)

    def entropy(probabilities: tuple[float, ...]) -> float:
        total = sum(probabilities)
        return -sum((p / total) * math.log2(p / total) for p in probabilities if p > 0.0)

    mixture = tuple(0.5 * (left + right) for left, right in zip(direct, reflected))
    return entropy(mixture) - entropy(direct)
