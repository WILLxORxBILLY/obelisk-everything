"""Exact measurement map and SMT-LIB completion query for three negative levels.

Without a JSON file the export treats the three positions and masses as variables.
With a JSON file keys levels and masses are required lists of rational strings.
Optional t0 and t1 fix the measured entries; t1 is [real, coefficient of i sqrt(2)].
Requires z3-solver for the export. Exact rational integers may also be JSON numbers.
"""

import argparse
from fractions import Fraction as Q
import json
from pathlib import Path

from critical_quartic_completion import R, feature, overlap


def measurement(levels, masses):
    """Map [Y00,Y11,Re Y01,Im Y01/sqrt(2)] to [t0,Re t1,Im t1/sqrt(2),chi]."""
    import sympy as sp

    J = sp.I * sp.sqrt(2)

    def number(pair):
        a, b = pair
        return sp.Rational(str(a)) + J * sp.Rational(str(b))

    F = sp.Matrix([list(map(number, feature(R(str(y))))) for y in levels]).T
    K = (F.H * F).applyfunc(sp.expand)
    c = sp.Matrix([number(overlap(R(str(y)))) for y in levels])
    b = sp.Matrix([sp.Rational(str(p)) for p in masses])
    s = sp.expand((c.H * sp.diag(*b) * c)[0])
    z = K * sp.diag(*b) * c - s * c
    S = sp.Matrix([[1, 0], [0, 1], [-1, -1]])

    def form(values):
        return (S.T * sp.diag(*sp.conjugate(values)) * K * sp.diag(*c) * S).applyfunc(
            sp.expand
        )

    Q0, Q1 = form(c), form(z)
    budget = S.T * sp.diag(*(1 / p for p in b)) * S
    matrices = (Q0, (Q1 + Q1.H) / 2, (Q1 - Q1.H) / (2 * J), budget)
    return sp.Matrix(
        [
            [
                sp.re(H[0, 0]),
                sp.re(H[1, 1]),
                2 * sp.re(H[0, 1]),
                2 * sp.sqrt(2) * sp.im(H[0, 1]),
            ]
            for H in matrices
        ]
    ).applyfunc(sp.simplify)


def reconstruction(matrix, t0, t1):
    """Return the exact affine lift and its rank-one equation, including free variables."""
    import sympy as sp

    x00, x11, real, imag, chi = sp.symbols(
        "Y00 Y11 real01 imag01_over_sqrt2 chi", real=True
    )
    targets = sp.Matrix([sp.Rational(str(t0)), *(sp.Rational(str(q)) for q in t1), chi])
    variables = (x00, x11, real, imag, chi)
    equations = matrix * sp.Matrix(variables[:4]) - targets
    affine = sp.linsolve(equations, variables)
    if affine == sp.EmptySet:
        return affine, None
    d0, d1, x, y, _ = next(iter(affine))
    return affine, sp.factor(d0 * d1 - x * x - 2 * y * y)


def violation_query(data=None, *, sample=None):
    import z3

    from critical_quartic_smt import add, conj, mul, total

    solver = z3.SolverFor("QF_NRA")

    if sample is not None and data is None:
        raise ValueError("An exact sample needs fixed levels and masses.")

    def name(label, pair):
        if sample is not None:
            return pair
        result = z3.Real(label + "_re"), z3.Real(label + "_j")
        solver.add(*(a == b for a, b in zip(result, pair)))
        return result

    def invert(label, pair):
        if sample is not None:
            a, b = pair
            length = Q(a * a + 2 * b * b)
            return a / length, -b / length
        result = z3.Real(label + "_re"), z3.Real(label + "_j")
        real, imag = mul(pair, result)
        solver.add(real == 1, imag == 0)
        return result

    def difference(a, b):
        return add(a, mul((-1, 0), b))

    def sq(a):
        return mul(conj(a), a)[0]

    def dot(left, right):
        return total(mul(conj(a), b) for a, b in zip(left, right))

    if data is None:
        y = [z3.Real(f"y{i}") for i in range(3)]
        b = [z3.Real(f"b{i}") for i in range(3)]
        solver.add(*(m > 0 for m in b), sum(b) == 1)
        solver.add(-1 <= y[0], y[0] < y[1], y[1] < y[2], y[2] <= 1)
    else:
        y = list(map(Q, data["levels"]))
        b = list(map(Q, data["masses"]))
        if (
            len(y) != 3
            or len(b) != 3
            or not -1 <= y[0] < y[1] < y[2] <= 1
            or min(b) <= 0
            or sum(b) != 1
        ):
            raise ValueError(
                "Use three distinct ordered levels and three positive unit masses."
            )
    y = [
        *y,
        z3.Real("completion_level")
        if sample is None
        else Q(sample["completion_level"]),
    ]
    solver.add(-1 <= y[3], y[3] <= 1)
    if sample is None:
        gamma = [(z3.Real(f"gr{i}"), z3.Real(f"gj{i}")) for i in range(3)]
    else:
        gamma = [tuple(map(Q, pair)) for pair in sample["coherences"]]
    gamma.append((Q(0), Q(0)))
    gr, gi = total(gamma)
    moment_real, moment_imag = total(mul((x, 0), g) for x, g in zip(y, gamma))
    solver.add(gr == 0, gi == 0, moment_real <= 0, moment_imag == 0)
    if sample is None:
        positive = [z3.Real(f"a{i}") for i in range(4)]
    else:
        positive = [sq(g) / bi for bi, g in zip(b, gamma)]
        positive.append(1 - sum(positive))
    for ai, bi, zi in zip(positive, b, gamma):
        solver.add(ai * bi == sq(zi), ai >= 0)
    solver.add(sum(positive) == 1, positive[3] >= 0)
    b = [*b, 0]
    poles = [Q(-1), Q(0), Q(1), Q(-1, 6), Q(1, 6), Q(-1, 2), Q(1, 2), Q(-5, 6), Q(5, 6)]
    tails = []
    c = []
    for i, x in enumerate(y):
        tail = (1, 0)
        for j, node in enumerate(poles):
            delta = x - node
            inverse = invert(f"inv_{i}_{j}", (1, delta))
            tail = name(f"tail_{i}_{j}", mul(tail, mul((0, delta), inverse)))
        tails.append(tail)
        c.append(
            name(f"c_{i}", mul((2, x), invert(f"c_den_{i}", (3 - 2 * x * x, 2 * x))))
        )
    K = [[None] * 4 for _ in range(4)]
    for i in range(4):
        for j in range(i + 1):
            value = invert(f"K_full_{i}_{j}", (1, y[i] - y[j])) if i != j else (1, 0)
            K[i][j] = name(
                f"K9_{i}_{j}",
                mul(value, difference((1, 0), mul(tails[i], conj(tails[j])))),
            )
            K[j][i] = conj(K[i][j])

    def apply(label, values):
        return [
            name(f"{label}_{i}", total(mul(p, q) for p, q in zip(row, values)))
            for i, row in enumerate(K)
        ]

    beta = [mul((bi, 0), ci) for bi, ci in zip(b, c)]
    cc = [mul(zi, ci) for zi, ci in zip(gamma, c)]
    ell, m = apply("ell", cc), apply("m", beta)
    s = sum(bi * sq(ci) for bi, ci in zip(b, c))
    solver.add(s >= Q(1, 2), s <= Q(2, 3))
    if data is not None and ("t0" in data or "t1" in data):
        t0 = dot(cc, ell)[0]
        t1 = dot(
            [
                mul(zi, difference(mi, mul((s, 0), ci)))
                for zi, mi, ci in zip(gamma, m, c)
            ],
            ell,
        )
        if "t0" in data:
            solver.add(t0 == Q(data["t0"]))
        if "t1" in data:
            solver.add(*(r == Q(t) for r, t in zip(t1, data["t1"], strict=True)))
    pos = [
        name(f"pos_{i}", difference(mul((a, 0), l), mul(g, v)))
        for i, (a, l, g, v) in enumerate(zip(positive, ell, gamma, m))
    ]
    neg = [
        name(f"neg_{i}", difference(mul(conj(g), l), mul((b, 0), v)))
        for i, (b, l, g, v) in enumerate(zip(b, ell, gamma, m))
    ]
    phi_sq = sum(
        ai * sq(l) + bi * sq(v) - 2 * mul(conj(l), mul(g, v))[0]
        for ai, bi, g, l, v in zip(positive, b, gamma, ell, m)
    )
    F9 = dot(pos, apply("Kpos", pos))[0] - dot(neg, apply("Kneg", neg))[0] + phi_sq / 3
    D = 0
    for i, (x, ai, bi, (gr, gi)) in enumerate(zip(y, positive, b, gamma)):
        left = invert(f"Wleft_{i}", (1 + 2 * (x - 1) ** 2, 0))[0] - Q(1, 9)
        right = invert(f"Wright_{i}", (1 + 2 * (x + 1) ** 2, 0))[0] - Q(1, 9)
        e = 2 - 2 * x * x
        cross = mul(
            (e / 3 if not isinstance(e, int) else Q(e, 3), 0),
            invert(f"Wcross_{i}", (1 - e, 2)),
        )
        D += (
            (ai + bi) * (left + right) / 2
            + gr * (left - right)
            + mul(cross, (bi - ai, 2 * gi))[0]
        )
    quartic = F9 + Q(11, 2700) * D
    if sample is not None:
        if not all(z3.is_true(z3.simplify(clause)) for clause in solver.assertions()):
            raise ValueError("Sample does not satisfy the fiber constraints.")
        return quartic
    solver.add(quartic > 0)
    return solver


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--data", type=Path)
    parser.add_argument("--export", type=Path)
    args = parser.parse_args()
    data = json.loads(args.data.read_text()) if args.data else None
    if data:
        matrix = measurement(list(map(Q, data["levels"])), list(map(Q, data["masses"])))
        print(matrix)
        print(
            "Projected rank",
            matrix[:3, :].rank(),
            "complete rank",
            matrix.rank(),
            "determinant",
            matrix.det(),
        )
        if "t0" in data and "t1" in data:
            affine, determinant = reconstruction(matrix, data["t0"], data["t1"])
            print("Affine lift (Y00, Y11, Re Y01, Im Y01/sqrt(2), chi):", affine)
            print(
                "Rank-at-most-one equation, imposed with PSD and 0 <= chi <= 1:",
                determinant,
            )
    if args.export:
        args.export.write_text(violation_query(data).to_smt2())


if __name__ == "__main__":
    main()
