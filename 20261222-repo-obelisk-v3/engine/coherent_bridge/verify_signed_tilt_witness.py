"""Threshold pullback with equal endpoint masses and a signed real tilt.

Run with .venv/bin/python engine/coherent_bridge/verify_signed_tilt_witness.py.
Requires python-flint. All polynomial and Bernstein arithmetic is exact.
"""

from collections import defaultdict
from math import comb

from flint import fmpq, fmpq_mpoly_ctx

import verify_off_center_witness as phase
from test_small_gap_ratio import off_center_polynomial


BOX = fmpq_mpoly_ctx.get(("q", "y", "p"))
Q, Y, P = BOX.gens()


def branch_polynomials():
    """Return A,B with -81 D² F = A + (theta/h) sqrt(q) sin(psi) cos(psi) B."""
    # H_0 comes from the three active axes. At k=t=1 the endpoints have
    # equal mass and h²=2. Real zeta makes the imaginary entries cancel.
    matrix = phase.phase_matrices(phase.ONE)[0]
    real_by_power = [phase.ZERO for _ in range(7)]
    imag_by_power = [phase.ZERO for _ in range(7)]
    for i, row in enumerate(matrix):
        for j, (real, imag) in enumerate(row):
            power = 6 - i - j  # basis (zeta³, zeta², zeta, 1)
            real_by_power[power] += real
            imag_by_power[power] += imag
    assert not any(imag_by_power)

    even = odd = 0 * Q
    for n, coefficient in enumerate(real_by_power):
        specialized = coefficient.compose(
            phase.ONE, phase.B, phase.S, phase.ONE, phase.ZERO, phase.ZERO, phase.ZERO
        )
        for powers, value in specialized.terms():
            b, s = powers[1:3]  # powers of the middle amplitude and signed level
            assert b % 2 == s % 2 == n % 2
            # b²=2q/(1-q), s²=y, zeta=tan(psi)*sqrt((1-q)/2).
            # The common multiplier is (1-q)^4 (1-p)^3 / 64.
            term = (
                fmpq(value, 64) * fmpq(2) ** ((b - n) // 2)
                * Q ** (b // 2) * (1 - Q) ** (4 + (n - b) // 2)
                * Y ** (s // 2) * P ** (n // 2) * (1 - P) ** ((6 - n) // 2)
            )
            if n % 2:
                odd += term
            else:
                even += term
    return even, odd


def check_bernstein(poly, degrees):
    """Coefficients after x=t/(1+t), scaled by product(binomial(d_i,k_i))."""
    assert all(d >= actual for d, actual in zip(degrees, poly.degrees()))
    terms = poly.to_dict()
    for axis, degree in enumerate(degrees):
        expanded = defaultdict(int)
        for powers, value in terms.items():
            exponent = powers[axis]
            for k in range(exponent, degree + 1):
                index = powers[:axis] + (k,) + powers[axis + 1:]
                expanded[index] += value * comb(degree - exponent, k - exponent)
        terms = expanded
    assert any(terms.values()) and all(value >= 0 for value in terms.values())


def certify():
    mean, odd = branch_polynomials()
    assert mean.compose(Q, Y, 0 * P) == Q * off_center_polynomial(Q, 2 * Y)

    # Same squared coordinates, opposite signed tilts. The middle port axes overlap.
    point = (fmpq(2, 3), fmpq(1, 4), fmpq(3, 5))
    denominator = 81 * fmpq(33, 4) ** 2
    a, b = mean(*point), odd(*point)
    assert -(a + b / 5) / denominator == fmpq(-13390952, 99235125)
    assert -(a - b / 5) / denominator == fmpq(-695032, 9021375)

    product = mean**2 - Q * Y * P * (1 - P) * odd**2
    check_bernstein(mean, (8, 8, 7))
    # q <= p and p <= q, respectively. Cancel the squared boundary factor
    # by exact division, keeping both endpoints of each chart.
    for chart, factor, degrees in (
        (product.compose(Q * P, Y, P), P**2, (9, 9, 13)),
        (product.compose(Q, Y, Q * P), Q**2, (12, 8, 6)),
    ):
        quotient, remainder = divmod(chart, factor)
        assert not remainder
        check_bernstein(quotient, degrees)
    print("Zero-tilt identity, opposite tilts and all three Bernstein arrays verified.")


if __name__ == "__main__":
    certify()
