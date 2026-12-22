"""Exact identities and phase-pair regression for the validated orbit cover."""

import sympy as sp

from critical_quartic_completion import (
    R,
    add,
    defect,
    inner,
    inv,
    mul,
    nodes,
    norm,
    overlap,
    scale,
    star,
    sub,
)
from verify_critical_midpoint_completion import KERNEL, POINTS, apply, midpoint_polynomial
from verify_critical_midpoint_disk import midpoint_residual_data


def verify_formulas():
    b, j, g, x, k = sp.symbols("b j g x k", real=True)
    J = sp.I * sp.sqrt(2)
    ninth = sp.Rational(1, 9)
    masses = sp.Matrix([(1 - b - j) / 2, b, (1 - b + j) / 2])
    gamma = sp.Matrix([x + g / 2 + J * k, -2 * (x + J * k), x - g / 2 + J * k])
    c = sp.Matrix([(2 + J) / 3, sp.Rational(2, 3), (2 - J) / 3])
    K = sp.Matrix(3, 3, lambda i, j: sp.expand_complex(1 / (1 + J * (i - j))))
    y = g + 4 * k
    ell = ninth * sp.Matrix([4 * (x + g / 2) + J * y, -4 * x - J * y, 4 * (x - g / 2) + J * y])
    remainder = ninth * sp.Matrix([2 * (b + j) + J * j, -2 * b - J * j, 2 * (b - j) + J * j])
    shift = j * x - b * g / 2
    minors = sp.Matrix([shift + x + J * (1 + j) * k, shift + g / 2 + J * j * k, shift - x + J * (j - 1) * k])
    lower = sp.eye(3)
    lower[1, 0] = (1 - J) / 3
    lower[2, 0] = (1 - 2 * J) / 9
    lower[2, 1] = (2 - 4 * J) / 9
    assert (K * sp.diag(*c) * gamma - ell).applyfunc(sp.simplify) == sp.zeros(3, 1)
    assert (2 * c / 3 - K * sp.diag(*c) * masses - remainder).applyfunc(sp.simplify) == sp.zeros(3, 1)
    assert (masses.cross(gamma) - minors).applyfunc(sp.simplify) == sp.zeros(3, 1)
    assert (K - lower * sp.diag(1, sp.Rational(2, 3), sp.Rational(16, 27)) * lower.H).applyfunc(sp.simplify) == sp.zeros(3)
    gamma_c = sp.diag(*c) * gamma
    mass_c = sp.diag(*c) * masses
    overlap_mass = sp.Rational(2, 3) - 2 * b / 9
    h = (gamma_c.H * K * gamma_c - mass_c.H * K * mass_c)[0]
    h += 2 * overlap_mass / 3 - sp.Rational(2, 9)
    expected_h = (6 * g**2 + 16 * g * k + 32 * (x**2 + 2 * k**2) - 8 * b**2 + 4 * b - 6 * j**2 - 6) / 27
    assert sp.expand(h - expected_h) == 0

    signal = sp.Matrix([
        sp.conjugate(w) * (sp.conjugate(z) * l + bi * d)
        for w, z, l, bi, d in zip(minors, gamma, ell, masses, remainder)
    ])
    flip = sp.Matrix([[0, 0, 1], [0, 1, 0], [1, 0, 0]])
    assert (flip * K.conjugate() * flip - K).applyfunc(sp.simplify) == sp.zeros(3)
    assert (signal.subs({j: -j, x: -x}) - flip * signal.conjugate()).applyfunc(sp.simplify) == sp.zeros(3, 1)
    print("Verified exact orbit signals, reflection symmetry, and kernel pivots.")


def orbit_values(masses, gamma, Y):
    minimum = [norm(z) / b for z, b in zip(gamma, masses)]
    chi = sum(minimum)
    spare = 1 - chi
    beta = masses[0] * masses[1] * masses[2]
    assert 0 < chi <= 1
    c = [overlap(y) for y in POINTS]
    weighted_gamma = list(map(mul, gamma, c))
    ell = apply(KERNEL, weighted_gamma)
    m = apply(KERNEL, [scale(ci, b) for ci, b in zip(c, masses)])
    amplitude = [
        add(mul(star(z), l), scale(sub(scale(ci, R(2, 3)), mi), b))
        for z, l, ci, mi, b in zip(gamma, ell, c, m, masses)
    ]
    signals = []
    for i, value in enumerate(amplitude):
        j, k = (i + 1) % 3, (i + 2) % 3
        minor = sub(scale(gamma[k], masses[j]), scale(gamma[j], masses[k]))
        signals.append(mul(star(minor), value))
    core = inner(signals, apply(KERNEL, signals))[0] / (beta * chi)

    levels = (*POINTS, Y)
    K4 = [[inv((1, y - z)) for z in levels] for y in levels]
    ell_y = apply(K4[-1:], [*weighted_gamma, (0, 0)])[0]
    second = [scale(mul(z, amp), 1 / b) for z, amp, b in zip(gamma, amplitude, masses)]
    second.append(scale(ell_y, -chi))
    spare_energy = spare / chi * inner(second, apply(K4, second))[0]

    tail = R(1)
    for node in nodes:
        gap = 2 * (Y - node) ** 2
        tail *= gap / (1 + gap)
    tail_energy = spare**2 * norm(ell_y) * tail
    D_max = R(8, 9) * (1 - gamma[0][0] + gamma[-1][0])
    D_max -= R(4, 27) * minimum[1] + R(8, 27) * masses[1] + R(32, 27) * gamma[0][1]
    D = sum(defect(y, b, a, z) for y, b, a, z in zip(POINTS, masses, minimum, gamma))
    D += spare * defect(Y, R(0), R(1), (0, 0))
    assert D <= D_max
    return core, spare_energy, tail_energy, D, D_max


def verify_regressions():
    fixtures = [
        ((R(9, 32), R(7, 16), R(9, 32)), R(9, 20), R(0), R(7, 50)),
        ((R(1, 4), R(1, 2), R(1, 4)), R(1, 2), R(0), R(1, 8)),
        ((R(1, 9), R(4, 9), R(4, 9)), R(2, 3), R(-1, 9), R(0)),
    ]
    for index, (masses, g, x, k_abs) in enumerate(fixtures):
        for k in (k_abs, -k_abs):
            gamma = [(x + g / 2, k), (-2 * x, -2 * k), (x - g / 2, k)]
            for y in (*POINTS, R(1, 7)):
                core, spare, tail, D, D_max = orbit_values(masses, gamma, y)
                two_proj, E, full = midpoint_residual_data(masses, gamma, y)
                num, den = midpoint_polynomial(masses, gamma)
                assert den(y) > 0 and full == num(y) / den(y)
                assert min(core, spare, tail) >= 0 and E == core + spare + tail
                if index != 0:
                    assert spare == tail == 0
                elif y == R(1, 7):
                    b, j = masses[1], masses[-1] - masses[0]
                    h = (6 * g * g + 16 * g * k + 32 * norm((x, k)) - 8 * b * b + 4 * b - 6 * j * j - 6) / 27
                    lower = 2 * h * h - 8 * b / 243 - R(11, 2700) * D_max + core
                    if k > 0:
                        assert two_proj < 0 and core > R(17, 1000)
                        assert spare + tail < R(1, 1000)
                        assert lower > R(16, 1000)
                    print("Saved pair k =", k, "core", float(core), "spare + tail", float(spare + tail),
                          "original D", float(D), "orbit lower", float(lower))
    print("Verified exact completed Gram energy, with collisions, zero spare mass and coalesced phases.")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled.")
    verify_formulas()
    verify_regressions()
