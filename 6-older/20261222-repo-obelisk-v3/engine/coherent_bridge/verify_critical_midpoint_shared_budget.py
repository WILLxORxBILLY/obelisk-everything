"""Exact checks for the midpoint shared budget and high-gauge endpoint estimate."""

from flint import fmpq_mpoly_ctx
import sympy as sp

from critical_quartic_completion import R, norm
from verify_critical_midpoint_completion import (
    midpoint_from_effects,
    midpoint_polynomial,
)
from verify_critical_witness_remainder import check_tangent


def budget_remainder(masses, g):
    """Return H_even,H_odd,L,N*A with H=H_even+v H_odd and v^2=L."""
    a, b, c = map(R, masses)
    g = R(g)
    j = c - a
    V = 1 - b - j * j
    beta = a * b * c
    assert min(a, b, c) > 0 and a + b + c == 1 and 0 <= g * g <= V
    ring = fmpq_mpoly_ctx.get(("u", "v", "r", "Y"))
    u, v, r, Y = ring.gens()
    x = (u - g * b * j / 2) / V
    k = v / V
    gamma = [(x + g / 2, k), (-2 * x, -2 * k), (x - g / 2, k)]
    positive_minimum = [norm(z) / mass for z, mass in zip(gamma, (a, b, c))]
    H, den = midpoint_from_effects((a, b, c), gamma, positive_minimum, r, Y)
    L = (beta * (V - g * g - V * r) - u * u) / 2
    result = [0 * u, 0 * u]
    for (i, j, k, l), coef in H.terms():
        result[j % 2] += coef * u**i * L ** (j // 2) * r**k * Y**l
    return *result, L, den


def verify_normal_form():
    a, b, c, g, x, k, r = sp.symbols("a b c g x k r", real=True)
    V = 1 - b - (c - a) ** 2
    beta = a * b * c
    chi = (
        ((x + g / 2) ** 2 + 2 * k * k) / a
        + (4 * x * x + 8 * k * k) / b
        + ((x - g / 2) ** 2 + 2 * k * k) / c
    )
    identity = (
        (V * x + g * b * (c - a) / 2) ** 2
        + 2 * V**2 * k * k
        + beta * V * r
        - beta * (V - g * g)
    )
    assert sp.cancel((identity - beta * V * (chi + r - 1)).subs(c, 1 - a - b)) == 0
    fixtures = [
        ([R(19, 40), R(1, 20), R(19, 40)], R(19, 20), R(0), R(1, 100)),
        ([R(19, 40), R(1, 20), R(19, 40)], R(19, 20), R(0), R(-1, 100)),
        ([R(9, 32), R(7, 16), R(9, 32)], R(3, 4), R(0), R(0)),
        ([R(1, 9), R(4, 9), R(4, 9)], R(2, 3), R(-1, 9), R(0)),
    ]
    for masses, g, x, k in fixtures:
        a, b, c = masses
        j = c - a
        V = 1 - b - j * j
        gamma = [(x + g / 2, k), (-2 * x, -2 * k), (x - g / 2, k)]
        spare = 1 - sum(norm(z) / bi for z, bi in zip(gamma, masses))
        assert spare >= 0
        U, V_im = V * x + g * b * j / 2, V * k
        H, den = midpoint_polynomial(masses, gamma)
        even, odd, L, reduced_den = budget_remainder(masses, g)
        for y in (R(-1), R(0), R(1, 7), R(1)):
            args = (U, V_im, spare, y)
            assert L(*args) == V_im * V_im
            assert even(*args) + V_im * odd(*args) == H(y)
            assert reduced_den(*args) == den(y)
    print(
        "Verified shared-budget identity and both phase signs of the exact normal form."
    )


def verify_constants():
    # Rational constants for the norm estimates in the endpoint expansion.
    assert R(7, 8) ** 2 > R(3, 4)
    assert R(8, 9) + R(32, 27) * R(2, 3) * R(5, 7) < R(3, 2)
    assert 1 + R(10, 7) ** 2 < 4
    assert R(3, 2) + R(17, 4) * R(5, 4) / 10 + R(3, 10) < R(5, 2)
    assert 12 + R(85, 4) * R(5, 4) < 39
    assert 14 + R(39, 10) < 18
    bound = 26 * (14 + 18) * 39 + R(25, 3) * 18**3 * R(5, 4) + 18**4 * R(3, 2) / 10
    assert bound < 109000
    assert R(109000, 2000000) < R(1, 18)
    # The accumulated error leaves enough of the signed first variation.
    assert R(1, 18) - R(11, 2700) == R(139, 2700)
    check_tangent()
    print("Verified explicit high-gauge remainder and negative tangent coefficient.")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled.")
    verify_normal_form()
    verify_constants()
