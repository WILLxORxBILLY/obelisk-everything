"""Exact certificate on the three levels -h, hs, h for every complex port.

Run with .venv/bin/python engine/coherent_bridge/verify_off_center_witness.py.
Leading minors test the Hermitian forms in the phase monomials.
"""

from collections import defaultdict
from math import comb

from flint import fmpz_mpoly_ctx

from verify_three_level_witness import add, reverse_axis, scale


RING = fmpz_mpoly_ctx.get(("k", "b", "s", "t", "z", "zbar", "e"))
K, B, S, T, Z, ZBAR, E = RING.gens()
ONE = 0*K + 1
ZERO = 0*K
H2 = T*(1+T)
R = 1+2*T
D_LEFT = 1+H2*(S+1)**2
D_RIGHT = 1+H2*(S-1)**2
CHART = fmpz_mpoly_ctx.get(("r", "j", "s"))


def quotient(poly, divisor):
    q, rem = divmod(poly, divisor)
    assert not rem
    return q


def multiply(left, right):
    a, b = left
    c, d = right
    return a*c-H2*b*d, a*d+b*c


def weighted_row_product(row, column):
    real = imag = ZERO
    for left, right, weight in zip(row, column, (ONE, ONE, ONE, E)):
        a, b = multiply(left, right)
        real += weight*a
        imag += weight*b
    return real, imag


def adjoint(entry):
    a, b = entry
    variables = (K, B, S, T, ZBAR, Z, E)
    return a.compose(*variables), -b.compose(*variables)


def coefficients(poly):
    groups = defaultdict(dict)
    for powers, value in poly.terms():
        groups[tuple(powers[-3:])][tuple(powers[:-3])+(0, 0, 0)] = value
    return {ij: RING.from_dict(terms) for ij, terms in groups.items()}


def phase_matrices(extra_level):
    v = [ONE, B, K, ZERO]
    first = [K, ZERO, -ONE, ONE]
    second = [-B, 1+K*K, -B*K, ZERO]
    u = [x+Z*y for x, y in zip(first, second)]
    u_star = [x+ZBAR*y for x, y in zip(first, second)]
    nv = 1+B*B+K*K
    nu = sum(x*y for x, y in zip(u[:3], u_star[:3])) + E
    levels = [-ONE, S, ONE, extra_level]
    denominator = R*R*D_LEFT*D_RIGHT
    matrix = []
    w = []
    for i, x in enumerate(levels):
        row = []
        for j, y in enumerate(levels):
            gap = x-y
            source = u[i]*u_star[j]*nv-v[i]*v[j]*nu
            factor = quotient(denominator, 1+H2*gap*gap)
            row.append(scale(source*factor, (ONE, -gap)))
        matrix.append(row)
        delta = 1+H2-H2*x*x
        factor = quotient(denominator, delta**2+4*H2*x*x)
        w.append(scale(v[i]*factor, multiply((1+T, x), (delta, -2*x))))

    phi = [weighted_row_product(row, w) for row in matrix]
    shift = quotient(denominator, R)*nv*nu
    shifted = [add(weighted_row_product(row, phi), scale(shift, p))
               for row, p in zip(matrix, phi)]
    real, imag = weighted_row_product([adjoint(p) for p in phi], shifted)
    factor = H2*R**6*D_LEFT**3*D_RIGHT**3
    real = coefficients(quotient(-real, factor))
    imag = coefficients(quotient(-imag, factor))
    # Row i is the power of zbar, column j the power of z.
    assert all(max(i, j)+e <= 3 for i, j, e in real.keys() | imag.keys())
    blocks = []
    for e in range(4):
        powers = range(3-e, -1, -1)
        block = [[(real.get((j, i, e), ZERO), imag.get((j, i, e), ZERO))
                  for j in powers] for i in powers]
        for i, row in enumerate(block):
            for j, (a, b) in enumerate(row):
                assert block[j][i] == (a, -b)
        blocks.append(block)
    return blocks


def determinant(matrix):
    if len(matrix) == 1:
        return matrix[0][0]
    real = imag = ZERO
    for j, entry in enumerate(matrix[0]):
        minor = [row[:j]+row[j+1:] for row in matrix[1:]]
        a, b = multiply(entry, determinant(minor))
        real += (-1)**j*a
        imag += (-1)**j*b
    return real, imag


def remove_positive_factors(poly):
    for factor in (1+K*K, 1+B*B+K*K, R, T, 1+T, D_LEFT, D_RIGHT, B, K):
        while True:
            q, rem = divmod(poly, factor)
            if rem:
                break
            poly = q
    return quotient(poly, poly.content())


def interval(poly, axis, lower, upper):
    """Substitute (lower+upper*x)/(1+x), clearing a positive denominator."""
    variables = list(CHART.gens())
    x = variables[axis]
    variables[axis] = upper+(lower-upper)*x
    shifted = poly.compose(*variables)
    variables[axis] = 1+x
    return reverse_axis(shifted, axis).compose(*variables)


def check_coefficient(terms):
    r, j, s = CHART.gens()
    degree = max(i+k for i, k, _ in terms)
    groups = defaultdict(dict)
    for powers, value in terms.items():
        groups[sum(powers[:2])][powers] = value

    # Set the unnormalized v proportional to
    # (r*(1+2j+2j^2), 2j*(1+j), 1+2j), then restrict s to [0,1].
    charts = 0
    poly = 0*r
    for total, group in groups.items():
        scale_v = (r*(1+2*j+2*j*j))**(degree-total)
        poly += scale_v*CHART.from_dict(group).compose(1+2*j, 2*j*(1+j), s)
    poly = interval(poly, 2, 0, 1)
    for side in (interval(poly, 0, 1, 0), poly.compose(1+r, j, s)):
        if all(c > 0 for c in side.coeffs()):
            charts += 1
            continue
        scaled = side.compose(r*j*j, j, s)
        for lower, upper in ((0, 1), (1, 2), (2, 4), (4, 8), (8, None)):
            part = (interval(scaled, 0, lower, upper) if upper is not None
                    else scaled.compose(lower+r, j, s))
            assert part and all(c > 0 for c in part.coeffs())
            charts += 1
    return charts


def certify_matrix(matrix):
    chart_count = 0
    for size in range(1, len(matrix)+1):
        real, imag = determinant([row[:size] for row in matrix[:size]])
        assert not imag and real
        poly = remove_positive_factors(real)
        degree_t = poly.degrees()[3]
        # Substitute t=1/(1+d) and check one coefficient in d at a time.
        coefficients_d = [defaultdict(int) for _ in range(degree_t+1)]
        for powers, coefficient in poly.terms():
            indices = tuple(powers[:3])
            exponent = degree_t-powers[3]
            for power in range(exponent+1):
                coefficients_d[power][indices] += int(coefficient)*comb(exponent, power)
        count = 0
        for group in coefficients_d:
            terms = {key: value for key, value in group.items() if value}
            assert terms
            count += check_coefficient(terms)
        chart_count += count
    return chart_count


def certify():
    # The block at E=0 is independent of the fourth axis.
    common = None
    for name, level in (("left", -ONE), ("interior", S), ("right", ONE)):
        blocks = phase_matrices(level)
        if common is None:
            common = blocks[0]
            print(f"Common phase matrix: {certify_matrix(common)} positive charts", flush=True)
        else:
            assert blocks[0] == common
        for exponent, block in enumerate(blocks[1:], start=1):
            charts = certify_matrix(block)
            print(f"{name}, exterior mass power {exponent}: {charts} positive charts", flush=True)


if __name__ == "__main__":
    certify()
