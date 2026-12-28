"""Certified midpoint coherence-disk cover and signed phase checks."""

from fractions import Fraction as Q
from math import comb

from flint import arb, ctx

from critical_quartic_completion import (
    R,
    Poly,
    add,
    defect,
    feature,
    inner,
    mul,
    norm,
    scale,
    star,
    sub,
    weighted_sum,
)
from verify_critical_midpoint_completion import midpoint_polynomial
from verify_critical_three_negative_levels import positive_bernstein
from verify_critical_two_directions import reference_vectors


def box_value(bounds):
    low, high = bounds
    return arb(str((low + high) / 2), str((high - low) / 2))


def split_box(box, scales):
    widths = [hi - lo for lo, hi in box]
    axis = max(range(3), key=lambda i: widths[i] / scales[i])
    low, high = box[axis]
    if widths[axis] < Q(1, 2**18):
        raise ArithmeticError(f"Unresolved disk box {box}.")
    mid = (low + high) / 2
    for interval in ((low, mid), (mid, high)):
        child = list(box)
        child[axis] = interval
        yield tuple(child)


def verify_disk_cover():
    ctx.prec = 96
    kappa = arb(11) / 2700
    root2 = arb(2).sqrt()
    margin = arb(1) / 10000
    scales = (Q(3, 4), Q(1), Q(2, 5))
    box = [tuple((Q(0), hi) for hi in scales)]
    counts = [0, 0, 0, 0]

    def certified(lower_h, target):
        return lower_h > 0 and 2 * lower_h * lower_h - target > margin

    while box:
        current = box.pop()
        b, d, g = map(box_value, current)
        V = 1 - b - d
        imbalance_room = (1 - b) * (1 - b) - d
        gauge_room = V - g * g
        if imbalance_room.upper() < 0 or gauge_room.upper() < 0:
            counts[0] += 1
            continue
        s = arb(2) / 3 - 2 * b / 9
        negative_h_baseline = (
            2 * (4 * b * b - 4 * b + 3 * d + 6) / 27 - 2 * s / 3 + arb(2) / 9
        )
        deficit_cost = 8 * b / 243
        D0 = 8 * (1 - g) / 9 - 8 * b / 27
        coarse_t0 = 2 * g * g / 9 + 8 * g / 75 + 8 * b * (1 - b) / 27
        if certified(
            negative_h_baseline - coarse_t0,
            deficit_cost + kappa * (D0 + arb(32) * 9 / (27 * 50)),
        ):
            counts[1] += 1
            continue
        if V > 0:
            radius_sq = b * imbalance_room * gauge_room / (4 * V * V)
            upper = radius_sq.upper()
            if upper < 0:
                counts[0] += 1
                continue
            radius = upper.sqrt()
            center_sq = g * g * (b * b * d / (4 * V * V) + arb(1) / 32)
            shifted = center_sq.upper().sqrt()
            cap = 5 * g * g / 27 + 32 * (shifted + radius) * (shifted + radius) / 27
            positive = certified(negative_h_baseline - cap, deficit_cost + kappa * D0)
            negative = certified(
                negative_h_baseline - (2 * g * g / 9 + 8 * b * (1 - b) / 27),
                deficit_cost + kappa * (D0 + 32 * radius / (27 * root2)),
            )
            if positive and negative:
                counts[2] += 1
                continue
        box.extend(split_box(current, scales))
        counts[3] += 1
    assert counts == [34, 1319, 9496, 10848]
    print("Certified g <= 2/5 with 1/10000 strict residual margin.", counts)


def midpoint_residual_data(masses, gamma, location):
    a = [norm(z) / b for z, b in zip(gamma, masses)]
    a.append(1 - sum(a))
    assert a[-1] >= 0
    b = [*masses, R(0)]
    z = [*gamma, (R(0), R(0))]
    y = [R(-1), R(0), R(1), location]
    f = list(map(feature, y))
    q = reference_vectors()

    def action(weights, v):
        return weighted_sum(f, [mul(w, inner(col, v)) for w, col in zip(weights, f)])

    minus = [(w, 0) for w in b]
    plus = [(w, 0) for w in a]
    l, m = action(z, q), action(minus, q)
    s = inner(q, m)[0]
    direction = list(map(sub, m, [scale(v, s) for v in q]))
    rho = inner(direction, direction)[0]
    assert rho > 0 and R(1, 2) <= s <= R(2, 3)
    d = list(map(sub, [scale(v, R(2, 3)) for v in q], m))
    U = list(map(add, action(plus, l), action(z, d)))
    V = list(map(add, action(list(map(star, z)), l), action(minus, d)))
    residual = list(map(sub, V, [scale(v, R(2, 9)) for v in q]))
    E = inner(l, U)[0] + inner(d, V)[0] - inner(U, U)[0] - inner(V, V)[0]
    D = sum(defect(yj, bj, aj, zj) for yj, bj, aj, zj in zip(y, b, a, z))
    T = R(4, 27) * (R(2, 3) - s) + R(11, 2700) * D
    two_without_E = (
        2 * (norm(inner(q, residual)) + norm(inner(direction, residual)) / rho) - T
    )
    return two_without_E, E, 2 * inner(residual, residual)[0] + E - T


def verify_phase_examples():
    b = [R(19, 40), R(1, 20), R(19, 40)]
    g, y = R(19, 20), R(1, 4)
    values = []
    for k in (R(-1, 100), R(0), R(1, 100)):
        gamma = [(g / 2, k), (0, -2 * k), (-g / 2, k)]
        num, den = midpoint_polynomial(b, gamma)
        values.append(-num(y) / den(y))
    assert values[0] < values[1] - R(1, 1000)
    assert values[1] + R(1, 1000) < values[2] < 0

    b = [R(159, 320), R(1, 160), R(159, 320)]
    g, k, y = R(199, 200), R(31, 20000), R(1, 6)
    gamma = [(g / 2, k), (0, -2 * k), (-g / 2, k)]
    without, E, full = midpoint_residual_data(b, gamma, y)
    assert without < -R(1, 5000)
    assert without + E > R(1, 50000)
    assert full > R(1, 50000)
    num, den = midpoint_polynomial(b, gamma)
    assert full == num(y) / den(y)
    print(
        "Exact phase differences have both signs; the high-gauge example requires E for the projected test."
    )


def coefficients_from_values(values):
    """Degree-six Bernstein coefficients from exact samples at i/6."""
    differences = list(values)
    basis = Poly([1])
    power = [Poly([]) for _ in range(7)]
    for i in range(7):
        for j, value in enumerate(basis.coeffs()):
            power[j] += value * differences[0]
        differences = [v - u for u, v in zip(differences, differences[1:])]
        basis = basis * Poly([-i, 6]) / (i + 1)
    return [
        sum(R(comb(i, j), comb(6, j)) * power[j] for j in range(i + 1))
        for i in range(7)
    ]


def verify_high_gauge_rectangle():
    masses = [R(159, 320), R(1, 160), R(159, 320)]
    gauges = [R(9948, 10000) + R(3, 10000) * R(i, 6) for i in range(7)]
    imaginary = [R(14, 10000) + R(15, 100000) * R(i, 6) for i in range(7)]
    matrix = []
    for g in gauges:
        samples = []
        for k in imaginary:
            gamma = [(g / 2, k), (0, -2 * k), (-g / 2, k)]
            numerator, denominator = midpoint_polynomial(masses, gamma)
            samples.append(numerator - denominator * R(1, 100000))
        matrix.append(coefficients_from_values(samples))
    for column in zip(*matrix):
        for polynomial in coefficients_from_values(column):
            for i in range(4):
                positive_bernstein(polynomial, R(i - 2, 2), R(i - 1, 2))
    tolerance = R(1, 10**9)
    variation = (5 * 961 + R(11, 2700) * R(9, 10) * 963) * tolerance
    assert R(1, 100000) - variation > R(1, 200000)
    print(
        "Certified 196 tensor coefficients for the high-gauge rectangle and its complex neighborhood."
    )


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled.")
    verify_disk_cover()
    verify_phase_examples()
    verify_high_gauge_rectangle()
