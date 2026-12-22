"""Exact prescribed-witness certificate for four equispaced levels through h=sqrt(2).

The proof and chart definitions are in theory/acquisition/four-level-witness.md.
Complex coefficients are pairs (x, y) representing x + i sqrt(2) y.
"""
from itertools import combinations_with_replacement
from math import comb, gcd, lcm
from functools import reduce

import numpy as np
from flint import fmpz_mpoly_ctx


def multiply(left, right):
    a, b = left
    c, d = right
    return a*c - 2*b*d, a*d + b*c


def scale(factor, pair):
    return factor * pair[0], factor * pair[1]


def dot(left, right):
    real, imag = 0, 0
    for x, y in zip(left, right, strict=True):
        a, b = multiply(x, y)
        real += a
        imag += b
    return real, imag


MASS_RING = fmpz_mpoly_ctx.get(("b", "c", "d"))
FULL_RING = fmpz_mpoly_ctx.get(("s", "b", "c", "d", "x", "y", "z", "X", "Y", "Z", "E"))


def spectral_factors(s, levels):
    """Denominator-cleared kernel and overlap entries on the four grid points."""
    left, right = 2-s*s, 2+s*s
    near, far = 9*left**2 + 8*s*s, 9*left**2 + 32*s*s
    den = right**2 * near * far
    kernel = {0: (den, 0*s)}
    for gap in (-6, -4, -2, 2, 4, 6):
        if abs(gap) == 6:
            kernel[gap] = scale(left*near*far, (left, -(gap//3)*s))
        else:
            complement = near if abs(gap) == 4 else far
            kernel[gap] = scale(3*left*right**2*complement, (3*left, -gap*s))
    overlap = []
    for m in levels:
        if abs(m) == 3:
            overlap.append(scale(near*far, (2, -(m//3)*s)))
        else:
            rationalized = multiply((6, s*m), (9*left**2 + 2*s*s*(9-m*m), -6*left*s*m))
            overlap.append(scale(3*left*right, rationalized))
    return kernel, overlap, left*right*near*far, (s, left, right, near, far)


def sign_polynomial(endpoint_pivot, extra_level):
    s, b, c, d, *rest = FULL_RING.gens()
    phase, conjugate, exterior = rest[:3], rest[3:6], rest[6]
    one = 1 + 0*b
    zero = 0*b
    k = 1 - d if endpoint_pivot else d
    v = [one, b, c, k, zero]

    def positive_port(z):
        return [-b*z[1] - c*z[2] - k*z[0], z[1], z[2], z[0], one]

    u, u_star = positive_port(phase), positive_port(conjugate)
    weights = [1, 1, 1, 1, exterior]
    nv = sum(x*x for x in v)
    nu = sum(x*y*g for x, y, g in zip(u, u_star, weights))
    levels = list((-3, -1, 1, 3) if endpoint_pivot else (-1, -3, 1, 3))
    levels.append(levels[extra_level])
    kernel, overlap, shift_factor, positive_factors = spectral_factors(s, levels)
    matrix = [[scale(weights[j]*(nv*u[i]*u_star[j]-nu*v[i]*v[j]), kernel[levels[i]-levels[j]])
               for j in range(5)] for i in range(5)]
    w = [scale(x, y) for x, y in zip(v, overlap)]
    y = [dot(row, w) for row in matrix]
    shift = shift_factor*nu*nv
    shifted_y = [tuple(a + shift*b for a, b in zip(dot(row, y), yi))
                 for row, yi in zip(matrix, y)]
    swap = [s, b, c, d, *conjugate, *phase, exterior]
    y_star = [scale(g, (re.compose(*swap), -im.compose(*swap))) for (re, im), g in zip(y, weights)]

    parts = tuple(-part for part in dot(y_star, shifted_y))
    for factor in positive_factors:
        while True:
            divisions = [divmod(part, factor) for part in parts]
            if any(remainder for _, remainder in divisions):
                break
            parts = tuple(value for value, _ in divisions)
    content = gcd(*(int(part.content()) for part in parts))
    return tuple(part // content for part in parts)


def diameter_coefficients(polynomial):
    """Expand (4+4t)^degree P((3+4t)/(4+4t)), treating s as outer variable."""
    degree = max(int(part.degrees()[0]) for part in polynomial)
    transform = np.zeros((degree+1, degree+1), dtype=object)
    for power in range(degree+1):
        for k in range(power+1):
            for j in range(degree-power+1):
                transform[power, k+j] += (comb(power, k)*3**(power-k)*4**k
                                         * comb(degree-power, j)*4**(degree-power))
    coefficients = {}
    for side, part in enumerate(polynomial):
        for powers, coefficient in part.terms():
            powers = tuple(map(int, powers))
            s_power, masses = powers[0], powers[1:4]
            col, row, power = powers[4:7], powers[7:10], powers[10]
            assert 0 <= power <= 3 and sum(col) == sum(row) == 3-power
            key = side, power, row, col, masses
            coefficients.setdefault(key, [0]*(degree+1))[s_power] = int(coefficient)
    layers = [{} for _ in range(degree+1)]
    for (*key, masses), values in coefficients.items():
        for layer, value in zip(layers, np.asarray(values, dtype=object) @ transform):
            if value:
                layer.setdefault(tuple(key), {})[masses] = value
    return layers


def phase_blocks(entries):
    blocks = []
    for power in range(4):
        indices = [tuple(choice.count(i) for i in range(3))
                   for choice in combinations_with_replacement(range(3), 3-power)]
        block = [[tuple(MASS_RING.from_dict(entries.get((s, power, i, j), {})) for s in (0, 1))
                  for j in indices] for i in indices]
        for i in range(len(block)):
            for j in range(i+1):
                re, im = block[j][i]
                assert block[i][j] == (re, -im)
        blocks.append(block)
    return blocks


def bernstein_coefficients(block, radial_axis):
    """Return coefficient matrices times a single positive integer.

    In a radial chart, divide row and column zero by the radial coordinate.
    The exponent map is injective; nonnegative exponents certify divisibility.
    """
    n = len(block)
    degrees = [0, 0, 0]
    entries = {}
    other_axes = [k for k in range(3) if k != radial_axis]
    for i in range(n):
        for j in range(i, n):
            for part, polynomial in enumerate(block[i][j]):
                coeffs = {}
                for ix, value in polynomial.terms():
                    if radial_axis is not None:
                        ix = (sum(ix) - (i == 0) - (j == 0), *(ix[k] for k in other_axes))
                        assert min(ix) >= 0
                    degrees = [max(d, k) for d, k in zip(degrees, ix)]
                    coeffs[ix] = int(value)
                entries[i, j, part] = coeffs
    shape = tuple(d+1 for d in degrees)
    common = 1
    for d in degrees:
        common *= lcm(*(comb(d, k) for k in range(d+1)))

    result = np.zeros((*shape, n, n, 2), dtype=object)
    for (i, j, part), coeffs in entries.items():
        if not coeffs:
            continue
        array = np.zeros(shape, dtype=object)
        for ix, value in coeffs.items():
            denominator = comb(degrees[0], ix[0])*comb(degrees[1], ix[1])*comb(degrees[2], ix[2])
            array[ix] = value * (common // denominator)
        for axis, degree in enumerate(degrees):
            source = np.moveaxis(array, axis, 0)
            target = source.copy()
            for k in range(degree+1):
                target[k] = sum(comb(k, t)*source[t] for t in range(k+1))
            array = np.moveaxis(target, 0, axis)
        result[..., i, j, part] = array
        result[..., j, i, part] = -array if part else array
    return result


def bisect_radially(coefficients):
    """Integer de Casteljau at 1/2, clearing a common denominator 2^degree."""
    degree = len(coefficients)-1
    left, right = coefficients.copy(), coefficients.copy()
    current = coefficients
    for k in range(degree+1):
        left[k] = current[0] * 2**(degree-k)
        right[degree-k] = current[-1] * 2**(degree-k)
        current = current[1:] + current[:-1]
    return left, right


def exact_quotient(numerator, denominator):
    quotient, remainder = divmod(numerator, denominator)
    assert remainder == 0
    return quotient


def positive_definite(matrix):
    """Bareiss elimination; each pivot is the next leading principal minor."""
    content = reduce(gcd, matrix.flat)
    if content == 0:
        return False
    real = (matrix[:, :, 0] // content).tolist()
    imag = (matrix[:, :, 1] // content).tolist()
    previous = 1
    for k in range(len(real)):
        pivot = real[k][k]
        assert imag[k][k] == 0
        if pivot <= 0:
            return False
        for i in range(k+1, len(real)):
            left = real[k][i], -imag[k][i]
            for j in range(i, len(real)):
                re, im = multiply(left, (real[k][j], imag[k][j]))
                real[i][j] = exact_quotient(real[i][j]*pivot - re, previous)
                imag[i][j] = exact_quotient(imag[i][j]*pivot - im, previous)
        previous = pivot
    return True


def verify():
    if not __debug__:
        raise RuntimeError("This certificate uses assertions. Run Python without -O.")
    total = 0
    for endpoint_pivot in (True, False):
        common = []
        for placement in range(4):
            layers = diameter_coefficients(sign_polynomial(endpoint_pivot, placement))
            # An exterior placement only affects positive powers of its mass.
            # Positive factors cancelled above agree for all placements.
            if placement:
                assert len(common) == len(layers)
            for number, entries in enumerate(layers):
                blocks = phase_blocks(entries)
                if placement == 0:
                    common.append(blocks[0])
                else:
                    assert blocks[0] == common[number]
                for power in range(0 if placement == 0 else 1, 4):
                    block = blocks[power]
                    axes = range(3) if endpoint_pivot and power == 0 else [None]
                    for axis in axes:
                        coefficients = bernstein_coefficients(block, axis)
                        boxes = bisect_radially(coefficients) if axis in (0, 1) else [coefficients]
                        for box in boxes:
                            for matrix in box.reshape(-1, len(block), len(block), 2):
                                assert positive_definite(matrix), (endpoint_pivot, placement,
                                                                  number, power, axis)
                                total += 1
            print(f"Checked endpoint_pivot={endpoint_pivot}, exterior axis {placement}.", flush=True)
    print(f"Verified {total:,} positive definite Bernstein coefficient matrices.")


if __name__ == "__main__":
    verify()
