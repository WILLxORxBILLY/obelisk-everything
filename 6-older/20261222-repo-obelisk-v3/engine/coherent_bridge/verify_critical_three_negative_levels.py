"""Rational checks for the three-negative-level reconstruction and completion margins."""

from argparse import ArgumentParser
from math import comb
from itertools import combinations

import sympy as sp

from critical_quartic_completion import R, Poly, completion, nodes, scale_coefficients
from critical_three_negative_levels import measurement, reconstruction, violation_query


def verify_midpoint():
    b, c, d = sp.symbols("b c d", positive=True)
    J = sp.I * sp.sqrt(2)
    K = sp.Matrix(3, 3, lambda i, j: sp.expand_complex(1 / (1 + J * (i - j))))
    overlap = sp.Matrix([(2 + J) / 3, sp.Rational(2, 3), (2 - J) / 3])
    S = sp.Matrix([[1, 0], [0, 1], [-1, -1]])
    G0 = S.T * sp.diag(*sp.conjugate(overlap)) * K * sp.diag(*overlap) * S
    v = K * sp.diag(b, c, d) * overlap
    Q1 = S.T * sp.diag(*sp.conjugate(v)) * K * sp.diag(*overlap) * S
    assert (Q1 - Q1.H).applyfunc(sp.simplify) == sp.zeros(2)
    Gd = S.T * sp.diag(1 / b, 1 / c, 1 / d) * S

    def row(A):
        return [sp.re(A[0, 0]), sp.re(A[1, 1]), 2 * sp.re(A[0, 1]), 2 * sp.im(A[0, 1])]

    # Replacing Bq by z only subtracts s times the first row.
    M = sp.Matrix([row(G0), row(Q1), row(Gd)]).applyfunc(sp.simplify)
    assert sp.factor(M[:2, [0, 3]].det() - 128 * sp.sqrt(2) * c / 2187) == 0
    minors = {ix: sp.factor(M[:, list(ix)].det()) for ix in combinations(range(4), 3)}
    # The cases b=d, b+d=c, and their complement have a strictly nonzero minor.
    assert (
        sp.cancel(
            minors[(0, 1, 3)].subs(d, b) + 64 * sp.sqrt(2) * (2 * b + c) / (2187 * b)
        )
        == 0
    )
    assert (
        sp.cancel(
            minors[(0, 1, 2)].subs(c, b + d)
            - 32 * (b - d) * (b * b + 6 * b * d + d * d) / (729 * b * d * (b + d))
        )
        == 0
    )
    assert (
        sp.cancel(
            minors[(0, 2, 3)]
            - 128 * sp.sqrt(2) * (b - d) * (b - c + d) / (2187 * b * d)
        )
        == 0
    )
    midpoint = measurement([-R(1), R(0), R(1)], [R(1, 4), R(1, 2), R(1, 4)])
    assert midpoint[:3, :].rank() == 2 and midpoint.rank() == 3
    regular = measurement(
        [-R(1), R(-53, 100), R(1)], [R(i, 10083) for i in (1369, 4489, 4225)]
    )
    assert regular.det() != 0


def positive_bernstein(poly, lo, hi):
    coefficients = poly(Poly([lo, hi - lo])).coeffs()
    degree = poly.degree()
    for i in range(degree + 1):
        value = sum(
            coeff * R(comb(i, j), comb(degree, j))
            for j, coeff in enumerate(coefficients[: i + 1])
        )
        assert value > 0


def verify_completion_rays():
    Y = Poly([0, 1])
    denominator = Poly([1])
    for k in nodes:
        denominator *= 1 + 2 * (Y - k) ** 2
    masses = [R(i, 10083) for i in (1369, 4489, 4225)]
    assert min(masses) > R(1, 8)
    coherences = [R(i, 1000) for i in (96, 395, -491)]
    for y, margin in [(R(-53, 100), R(1, 200)), (R(0), R(1, 100))]:
        rows = list(zip([-R(1), y, R(1)], masses, coherences, [R(0)] * 3))
        coefficients = scale_coefficients(rows)
        for coefficient in coefficients:
            for i in range(4):
                positive_bernstein(
                    coefficient - margin * denominator**2, R(i - 2, 2), R(i - 1, 2)
                )
    radius = R(1, 100000)
    error = (5 * 57 + R(11, 2700) * (12 + R(9, 10) * 51)) * radius
    assert R(1, 200) - error > R(1, 500)
    assert R(1, 100) - error > R(7, 1000)
    print(
        "Certified both whole coherence rays and their variable-mass, gap and phase neighborhoods."
    )


def verify_query():
    tests = [
        (
            ["-1", "-53/100", "1"],
            ["1369/10083", "4489/10083", "4225/10083"],
            [("96/1000", "0"), ("395/1000", "0"), ("-491/1000", "0")],
        ),
        (
            ["-1", "0", "1"],
            ["1/9", "4/9", "4/9"],
            [("2/9", "0"), ("2/9", "0"), ("-4/9", "0")],
        ),
        (
            ["-1", "0", "1"],
            ["1/9", "4/9", "4/9"],
            [("0", "1/20"), ("0", "-1/10"), ("0", "1/20")],
        ),
    ]
    for levels, masses, gamma in tests:
        rows = [tuple(map(R, row)) for row in zip(levels, masses, *zip(*gamma))]
        reference = completion(rows)
        data = {"levels": levels, "masses": masses}
        r0, j0 = map(sp.Rational, gamma[0])
        r1, j1 = map(sp.Rational, gamma[1])
        H = measurement(list(map(R, levels)), list(map(R, masses)))
        measured = H * sp.Matrix(
            [
                r0 * r0 + 2 * j0 * j0,
                r1 * r1 + 2 * j1 * j1,
                r0 * r1 + 2 * j0 * j1,
                j0 * r1 - r0 * j1,
            ]
        )
        data["t0"] = str(measured[0])
        data["t1"] = [str(measured[1]), str(measured[2])]
        lift, determinant = reconstruction(H, data["t0"], data["t1"])
        assert lift != sp.EmptySet and determinant is not None
        for y in ("-1", "1/7", "1"):
            direct = violation_query(
                data, sample={"coherences": gamma, "completion_level": y}
            )
            denominator = R(1)
            for node in nodes:
                denominator *= 1 + 2 * (R(y) - node) ** 2
            assert R(str(direct)) == -reference(R(y)) / denominator**2
    print("Nine exact query cross-checks, including zero mean and zero spare mass.")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled.")
    parser = ArgumentParser(description=__doc__)
    parser.add_argument(
        "--check-query",
        action="store_true",
        help="Also audit the SMT exporter (requires z3-solver).",
    )
    args = parser.parse_args()
    verify_midpoint()
    verify_completion_rays()
    if args.check_query:
        verify_query()
