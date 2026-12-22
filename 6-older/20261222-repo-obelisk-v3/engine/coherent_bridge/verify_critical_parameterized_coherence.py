"""Exact and interval checks for parameterized critical coherence certificates."""

from itertools import product

from critical_quartic_completion import R
from verify_critical_orthogonal_residual import (
    as_ball,
    components,
    diagonal,
    imaginary_part,
    real_part,
)
from verify_critical_two_directions import convert, reference_vectors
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


def square(x):
    return (x * x.conjugate()).real


def compressed_forms(F, q, z, d, masses):
    S = acb_mat([[1, 0], [0, 1], [-1, -1]])
    adj = adjoint(F)
    right = diagonal([(adj * q)[i, 0] for i in range(3)]) * S

    def form(w):
        column = adj * w
        left = diagonal([column[i, 0] for i in range(3)]) * S
        return adjoint(F * left) * (F * right)

    Q0 = real_part(form(q))
    Q1 = form(z)
    Hd = real_part(form(d))
    metric = adjoint(S) * diagonal([1 / b for b in masses]) * S
    return (Q0, real_part(Q1), imaginary_part(Q1), metric), Hd


def verify_box(q, y, masses):
    F, B, z, rho, d, _ = components(y, masses, q)
    forms, Hd = compressed_forms(F, q, z, d, masses)
    weights = [
        as_ball(R(-21, 4000)),
        as_ball(R(-101, 1000)),
        as_ball(R(359, 2000)),
        as_ball(R(9, 12500)),
    ]
    remainder = -Hd
    for coefficient, form in zip(weights, forms):
        remainder += coefficient * form
    pivot = remainder[0, 0].real
    assert pivot > 0 and pivot * remainder[1, 1].real > square(remainder[0, 1])
    moments = acb_mat(
        [
            [form[0, 0].real, form[1, 1].real, 2 * form[0, 1].real, 2 * form[0, 1].imag]
            for form in forms
        ]
    )
    assert moments.det().real > 0
    assert rho > 0 and component_norm_sq(d) > 0
    anchors = [arb(3) / 20, arb(1) / 200, arb(1) / 2500, arb(1)]
    upper = sum(coef * entry for coef, entry in zip(weights, anchors))
    assert upper < -arb(1) / 2000
    return F, B, z, rho, d


def witness(q):
    # Seed entries are exact Gaussian integers before orthogonalization.
    levels = [-R(1), R(-33, 100), R(1)]
    v_raw = list(map(acb, (-53, -69, -67)))
    u_raw = [acb(a, b) for a, b in zip((54, 80, -18), (3, 13, 6))]
    v = [a / arb(12059).sqrt() for a in v_raw]
    coeff = dot(vector(v), vector(u_raw))
    u = vector([a - coeff * b for a, b in zip(u_raw, v)])
    u /= component_norm_sq(u).sqrt()
    mean = sum(as_ball(y) * u[i, 0].conjugate() * v[i] for i, y in enumerate(levels))
    assert abs(mean) > 0
    u = [-mean * u[i, 0] / abs(mean) for i in range(3)]
    y = list(map(as_ball, levels))
    masses = [square(a) for a in v]
    F, B, z, rho, d = verify_box(q, y, masses)
    C = F * diagonal([a.conjugate() * b for a, b in zip(u, v)]) * adjoint(F)
    l = C * q
    Kq = adjoint(C) * l
    t0 = component_norm_sq(l)
    t1 = dot(z, Kq)
    assert arb(3) / 20 < t0 < arb(89) / 500
    assert arb(1) / 200 < t1.real < arb(69) / 10000
    assert arb(1) / 10000 < t1.imag < arb(1) / 2500
    X, w, D = symbol(levels, u, v)
    s = component_norm_sq(w)
    assert arb(1) / 2 < s < arb(2) / 3
    zeta = X * w + 2 * w / 3
    U = diagonal(u) * adjoint(F)
    V = diagonal(v) * adjoint(F)
    pos, neg = adjoint(U) * zeta, adjoint(V) * zeta
    E = component_norm_sq(zeta) - component_norm_sq(pos) - component_norm_sq(neg)
    res = neg - 2 * q / 9
    threshold = 4 * (arb(2) / 3 - s) / 27 + arb(11) / 2700 * D
    L2 = 2 * (square(dot(q, res)) + square(dot(z, res)) / rho) + E - threshold
    full = 2 * component_norm_sq(res) + E - threshold
    assert -arb(3) / 1000 < L2 < -arb(1) / 1000 and full > 0
    print("Projected entries at admissible witness:", t0, t1)
    print("Two-direction and full margins:", L2, full)


def verify():
    ctx.prec = 192
    q = vector(list(map(convert, reference_vectors())))
    width = arb("0 +/- 0.0000001")
    y = [arb(-1), as_ball(R(-33, 100)) + width, arb(1)]
    masses = [arb(k) / 12059 + width for k in (2809, 4761, 4489)]
    verify_box(q, y, masses)
    witness(q)
    print("Certified projected-parameter extension and nonsingular measurement map.")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled.")
    verify()
