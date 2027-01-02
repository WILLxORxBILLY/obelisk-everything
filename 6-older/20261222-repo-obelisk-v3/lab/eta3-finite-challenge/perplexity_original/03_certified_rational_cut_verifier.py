"""Exact rational (fractions.Fraction) certificate for the cut of the 10.001426 relaxation."""
from fractions import Fraction
import math

F3_UPPER = Fraction(10001174053854021, 10 ** 15)


def c_mul(a, b):
    return (a[0] * b[0] - a[1] * b[1], a[0] * b[1] + a[1] * b[0])


def c_conj(a):
    return (a[0], -a[1])


def c_add(a, b):
    return (a[0] + b[0], a[1] + b[1])


def quad_form(v, M):
    total = Fraction(0)
    for i in range(4):
        for j in range(4):
            total += c_mul(c_conj(v[i]), c_mul(M[i][j], v[j]))[0]
    return total


def inner_prod(u, v):
    total = (Fraction(0), Fraction(0))
    for i in range(4):
        total = c_add(total, c_mul(c_conj(u[i]), v[i]))
    return total


if __name__ == "__main__":
    m = Fraction(14, 1)
    d = Fraction(1, m * m)
    k = 1 - d
    w_param = Fraction(12251, 2000)
    t = (w_param - (1 - d) / w_param) / 2
    ms = (w_param + (1 - d) / w_param) / 2
    y = t / (2 - d)
    s = ms / m
    H = k + (1 + k) ** 2 * y ** 2
    assert H * (1 - k) == s * s

    sp = s * Fraction(153, 185)
    sq = s * Fraction(104, 185)
    alpha = Fraction(-129, 100)

    a1 = 2 * sp * alpha / (H - alpha ** 2)
    a2 = sp * (H + alpha ** 2) / (H - alpha ** 2) + (1 + k) * y * a1
    c1 = 2 * sq * alpha / (H - alpha ** 2)
    c2 = sq * (H + alpha ** 2) / (H - alpha ** 2) + (1 + k) * y * c1

    p = -sp ** 2 / H
    q = -sq ** 2 / H
    assert (k * a1 ** 2 + 2 * (1 + k) * y * a1 * a2 - a2 ** 2) / H == p
    assert (k * c1 ** 2 + 2 * (1 + k) * y * c1 * c2 - c2 ** 2) / H == q
    assert p + q == k - 1

    gp1_im = -a1 / (p - 1)
    gp2_im = -a2 / (p + k)
    gq1_re = c1 / (q - 1)
    gq2_re = c2 / (q + k)
    Q34_im = (k * a1 * c1 + (1 + k) * y * (a1 * c2 + a2 * c1) - a2 * c2) / H
    g34 = Q34_im / (q - p)

    bud = Fraction(9, 4) - y ** 2
    m11 = bud - (gp1_im ** 2 + gq1_re ** 2)
    m22 = bud - (gp2_im ** 2 + gq2_re ** 2)
    m12 = -(gp1_im * gp2_im + gq1_re * gq2_re)
    det_m = m11 * m22 - m12 ** 2
    assert m11 > 0 and m22 > 0 and det_m > 0
    assert abs(g34) < Fraction(3, 2)

    ell = Fraction(1, 2) * (1 + k ** 2 + p ** 2 + q ** 2)
    Q12_sq = (1 + k) ** 2 * y ** 2
    tau = ell + Q12_sq + a1 ** 2 + a2 ** 2 + c1 ** 2 + c2 ** 2 + Q34_im ** 2
    j = (1 - k ** 3 + p ** 3 + q ** 3 + (1 - k) * Q12_sq
         + (1 + p) * a1 ** 2 + (-k + p) * a2 ** 2
         + (1 + q) * c1 ** 2 + (-k + q) * c2 ** 2 + (p + q) * Q34_im ** 2)
    R = tau / (ell ** 2 + j ** 2 / (4 * tau))
    assert R > F3_UPPER

    Z0 = (Fraction(0), Fraction(0))
    M_q = [
        [Z0, (Fraction(0), y), (Fraction(0), gp1_im), (gq1_re, Fraction(0))],
        [(Fraction(0), -y), Z0, (Fraction(0), gp2_im), (gq2_re, Fraction(0))],
        [(Fraction(0), -gp1_im), (Fraction(0), -gp2_im), Z0, (g34, Fraction(0))],
        [(gq1_re, Fraction(0)), (gq2_re, Fraction(0)), (g34, Fraction(0)), Z0],
    ]

    x_q = [
        (Fraction(4, 25), Fraction(0)),
        (Fraction(-42149784, 44406025), Fraction(-255168, 1776241)),
        (Fraction(9951, 40196), Fraction(350, 10049)),
        (Fraction(-9, 925), Fraction(21, 740)),
    ]
    w_q = [
        (Fraction(4, 25), Fraction(0)),
        (Fraction(-42149784, 44406025), Fraction(255168, 1776241)),
        (Fraction(9951, 40196), Fraction(-350, 10049)),
        (Fraction(903, 94900), Fraction(27, 949)),
    ]
    for idx in range(4):
        assert x_q[idx][0] ** 2 + x_q[idx][1] ** 2 == w_q[idx][0] ** 2 + w_q[idx][1] ** 2

    delta = quad_form(x_q, M_q) - quad_form(w_q, M_q)
    norm2 = sum(v[0] ** 2 + v[1] ** 2 for v in x_q)
    ip = inner_prod(x_q, w_q)
    ip_sq = ip[0] ** 2 + ip[1] ** 2
    assert delta > 0
    assert delta ** 2 > 9 * (norm2 ** 2 - ip_sq)
    W_val = float(delta) / (2.0 * math.sqrt(float(norm2 ** 2 - ip_sq)))

    print("ALL EXACT RATIONAL ASSERTIONS PASSED!")
    print(f"k = {k}, y = {y}")
    print(f"p = {p}, q = {q}")
    print(f"tau = {float(tau):.15f}, j = {float(j):.15f}, R = {float(R):.15f}")
    print(f"Excess over F3_UPPER = {float(R - F3_UPPER):+.12f}")
    print(f"Certified dual witness lower bound W = {W_val:.9f} > 1.5")
