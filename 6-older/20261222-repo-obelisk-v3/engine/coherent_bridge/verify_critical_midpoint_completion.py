"""Exact midpoint completion identities and the full zero-middle-coherence subbranch."""

from math import prod

from flint import fmpq_mpoly_ctx

from critical_quartic_completion import (
    Poly,
    R,
    add,
    completion,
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


POINTS = (R(-1), R(0), R(1))
KERNEL = [[inv((1, x - y)) for y in POINTS] for x in POINTS]


def apply(matrix, values):
    return [inner(list(map(star, row)), values) for row in matrix]


def midpoint_polynomial(b, gamma):
    """Return (-quartic * exact positive denominator, denominator) for rational data."""
    assert sum(b) == 1 and min(b) > 0
    gamma = [tuple(map(R, g)) for g in gamma]
    assert sum(g[0] for g in gamma) == sum(g[1] for g in gamma) == 0
    assert gamma[0][1] == gamma[2][1] and gamma[0][0] >= gamma[2][0]
    a = [norm(g) / m for g, m in zip(gamma, b)]
    spare = 1 - sum(a)
    assert spare >= 0
    numerator, denominator = midpoint_from_effects(b, gamma, a, spare, Poly([0, 1]))
    assert numerator.degree() <= 24
    return numerator, denominator


def midpoint_from_effects(b, gamma, a, spare, Y):
    """Polynomial contraction before imposing the shared coherence budget."""
    c = list(map(overlap, POINTS))
    ell = apply(KERNEL, [mul(g, v) for g, v in zip(gamma, c)])
    m = apply(KERNEL, [scale(v, mass) for v, mass in zip(c, b)])
    p = [sub(scale(x, ai), mul(g, y)) for x, y, g, ai in zip(ell, m, gamma, a)]
    n = [sub(mul(star(g), x), scale(y, bi)) for x, y, g, bi in zip(ell, m, gamma, b)]
    phi_sq = sum(
        ai * norm(x) + bi * norm(y) - 2 * mul(star(x), mul(g, y))[0]
        for x, y, g, ai, bi in zip(ell, m, gamma, a, b)
    )
    core = inner(p, apply(KERNEL, p))[0] - inner(n, apply(KERNEL, n))[0] + phi_sq / 3
    Dcore = sum(defect(y, bi, ai, g) for y, bi, ai, g in zip(POINTS, b, a, gamma))

    t = (1 + 0 * Y, Y)
    t2plus2 = add(mul(t, t), (2, 0))
    denominator = norm(mul(t, t2plus2))
    g = gamma[0][0] - gamma[2][0]
    k = (gamma[0][0] + gamma[2][0]) / 2, gamma[0][1]
    ell_num = scale(mul(sub(t, (2, 0)), add(mul((0, g), t), scale(k, 4))), R(1, 3))
    cofactors = [mul(t, sub(t, (0, 1))), t2plus2, mul(t, add(t, (0, 1)))]
    assert ell_num == inner(
        list(map(star, cofactors)), [mul(z, ci) for z, ci in zip(gamma, c)]
    )
    p_num = inner(list(map(star, cofactors)), p)
    J = norm(t2plus2)
    quot, rest = divmod(denominator, J)
    assert not rest and quot == 1 + 2 * Y**2
    # The ell modulus loses the midpoint denominator exactly.
    ell_sq, rest = divmod(norm(ell_num), quot)
    assert not rest
    du_num = R(4, 9) * J - R(4, 9) * (Y * Y - 1) * (2 * Y * Y - 3)
    physical = -(core + R(11, 2700) * Dcore) * denominator
    physical -= 2 * spare * mul(star(p_num), ell_num)[0]
    physical -= spare * (spare + R(1, 3)) * ell_sq * quot
    physical -= R(11, 2700) * spare * du_num * quot
    tail_num = prod(2 * (Y - r) ** 2 for r in nodes)
    tail_den = prod(1 + 2 * (Y - r) ** 2 for r in nodes)
    reduced = physical * tail_den + spare**2 * ell_sq * quot * tail_num
    return reduced, denominator * tail_den


def endpoint_coherence_polynomial(side, margin=R(1, 25)):
    """Polynomial for pure endpoint coherence after positive rational charts."""
    ring = fmpq_mpoly_ctx.get(("x", "k", "d", "z"))
    x, k, d, z = ring.gens()
    U = 1 + x
    P, Q = k, 1 + k
    ent, cen, nd = Q * Q - P * P, 2 * P * Q, Q * Q + P * P
    tilt = 1 + d
    y, yd = side * z, 1 + z
    mass_den = tilt**2 * (1 + U**2) * nd**2
    b = [
        tilt**2 * ent**2,
        tilt**2 * (1 + U**2) * cen**2,
        tilt**2 * U**2 * ent**2,
        0 * y,
    ]
    a = [U**2 * nd**2, 0 * y, nd**2, (tilt**2 - 1) * (1 + U**2) * nd**2]
    gamma = [
        (tilt * U * nd * ent, 0),
        (0 * y, 0),
        (-tilt * U * nd * ent, 0),
        (0 * y, 0),
    ]
    parts = [yd**2 + 2 * (y - point * yd) ** 2 for point in POINTS]
    kernel_den = prod(parts)
    K = [[scale(v, kernel_den) for v in row] + [(0, 0)] for row in KERNEL]
    K.append([(0, 0)] * 4)
    for i, point in enumerate(POINTS):
        partial, rest = divmod(kernel_den, parts[i])
        assert not rest
        K[i][3] = (partial * yd**2, partial * yd * (y - point * yd))
        K[3][i] = star(K[i][3])
    K[3][3] = (kernel_den, 0)
    overlap_values = list(map(overlap, POINTS)) + [(0, 0)]
    ell = apply(K, [mul(g, c) for g, c in zip(gamma, overlap_values)])
    m = apply(K, [scale(c, bi) for bi, c in zip(b, overlap_values)])
    pos = [sub(scale(l, ai), mul(g, v)) for l, v, g, ai in zip(ell, m, gamma, a)]
    neg = [sub(mul(star(g), l), scale(v, bi)) for l, v, g, bi in zip(ell, m, gamma, b)]
    F = inner(pos, apply(K, pos))[0] - inner(neg, apply(K, neg))[0]
    phi_sq = sum(
        ai * norm(l) + bi * norm(v) - 2 * mul(star(l), mul(g, v))[0]
        for ai, bi, g, l, v in zip(a, b, gamma, ell, m)
    )
    F += mass_den * kernel_den * phi_sq / 3
    du_num = (
        yd**2 * (parts[0] + parts[2]) / 2
        - R(2, 3) * (yd**2 - y * y) * (2 * y * y - yd**2)
    ) * parts[1] - kernel_den / 9
    core = R(8, 9) * (mass_den - 2 * gamma[0][0]) - R(8, 27) * b[1] - R(4, 9) * a[3]
    D = core * kernel_den + a[3] * du_num
    signed = -F - margin * mass_den**3 * kernel_den**2 * D
    reduced, rest = divmod(signed, kernel_den**2)
    assert not rest and reduced.degrees()[3] <= 6
    return reduced, mass_den**4 * kernel_den


def certify_coefficients(polynomial):
    coefficients = polynomial.to_dict()
    targets = [key for key, val in coefficients.items() if val < 0]
    for key in targets:
        val = coefficients[key]
        for axis in range(len(key)):
            left = list(key)
            right = list(key)
            left[axis] -= 1
            right[axis] += 1
            lo, hi = tuple(left), tuple(right)
            a, b = coefficients.get(lo, 0), coefficients.get(hi, 0)
            if min(a, b) > 0 and 4 * a * b >= val * val:
                coefficients[lo] -= val * val / (4 * b)
                coefficients[hi] = 0
                coefficients[key] = 0
                break
        else:
            raise ArithmeticError(f"Unpaired coefficient at {key}.")
    assert min(coefficients.values()) >= 0
    return len(targets)


def verify_small_gauge_moment():
    import sympy as sp

    from verify_critical_witness_remainder import positive_on_interval

    g, x, k, b, imbalance = sp.symbols("g x k b imbalance", real=True)
    J = sp.I * sp.sqrt(2)
    K = sp.Matrix(3, 3, lambda i, j: sp.expand_complex(1 / (1 + J * (i - j))))
    c = sp.Matrix([(2 + J) / 3, sp.Rational(2, 3), (2 - J) / 3])
    gamma = sp.Matrix([x + g / 2 + J * k, -2 * x - 2 * J * k, x - g / 2 + J * k])
    cg = sp.diag(*c) * gamma
    t0 = sp.expand((cg.H * K * cg)[0])
    assert (
        sp.expand(
            t0 - (2 * g * g / 9 + 16 * g * k / 27 + 32 * (x * x + 2 * k * k) / 27)
        )
        == 0
    )
    mass = sp.Matrix([(1 - b - imbalance) / 2, b, (1 - b + imbalance) / 2])
    bm = sp.diag(*c) * mass
    mu2 = sp.expand((bm.H * K * bm)[0])
    assert sp.expand(mu2 - 2 * (4 * b * b - 4 * b + 3 * imbalance**2 + 6) / 27) == 0

    assert sp.Rational(9, 50) ** 2 > sp.Rational(1, 32)
    for g_cap, margin in [
        (sp.Rational(0), sp.Rational(1, 60)),
        (sp.Rational(1, 5), sp.Rational(1, 1000)),
    ]:
        loss = sp.Rational(8, 75) * g_cap + sp.Rational(2, 9) * g_cap**2
        assert sp.Rational(5, 36) > loss
        h_bound = 2 * (8 * b * b - 6 * b + 3) / 27 - loss
        polynomial = (
            2 * h_bound**2 - sp.Rational(8, 243) * b - sp.Rational(11, 1500) - margin
        )
        positive_on_interval(polynomial, b, [sp.Rational(i, 16) for i in range(13)])
    print(
        "Certified every midpoint coherence and completion on 0 <= gauge moment <= 1/5."
    )


def verify():
    verify_small_gauge_moment()
    b = list(map(R, ("1/9", "4/9", "4/9")))
    for gamma in (
        [(R(2, 9), 0), (R(2, 9), 0), (R(-4, 9), 0)],
        [(0, R(1, 20)), (0, R(-1, 10)), (0, R(1, 20))],
        [(R(1, 20), R(-1, 20)), (0, R(1, 10)), (R(-1, 20), R(-1, 20))],
    ):
        reduced, den = midpoint_polynomial(b, gamma)
        reference = completion(list(zip(POINTS, b, *zip(*gamma))))
        for y in list(POINTS) + [R(1, 7)]:
            common = prod(1 + 2 * (y - k) ** 2 for k in nodes)
            assert reduced(y) * common**2 == reference(y) * den(y)
    print(
        "Reduced completion agrees exactly for complex, zero-mean and saturated data."
    )
    for side in (-1, 1):
        polynomial, denominator = endpoint_coherence_polynomial(side)
        for sample in [(0, 1, 0, 0), (1, 2, 3, 4), (0, 1, 1, 2)]:
            x, k, d, z = map(R, sample)
            U = 1 + x
            t = k / (1 + k)
            end = (1 - t * t) / (1 + t * t)
            mid = 2 * t / (1 + t * t)
            alpha = 1 / (1 + d)
            masses = [
                end * end / (1 + U * U),
                mid * mid,
                U * U * end * end / (1 + U * U),
            ]
            g = alpha * end * U / (1 + U * U)
            gamma = [(g, 0), (0, 0), (-g, 0)]
            ypos = side * z / (1 + z)
            reduced, rden = midpoint_polynomial(masses, gamma)
            # Using the untruncated tail correction isolates the physical form.
            tail = prod(
                2 * (ypos - node) ** 2 / (1 + 2 * (ypos - node) ** 2) for node in nodes
            )
            tval = (1, ypos)
            ell = mul(sub(tval, (2, 0)), (0, 2 * g * R(1, 3)))
            ell = mul(ell, inv(add(mul(tval, tval), (2, 0))))
            D = sum(
                defect(y, bi, ai, zi)
                for y, bi, ai, zi in zip(
                    POINTS,
                    masses,
                    [alpha**2 * U**2 / (1 + U * U), 0, alpha**2 / (1 + U * U)],
                    gamma,
                )
            )
            D += (1 - alpha**2) * defect(ypos, R(0), R(1), (0, 0))
            expected = (
                reduced(ypos) / rden(ypos)
                - tail * (1 - alpha**2) ** 2 * norm(ell)
                - (R(1, 25) - R(11, 2700)) * D
            )
            assert polynomial(*sample) / denominator(*sample) == expected
        count = certify_coefficients(polynomial)
        print(
            f"Completion sign {side:+d}: certified degree-six numerator, grouping {count} negatives."
        )


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled.")
    verify()
