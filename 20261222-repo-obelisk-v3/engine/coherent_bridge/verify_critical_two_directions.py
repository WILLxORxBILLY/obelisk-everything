"""Certified critical residual projections, including a finite obstruction."""

import sympy as sp

from critical_quartic_completion import (
    R,
    feature,
    inner,
    weighted_sum,
)
from verify_signed_two_level_transfer import (
    acb,
    acb_mat,
    adjoint,
    arb,
    component_norm_sq,
    ctx,
    dot,
    symbol,
    vector,
)


def reference_vectors():
    ends = [feature(R(-1)), feature(R(1))]
    q = weighted_sum(ends, [(R(1, 2), R(1, 4)), (R(1, 2), -R(1, 4))])
    d = weighted_sum(
        [ends[0], feature(R(0)), ends[1]],
        [(R(-1, 8), R(-1, 4)), (R(3, 4), 0), (R(-1, 8), R(1, 4))],
    )
    assert (
        inner(q, q) == (1, 0) and inner(d, q) == (0, 0) and inner(d, d) == (R(1, 4), 0)
    )
    y = sp.symbols("y", real=True)
    J = sp.I * sp.sqrt(2)
    t = 1 + J * y
    partial = (
        (-1 / sp.Integer(8) - J / 4) / (t + J)
        + 3 / (4 * t)
        + (-1 / sp.Integer(8) + J / 4) / (t - J)
    )
    assert sp.cancel(partial - (1 - y * y) / (t * (t * t + 2))) == 0
    y2 = sp.symbols("w", real=True)
    Jden = 4 * y2 * y2 - 4 * y2 + 9
    assert (
        sp.expand(2 + 2 * y2 - sp.Rational(4, 3) * (1 + 2 * y2) + 2 * (y2 - 1) / 3) == 0
    )
    assert sp.expand(9 - Jden + 4 * y2 * (y2 - 1)) == 0
    return q


def normalized_real_ports(v_seed, u_seed, levels):
    def normalize(port):
        length = sum(p * p for p in port).sqrt()
        return [p / length for p in port]

    v = normalize(list(map(arb, v_seed)))
    u = list(map(arb, u_seed))
    projection = sum(a * b for a, b in zip(v, u))
    u = normalize([a - projection * b for a, b in zip(u, v)])
    mean = sum(arb(str(y)) * a * b for y, a, b in zip(levels, u, v))
    if mean > 0:
        u = [-a for a in u]
        mean = -mean
    assert mean < 0
    return list(map(acb, u)), list(map(acb, v))


def convert(pair):
    a, b = pair
    return acb(arb(str(a)), arb(str(b)) * arb(2).sqrt())


def values(levels, v_seed, u_seed):
    u, v = normalized_real_ports(v_seed, u_seed, levels)
    columns = [list(map(convert, feature(y))) for y in levels]
    U = acb_mat([[p * k.conjugate() for k in f] for f, p in zip(columns, u)])
    V = acb_mat([[p * k.conjugate() for k in f] for f, p in zip(columns, v)])
    X, w, D = symbol(levels, u, v)
    q = vector(list(map(convert, reference_vectors())))
    m = adjoint(V) * w
    s = component_norm_sq(w)
    z = m - q * dot(q, m)
    rho = component_norm_sq(z)
    zeta = X * w + 2 * w / 3
    VR = adjoint(V) * zeta
    residual = VR - 2 * q / 9
    complement = (
        component_norm_sq(zeta)
        - component_norm_sq(VR)
        - component_norm_sq(adjoint(U) * zeta)
    )
    T = 4 * (arb(2) / 3 - s) / 27 + arb(11) / 2700 * D
    q_margin = (
        2 * (dot(q, residual).conjugate() * dot(q, residual)).real + complement - T
    )
    overlap = dot(z, residual)
    two_margin = q_margin + 2 * (overlap.conjugate() * overlap).real / rho
    full_margin = 2 * component_norm_sq(residual) + complement - T
    assert arb(1) / 2 + arb(1) / 1000 < s < arb(2) / 3 - arb(1) / 1000
    assert rho > 0 and complement > 0 and D > 0
    physical_levels = [arb(2).sqrt() * arb(str(y)) for y in levels]
    physical = acb_mat(
        [
            [
                (ui * uj.conjugate() - vi * vj.conjugate()) / (1 + acb(0, x - y))
                for y, uj, vj in zip(physical_levels, u, v)
            ]
            for x, ui, vi in zip(physical_levels, u, v)
        ]
    )
    phi = physical * w
    F = dot(phi, physical * phi + phi / 3).real
    return q_margin, two_margin, full_margin, rho, u, v, F


def verify():
    ctx.prec = 192
    anchor = values([-R(1), R(-53, 100), R(1)], (37, -67, -65), (26, -59, 76))
    one, two, full, rho, _, _, F = anchor
    assert (
        one < 0 and two < -arb(1) / 2000 and full > arb(1) / 250 and F < -arb(1) / 250
    )
    print(
        "Obstruction q, two-direction, full margins, rho and F:", one, two, full, rho, F
    )
    anchor = values([-R(1), R(-51, 100), R(1)], (17, 69, 70), (21, 67, -71))
    one, two, full, rho, _, v, _ = anchor
    assert min((p.conjugate() * p).real for p in v) > arb(1) / 50
    assert one < -arb(1) / 2000 and two > arb(1) / 2000 and full > 0
    assert rho > arb(1) / 100
    print(
        "Certified anchor q, two-direction, full margins and rho:", one, two, full, rho
    )
    tol = R(1, 10**9)
    gram_error = 309 * tol
    defect_error = R(9, 10) * 303 * tol + 12 * tol
    assert 400 * gram_error + R(11, 2700) * defect_error < R(1, 5000)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled.")
    verify()
