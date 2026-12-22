"""Export the reduced exact midpoint completion problem as SMT-LIB."""

from argparse import ArgumentParser
from fractions import Fraction as Q
from math import prod
from pathlib import Path

from critical_quartic_completion import nodes, overlap
from verify_critical_midpoint_completion import KERNEL, POINTS, midpoint_polynomial


def query():
    import z3

    from critical_quartic_smt import add, conj, mul, total

    solver = z3.SolverFor("QF_NRA")

    def scale(pair, value):
        return mul(pair, (value, 0))

    def sub(a, b):
        return add(a, scale(b, -1))

    def square(a):
        return mul(conj(a), a)[0]

    def dot(left, right):
        return total(mul(conj(a), b) for a, b in zip(left, right))

    def matvec(matrix, values):
        return [total(mul(a, b) for a, b in zip(row, values)) for row in matrix]

    def rational(pair):
        return tuple(Q(str(x)) for x in pair)

    b = z3.Reals("b_left b_mid b_right")
    a = z3.Reals("a_left a_mid a_right")
    gap, x, k, Y = z3.Reals("coherence_gap coherence_real coherence_imag completion")
    gamma = [(x + gap / 2, k), (-2 * x, -2 * k), (x - gap / 2, k)]
    spare = z3.Real("spare")
    solver.add(*(mass > 0 for mass in b), sum(b) == 1, b[1] <= Q(3, 4))
    solver.add(*(mass >= 0 for mass in a), gap >= 0, spare >= 0, sum(a) + spare == 1)
    solver.add(
        *(ai * bi == square(gi) for ai, bi, gi in zip(a, b, gamma)), -1 <= Y, Y <= 1
    )
    K = [list(map(rational, row)) for row in KERNEL]
    c = [rational(overlap(y)) for y in POINTS]
    ell = matvec(K, [mul(g, v) for g, v in zip(gamma, c)])
    m = matvec(K, [scale(v, bi) for v, bi in zip(c, b)])
    p = [sub(scale(v, ai), mul(g, w)) for v, w, g, ai in zip(ell, m, gamma, a)]
    n = [sub(mul(conj(g), v), scale(w, bi)) for v, w, g, bi in zip(ell, m, gamma, b)]
    phi_sq = sum(
        ai * square(v) + bi * square(w) - 2 * mul(conj(v), mul(g, w))[0]
        for v, w, g, ai, bi in zip(ell, m, gamma, a, b)
    )
    core = dot(p, matvec(K, p))[0] - dot(n, matvec(K, n))[0] + phi_sq / 3
    D = (
        Q(8, 9)
        - Q(8, 9) * gap
        - Q(4, 27) * a[1]
        - Q(8, 27) * b[1]
        - Q(32, 27) * k
        - Q(4, 9) * spare
    )
    t = (1, Y)
    t2plus2 = add(mul(t, t), (2, 0))
    linear = scale(add(mul((0, gap), t), (4 * x, 4 * k)), Q(1, 3))
    ell_num = mul(sub(t, (2, 0)), linear)
    cofactors = [mul(t, sub(t, (0, 1))), t2plus2, mul(t, add(t, (0, 1)))]
    p_num = total(mul(x, v) for x, v in zip(cofactors, p))
    J = square(t2plus2)
    N = (1 + 2 * Y * Y) * J
    du_num = Q(4, 9) * (J - (Y * Y - 1) * (2 * Y * Y - 3))
    physical = -(core + Q(11, 2700) * D) * N
    physical -= 2 * spare * mul(conj(p_num), ell_num)[0]
    physical -= spare * (spare + Q(1, 3)) * square(ell_num)
    physical -= Q(11, 2700) * spare * du_num * (1 + 2 * Y * Y)
    tail_num = prod(2 * (Y - Q(str(y))) ** 2 for y in nodes)
    tail_den = prod(1 + 2 * (Y - Q(str(y))) ** 2 for y in nodes)
    polynomial = physical * tail_den + spare**2 * square(ell_num) * tail_num
    solver.add(polynomial < 0)
    return solver, polynomial


def verify_samples(polynomial):
    import z3
    from critical_quartic_completion import R

    b = [R(1, 9), R(4, 9), R(4, 9)]
    tests = [
        (R(2, 3), R(-1, 9), R(0)),
        (R(0), R(0), R(1, 20)),
        (R(1, 10), R(0), R(-1, 20)),
    ]
    for gap, x, k in tests:
        gamma = [(x + gap / 2, k), (-2 * x, -2 * k), (x - gap / 2, k)]
        a = [(r * r + 2 * i * i) / bi for (r, i), bi in zip(gamma, b)]
        spare = 1 - sum(a)
        reference, _ = midpoint_polynomial(b, gamma)
        for y in (R(-1), R(1, 7), R(1)):
            values = [*b, *a, gap, x, k, y, spare]
            names = "b_left b_mid b_right a_left a_mid a_right coherence_gap coherence_real coherence_imag completion spare"
            result = z3.simplify(
                z3.substitute(
                    polynomial,
                    *(
                        (var, z3.RealVal(str(value)))
                        for var, value in zip(z3.Reals(names), values)
                    ),
                )
            )
            assert z3.is_rational_value(result)
            assert R(
                int(result.numerator_as_long()), int(result.denominator_as_long())
            ) == reference(y)
    print("Reduced query agrees with nine exact completion-polynomial evaluations.")


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("output", type=Path)
    parser.add_argument("--audit", action="store_true")
    args = parser.parse_args()
    solver, polynomial = query()
    if args.audit:
        verify_samples(polynomial)
    args.output.write_text(solver.to_smt2())


if __name__ == "__main__":
    main()
