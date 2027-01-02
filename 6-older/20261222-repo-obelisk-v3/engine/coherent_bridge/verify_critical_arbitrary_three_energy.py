"""Exact checks for the arbitrary-spacing three-negative-level energy identities."""

from fractions import Fraction

from critical_quartic_completion import (
    R,
    add,
    completion,
    defect,
    feature,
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

KAPPA = R(11, 2700)


def action(matrix, vector):
    return [inner(list(map(star, row)), vector) for row in matrix]


def kernel_norm(kernel, signal):
    energy = inner(signal, action(kernel, signal))
    assert energy[1] == 0
    return energy[0]


def tail(y):
    product = (R(1), R(0))
    for node in nodes:
        product = mul(product, mul((0, y - node), inv((1, y - node))))
    return product


def physical_form(kernel, weights, u, v, c):
    # Similarity by diag(sqrt(weights)) keeps all arithmetic in Q(i sqrt(2)).
    symbol = [
        [scale(mul(Kij, sub(mul(ui, star(uj)), mul(vi, star(vj)))), wj)
         for Kij, wj, uj, vj in zip(row, weights, u, v)]
        for row, ui, vi in zip(kernel, u, v)
    ]
    w = list(map(mul, v, c))
    xw = action(symbol, w)
    weighted_xw = [scale(z, weight) for z, weight in zip(xw, weights)]
    return inner(weighted_xw, action(symbol, xw))[0] + inner(weighted_xw, xw)[0] / 3


def verify_symbol(levels, b, gamma, Y):
    chi = sum(norm(z) / bi for z, bi in zip(gamma, b))
    r = 1 - chi
    assert 0 <= r <= 1 and sum(b) == 1
    assert sum(g[0] for g in gamma) == sum(g[1] for g in gamma) == 0
    assert sum(y * g[1] for y, g in zip(levels, gamma)) == 0
    g = -sum(y * z[0] for y, z in zip(levels, gamma))
    assert g >= 0
    mean = sum(y * bi for y, bi in zip(levels, b))
    variance = sum(bi * (y - mean)**2 for y, bi in zip(levels, b))
    null = [levels[2] - levels[1], levels[0] - levels[2], levels[1] - levels[0]]
    offset = [add(z, (g * bi * (y - mean) / variance, 0))
              for z, bi, y in zip(gamma, b, levels)]
    omega = scale(offset[0], 1 / null[0])
    assert offset == [scale(omega, d) for d in null]
    assert chi == g*g/variance + norm(omega) * sum(d*d/bi for d, bi in zip(null, b))

    y = (*levels, Y)
    c = list(map(overlap, y))
    s = sum(bi * norm(ci) for bi, ci in zip(b, c))
    assert R(1, 2) <= s <= R(2, 3)
    tails = list(map(tail, y))
    physical = [[inv((1, yi - yj)) for yj in y] for yi in y]
    filtered = [
        [mul(Kij, sub((1, 0), mul(ti, star(tj)))) for Kij, tj in zip(row, tails)]
        for row, ti in zip(physical, tails)
    ]
    f = list(map(feature, y))
    assert filtered == [[inner(fi, fj) for fj in f] for fi in f]

    weights = [*b, r or R(1)]
    u = [scale(star(gi), 1 / bi) for gi, bi in zip(gamma, b)] + [(int(bool(r)), 0)]
    v = [(1, 0)] * 3 + [(0, 0)]
    F = physical_form(physical, weights, u, v, c)
    F9 = physical_form(filtered, weights, u, v, c)
    D = sum(defect(yi, bi, norm(gi) / bi, gi) for yi, bi, gi in zip(levels, b, gamma))
    d_u = defect(Y, R(0), R(1), (0, 0))
    assert d_u == R(4, 9) - 4 * (Y*Y - 1) * (2*Y*Y - 3) / (9 * (4*Y**4 - 4*Y*Y + 9))
    assert d_u <= R(4, 9)
    D += r * d_u
    P = F9 + KAPPA * D
    assert abs(F9 - F) <= KAPPA * D
    a9 = 1
    for node in nodes:
        a9 *= 1 + 2 * (Y - node) ** 2
    polynomial = completion([(*data, *gi) for data, gi in zip(zip(levels, b), gamma)])
    assert polynomial.degree() <= 36 and polynomial(Y) == -a9**2 * P

    core_kernel = [row[:3] for row in filtered[:3]]
    ell = action(filtered, [mul(gi, ci) for gi, ci in zip(gamma, c)] + [(0, 0)])
    m = action(filtered, [scale(ci, bi) for ci, bi in zip(c, b)] + [(0, 0)])
    U = [add(mul(star(gi), li), scale(sub(scale(ci, R(2, 3)), mi), bi))
         for gi, li, mi, ci, bi in zip(gamma, ell, m, c, b)]
    J_s = [scale(mul(gi, Ui), 1 / bi) for gi, Ui, bi in zip(gamma, U, b)]
    J_u = [*J_s, scale(ell[-1], r)]
    J_v = [*U, (0, 0)]
    amplitudes = [norm(Ui) / bi for Ui, bi in zip(U, b)] + [r * norm(ell[-1])]
    E = sum(amplitudes) - kernel_norm(filtered, J_u) - kernel_norm(filtered, J_v)
    diagonal = sum(norm(ti) * amp for ti, amp in zip(tails, amplitudes))
    if chi:
        beta = b[0] * b[1] * b[2]
        minors = [sub(scale(gamma[(i+2) % 3], b[(i+1) % 3]),
                      scale(gamma[(i+1) % 3], b[(i+2) % 3])) for i in range(3)]
        signal = [mul(star(mi), Ui) for mi, Ui in zip(minors, U)]
        core_E = kernel_norm(core_kernel, signal) / (beta * chi)
        spare_E = r / chi * kernel_norm(filtered, [*J_s, scale(ell[-1], -chi)])
        delta = [sub(z, scale(mul(gi, ci), chi / 3)) for z, gi, ci in zip(J_s, gamma, c)]
        dy = filtered[-1][-1][0]
        assert dy > R(2, 3)
        lower = kernel_norm(core_kernel, J_s) - dy / (dy - R(2, 3)) * kernel_norm(core_kernel, delta)
        assert spare_E >= r / chi * lower and min(core_E, spare_E, diagonal) >= 0
        assert E == core_E + spare_E + diagonal
    else:
        assert all(li == (0, 0) for li in ell)
        assert E == sum(amplitudes) - kernel_norm(filtered, J_v)

    # Independent positive-kernel split with the original full Schur map.
    full_tail = sum(kernel_norm(physical, [mul(star(ti), zi) for ti, zi in zip(tails, J)])
                    for J in (J_u, J_v))
    orbit = sum(amplitudes) - kernel_norm(physical, J_u) - kernel_norm(physical, J_v)
    assert full_tail >= 0 and orbit >= 0 and E == orbit + full_tail
    residual_sq = kernel_norm(core_kernel, U) - R(4, 9) * inner(c[:3], U)[0] + R(4, 81)
    assert -P == 2 * residual_sq + E - R(4, 27) * (R(2, 3) - s) - KAPPA * D
    return P, F9, F


def verify_variance_constants():
    V = Fraction(107, 1000)
    lower = Fraction(7, 18) - Fraction(3, 4000) - 4*V/(1+6*V)
    margin = 2*lower*lower - Fraction(2, 81) - Fraction(11, 1500)
    assert lower > 0 and margin == Fraction(7735803107, 16176984000000) > Fraction(1, 2500)
    assert Fraction(13, 20)**2/4 < V
    d = Fraction(1997, 2000)
    assert d/(d-Fraction(2, 3)) < Fraction(301, 100)


def verify_singular_tube():
    from critical_three_negative_levels import measurement

    levels = [R(-1), R(1, 2), R(1)]
    masses = [R(11, 81), R(11, 81), R(59, 81)]
    assert measurement(levels, masses).det() == 0
    cols = list(map(feature, levels))
    K = [[inner(fi, fj) for fj in cols] for fi in cols]
    bc = [scale(overlap(yi), bi) for yi, bi in zip(levels, masses)]
    assert kernel_norm(K, bc) > R(131, 250)
    assert R(131, 250) - 2 * (R(1, 200) + R(3, 2000)) > R(51, 100)
    margin = 2 * (R(59, 450))**2 - R(2, 81) - R(11, 1500)
    assert margin == R(53, 22500) > R(1, 500)
    for k in (R(1, 20), R(-1, 20)):
        gamma = [(R(3, 50), k/2), (0, -2*k), (R(-3, 50), 3*k/2)]
        verify_symbol(levels, masses, gamma, R(1, 7))


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled.")
    masses = [R(1, 3)] * 3
    levels = [R(2, 3), R(7, 10), R(3, 4)]
    gamma = [(R(3, 20), 0), (R(0), 0), (R(-3, 20), 0)]
    P, F9, F = verify_symbol(levels, masses, gamma, R(-2, 3))
    assert R(1, 40000) < F9 - F < R(1, 38000)
    assert R(-41, 100) < P < R(-2, 5) and F < 0
    for y in (*levels, R(-1), R(1)):
        verify_symbol(levels, masses, gamma, y)
    verify_symbol(levels, masses, [(0, 0)]*3, R(-1))
    # Off-node core with both feasible complex signs.
    levels = [R(-1), R(-1, 4), R(1)]
    for k in (R(2, 25), R(-2, 25)):
        gamma = [(R(3, 10), 5*k/4), (0, -2*k), (R(-3, 10), 3*k/4)]
        verify_symbol(levels, [R(1, 4), R(1, 2), R(1, 4)], gamma, R(1, 7))
    verify_symbol(levels, [R(1, 3), R(1, 6), R(1, 2)],
                  [(R(1, 3), 0), (R(1, 6), 0), (R(-1, 2), 0)], R(1, 7))
    verify_variance_constants()
    verify_singular_tube()
    print("Exact energy, phase, completion and variance checks passed.")
    print("Certified 1/40000 < F9-F < 1/38000 with P < -2/5 on a feasible off-node symbol.")
