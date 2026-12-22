"""Exact certificate for jointly varying negative masses, spacings, and both port channels."""

from flint import fmpq as R

from critical_quartic_completion import (
    add,
    sub,
    scale,
    star,
    mul,
    norm,
    inner,
    feature,
    overlap,
    weighted_sum,
)


def verify():
    levels = [R(-1), R(-2, 5), R(1, 5), R(1)]
    masses = [R(i, 100) for i in (14, 38, 35, 13)]
    cols = list(map(feature, levels))
    q = weighted_sum(
        [feature(R(-1)), feature(R(1))], [(R(1, 2), R(1, 4)), (R(1, 2), -R(1, 4))]
    )
    t = [
        (R(a, 4096), R(b, 4096))
        for a, b in zip(
            (-302, -188, 63, 85, 31, -4, 0, 0, 0),
            (-235, 105, 151, -13, -10, 9, 0, 1, 0),
        )
    ]
    rho = R(3, 200)
    assert inner(q, q) == (1, 0) and inner(t, t)[0] < R(1, 25)
    c = [inner(f, q) for f in cols]
    assert c == list(map(overlap, levels))
    kernel = [[inner(a, b) for b in cols] for a in cols]
    raw = [
        [mul(mul(inner(t, f), k), cj) for k, cj in zip(row, c)]
        for f, row in zip(cols, kernel)
    ]
    M = [
        [scale(add(raw[i][j], star(raw[j][i])), R(1, 2)) for j in range(4)]
        for i in range(4)
    ]
    for i in range(4):
        M[i][i] = add(M[i][i], (rho / masses[i], 0))
    # Columns e_i-e_3 implement exact port orthogonality.
    block = [
        [sub(sub(add(M[i][j], M[3][3]), M[i][3]), M[3][j]) for j in range(3)]
        for i in range(3)
    ]
    while block:
        pivot, imag = block[0][0]
        assert pivot > 0 and imag == 0
        block = [
            [
                sub(block[i][j], scale(mul(block[i][0], block[0][j]), 1 / pivot))
                for j in range(1, len(block))
            ]
            for i in range(1, len(block))
        ]
    s = sum(b * norm(z) for b, z in zip(masses, c))
    m = weighted_sum(cols, [scale(z, b) for b, z in zip(masses, c)])
    bm = weighted_sum(cols, [scale(inner(f, m), b) for b, f in zip(masses, cols)])
    v0 = [
        sub(sub(scale(mi, R(2, 3)), bi), scale(qi, R(2, 9)))
        for mi, bi, qi in zip(m, bm, q)
    ]
    bound = (
        4 * (R(2, 3) - s) / 27
        + R(407, 48600)
        + 2 * inner(t, t)[0]
        - 4 * inner(t, v0)[0]
        + 4 * rho
    )
    assert bound < -R(8, 1000)
    # Moving the masses by L1 distance eps changes the upper bound by at most this slope.
    slope = R(4, 27) + 4 * R(1, 5) * R(8, 3) + 4 * rho / min(masses)
    assert bound + slope / 500 + R(122, 100000) < -R(1, 1000)
    print(
        "Certified P < -1/1000 for mass L1 radius 1/500 and normalized spacing radius 1/100000."
    )


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled.")
    verify()
