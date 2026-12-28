"""Certified level-coherence bound on the third critical residual direction."""

from critical_quartic_completion import R, nodes
from verify_critical_two_directions import (
    convert,
    normalized_real_ports,
    reference_vectors,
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


def identity(n):
    mat = acb_mat(n, n)
    for index in range(n):
        mat[index, index] = 1
    return mat


def as_ball(value):
    return arb(str(value))


def filter_column(y):
    result = []
    tail = acb(1)
    sqrt2 = arb(2).sqrt()
    for point in nodes:
        delta = acb(0, sqrt2 * (y - as_ball(point)))
        result.append((tail / (1 + delta)).conjugate())
        tail *= delta / (1 + delta)
    return result


def diagonal(values):
    mat = acb_mat(len(values), len(values))
    for i, value in enumerate(values):
        mat[i, i] = value
    return mat


def real_part(mat):
    return (mat + adjoint(mat)) / 2


def imaginary_part(mat):
    return (mat - adjoint(mat)) / acb(0, 2)


def components(y, masses, q):
    F = acb_mat(list(map(filter_column, y))).transpose()
    B = F * diagonal(masses) * adjoint(F)
    m = B * q
    z = m - q * dot(q, m)
    rho = component_norm_sq(z)
    assert rho > 0
    projector = identity(9) - q * adjoint(q) - z * adjoint(z) / rho
    d = projector * B * m
    return F, B, z, rho, d, projector


def certify_compressed_dual(F, masses, q, z, d):
    S = acb_mat([[1, 0], [0, 1], [-1, -1]])
    T = adjoint(F)
    right = diagonal([(T * q)[i, 0] for i in range(3)]) * S

    def kernel_form(direction):
        evals = T * direction
        left = diagonal([evals[i, 0] for i in range(3)]) * S
        return adjoint(F * left) * (F * right)

    metric = adjoint(S) * diagonal([1 / b for b in masses]) * S
    discrepancy = (
        -arb(3) / 1000 * real_part(kernel_form(q))
        - arb(65) / 1000 * real_part(kernel_form(z))
        + arb(68) / 1000 * imaginary_part(kernel_form(z))
        + arb(3) / 10000 * metric
        - real_part(kernel_form(d))
    )
    pivot = discrepancy[0, 0].real
    assert pivot > 0
    cross = discrepancy[0, 1]
    assert discrepancy[1, 1].real * pivot - (cross * cross.conjugate()).real > 0


def verify_gram_relaxation(F, B, q, z, rho, d, a, xi):
    # Preserve B and the first two observed components of Kq.
    k = a * q + (xi / rho) * z + arb(1) / 50 * d / component_norm_sq(d).sqrt()
    relaxed = k * adjoint(k) / a
    deficit = adjoint(F) * (B - B * B - relaxed) * F
    # F spans the support of all the matrices here.
    for i in range(3):
        pivot = deficit[i, i].real
        assert pivot > 0
        for j in range(i + 1, 3):
            for l in range(j, 3):
                entry = deficit[j, l] - deficit[j, i] * deficit[i, l] / pivot
                deficit[j, l] = entry
                deficit[l, j] = entry.conjugate()
    assert dot(d, relaxed * q).real > 0
    return 2 * (component_norm_sq(d).sqrt() - arb(1) / 50) ** 2


def verify():
    ctx.prec = 192
    levels = [-R(1), R(-53, 100), R(1)]
    y = list(map(as_ball, levels))
    mass_den = 37**2 + 67**2 + 65**2
    masses = [arb(i * i) / mass_den for i in (37, 67, 65)]
    q = vector(list(map(convert, reference_vectors())))
    F, B, z, rho, d, projector = components(y, masses, q)
    assert arb(1) / 2000 < component_norm_sq(d) < arb(53) / 100000
    certify_compressed_dual(F, masses, q, z, d)
    u, v = normalized_real_ports((37, -67, -65), (26, -59, 76), levels)
    C = F * diagonal([a.conjugate() * b for a, b in zip(u, v)]) * adjoint(F)
    K = adjoint(C) * C
    M = B - B * B - K
    a = dot(q, K * q).real
    xi = dot(z, K * q)
    assert a > arb(89) / 500 and xi.real > arb(69) / 10000 and xi.imag < arb(1) / 10000
    assert dot(d, M * q).real > arb(18) / 100000
    residual_perp = -projector * (2 * B * B * q + M * q)
    assert 2 * component_norm_sq(residual_perp) > arb(61) / 10000
    X, w, D = symbol(levels, u, v)
    zeta = X * w + 2 * w / 3
    V = diagonal(v) * adjoint(F)
    U = diagonal(u) * adjoint(F)
    neg = adjoint(V) * zeta
    pos = adjoint(U) * zeta
    Rvec = neg - 2 * q / 9
    E = component_norm_sq(zeta) - component_norm_sq(neg) - component_norm_sq(pos)
    T = 4 * (arb(2) / 3 - component_norm_sq(w)) / 27 + arb(11) / 2700 * D
    hz = dot(q, Rvec)
    zz = dot(z, Rvec)
    lower_two = 2 * (hz * hz.conjugate() + zz * zz.conjugate() / rho).real + E - T
    assert -arb(1) / 250 < lower_two < -arb(1) / 2000
    relaxed_energy = verify_gram_relaxation(F, B, q, z, rho, d, a, xi)
    assert relaxed_energy < -lower_two
    print(
        "At the saved projected data, the relaxed Gram-only energy is", relaxed_energy
    )

    # The boxes deliberately include points violating normalization; the certified
    # dual is therefore valid in particular on their admissible intersections.
    width = arb("0 +/- 0.0000001")
    y[1] += width
    box_masses = [m + width for m in masses]
    box_F, _, box_z, _, box_d, _ = components(y, box_masses, q)
    certify_compressed_dual(box_F, box_masses, q, box_z, box_d)
    assert component_norm_sq(box_d) < arb(53) / 100000
    budget_rhs = (
        -arb(3) / 1000 * arb(89) / 500
        - arb(65) / 1000 * arb(69) / 10000
        + arb(68) / 1000 * arb(1) / 10000
        + arb(3) / 10000
    )
    assert budget_rhs < -arb(3) / 5000
    print(
        "Certified common-coherence separation on the three-level mass and gap boxes."
    )
    print("Saved obstruction orthogonal energy:", 2 * component_norm_sq(residual_perp))


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled.")
    verify()
