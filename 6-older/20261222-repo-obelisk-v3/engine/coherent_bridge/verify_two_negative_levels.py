"""Critical F <= -D/25 when the negative port occupies at most two levels."""

from critical_quartic_completion import (
    add,
    scale,
    star,
    mul,
    inner,
    norm,
    R,
    inv,
    defect,
    overlap,
)
from flint import fmpq_mpoly_ctx

L, M, O, d, e = fmpq_mpoly_ctx.get(("left", "middle", "right", "d", "e")).gens()


def cleared_margin(position, flip):
    t, u = (1 + d, 1) if not flip else (1, 1 + d)
    S = L + 1 + M + O
    ys = [-S + 2 * L, -S + 2 * (L + 1), S - 2 * O]
    y = ys.pop(position)
    x = ys
    g = 1 + e
    r = g * g - 1
    N = t * t + u * u
    vs = [u, t]
    us = [t, -u]
    dens = []
    cs = []
    defs = []

    def spec(y):
        ap = S * S + 2 * (y + S) ** 2
        am = S * S + 2 * (y - S) ** 2
        dd = ap * am
        return (
            dd,
            S * S * (ap + am) / 2 - dd / 9,
            S * S * (ap - am),
            2 * (S * S - y * y) * (2 * y * y - S * S) / 3,
        )

    for i, a in enumerate(x):
        dd, sym, asym, rw = spec(a)
        dens.append(dd)
        cs.append(mul((2 * S * S, a * S), (3 * S * S - 2 * a * a, -2 * S * a)))
        v = g * vs[i]
        p = us[i]
        defs.append((v * v + p * p) * sym + v * p * asym + (v * v - p * p) * rw)
    K = S * S + 2 * (x[0] - x[1]) ** 2
    k = (S * S, S * (x[1] - x[0]))
    WD = dens[0] * dens[1]
    w = [scale(c, dens[1 - i] * vs[i]) for i, c in enumerate(cs)]
    ker = [[(K, 0), k], [star(k), (K, 0)]]
    X = [
        [scale(ker[i][j], us[i] * us[j] - g * g * vs[i] * vs[j]) for j in range(2)]
        for i in range(2)
    ]

    def dot(a, b):
        return inner(list(map(star, a)), b)

    f = [dot(row, w) for row in X]
    f2 = [dot(row, f) for row in X]
    F0 = inner(f, f2)[0] + g * g * N * K * inner(f, f)[0] / 3
    ds = [S * S + 2 * (y - a) ** 2 for a in x]
    B = ds[0] * ds[1]
    row = [scale((S * S, S * (a - y)), ds[1 - i] * us[i]) for i, a in enumerate(x)]
    rw = dot(row, w)
    rf = dot(row, f)
    F = F0 * B**2 + r * N * K**2 * (
        2 * mul(star(rf), rw)[0] + (r + g * g / 3) * N * K * norm(rw)
    )
    ED, sym, asym, re = spec(y)
    dnum = (defs[0] * dens[1] + defs[1] * dens[0]) * ED + r * N * (sym - re) * WD
    denominator = g**6 * N**4 * K**3 * WD**2 * B**2 * ED
    return -F * ED - dnum * g**4 * N**3 * B**2 * K**3 * WD / 25, denominator


def independent_margin(position, flip, values):
    left, middle, right, tilt, extra = map(R, values)
    total = left + 1 + middle + right
    levels = [-1 + 2 * left / total, -1 + 2 * (left + 1) / total, 1 - 2 * right / total]
    levels.append(levels.pop(position))
    t, u = (1, 1 + tilt) if flip else (1 + tilt, 1)
    g = 1 + extra
    N = t * t + u * u
    b = [u * u / N, t * t / N, 0]
    a = [t * t / (N * g * g), u * u / (N * g * g), 1 - 1 / (g * g)]
    z = [u * t / (N * g), -u * t / (N * g), 0]
    c = list(map(overlap, levels))
    kernel = [[inv((R(1), y - v)) for v in levels] for y in levels]

    def apply(v):
        return [inner(list(map(star, row)), v) for row in kernel]

    l = apply([scale(ci, zi) for ci, zi in zip(c, z)])
    m = apply([scale(ci, bi) for ci, bi in zip(c, b)])
    up = [add(scale(x, ai), scale(y, -zi)) for x, y, ai, zi in zip(l, m, a, z)]
    vp = [add(scale(x, zi), scale(y, -bi)) for x, y, bi, zi in zip(l, m, b, z)]
    phi_sq = sum(
        ai * norm(x) + bi * norm(y) - 2 * zi * mul(star(x), y)[0]
        for x, y, ai, bi, zi in zip(l, m, a, b, z)
    )
    F = inner(up, apply(up))[0] - inner(vp, apply(vp))[0] + phi_sq / 3
    D = sum(defect(y, bi, ai, (zi, 0)) for y, bi, ai, zi in zip(levels, b, a, z))
    return -F - D / 25


def certify_coefficients(polynomial):
    coefficients = polynomial.to_dict()
    negative = [k for k, v in coefficients.items() if v < 0]
    for key in negative:
        value = coefficients[key]
        # A X^(j-1) + v X^j + B X^(j+1) is nonnegative if v^2<=4AB.
        # Debit both positive coefficients before processing another term.
        for axis in (3, 4, 0, 1, 2):
            low = list(key)
            high = list(key)
            low[axis] -= 1
            high[axis] += 1
            low, high = tuple(low), tuple(high)
            a, b = coefficients.get(low, 0), coefficients.get(high, 0)
            if a > 0 and b > 0 and 4 * a * b >= value**2:
                coefficients[low] -= value**2 / (4 * b)
                coefficients[high] = 0
                coefficients[key] = 0
                break
    if min(coefficients.values()) < 0:
        raise ArithmeticError("Uncertified negative monomial.")
    return len(coefficients), len(negative)


if __name__ == "__main__":
    for pos in range(3):
        for flip in (False, True):
            polynomial, denominator = cleared_margin(pos, flip)
            for values in [(2, 3, 1, 2, 1), (1, 2, 4, 1, 3), (0, 0, 1, 0, 0)]:
                value = polynomial(*values) / denominator(*values)
                if value != independent_margin(pos, flip, values):
                    raise ArithmeticError("Direct resolvent cross-check failed.")
            count, groups = certify_coefficients(polynomial)
            print(
                f"Exterior position {pos}, reversed chart {flip}: {count} coefficients, {groups} squares.",
                flush=True,
            )
