"""Exact variable-mass obstruction to the physical quartic-transfer majorant."""

from itertools import product

from critical_quartic_completion import (
    R,
    defect,
    inner,
    inv,
    mul,
    norm,
    nodes,
    overlap,
    scale,
    star,
)


def effect(a, b, k):
    return [[(a, 0), k], [star(k), (b, 0)]]


def contract(levels, effects, truncated):
    """Contract path moments using (L,R) effects with entries L_i conj(R_i)."""
    c = list(map(overlap, levels))
    tails = []
    for x in levels:
        tail = (1, 0)
        for node in nodes:
            delta = x - node
            tail = mul(tail, mul((0, delta), inv((R(1), delta))))
        tails.append(tail)
    kernel = []
    for i, x in enumerate(levels):
        row = []
        for j, y in enumerate(levels):
            value = inv((R(1), x - y))
            if truncated:
                re, im = mul(tails[i], star(tails[j]))
                value = mul((1 - re, -im), value)
            row.append(value)
        kernel.append(row)
    total = R(0)
    for degree in (2, 3):
        value = (0, 0)
        for path in product(range(len(levels)), repeat=degree + 1):
            i, *rest = path
            # Sum the two entries in each row, i.e. 1^T times the transpose.
            row = [inner([(1, 0), (1, 0)], col) for col in effects[i]]
            factor = star(c[i])
            for j in rest:
                factor = mul(factor, kernel[i][j])
                flipped = [scale(row[1], -1), scale(row[0], -1)]
                row = [inner(list(map(star, flipped)), col) for col in effects[j]]
                i = j
            value = tuple(
                a + b
                for a, b in zip(
                    value, mul(mul(factor, c[i]), inner([(1, 0), (1, 0)], row))
                )
            )
        assert value[1] == 0
        total += value[0] / (6 if degree == 2 else 2)
    return total


def check(spacing):
    q = R(99, 100)
    t = (1 - q * q) / 2
    good, bad = ((1 - t + q) / 2, (1 - t - q) / 2)
    omega = (R(1, 3), R(2, 3))
    corner = scale(omega, -t / 2)
    levels = [-R(1), -spacing, spacing, R(1)]
    effects = [
        effect(good, bad, corner),
        effect(t / 2, t / 2, scale(omega, t / 2)),
        effect(t / 2, t / 2, scale(omega, t / 2)),
        effect(bad, good, corner),
    ]
    b, a, z = [], [], []
    for e in effects:
        ll, rr, lr = e[0][0][0], e[1][1][0], e[0][1]
        assert ll >= 0 and rr >= 0 and ll * rr == norm(lr)
        b.append((ll + rr) / 2 + lr[0])
        a.append((ll + rr) / 2 - lr[0])
        z.append(((ll - rr) / 2, -lr[1]))
    assert sum(a) == sum(b) == 1
    assert sum(v[0] for v in z) == sum(v[1] for v in z) == 0
    m = tuple(sum(y * v[i] for y, v in zip(levels, z)) for i in range(2))
    assert m == (-q, 0)
    s = sum(bi * norm(overlap(y)) for y, bi in zip(levels, b))
    assert R(1, 2) < s < R(2, 3)
    D = sum(defect(y, bi, ai, zi) for y, bi, ai, zi in zip(levels, b, a, z))
    majorant = R(8, 9) * (1 - norm(m)) + sum(
        (ai + bi) * (1 - y * y) / 2 for y, ai, bi in zip(levels, a, b)
    )
    assert majorant == t * (R(25, 9) - spacing**2)
    F = contract(levels, effects, False)
    P = contract(levels, effects, True) + R(11, 2700) * D
    if spacing == 0:
        expected = (
            -8
            * (1 - q) ** 2
            * (1 + q)
            * (20 * q**5 + 56 * q**4 - 85 * q**3 - 247 * q**2 + 227 * q + 515)
            / 59049
        )
        assert D == R(4, 9) * (1 - q) ** 2 and F == expected
    assert F + R(11, 1350) * majorant > R(1, 10000)
    assert F < -R(1, 100000) and P < -R(1, 100000)
    print(f"Spacing {spacing}: majorant fails; F and quartic strictly negative.")
    print("F:", F if not spacing else float(F), "D:", D if not spacing else float(D))
    print(
        "Quartic:",
        P if not spacing else float(P),
        "majorant gap:",
        float(F + R(11, 1350) * majorant),
    )


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled.")
    check(R(0))
    check(R(1, 10000))
