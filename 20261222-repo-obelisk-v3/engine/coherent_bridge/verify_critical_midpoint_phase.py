"""Validated gauge covers and exact paired-phase checks for the midpoint quartic."""

from fractions import Fraction

from flint import arb, ctx, fmpq_mpoly_ctx

from critical_quartic_completion import (
    R,
    add,
    defect,
    inner,
    mul,
    nodes,
    norm,
    overlap,
    scale,
    star,
    sub,
)
from verify_critical_midpoint_completion import KERNEL, POINTS, apply, midpoint_polynomial
from verify_critical_midpoint_disk import box_value, midpoint_residual_data, split_box
from verify_critical_midpoint_shared_budget import budget_remainder

KAPPA = R(11, 2700)
MARGIN = R(1, 100000)


def certify_gauge_cover(cap, both_phases):
    """Cover (b0, imbalance^2, g) with enclosing Arb balls and exact box splits."""
    ctx.prec = 96
    lower_gauge = Fraction(2, 5)
    scales = (Fraction(3, 4), Fraction(1), cap - lower_gauge)
    boxes = [((Fraction(0), scales[0]), (Fraction(0), scales[1]), (lower_gauge, cap))]
    counts = [0, 0, 0]
    kappa, margin, sqrt2 = arb(str(KAPPA)), arb(str(MARGIN)), arb(2).sqrt()
    while boxes:
        box = boxes.pop()
        b, imbalance_sq, g = map(box_value, box)
        variance = 1 - b - imbalance_sq
        mass_room = (1 - b) ** 2 - imbalance_sq
        gauge_room = variance - g * g
        if mass_room.upper() < 0 or gauge_room.upper() < 0:
            counts[0] += 1
            continue
        if variance > 0:
            radius_sq = b * mass_room * gauge_room / (4 * variance * variance)
            center_sq = g * g * b * b * imbalance_sq / (4 * variance * variance)
            radius = radius_sq.upper().sqrt()
            center = center_sq.upper().sqrt()
            h0 = (8 * b * b - 4 * b + 6 * imbalance_sq + 6) / 27 - 2 * g * g / 9
            target = 8 * b / 243 + kappa * (8 * (1 - g) / 9 - 8 * b / 27)
            h_lower = h0 - 32 * (center + radius) ** 2 / 27
            signed_target = target
            if both_phases:
                max_k = radius / sqrt2
                h_lower -= 16 * g * max_k / 27
                signed_target += kappa * 32 * max_k / 27
            if h_lower > 0 and 2 * h_lower * h_lower - signed_target > margin:
                counts[1] += 1
                continue
            if both_phases:
                shifted = (center_sq + g * g / 32).upper().sqrt()
                tangent = (h0 + g * g / 27 - 32 * (shifted + radius) ** 2 / 27).mid()
                coefficient = 128 * tangent / 27
                if b > 0 and coefficient - 16 * kappa / (27 * b) > 0:
                    coefficient -= 16 * kappa / (27 * b)
                linear = (64 * tangent * g - 32 * kappa) / 27
                if coefficient > 0:
                    shift_sq = linear * linear / (8 * coefficient * coefficient)
                    shifted = (center_sq + shift_sq).upper().sqrt()
                    cost = coefficient * (shifted + radius) ** 2 - linear * linear / (8 * coefficient)
                    if 4 * tangent * h0 - 2 * tangent * tangent - target - cost > margin:
                        counts[1] += 1
                        continue
        boxes.extend(split_box(box, scales))
        counts[2] += 1
    print(f"Certified {'both signs' if both_phases else 'even part'} through {cap}.", counts)
    return counts


def reduced_paths(masses, g):
    """Return the two exact phase coefficients calculated directly in v^2=L."""
    a, b, c = masses
    ring = fmpq_mpoly_ctx.get(("u", "v", "r", "Y"))
    u, _, r, y = ring.gens()
    j = c - a
    variance = 1 - b - j * j
    L = (a * b * c * (variance - g * g - variance * r) - u * u) / 2
    x = (u - g * b * j / 2) / variance
    gamma0 = [(x + g / 2, 0), (-2 * x, 0), (x - g / 2, 0)]
    gamma1 = [(0, v / variance) for v in (1, -2, 1)]
    positive = [(norm(z) + L * norm(w)) / m for z, w, m in zip(gamma0, gamma1, masses)]
    overlaps = list(map(overlap, POINTS))
    m = apply(KERNEL, [scale(z, b_i) for z, b_i in zip(overlaps, masses)])
    ell = [apply(KERNEL, list(map(mul, gamma, overlaps))) for gamma in (gamma0, gamma1)]
    p = [
        [sub(scale(li, ai), mul(zi, mi)) for li, ai, zi, mi in zip(ls, positive, gamma, m)]
        for ls, gamma in zip(ell, (gamma0, gamma1))
    ]
    n0, n1 = [], []
    phi0 = phi1 = 0
    for zi, wi, b_i, a_i, mi, l0, l1 in zip(gamma0, gamma1, masses, positive, m, *ell):
        n0.append(sub(add(mul(star(zi), l0), scale(mul(star(wi), l1), L)), scale(mi, b_i)))
        n1.append(add(mul(star(zi), l1), mul(star(wi), l0)))
        phi0 += a_i * (norm(l0) + L * norm(l1)) + b_i * norm(mi)
        phi0 -= 2 * mul(add(mul(star(l0), zi), scale(mul(star(l1), wi), L)), mi)[0]
        phi1 += 2 * a_i * mul(star(l0), l1)[0]
        phi1 -= 2 * mul(add(mul(star(l0), wi), mul(star(l1), zi)), mi)[0]
    core0 = inner(p[0], apply(KERNEL, p[0]))[0] - inner(n0, apply(KERNEL, n0))[0] + phi0 / 3
    core0 += L * (inner(p[1], apply(KERNEL, p[1]))[0] - inner(n1, apply(KERNEL, n1))[0])
    core1 = 2 * (inner(p[0], apply(KERNEL, p[1]))[0] - inner(n0, apply(KERNEL, n1))[0]) + phi1 / 3
    Dcore0 = R(8, 9) * (1 - g) - R(4, 27) * positive[1] - R(8, 27) * b - R(4, 9) * r
    Dcore1 = -R(32, 27) / variance

    t = (1 + 0 * y, y)
    t2plus2 = add(mul(t, t), (2, 0))
    J = norm(t2plus2)
    N = (1 + 2 * y * y) * J
    cofactors = [mul(t, sub(t, (0, 1))), t2plus2, mul(t, add(t, (0, 1)))]
    row = list(map(star, cofactors))
    P0, P1 = (inner(row, pi) for pi in p)
    W0, W1 = (inner(row, list(map(mul, gamma, overlaps))) for gamma in (gamma0, gamma1))
    even_sq = norm(W0) + L * norm(W1)
    odd_sq = 2 * mul(star(W0), W1)[0]
    A, tail = 1, 1
    for node in nodes:
        gap_sq = 2 * (y - node) ** 2
        A *= 1 + gap_sq
        tail *= gap_sq
    duN = R(4, 9) * (J - (y * y - 1) * (2 * y * y - 3)) * (1 + 2 * y * y)
    even = -(core0 + KAPPA * Dcore0) * N - KAPPA * r * duN
    even -= 2 * r * (mul(star(P0), W0)[0] + L * mul(star(P1), W1)[0])
    odd = -(core1 + KAPPA * Dcore1) * N - 2 * r * (mul(star(P0), W1)[0] + mul(star(P1), W0)[0])
    return (
        (even - r * (r + R(1, 3)) * even_sq) * A + r * r * even_sq * tail,
        (odd - r * (r + R(1, 3)) * odd_sq) * A + r * r * odd_sq * tail,
        L,
        N * A,
    )


def verify_reduced_paths():
    fixtures = [
        ((R(9, 32), R(7, 16), R(9, 32)), R(9, 20)),
        ((R(9, 32), R(7, 16), R(9, 32)), R(3, 4)),
        ((R(1, 9), R(4, 9), R(4, 9)), R(2, 3)),
    ]
    for masses, g in fixtures:
        assert reduced_paths(masses, g) == budget_remainder(masses, g)
    print("Exact parity coefficient checks passed, including asymmetric and saturated fibers.")


def verify_projection_obstructions():
    fixtures = [
        (R(7, 16), R(9, 20), R(7, 50), R(16, 5625)),
        (R(1, 50), R(49, 50), R(3, 1000), R(4, 245)),
    ]
    Y = R(1, 7)
    for index, (b, g, k_abs, spare) in enumerate(fixtures):
        masses = ((1 - b) / 2, b, (1 - b) / 2)
        q_projection = []
        for sign in (-1, 1):
            k = sign * k_abs
            gamma = [(g / 2, k), (0, -2 * k), (-g / 2, k)]
            a = [norm(w) / mass for w, mass in zip(gamma, masses)]
            assert sum(a) + spare == 1 and spare > 0
            D = sum(defect(y, bi, ai, w) for y, bi, ai, w in zip(POINTS, masses, a, gamma))
            D += spare * defect(Y, R(0), R(1), (0, 0))
            assert D > 0
            h = (2 * g * g / 9 + 16 * g * k / 27 + 64 * k * k / 27) - (8 * b * b - 4 * b + 6) / 27
            q_projection.append(2 * h * h - 8 * b / 243 - KAPPA * D)
            without_E, E, full = midpoint_residual_data(masses, gamma, Y)
            exact, den = midpoint_polynomial(masses, gamma)
            assert full == exact(Y) / den(Y)
            assert full > (R(1, 50) if index == 0 else R(3, 5000))
            if sign == 1 or index == 1:
                assert without_E < -R(1, 3000) and without_E + E > 0
        if index == 0:
            assert sum(q_projection) / 2 > R(1, 60)
            assert q_projection[0] * q_projection[1] < 0
        else:
            assert sum(q_projection) / 2 < -R(1, 2000)
    print("Exact projected tests fail at feasible phase pairs whose full quartics are strictly negative.")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled.")
    verify_reduced_paths()
    verify_projection_obstructions()
    signed = certify_gauge_cover(Fraction(43, 100), both_phases=True)
    even = certify_gauge_cover(Fraction(7, 10), both_phases=False)
    assert signed[0] + signed[1] == signed[2] + 1
    assert even[0] + even[1] == even[2] + 1
