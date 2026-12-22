"""Check determinant factors on the endpoint family and factor fixed-gap mass polynomials."""

from argparse import ArgumentParser
from itertools import permutations
from math import prod

from flint import fmpq_mpoly_ctx
import sympy as sp

from critical_quartic_completion import R, add, mul, nodes, scale, star
from critical_three_negative_levels import measurement


def endpoint_factor():
    """Return the primitive residual factor after substituting the actual nine-node diagonal."""
    ring = fmpq_mpoly_ctx.get(("y", "k", "a", "b", "c"))
    y, k, a, b, c = ring.gens()
    one = 1 + 0 * y
    J = 4 * y**4 - 4 * y * y + 9
    Kdenom, cdenom = 9 * J, 3 * J
    points = (-one, y, one)
    K = []
    for i, x in enumerate(points):
        row = []
        for j, z in enumerate(points):
            fraction, rest = divmod(Kdenom, 1 + 2 * (x - z) ** 2)
            assert not rest
            row.append(
                (k * fraction, 0) if i == j == 1 else (fraction, -(x - z) * fraction)
            )
        K.append(row)
    overlap = []
    for x in points:
        num = mul((2, x), (3 - 2 * x * x, -2 * x))
        fraction, rest = divmod(cdenom, (3 - 2 * x * x) ** 2 + 8 * x * x)
        assert not rest
        overlap.append(scale(num, fraction))
    S = ((1, 0), (0, 1), (-1, -1))

    def form(left, right):
        out = []
        for p in range(2):
            row = []
            for q in range(2):
                terms = [
                    scale(mul(mul(star(left[i]), K[i][j]), right[j]), S[i][p] * S[j][q])
                    for i in range(3)
                    for j in range(3)
                ]
                row.append((sum(t[0] for t in terms), sum(t[1] for t in terms)))
            out.append(row)
        return out

    weighted = [scale(v, bj) for v, bj in zip(overlap, (a, b, c))]
    Bq = []
    for row in K:
        terms = list(map(mul, row, weighted))
        Bq.append((sum(t[0] for t in terms), sum(t[1] for t in terms)))
    q0 = form(overlap, overlap)
    q1 = form(Bq, overlap)
    hermitian = [
        [scale(add(q1[i][j], star(q1[j][i])), R(1, 2)) for j in range(2)]
        for i in range(2)
    ]
    imaginary = [
        [mul(add(q1[i][j], scale(star(q1[j][i]), -1)), (0, R(-1, 4))) for j in range(2)]
        for i in range(2)
    ]
    # Coordinates scale both imaginary entries by sqrt(2).
    rows = [
        [H[0][0][0], H[1][1][0], 2 * H[0][1][0], 4 * H[0][1][1]]
        for H in (q0, hermitian, imaginary)
    ]
    rows.append([b * c + a * b, a * c + a * b, 2 * a * b, 0 * y])
    numerator = sum(
        (-1) ** sum(order[i] > order[j] for i in range(4) for j in range(i + 1, 4))
        * prod(rows[i][order[i]] for i in range(4))
        for order in permutations(range(4))
    )
    core, rest = divmod(numerator, 629856 * J**6)
    assert not rest
    tail_num = prod(2 * (y - node) ** 2 for node in nodes)
    tail_den = prod(1 + 2 * (y - node) ** 2 for node in nodes)
    actual = sum(
        value
        * y**iy
        * (tail_den - tail_num) ** ik
        * tail_den ** (3 - ik)
        * a**ia
        * b**ib
        * c**ic
        for (iy, ik, ia, ib, ic), value in core.terms()
    )
    scale_factor = R(1, 4627325525704704)
    primitive, rest = divmod(actual, scale_factor * y * (y * y - 1) ** 3 * J**2)
    assert not rest
    # Cross-check absolute determinant scale and sign on an off-node rational datum.
    sample = (R(-53, 100), R(0), R(1, 4), R(2, 5), R(7, 20))
    y0, _, a0, b0, c0 = sample
    expected = (
        y0
        * (y0 * y0 - 1) ** 3
        * primitive(*sample)
        / (316248778897380864 * a0 * b0 * c0 * J(*sample) ** 3 * tail_den(*sample) ** 3)
    )
    assert R(str(measurement([-R(1), y0, R(1)], [a0, b0, c0]).det())) == expected
    return primitive


def fixed_gap_mass_factors(levels):
    """Exact homogeneous mass polynomial with strictly positive masses cleared."""
    a, b, c = sp.symbols("a b c")
    samples = [
        measurement(levels, [2 if i == j else 1 for i in range(3)]) for j in range(3)
    ]
    projected = []
    for row in (1, 2):
        total = sum((M[row, :] for M in samples), sp.zeros(1, 4)) / 4
        projected.append(
            sum(
                (w * (M[row, :] - total) for w, M in zip((a, b, c), samples)),
                sp.zeros(1, 4),
            )
        )
    matrix = samples[0][0, :].col_join(projected[0]).col_join(projected[1])
    matrix = matrix.col_join(sp.Matrix([[b * c + a * b, a * c + a * b, 2 * a * b, 0]]))
    return sp.factor(matrix.det())


def verify():
    primitive = endpoint_factor()
    assert primitive.degrees() == (59, 0, 3, 3, 3)
    _, factors = primitive.factor()
    assert len(factors) == 1 and factors[0][1] == 1
    a, b, c = sp.symbols("a b c")
    half = fixed_gap_mass_factors([-R(1), R(1, 2), R(1)])
    planes = 11 * a + 48 * b - 11 * c
    cubic = (
        11 * a * a * b
        - 242 * a * a * c
        - 153 * a * b * b
        + 242 * a * c * c
        + 45 * b * b * c
        - 11 * b * c * c
    )
    ratio = sp.cancel(half / (planes * cubic))
    assert ratio.is_Rational and ratio != 0
    # A singular point on the first factor in the overlap domain.
    masses = [R(x, 81) for x in (11, 11, 59)]
    assert measurement([-R(1), R(1, 2), R(1)], masses).rank() < 4
    print(
        "Verified endpoint determinant factors, including an off-midpoint singular point."
    )


if __name__ == "__main__":
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--levels", nargs=3, type=R)
    args = parser.parse_args()
    if args.levels is None:
        verify()
    else:
        print(fixed_gap_mass_factors(args.levels))
