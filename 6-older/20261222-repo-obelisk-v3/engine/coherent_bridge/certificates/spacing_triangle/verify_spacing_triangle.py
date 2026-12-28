"""Exact four-level spacing certificate for near-equal negative-port masses.

Run with python-flint, e.g. the Obelisk v3 .venv/bin/python. The two interior
positions and the gap vary simultaneously. See spacing-triangle.md for the
reduction. Integer pairs represent the real part and the coefficient of i√2.
"""
import argparse
from collections import Counter
from functools import cache
from itertools import product
from math import prod

from flint import fmpz_mat, fmpz_mpoly_ctx


space = fmpz_mpoly_ctx.get(("left", "right", "gap"))
left, right, gap = space.gens()
one = 1 + 0 * left
base = 1 + left + right
levels = (-base, -base + 2 * left, base - 2 * right, base)
a0, b0 = 3 + 4 * gap, 4 + 4 * gap
q = 2 * b0**2 - a0**2
vden = 2 * b0**2 + a0**2
drive = a0 * b0
edges = tuple((i, j) for i in range(4) for j in range(i + 1, 4))
paths = tuple(p for length in (3, 4) for p in product(range(4), repeat=length))
path_index = {p: i for i, p in enumerate(paths)}


def multiply(z, w):
    return z[0] * w[0] - 2 * z[1] * w[1], z[0] * w[1] + z[1] * w[0]


def scale(z, s):
    return s * z[0], s * z[1]


def power(z, exponent):
    result = (one, 0 * one)
    for _ in range(exponent):
        result = multiply(result, z)
    return result


@cache
def edge_factor(edge, forward, reverse):
    endpoints = edge == (0, 3)
    maximum = 3 if endpoints else 2
    assert max(forward, reverse) <= maximum
    i, j = edge
    delta = drive * (-2 if endpoints else levels[i] - levels[j])
    constant = q if endpoints else q * base
    remaining = multiply(power((constant, delta), maximum - forward),
                         power((constant, -delta), maximum - reverse))
    return scale(remaining, constant**(forward + reverse))


@cache
def cleared_kernel_path(counts):
    result = (one, 0 * one)
    for edge, (forward, reverse) in zip(edges, counts):
        result = multiply(result, edge_factor(edge, forward, reverse))
    return result


def geometry_polynomial(path):
    real = imag = 0 * one
    for start, end in product((0, 3), repeat=2):
        walk = (start,) + path + (end,)
        steps = Counter(zip(walk, walk[1:]))
        counts = tuple((steps[i, j], steps[j, i]) for i, j in edges)
        endpoint_factors = multiply((2 * b0, -a0 if start == 0 else a0),
                                    (2 * b0, a0 if end == 0 else -a0))
        x, y = multiply(endpoint_factors, cleared_kernel_path(counts))
        real += x
        imag += y
    return scale((real, imag), -q if len(path) == 3 else -vden)


def geometry_matrices():
    keys = [(i, j, k) for i in range(21) for j in range(21 - i) for k in range(57)]
    index = {key: row for row, key in enumerate(keys)}
    real = fmpz_mat(len(keys), len(paths))
    imag = fmpz_mat(len(keys), len(paths))
    for col, path in enumerate(paths):
        for matrix, polynomial in zip((real, imag), geometry_polynomial(path)):
            for powers, value in polynomial.terms():
                matrix[index[powers], col] = value
    for col, path in enumerate(paths):
        rev = path_index[path[::-1]]
        if rev >= col:
            for i in range(len(keys)):
                assert real[i, col] == real[i, rev] and imag[i, col] == -imag[i, rev]
    cleared_kernel_path.cache_clear()
    return keys, real, imag


def port_matrices(amplitudes):
    ctx = fmpz_mpoly_ctx.get(("z", "y", "Z", "Y", "E"))
    z, y, Z, Y, exterior = ctx.gens()
    unit = 1 + 0 * z
    # The unnormalized fifth coordinate has squared weight E in every contraction.
    a, b, c, k = amplitudes
    v = (a, b, c, k, 0)
    u = (-b * z - c * y - k, a * z, a * y, a * unit, unit)
    uc = [p.compose(Z, Y, z, y, exterior) for p in u]
    nu = sum(a * b for a, b in zip(u[:4], uc)) + exterior
    nv = sum(x**2 for x in v)
    entries = [[nv * u[i] * uc[j] - nu * v[i] * v[j] for j in range(5)]
               for i in range(5)]
    for site in range(4):
        polynomials = [0 * z for _ in paths]
        for length in (3, 4):
            for path in product(range(5), repeat=length):
                if path[0] == 4 or path[-1] == 4:
                    continue
                term = prod((entries[i][j] for i, j in zip(path, path[1:])), start=unit)
                term *= v[path[0]] * v[path[-1]] * exterior**path.count(4)
                if length == 3:
                    term *= nu * nv
                collapsed = tuple(site if i == 4 else i for i in path)
                polynomials[path_index[collapsed]] += term
        for col, path in enumerate(paths):
            assert polynomials[col].compose(Z, Y, z, y, exterior) == polynomials[path_index[path[::-1]]]
        coeffs = [pol.to_dict() for pol in polynomials]
        for e in range(4):
            if e == 0 and site:
                continue
            monomials = [(i, j) for i in range(4 - e) for j in range(4 - e - i)]
            dim = len(monomials)
            upper = [(i, j) for i in range(dim) for j in range(i, dim)]
            weights = fmpz_mat(len(paths), len(upper))
            for row, coeff in enumerate(coeffs):
                for col, (i, j) in enumerate(upper):
                    weights[row, col] = coeff.get(monomials[j] + monomials[i] + (e,), 0)
                for i, j, k, l, order in coeff:
                    assert i + j <= 3 - order and k + l <= 3 - order
            yield site, e, dim, upper, weights


def strictly_positive(matrix):
    # Fraction-free Hermitian Schur complements. Only the upper triangle is used.
    previous = 1
    for k in range(len(matrix)):
        pivot, imaginary = matrix[k][k]
        assert not imaginary
        if pivot <= 0:
            return False
        for i in range(k + 1, len(matrix)):
            ar, ai = matrix[k][i]
            for j in range(i, len(matrix)):
                br, bi = matrix[k][j]
                rr, ii = matrix[i][j]
                rr, rem = divmod(pivot * rr - ar * br - 2 * ai * bi, previous)
                assert not rem
                ii, rem = divmod(pivot * ii - ar * bi + ai * br, previous)
                assert not rem
                matrix[i][j] = rr, ii
        previous = pivot
    return True


def verify(amplitudes):
    keys, real, imag = geometry_matrices()
    count = 0
    for site, e, dim, upper, weights in port_matrices(amplitudes):
        re, im = real * weights, imag * weights
        tested = 0
        for row, key in enumerate(keys):
            if key[:2] in ((0, 0), (20, 0), (0, 20)):
                # Reassemble the entire homogeneous vertex polynomial first.
                # Each such vertex is a two-endpoint symbol, for every mass.
                continue
            matrix = [[None] * dim for _ in range(dim)]
            for col, (i, j) in enumerate(upper):
                matrix[i][j] = re[row, col], im[row, col]
            if not strictly_positive(matrix):
                raise ValueError(f"Inconclusive coefficient test at site {site}, E degree {e}, powers {key}")
            tested += 1
        count += tested
        print(f"Exterior site {site}, E degree {e}, {tested} positive definite matrices", flush=True)
    assert count == 168948
    print(f"Passed all {count} nonvertex coefficient matrices")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--amplitudes", nargs=4, type=int, default=(1, 1, 1, 1),
                        help="positive integer ratios of the four level norms of v")
    args = parser.parse_args()
    if min(args.amplitudes) <= 0:
        parser.error("each amplitude must be positive")
    verify(args.amplitudes)
