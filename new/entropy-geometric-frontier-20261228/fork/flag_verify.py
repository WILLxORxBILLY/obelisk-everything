"""Independent exact check of the two-flag shell witness and flag erasure bound."""
from fractions import Fraction as F
from math import gcd, lcm
if not __debug__:raise RuntimeError("Enable assertions")


def quartic(w, Y):
    assert Y ** 2 == (w ** 2 + 3) ** 2 - 192
    x = 2 * (Y + w ** 2 + 3)
    y = 2 * w * x
    assert x and y ** 2 == x * (x ** 2 - 12 * x + 768)
    assert y / (2 * x) == w and x / 2 - w ** 2 - 3 == Y
    return x, y


def parabola(u, U, v, V, s):
    """Quadratic leading sign s. Use tangency if the two points coincide."""
    quartic(u, U)
    quartic(v, V)
    assert abs(s) == 1
    slope = (V - U) / (v - u) if u != v else 2 * u * (u ** 2 + 3) / U
    b = slope - s * (u + v)
    c = U - s * u ** 2 - b * u
    assert b and s * v ** 2 + b * v + c == V
    w = (6 - b ** 2 - 2 * s * c) / (2 * s * b) - u - v
    Y = s * w ** 2 + b * w + c
    x, _ = quartic(w, Y)
    print("Parabola coefficients", s, b, c, "intersection", w, Y, "cubic x", x)
    return w, Y


def verify(w, Y):
    a, b = w.numerator, w.denominator
    D = a * a + 3 * b * b
    M = Y * b ** 2
    assert 0 < M < D and M.denominator == 1 and gcd(a, b) == 1
    assert M ** 2 + 192 * b ** 4 == D ** 2 and a * a > 61 * b * b
    # z denotes the third coordinate in units of sqrt(3).
    x, z = F(a * a - 3 * b * b, D), F(-2 * a * b, D)
    seed = ((1 + 2 * x) / 3, (1 - x) / 3 - z, (1 - x) / 3 + z)
    assert sum(seed) == sum(r ** 2 for r in seed) == 1
    d, X, Z = -4 * z, -4 * z, 4 * (x - 1) / 3
    t = X ** 2 + 3 * Z ** 2
    U = t - d ** 2
    assert t == F(64 * b * b, D) and d == F(8 * a * b, D)
    assert 64 * U == 3 * t ** 2 and 0 < d ** 2 < t < 1
    m = M / D
    assert m ** 2 + U == 1 and 0 < d < m < 1
    # Flags +,- in that order. Both order the answers +,-.
    probabilities = [(1 + i * d / m) * (1 + i * j * m) / 4
                     for i in (1, -1) for j in (1, -1)]
    N = lcm(*(p.denominator for p in probabilities))
    n = [int(p * N) for p in probabilities]
    assert all(k > 0 for k in n) and sum(n) == N and gcd(*n) == 1
    rows = [(F(n[i] + n[i+1], N), F(n[i] - n[i+1], n[i] + n[i+1])) for i in (0, 2)]
    assert [h for p, h in rows] == [m, -m]
    assert sum(p * h for p, h in rows) == d
    assert all(1 - h * h == U for p, h in rows)
    assert sum(p * h * (1 - h * h) for p, h in rows) == d * U
    print("Rim seed", *seed)
    print("Squared radius, depth, hidden variance, absolute bias", t, d, U, m)
    print("Counts and total", *n, N)


def erasure():
    # Target squared in 294-based units is 2352. Subtract preserved
    # pivotal capacity 8-z. Squaring the inequality never reverses it
    # since target > 8 and the sign of the second residual is handled.
    eligible = []
    for total in range(43):
        for k in range(min(17, total) + 1):
            for z in range(min(8, total-k) + 1):
                j = total - k - z
                q = 8 - z
                p2 = total ** 2 - (j - k) ** 2
                gap = 2352 - p2 - q ** 2
                if gap <= 0 or gap ** 2 <= 4 * p2 * q ** 2:
                    eligible.append((total, j, k, z))
    assert eligible[0][0] == 42 and (42, 25, 17, 0) in eligible
    print("All qualifying erased counts at or below 42 (total, majority, minority, pivotal)")
    print(eligible)


if __name__ == '__main__':
    w, Y = parabola(F(4), F(13), F(4), F(13), -1)
    x, y = quartic(w, Y)
    assert x == F(12288, 169)
    verify(*parabola(F(-4), F(13), w, Y, 1))
    erasure()
