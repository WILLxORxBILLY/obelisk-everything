"""Critical witness on specified rational levels and port masses, for every phase.

Example (the levels are in units of sqrt(2)):
    python certify_witness_coherences.py --levels=-1,-1/5,2/7,1 \
        --negative=19/50,7/50,6/25,6/25 --positive=29/50,3/25,9/50,3/25

The numerical SDP proposes a certificate. Only the exact rational check can
report a proved upper bound. Arbitrary finite eigenspace multiplicities are allowed.
"""
import argparse
from fractions import Fraction
from math import sqrt

import numpy as np
from sympy import QQ, Rational, sqrt as exact_sqrt

FIELD = QQ.algebraic_field(exact_sqrt(-2))


def rat(value):
    return FIELD.convert(Rational(value.numerator, value.denominator))


def real_value(z):
    coefficients = z.to_list()
    if len(coefficients) > 1:
        raise ArithmeticError("Expected an exactly real entry.")
    return coefficients[-1] if coefficients else QQ.zero


def conjugate(z):
    coefficients = z.to_list()
    return 2*FIELD.convert(coefficients[-1])-z if coefficients else z


def adjoint(array):
    return np.vectorize(conjugate, otypes=[object])(array.T)


def data(levels, negative, positive, exact):
    if exact:
        x, m, d = [np.array(list(map(rat, values)), dtype=object) for values in (levels, negative, positive)]
        unit, root, one_third = FIELD.one, FIELD.unit, rat(Fraction(1, 3))
        star = adjoint
    else:
        x, m, d = [np.array(values, dtype=float) for values in (levels, negative, positive)]
        unit, root, one_third = 1, 1j*sqrt(2), 1/3
        star = lambda arr: arr.conj().T
    kernel = np.reciprocal((x[:, None]-x)*root+unit)
    c = (2+x*root)/(3-2*x*x+x*(2*root))
    linear = kernel*c
    b = linear@m
    first = d[:, None]*linear-np.diag(b)
    cross = star(linear)*b
    quadratic = star(first)@kernel@first + (star(linear)@(d[:, None]*linear)-cross-star(cross))*one_third
    constant = (star(b)@(m*b))*one_third
    return kernel, linear, m*b, quadratic, constant


def propose(levels, negative, positive):
    import cvxpy as cp

    k, l, t, quadratic, constant = data(levels, negative, positive, False)
    n = len(levels)
    basis = np.vstack((-np.ones((1, n-1)), np.eye(n-1)))
    y = cp.Variable(n, complex=True)
    e = cp.Variable(n, nonneg=True)
    cross = cp.diag(cp.conj(k@y))@l
    projected = basis.T@(cp.diag(e)-quadratic+cross+cross.H)@basis
    upper = (constant.real + 2*cp.real(y.H @ (k@t)) + cp.quad_form(y, (k+k.conj().T)/2)
             + np.array(negative, float)*np.array(positive, float) @ e)
    program = cp.Problem(cp.Minimize(upper), [projected >> 0])
    try:
        program.solve(solver="CLARABEL")
    except cp.error.SolverError:
        return None
    if y.value is None or e.value is None:
        return None
    denominator = 2**28
    def rounded(value):
        return Fraction(round(float(value)*denominator), denominator)
    return ([(rounded(v.real), rounded(v.imag/sqrt(2))) for v in y.value],
            [max(Fraction(), rounded(v)) for v in e.value])


def positive_definite(matrix):
    """Unpivoted Hermitian Schur complements over Q(i sqrt(2))."""
    if not np.array_equal(matrix, adjoint(matrix)):
        raise ArithmeticError("Non-Hermitian certificate matrix.")
    while len(matrix):
        pivot = matrix[0, 0]
        if real_value(pivot) <= 0:
            return False
        v = matrix[1:, 0]
        matrix = matrix[1:, 1:]-np.outer(v, matrix[0, 1:])/pivot
    return True


def validate_symbol(levels, negative, positive):
    n = len(levels)
    if not (n >= 2 and len(negative) == len(positive) == n):
        raise ValueError("Supply at least two levels and one mass per port at each level.")
    if len(set(levels)) != n or any(abs(x) > 1 for x in levels):
        raise ValueError("Use distinct normalized level locations in [-1,1].")
    if any(sum(m) != 1 or min(m) < 0 for m in (negative, positive)):
        raise ValueError("Each port mass vector must be nonnegative and sum to one.")


def verify(levels, negative, positive, y_pairs, multipliers):
    validate_symbol(levels, negative, positive)
    if len(y_pairs) != len(levels) or len(multipliers) != len(levels):
        raise ValueError("Supply one time coefficient and one multiplier per level.")
    if min(multipliers) < 0:
        return None
    k, l, t, quadratic, constant = data(levels, negative, positive, True)
    y = np.array([rat(a)+FIELD.unit*rat(b) for a, b in y_pairs], dtype=object)
    e = np.array([rat(a) for a in multipliers], dtype=object)
    cross = np.diag(adjoint(k@y))@l
    matrix = np.diag(e)-quadratic+cross+adjoint(cross)
    # The columns e_j-e_0 span the complex hyperplane sum z_j=0.
    block = matrix[1:, 1:]-matrix[:1, 1:]-matrix[1:, :1]+matrix[0, 0]
    if not positive_definite(block):
        return None
    inner = adjoint(y)@(k@t)
    upper = (constant+inner+conjugate(inner)+adjoint(y)@(k@y)
             +sum(rat(m*d)*v for m, d, v in zip(negative, positive, e)))
    value = real_value(upper)
    return Fraction(int(value.numerator), int(value.denominator))


def certify(levels, negative, positive):
    validate_symbol(levels, negative, positive)
    result = propose(levels, negative, positive)
    if result is None:
        return None
    y, e = result
    for shift in (Fraction(), *(Fraction(1, 2**k) for k in (26, 22, 18, 14, 10))):
        trials = [v+shift for v in e]
        upper = verify(levels, negative, positive, y, trials)
        if upper is not None and upper < 0:
            return upper, y, trials
    return None


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    def fractions(arg):
        return list(map(Fraction, arg.split(",")))
    for name in ("levels", "negative", "positive"):
        parser.add_argument("--"+name, required=True, type=fractions)
    args = parser.parse_args()
    result = certify(args.levels, args.negative, args.positive)
    if result is None:
        print("Inconclusive for this spacing and these masses.")
    else:
        upper, y, e = result
        print("Certified F <=", upper, "(approximately", float(upper), ")")
        print("Time coefficients (real, coefficient of i sqrt(2)):", [(str(a), str(b)) for a, b in y])
        print("Diagonal multipliers:", [str(v) for v in e])
