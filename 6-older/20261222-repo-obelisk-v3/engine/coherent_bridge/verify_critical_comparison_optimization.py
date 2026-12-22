"""Check the signed midpoint family and examples for optimized two-level transfer."""

import sympy as sp

from verify_signed_two_level_transfer import (
    R,
    acb,
    arb,
    component_norm_sq,
    ctx,
    dot,
    symbol,
    transfer_values,
)


def comparison_scores(levels, u, v):
    """Enclose the pair scores for trusted enclosures of an admissible symbol.

    None denotes an uncertified branch or a singular interval calculation.
    Each item is (retained levels, epsilon, sigma0, signed L, score bounds).
    """
    from itertools import combinations

    alpha, kappa = arb(43) / 1350, arb(11) / 2700
    _, _, D = symbol(levels, u, v)
    distinct = sorted(set(levels))
    for count in (1, 2):
        for kept in combinations(distinct, count):
            inside = [y in kept for y in levels]
            kept_mass = sum(
                (p.conjugate() * p).real for p, yes in zip(v, inside) if yes
            )
            tail_mass = sum(
                (p.conjugate() * p).real for p, yes in zip(v, inside) if not yes
            )
            if tail_mass == 0:
                yield kept, tail_mass, None, None, [arb(0)]
                continue
            if not (kept_mass > 0 and tail_mass > 0):
                yield kept, tail_mass, None, None, []
                continue
            a, b = kept_mass.sqrt(), tail_mass.sqrt()
            v0 = [p / a if yes else acb(0) for p, yes in zip(v, inside)]
            e = [acb(0) if yes else p / b for p, yes in zip(v, inside)]
            k = sum(x.conjugate() * y for x, y in zip(v0, u))
            raw_u0 = [
                x - k * p / (a if yes else 1 + a) for x, p, yes in zip(u, v, inside)
            ]
            mean = sum(
                arb(str(y)) * x.conjugate() * p for y, x, p in zip(levels, raw_u0, v0)
            )
            scores = [-alpha * D + arb(81) / 10 * b]
            if mean == 0:
                u0 = raw_u0
            elif abs(mean) > 0:
                u0 = [-mean * x / abs(mean) for x in raw_u0]
            else:
                yield kept, tail_mass, None, None, scores
                continue
            X0, w0, D0 = symbol(levels, u0, v0)
            phi0 = X0 * w0
            sigma = -dot(phi0, X0 * phi0 + phi0 / 3).real - kappa * D0
            slope = None
            if sigma > 0:
                scores.append(-sigma + 105 * sigma.sqrt() * b + 3 * tail_mass / 4)
                M0 = (
                    sigma
                    + kappa * D0
                    + arb(4) / 27 * (arb(2) / 3 - component_norm_sq(w0))
                )
                if M0 > 0 and D0 > 0:
                    scores.append(
                        -sigma
                        + (20 * M0.sqrt() + 93 * kappa * D0.sqrt()) * b
                        + 3 * tail_mass / 4
                    )
            if D0 <= arb(1) / 32 and b <= (arb(1) / 8).sin() and abs(mean) > 0:
                left_component = sum(x.conjugate() * y for x, y in zip(v0, u0))
                tail_component = sum(x.conjugate() * y for x, y in zip(e, u0))
                raw_du = [
                    w * left_component - p * tail_component for w, p in zip(e, v0)
                ]
                mean0 = sum(
                    arb(str(y)) * x.conjugate() * p for y, x, p in zip(levels, u0, v0)
                )
                mdot = sum(
                    arb(str(y)) * (du.conjugate() * p + x.conjugate() * w)
                    for y, du, p, x, w in zip(levels, raw_du, v0, u0, e)
                )
                du = [x + acb(0, (mdot / mean0).imag) * p for x, p in zip(raw_du, u0)]
                Xp, wp, Dp = symbol(
                    levels,
                    [x + y for x, y in zip(u0, du)],
                    [x + y for x, y in zip(v0, e)],
                )
                Xm, wm, Dm = symbol(
                    levels,
                    [x - y for x, y in zip(u0, du)],
                    [x - y for x, y in zip(v0, e)],
                )
                Xdot, wdot = (Xp - Xm) / 2, (wp - wm) / 2
                phidot = Xdot * w0 + X0 * wdot
                slope = (
                    2 * dot(phidot, X0 * phi0 + phi0 / 3).real
                    + dot(phi0, Xdot * phi0).real
                    + kappa * (Dp - Dm) / 2
                )
                scores.append(-sigma + slope * b + 61 * tail_mass)
            yield kept, tail_mass, sigma, slope, scores


def midpoint_slope():
    r, s, a, c = sp.symbols("r s a c", real=True)
    h = sp.sqrt(2)
    levels = [-h, 0, h]
    v, u = sp.Matrix([r, 0, s]), sp.Matrix([a * s, c, -a * r])
    dv, du = sp.Matrix([0, 1, 0]), -c * v
    kernel = sp.Matrix(
        3, 3, lambda j, k: sp.expand_complex(1 / (1 + sp.I * (levels[j] - levels[k])))
    )
    overlap = sp.diag(
        *(
            sp.expand_complex((2 + sp.I * x) / (3 - x * x + 2 * sp.I * x))
            for x in levels
        )
    )
    X = kernel.multiply_elementwise(u * u.T - v * v.T)
    dX = kernel.multiply_elementwise(du * u.T + u * du.T - dv * v.T - v * dv.T)
    phi = X * overlap * v
    dphi = dX * overlap * v + X * overlap * dv
    derivative = sp.expand(
        sp.re((2 * dphi.H * (X + sp.eye(3) / 3) * phi + phi.H * dX * phi)[0])
    )
    bracket = 36 * (r * s) ** 2 * (a * a + 1) ** 2 - a**4 + a * a - 32
    expected = 16 * a * c * r * s * (r * r - s * s) * bracket / 243
    # The difference is zero for orthonormal normalized ports.
    reduction = sp.groebner(
        [r * r + s * s - 1, a * a + c * c - 1], s, c, r, a, domain=sp.QQ
    )
    assert reduction.reduce(sp.expand(derivative - expected))[1] == 0
    t = sp.symbols("t", real=True)
    vv, uu = v + t * dv, u + t * du
    defect = sum(
        sp.Rational(4, 9) * (vv[j] + sign * uu[j]) ** 2 for j, sign in ((0, -1), (2, 1))
    )
    assert (
        sp.simplify(
            sp.diff(defect, t).subs(t, 0) - sp.Rational(8, 9) * c * (r * r - s * s)
        )
        == 0
    )
    bound = 36 * sp.Rational(6, 25) * sp.Rational(199, 100) ** 2 - 32
    assert bound > 2
    assert sp.Rational(97, 100) ** 2 < sp.Rational(99, 100) * sp.Rational(24, 25)
    assert sp.Rational(8, 9) * sp.Rational(3, 100) < sp.Rational(1, 32)
    assert sp.Rational(122 * 9, 20) < sp.Rational(15, 2) ** 2
    assert sp.Rational(43, 1350) * sp.Rational(58, 5) * sp.Rational(
        10, 7
    ) < sp.Rational(3, 5)
    assert 20**2 > 122
    assert sp.Rational(9, 20 * 61) < sp.Rational(1, 100)
    assert (
        sp.Rational(16 * 97, 2 * 100) * 2 / 243 + sp.Rational(8 * 11, 9 * 2700)
    ) / 200 > sp.Rational(1, 3200)
    print(
        "Certified the symbolic midpoint slope and its sign on the parameter rectangle."
    )


def examples():
    ctx.prec = 160
    alpha, kappa = arb(43) / 1350, arb(11) / 2700
    levels = [-R(1), R(0), R(1)]
    r, s = [acb(arb(n) / 205) for n in (133, 156)]
    a, c = [acb(arb(n) / 401) for n in (399, 40)]
    assert arb(1) / 10 < (s * s - r * r).real < arb(1) / 5
    assert arb(1) / 20 < c.real < arb(1) / 10
    v0, u0 = [r, acb(0), s], [a * s, c, -a * r]
    b = arb(1) / 225
    rotation_cosine = (1 - b * b).sqrt()
    v = [rotation_cosine * r, acb(b), rotation_cosine * s]
    u = [u0[0] - c * b * r, c * rotation_cosine, u0[2] - c * b * s]
    J, J0, D, _, _ = transfer_values(levels, u, v, u0, v0)
    _, w0, D0 = symbol(levels, u0, v0)
    sigma = alpha * D0 - J0
    bracket = (36 * (r * s) ** 2 * (a * a + 1) ** 2 - a**4 + a * a - 32).real
    L = (c * (r * r - s * s) * (16 * a * r * s * bracket / 243 + 8 * kappa / 9)).real
    assert D0 < arb(1) / 32
    assert L < 0 and -sigma + L * b + 61 * b * b < 0
    assert 61 * b * b < sigma and sigma < 122 * b * b
    assert -sigma + 105 * sigma.sqrt() * b + 3 * b * b / 4 > 0
    M0 = sigma + kappa * D0 + arb(4) / 27 * (arb(2) / 3 - component_norm_sq(w0))
    assert -sigma + (20 * M0.sqrt() + 93 * kappa * D0.sqrt()) * b + 3 * b * b / 4 > 0
    assert -alpha * D + arb(81) / 10 * b > 0
    # All other kept subsets have far more tail mass than any uniform or local cutoff.
    assert (v[0] * v[0]).real > arb(1) / 64 and (v[2] * v[2]).real > arb(1) / 64
    assert J - alpha * D < 0
    rows = list(comparison_scores(levels, u, v))
    winners = [row for row in rows if any(score < 0 for score in row[-1])]
    assert len(winners) == 1 and winners[0][0] == (R(-1), R(1))
    assert winners[0][3].overlaps(L)
    print("Certified a strict signed-only addition at tail mass 1/50625.")

    levels = [-R(1), -R(1, 3), R(1, 3), R(1)]
    v = [acb(arb(1) / 2)] * 4
    u = [acb(arb(k) / 2) for k in (1, -1, 1, -1)]
    X, w, D = symbol(levels, u, v)
    phi = X * w
    P = dot(phi, X * phi + phi / 3).real + kappa * D
    assert arb(1) / 2 < component_norm_sq(w) < arb(2) / 3
    assert P < 0
    assert all(
        scores and all(score > 0 for score in scores)
        for _, _, _, _, scores in comparison_scores(levels, u, v)
    )
    print(
        "Certified a negative quartic missed by all the comparison cutoffs, with tail at least 1/2."
    )


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled.")
    midpoint_slope()
    examples()
