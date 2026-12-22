"""Exact scalar and matrix-polynomial checks for the critical witness remainder.

Run as a script with SymPy and python-flint. The uniform estimates and compression proof are in
theory/acquisition/critical-witness-remainder.md.
"""
from math import comb

import sympy as sp


def positive_on_interval(polynomial, variable, endpoints):
    """Strict Bernstein signs on each of the specified rational subintervals."""
    t = sp.Dummy("t")
    for lo, hi in zip(endpoints[:-1], endpoints[1:]):
        local = sp.Poly(polynomial.subs(variable, lo + (hi-lo)*t), t)
        n = local.degree()
        for i in range(n+1):
            value = sum(local.nth(j)*sp.Rational(comb(i, j), comb(n, j)) for j in range(i+1))
            assert value > 0, (lo, hi, i, value)


def overlap(x):
    return (2+sp.I*x)/(3-x*x+2*sp.I*x)


def check_large_deficit():
    x, z = sp.symbols("x z", real=True)
    y = sp.Rational(1, 4)
    a, b, slope = sp.Rational(3, 4), sp.Rational(1, 6), sp.Rational(4, 3)

    def inner(left, right):
        return sp.conjugate(overlap(left))*overlap(right)/(1+sp.I*(left-right))

    def mean_inner(right):
        return sp.factor(sp.re((inner(y, right)+inner(-y, right))/2))

    norm = a*a*mean_inner(y) + 2*a*b*abs(overlap(y))**2 + b*b
    value = (2*a*mean_inner(x)+(2*b-sp.Rational(3, 4)+slope)*abs(overlap(x))**2
             - norm - slope/2)
    top, bottom = sp.factor(value).as_numer_denom()
    top = sp.expand(top).subs(x**2, z)
    assert not top.has(x)
    assert sp.factor(bottom-(185995044*((16*x*x+17)**2-64*x*x)*((x*x-1)**2+8))) == 0
    positive_on_interval(top, z, [0, y, 2*y, 2])
    print("Certified the time-vector bound for squared overlap at most 1/2.")


def check_nine_poles():
    z = sp.symbols("z", real=True)  # x^2/2
    q = sp.Rational
    trace = 2*(3+2*z)/((2*z-1)**2+8) - q(2, 9)
    ratio = q(81, 8)*(2-2*z)*trace/(1+2*z)
    for node in (q(1, 6), q(1, 2), q(5, 6)):
        diff = 4*(z-node**2)**2
        ratio *= diff/(1+4*(z+node**2)+diff)
    # All denominator factors above are positive on [0,1].
    numerator, denominator = sp.cancel(q(1, 600)-ratio).as_numer_denom()
    assert denominator.subs(z, 0) > 0
    positive_on_interval(numerator, z, [q(j, 4) for j in range(5)])
    print("Certified the nine-pole error factor 1/600.")


def tangent_coefficient(base, tangent, t, z):
    """Coefficient at order epsilon^2 in w^*(X^3+X^2/3)w.

    A path on k edges has k+1 effects. Insert the tangent at exactly two
    vertices and the endpoint reference at all others.
    """
    from itertools import combinations, product

    h = sp.sqrt(2)
    levels = [-h, 0, h]
    kernel = sp.Matrix(3, 3, lambda i, j: sp.simplify(1/(1+sp.I*(levels[i]-levels[j]))))
    c = [sp.simplify(overlap(x)) for x in levels]
    swap = sp.Matrix([[0, -1], [-1, 0]])
    ones = sp.Matrix([1, 1])
    output = 0
    for degree, prefactor in [(2, sp.Rational(1, 6)), (3, sp.Rational(1, 2))]:
        for sites in combinations(range(degree+1), 2):
            effects = [tangent if j in sites else base for j in range(degree+1)]
            for path in product(range(3), repeat=degree+1):
                blocks = [effects[j][level].T for j, level in enumerate(path)]
                if any(block.is_zero_matrix for block in blocks):
                    continue
                port = ones.T*blocks[0]
                scalar = prefactor*sp.conjugate(c[path[0]])*c[path[-1]]
                for j in range(degree):
                    port = port*swap*blocks[j+1]
                    scalar *= kernel[path[j], path[j+1]]
                output += scalar*(port*ones)[0]
    return sp.Poly(sp.expand_complex(output).expand(), t, z)


def check_tangent():
    t, z = sp.symbols("t z", real=True)
    phase = (1+2*sp.I*sp.sqrt(2))/3

    def hermitian(a, b, k):
        return sp.Matrix([[a, k], [sp.conjugate(k), b]])

    base = [sp.diag(1, 0), sp.zeros(2), sp.diag(0, 1)]
    tangent = [hermitian(-t, 0, z-t*phase/2), hermitian(t, t, t*phase),
               hermitian(0, -t, -z-t*phase/2)]
    assert sum(tangent, sp.zeros(2)).is_zero_matrix
    assert tangent_coefficient(base, tangent, t, z).as_expr() == -20*t*t/243
    print("Certified tangent coefficients for t^2, tz, z^2: -20/243, 0, 0.")


def check_three_level_margin():
    """Strengthen the off-center form by the squared overlap deficit / 64."""
    import verify_off_center_witness as off

    k, b, position, _, phase, conjugate, exterior = off.RING.gens()
    fixed = [k, b, position, off.ONE, phase, conjugate, exterior]
    nv = 1 + b*b + k*k
    left, right = [k, 0, -1], [-b, 1+k*k, -b*k]
    nu = sum((x+phase*y)*(x+conjugate*y) for x, y in zip(left, right)) + exterior
    displacement = 2*(1-position*position)
    cost = off.coefficients(9*nu**3*nv**2*b**4*displacement**2*(2*displacement-1)**2)
    factors = [1+k*k, nv, 1+2*(position+1)**2, 1+2*(position-1)**2, b, k]
    count = 0
    common = None
    for location in (-off.ONE, position, off.ONE):
        blocks = off.phase_matrices(location)
        first_power = 0 if common is None else 1
        if common is None:
            common = blocks[0]
        else:
            assert blocks[0] == common
        for power in range(first_power, 4):
            powers = range(3-power, -1, -1)
            matrix = [[(128*re.compose(*fixed)-cost.get((j, i, power), off.ZERO),
                        128*im.compose(*fixed))
                       for j, (re, im) in zip(powers, row)]
                      for i, row in zip(powers, blocks[power])]
            for size in range(1, len(matrix)+1):
                minor, imag = off.determinant([row[:size] for row in matrix[:size]])
                minor = minor.compose(*fixed)
                assert minor and not imag.compose(*fixed)
                for factor in factors:
                    while True:
                        quotient, remainder = divmod(minor, factor)
                        if remainder:
                            break
                        minor = quotient
                minor = minor // minor.content()
                count += off.check_coefficient({tuple(exp[:3]): int(coef)
                                                for exp, coef in minor.terms()})
    print(f"Certified the squared-deficit / 64 margin on {count} off-center polynomial charts.")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run without -O; the certificate uses assertions.")
    check_tangent()
    check_large_deficit()
    check_nine_poles()
    check_three_level_margin()
