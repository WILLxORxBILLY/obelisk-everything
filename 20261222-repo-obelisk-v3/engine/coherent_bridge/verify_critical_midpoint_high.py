"""Exact scaled endpoint polynomial and generated interval-evaluator coefficients."""

import argparse
from collections import defaultdict

from flint import fmpq_mpoly_ctx

from critical_quartic_completion import R, add, inner, mul, norm, overlap, scale, star, sub
from verify_critical_midpoint_completion import KERNEL, POINTS, apply, midpoint_polynomial
from verify_critical_midpoint_disk import midpoint_residual_data
from verify_critical_midpoint_orbit import orbit_values

RING = fmpq_mpoly_ctx.get(("t", "p", "A", "B", "X", "Z", "R"))


def kernel_norm(vector):
    return inner(vector, apply(KERNEL, vector))[0]


def normalized_polynomial():
    """Return the normalized lower-margin numerator, with the budget eliminated in order zero."""
    t, p, A, B, X, Z, spare = RING.gens()
    g = 1 - t * t * p
    k = Z + B / 4
    w = (X, k)
    b = t * t * B * B
    a, c = (1 - b - t * A) / 2, (1 - b + t * A) / 2
    chi = 1 - t * t * spare
    V = 1 - t * t * (A * A + B * B)
    overlaps = list(map(overlap, POINTS))
    ell = [
        add(scale(overlaps[0], g / 3), scale(w, R(4, 9) * t * t * B)),
        (-R(4, 9) * t * t * B * X, -(g + 4 * t * t * B * k) / 9),
        add(scale(overlaps[2], -g / 3), scale(w, R(4, 9) * t * t * B)),
    ]
    remainder = [
        (R(2, 9) * (b + t * A), t * A / 9),
        (-2 * b / 9, -t * A / 9),
        (R(2, 9) * (b - t * A), t * A / 9),
    ]
    scaled_residual = [None, None, None]
    for i, sign, mass in ((0, 1, a), (2, -1, c)):
        interference = add(scale(w, R(2, 9)), scale(mul(overlaps[i], star(w)), R(1, 3)))
        quadratic = add(
            scale(overlaps[i], -R(1, 6)),
            (R(2, 9) * mass * B * B + R(4, 9) * t * t * B * B * norm(w), 0),
        )
        quadratic = add(quadratic, scale(interference, sign * g * B))
        scaled_residual[i] = add((sign * 2 * mass * A / 9, mass * A / 9), scale(quadratic, t))
    middle = add(scale(mul(star(w), ell[1]), -2), scale(remainder[1], B))
    scaled_residual[1] = scale(middle, t * B)
    endpoints = [add(scale(scaled_residual[i], t), scale(overlaps[i], R(1, 6))) for i in (0, 2)]
    minors = [
        (t * A * X - B * g / 2 + X, (1 + t * A) * k),
        (g / 2 - b * g / 2 + t**3 * A * B * X, t**3 * A * B * k),
        (t * A * X - B * g / 2 - X, (t * A - 1) * k),
    ]
    scaled_signal = [mul(star(d), amp) for d, amp in zip(minors, [endpoints[0], middle, endpoints[1]])]
    defect_max = R(4, 9) + R(4, 9) * t * t * p * p
    defect_max -= R(16, 27) * norm(w) + R(8, 27) * B * B + R(32, 27) * B * k
    budget = 4 * a * c * (1 - A * A - B * B - V * spare)
    budget -= 4 * norm(add(scale(w, V), (g * t * B * A / 2, 0)))
    base = 2 * kernel_norm(scaled_residual) - R(8, 243) * B * B - R(11, 2700) * defect_max
    return a * c * chi * (base + spare / 100) + kernel_norm(scaled_signal) + R(11, 24300) * budget


def coefficient(polynomial, degree):
    return RING.from_dict({
        (0, *exp[1:]): val for exp, val in polynomial.terms() if exp[0] == degree
    })


def verify_coefficients(polynomial):
    _, _, A, B, X, Z, spare = RING.gens()
    assert coefficient(polynomial, 0) == (
        R(289, 24300) * A**2 + R(578, 18225) * X**2
        + R(1156, 18225) * Z**2 + R(199, 97200) * spare
    )
    assert coefficient(polynomial, 1) == -R(137, 2025) * A * B * X
    tangent = R(0)
    for exp, val in coefficient(polynomial, 2).terms():
        if not (exp[2] or exp[4] or exp[5] or exp[6]):
            assert exp[3] % 2 == 0
            tangent += val * R(1, 2)**exp[1] * R(2, 3)**(exp[3] // 2)
    assert tangent == R(263, 32400)


def verify_exact_samples(polynomial):
    for t, g in ((R(15, 113), R(112, 113)), (R(16, 65), R(63, 65))):
        assert t*t + g*g == 1
        A, B, X = R(1, 5), R(2, 3), R(1, 40)
        b, a_diff = t*t*B*B, t*A
        masses = ((1 - b - a_diff)/2, b, (1 - b + a_diff)/2)
        a, _, c = masses
        for K in (R(-1, 5), R(1, 5), R(0)):
            x, k = t*t*B*X, t*t*B*K
            gamma = [(x+g/2, k), (-2*x, -2*k), (x-g/2, k)]
            chi = sum(norm(z)/m for z, m in zip(gamma, masses))
            spare = (1-chi)/(t*t)
            assert 0 < chi < 1
            overlaps = list(map(overlap, POINTS))
            ell = apply(KERNEL, list(map(mul, gamma, overlaps)))
            m = apply(KERNEL, [scale(ci, bi) for ci, bi in zip(overlaps, masses)])
            amp = [
                add(mul(star(z), l), scale(sub(scale(ci, R(2, 3)), mi), bi))
                for z, l, ci, mi, bi in zip(gamma, ell, overlaps, m, masses)
            ]
            for i in (0, 2):
                amp[i] = sub(amp[i], scale(overlaps[i], R(1, 6)))
            residual = kernel_norm(amp)
            num, den = midpoint_polynomial(masses, gamma)
            for Y in (*POINTS, R(1, 7)):
                core, extra, tail, D, D_max = orbit_values(masses, gamma, Y)
                _, E, margin = midpoint_residual_data(masses, gamma, Y)
                assert den(Y) > 0 and margin == num(Y)/den(Y)
                assert E == core + extra + tail
                base = 2*residual + core - R(8, 243)*b - R(11, 2700)*D_max
                gap = extra + tail + R(11, 2700)*(D_max - D)
                assert margin == base + gap
                scaled = polynomial(t, 1/(1+g), A, B, X, K-B/4, spare)
                assert scaled == a*c*chi*(base/(t*t) + spare/100)
    assert R(9, 32)**2 > 1 - R(24, 25)**2
    print("Verified both phase signs, all collision checks, and exact margin normalization.")


def emit_interval_evaluator(polynomial):
    terms = defaultdict(list)
    for exp, value in polynomial.terms():
        if exp[0] < 2:
            continue
        assert max(abs(value.numerator), value.denominator) < 2**53
        factors = [f"rational({value.numerator}, {value.denominator})"]
        factors.extend(f"powers[{i}][{p}]" for i, p in enumerate(exp[1:]) if p)
        terms[exp[0] - 2].append(" * ".join(factors))
    print("Interval jet_remainder(Interval t, Interval p, Interval A, Interval B,")
    print("                       Interval X, Interval Z, Interval R) {")
    print("    const Interval vars[] = {p, A, B, X, Z, R};")
    print("    Interval powers[6][13];")
    print("    const int degrees[] = {4, 6, 12, 6, 6, 2};")
    print("    for (int i = 0; i < 6; ++i) {")
    print("        powers[i][0] = 1; powers[i][1] = vars[i]; powers[i][2] = square(vars[i]);")
    print("        for (int j = 3; j <= degrees[i]; ++j) powers[i][j] = powers[i][j-2] * powers[i][2];")
    print("    }")
    print("    Interval even = 0, odd = 0;")
    for i in reversed(range(polynomial.degrees()[0] - 1)):
        name = "even" if i % 2 == 0 else "odd"
        print(f"    {name} = {name} * square(t)\n        + " + "\n        + ".join(terms[i]) + ";")
    print("    return even + t * odd;\n}")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled.")
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--emit", action="store_true", help="Emit the C++ interval evaluator.")
    args = parser.parse_args()
    polynomial = normalized_polynomial()
    verify_coefficients(polynomial)
    if args.emit:
        emit_interval_evaluator(polynomial)
    else:
        verify_exact_samples(polynomial)
