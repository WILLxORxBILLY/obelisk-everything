"""Exact scalar constants for the critical comparison-slack transfer."""

from fractions import Fraction as Q
import sympy as sp

from verify_critical_witness_remainder import positive_on_interval
from verify_signed_two_level_transfer import (
    R,
    acb,
    arb,
    ctx,
    symbol,
    transfer_values,
)


def check_strict_enlargement():
    ctx.prec = 128
    levels = [-R(1), R(0), R(1)]
    v0 = [acb(arb(n) / 5) for n in (3, 0, 4)]
    u0 = [acb(arb(n) / 25) for n in (12, 20, -9)]
    b = arb(1) / 500
    a = (1 - b * b).sqrt()
    v = [a * v0[0], acb(b), a * v0[2]]
    u = [u0[0] - 4 * b * v0[0] / 5, acb(4 * a / 5), u0[2] - 4 * b * v0[2] / 5]
    J, J0, D, _, _ = transfer_values(levels, u, v, u0, v0)
    _, _, D0 = symbol(levels, u0, v0)
    alpha = arb(43) / 1350
    sigma = alpha * D0 - J0
    assert b * b < sigma / 11236
    assert alpha * D < arb(81) / 10 * b
    assert J - alpha * D < 0
    print("Certified strict enlargement at tail mass 1/250000.")


def verify():
    z = sp.symbols("z", real=True)
    r = sp.Rational
    denominator = (2 * z - 1) ** 2 + 8
    trace = 2 * (3 + 2 * z) / denominator - r(2, 9)
    ratio = r(81, 8) * (2 - 2 * z) * trace / (1 + 2 * z)
    for node in (r(1, 6), r(1, 2), r(5, 6)):
        diff = 4 * (z - node**2) ** 2
        ratio *= diff / (1 + 4 * (z + node**2) + diff)
    top, bottom = sp.cancel(r(1, 675) - ratio).as_numer_denom()
    assert bottom.subs(z, 0) > 0
    positive_on_interval(top, z, [r(j, 8) for j in range(9)])
    kappa = Q(11, 2700)
    alpha = Q(43, 1350)
    gap = kappa - Q(11, 2025) * Q(27, 40)
    assert gap == Q(11, 27000)
    full_gap = alpha + gap
    assert 1 + (kappa + Q(7, 9)) / full_gap < 26
    assert 1 + alpha / gap < 80
    assert (
        Q(27, 40)
        * (2 * (2 + Q(10, 3) * Q(10, 7)) ** 2 + (Q(11, 3) + Q(5, 3) * Q(10, 7)) ** 2)
        < 100
    )
    assert (105 - Q(93) * kappa * Q(28, 5)) ** 2 > 20**2 * 26
    assert Q(28, 5) ** 2 > 1 / full_gap
    assert 148 * kappa + Q(1, 10) < Q(3, 4)
    assert Q(105, 106) + Q(3, 4 * 106**2) < 1
    print("Certified 1/675 kernel-tail factor and full-margin transfer constants.")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled.")
    verify()
    check_strict_enlargement()
