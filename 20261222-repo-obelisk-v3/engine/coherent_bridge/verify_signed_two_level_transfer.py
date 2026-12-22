"""Certified examples for the signed two-level transfer at the critical diameter."""

from flint import acb, acb_mat, arb, ctx

from critical_quartic_completion import R, nodes


def vector(values):
    return acb_mat([[value] for value in values])


def adjoint(matrix):
    return matrix.conjugate().transpose()


def dot(left, right):
    return (adjoint(left) * right)[0, 0]


def component_norm_sq(v):
    return dot(v, v).real


def to_arb(value):
    return arb(str(value))


def symbol(levels, u, v):
    h = arb(2).sqrt()
    imaginary = acb(0, 1)
    x = [h * to_arb(y) for y in levels]
    tails = []
    for y in x:
        value = acb(1)
        for node in nodes:
            difference = imaginary * (y - h * to_arb(node))
            value *= difference / (1 + difference)
        tails.append(value)
    X = acb_mat(
        [
            [
                (ui * uj.conjugate() - vi * vj.conjugate())
                * (1 - ti * tj.conjugate())
                / (1 + imaginary * (xi - xj))
                for xj, uj, vj, tj in zip(x, u, v, tails)
            ]
            for xi, ui, vi, ti in zip(x, u, v, tails)
        ]
    )
    w = vector(
        [
            (2 + imaginary * y) / (3 - y * y + 2 * imaginary * y) * vi
            for y, vi in zip(x, v)
        ]
    )
    defect = arb(0)
    for y, ui, vi in zip(x, u, v):
        left, right = (vi + ui) / h, (vi - ui) / h
        d11 = 1 / (1 + (y - h) * (y - h)) - arb(1) / 9
        d22 = 1 / (1 + (y + h) * (y + h)) - arb(1) / 9
        b = 2 - y * y
        cross = b / (3 * (1 - b + 2 * imaginary * h))
        defect += (
            d11 * (left.conjugate() * left).real
            + d22 * (right.conjugate() * right).real
            + 2 * (left.conjugate() * right * cross).real
        )
    return X, w, defect


def family(q, spacing):
    q = to_arb(q)
    t = (1 - q * q) / 2
    omega = acb(arb(1) / 3, 2 * arb(2).sqrt() / 3)
    diagonal = [(1 - t + q) / 2, t / 2, t / 2, (1 - t - q) / 2]
    off = [-t * omega / 2, t * omega / 2, t * omega / 2, -t * omega / 2]
    left = [a.sqrt() for a in diagonal]
    right = [k.conjugate() / a for k, a in zip(off, left)]
    h = arb(2).sqrt()
    v = [(a + b) / h for a, b in zip(left, right)]
    u = [(a - b) / h for a, b in zip(left, right)]
    levels = [-R(1), -spacing, spacing, R(1)]
    epsilon = 4 * t / 3
    cosine = (1 - epsilon).sqrt()
    kept = (0, 3)
    v0 = [v[i] / cosine if i in kept else acb(0) for i in range(4)]
    k = sum(v0[i].conjugate() * u[i] for i in kept)
    u0 = [u[i] - k * v[i] / (cosine if i in kept else 1 + cosine) for i in range(4)]
    moment = sum(to_arb(y) * a.conjugate() * b for y, a, b in zip(levels, u0, v0))
    assert moment.real < 0 and moment.imag.contains(0)
    return levels, u, v, u0, v0, epsilon


def transfer_values(levels, u, v, u0, v0):
    X, w, D = symbol(levels, u, v)
    X0, w0, D0 = symbol(levels, u0, v0)
    gamma = arb(97) / 2700
    a = arb(1) / 3
    eye = acb_mat(len(u), len(u))
    for i in range(len(u)):
        eye[i, i] = 1
    f, f0 = X * w, X0 * w0
    J = dot(f, (X + a * eye) * f).real + gamma * D
    J0 = dot(f0, (X0 + a * eye) * f0).real + gamma * D0
    H, g = X - X0, w - w0
    linear_phi = H * w0 + X0 * g
    bilinear_phi = H * g
    increment = linear_phi + bilinear_phi
    linear = 2 * dot(linear_phi, (X0 + a * eye) * f0).real + dot(f0, H * f0).real
    quadratic = (
        2 * dot(bilinear_phi, (X0 + a * eye) * f0).real
        + 2 * dot(increment, H * f0).real
        + dot(increment, (X + a * eye) * increment).real
    )
    assert (J - J0 - linear - quadratic - gamma * (D - D0)).contains(0)
    return J, J0, D, linear, quadratic


def linear_obstruction():
    # All three levels are interpolation nodes. These are the tangent vectors
    # for v(theta)=cos(theta)*v0+sin(theta)*e and the same rotation on u0.
    h = arb(2).sqrt()
    j = acb(0, 1)
    levels = [-R(1), R(0), R(1)]
    x = [-h, arb(0), h]
    v = [acb(arb(n) / 5) for n in (3, 0, 4)]
    u = [acb(arb(n) / 25) for n in (12, 20, -9)]
    dv = [acb(n) for n in (0, 1, 0)]
    du = [-arb(4) / 5 * a for a in v]
    X, w, _ = symbol(levels, u, v)
    Xdot = acb_mat(
        [
            [
                (du[i] * u[k] + u[i] * du[k] - dv[i] * v[k] - v[i] * dv[k])
                / (1 + j * (a - b))
                for k, b in enumerate(x)
            ]
            for i, a in enumerate(x)
        ]
    )
    wdot = vector([(2 + j * y) / (3 - y * y + 2 * j * y) * vi for y, vi in zip(x, dv)])
    phi = X * w
    phidot = Xdot * w + X * wdot
    Fdot = 2 * dot(phidot, X * phi + phi / 3).real + dot(phi, Xdot * phi).real
    Ddot = arb(0)
    for y, ui, vi, dui, dvi in zip(x, u, v, du, dv):
        left, right = (vi + ui) / h, (vi - ui) / h
        dl, dr = (dvi + dui) / h, (dvi - dui) / h
        diag_left = 1 / (1 + (y - h) * (y - h)) - arb(1) / 9
        diag_right = 1 / (1 + (y + h) * (y + h)) - arb(1) / 9
        b = 2 - y * y
        cross = b / (3 * (1 - b + 2 * j * h))
        Ddot += (
            2
            * (
                dl.conjugate() * (diag_left * left + cross * right)
                + dr.conjugate() * (cross.conjugate() * left + diag_right * right)
            ).real
        )
    derivative = Fdot + arb(97) / 2700 * Ddot
    assert component_norm_sq(w).contains(arb(2) / 3)
    print(
        "Rotation derivative of J at a two-level interior-port comparison:", derivative
    )
    return derivative


def verify():
    ctx.prec = 160
    alpha = arb(43) / 1350
    assert arb(62) / 1000 < linear_obstruction() < arb(63) / 1000
    for q, d in [(R(99, 100), R(1, 10000)), (R(9999, 10000), R(0))]:
        data = family(q, d)
        J, J0, D, linear, quadratic = transfer_values(*data[:-1])
        epsilon = data[-1]
        signed = J - J0
        assert J - alpha * D < 0
        assert signed > epsilon / 120
        assert signed < epsilon / 80
        assert signed > alpha * D
        assert arb(82) / 1000 < linear / epsilon < arb(85) / 1000
        assert -arb(69) / 1000 < quadratic / epsilon < -arb(65) / 1000
        defect_change = signed - linear - quadratic
        assert -arb(6) / 1000 < defect_change / epsilon < -arb(5) / 1000
        print(f"q={q}, spacing={d}")
        print("signed change / mass:", signed / epsilon)
        print("linear F9 term / mass:", linear / epsilon)
        print("higher F9 terms / mass:", quadratic / epsilon)
        print("comparison credit / mass:", -J0 / epsilon)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled.")
    verify()
