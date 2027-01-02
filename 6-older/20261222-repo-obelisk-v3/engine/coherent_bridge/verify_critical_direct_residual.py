"""Exact checks for a direct critical residual region beyond the truncation tests."""

from critical_quartic_completion import (
    R,
    add,
    defect,
    feature,
    inner,
    mul,
    norm,
    overlap,
    scale,
    sub,
    weighted_sum,
)


def verify():
    levels = list(map(R, ("-1", "-1/3", "1/3", "1")))
    f = list(map(feature, levels))
    q = weighted_sum(
        [feature(R(-1)), feature(R(1))],
        [(R(1, 2), R(1, 4)), (R(1, 2), -R(1, 4))],
    )
    assert inner(q, q) == (1, 0)
    assert [inner(column, q) for column in f] == list(map(overlap, levels))
    masses = [(R(1, 4), 0)] * 4
    coherence = [(R((-1) ** i, 4), 0) for i in range(4)]

    def action(weights, v):
        return weighted_sum(f, [mul(w, inner(g, v)) for w, g in zip(weights, f)])

    l, m = action(coherence, q), action(masses, q)
    s = inner(q, m)[0]
    assert s == R(1210, 2091)
    l2, m2 = inner(l, l)[0], inner(m, m)[0]
    assert l2 < R(21, 100) ** 2 and m2 < R(5, 8) ** 2
    assert l2 + 2 * s / 3 - m2 - R(2, 9) < -R(1, 6)

    # At the reference coherence endpoint, A=B and C=C*.
    d = list(map(sub, [scale(t, R(2, 3)) for t in q], m))
    upper = list(map(add, action(masses, l), action(coherence, d)))
    lower = list(map(add, action(coherence, l), action(masses, d)))
    residual = list(map(sub, lower, [scale(t, R(2, 9)) for t in q]))
    E = (
        inner(l, upper)[0]
        + inner(d, lower)[0]
        - inner(upper, upper)[0]
        - inner(lower, lower)[0]
    )
    projected = 2 * norm(inner(q, residual))
    assert R(11, 1000) < E < R(12, 1000)
    assert R(60, 1000) < 2 * inner(residual, residual)[0] < R(61, 1000)
    assert projected > R(57, 1000)
    D = sum(defect(y, R(1, 4), R(1, 4), z) for y, z in zip(levels, coherence))
    assert D == R(64, 153)
    kappa = R(11, 2700)
    required = R(4, 27) * (R(2, 3) - s) + kappa * D
    assert required == R(62416, 4234275)
    assert R(57, 1000) < E + 2 * inner(residual, residual)[0] - required

    # Clearing the exact positive-only defect weight leaves a factored polynomial.
    from sympy import Rational, cancel, symbols

    z = symbols("z")
    J = 4 * z * z - 4 * z + 9
    d_u = (3 + 2 * z - Rational(2, 3) * (1 - z) * (2 * z - 1)) / J - Rational(1, 9)
    assert cancel(Rational(4, 9) - d_u - 4 * (z - 1) * (2 * z - 3) / (9 * J)) == 0

    # Uniform transfer bounds for independently varying locations, masses and coherences.
    location_radius = R(1, 500)
    mass_radius = R(1, 200)
    coherence_radius = R(1, 100)
    dm = mass_radius + 4 * location_radius
    dl = coherence_radius + 4 * location_radius
    projection_error = (R(5, 4) + dm) * dm + (R(42, 100) + dl) * dl + 2 * dm / 3
    gap = R(1, 6) - projection_error
    assert gap > 0
    assert 2 * gap**2 - R(4, 27) * (R(2, 3) - s + dm) - kappa * R(9, 5) > R(1, 80)
    assert R(1, 2) < s - dm < s + dm < R(2, 3)
    # Retaining at most two levels leaves at least 199/400 negative mass.
    tail = R(1, 2) - mass_radius / 2
    assert tail == R(199, 400)
    assert tail > R(1, 64) and 400 * tail > R(9, 20)
    assert (R(81, 10) ** 2) * tail > (R(43, 1350) * R(9, 5)) ** 2
    assert R(1, 3) + location_radius < R(1, 2)
    print("Certified anchor residual components and uniform margin greater than 1/80.")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled.")
    verify()
