"""Exact pullback certificate for a negative port on the endpoints and one interior level.

Run with .venv/bin/python engine/coherent_bridge/verify_fourth_level_pullback.py.
The proof uses the off-center theorem for the constant term in exterior mass.
"""

from collections import Counter
from itertools import pairwise, product
from math import comb, lcm

import numpy as np
from flint import fmpz_mpoly_ctx

from verify_four_level_spacing import positive
from verify_four_level_witness import multiply


# A path starts and ends at an axis of v. There are 36 quadratic paths
# (the shift a X²) and 144 cubic paths (X³).
PATHS = [
    (start, *middle, end)
    for length in (2, 3)
    for start, end in product(range(3), repeat=2)
    for middle in product(range(4), repeat=length - 1)
]


def port_polynomials(pivot):
    ring = fmpz_mpoly_ctx.get(("b", "k", "z", "zbar", "E"))
    b, k, z, zbar, exterior = ring.gens()
    one = 1 + 0*b
    order = [pivot] + [i for i in range(3) if i != pivot]
    v = [0*b] * 4
    u = [one] * 4
    for i, vi, ui in zip(order, (one, b, k), (-b*z-k, z, one), strict=True):
        v[i], u[i] = vi, ui
    u_star = [p.compose(b, k, zbar, z, exterior) for p in u]
    nv = 1 + b*b + k*k
    nu = sum(u[i]*u_star[i] for i in range(3)) + exterior
    source = [[nv*u[i]*u_star[j] - nu*v[i]*v[j] for j in range(4)] for i in range(4)]

    polys = []
    for path in PATHS:
        value = -v[path[0]] * v[path[-1]] * exterior**path.count(3)
        if len(path) == 3:
            value *= nu*nv
        for i, j in pairwise(path):
            value *= source[i][j]
        assert value.degrees()[-1] <= 3
        polys.append(value)
    return polys


def mass_matrices(polys, power):
    """Scaled tensor Bernstein coefficients of the path weights on the mass square."""
    size = 4-power
    entries = [
        [(b, k, row, col, int(c)) for (b, k, col, row, e), c in poly.terms() if e == power]
        for poly in polys
    ]
    degrees = tuple(max(term[axis] for path in entries for term in path) for axis in (0, 1))
    result = np.zeros((len(PATHS), degrees[0]+1, degrees[1]+1, size, size), dtype=object)
    for i, path in enumerate(entries):
        for b, k, row, col, value in path:
            assert row < size and col < size
            result[i, b, k, row, col] = value

    for axis, degree in enumerate(degrees, 1):
        scale = lcm(*(comb(degree, j) for j in range(degree+1)))
        transform = np.array([
            [scale*comb(i, j)//comb(degree, j) if j <= i else 0 for j in range(degree+1)]
            for i in range(degree+1)
        ], dtype=object)
        data = np.moveaxis(result, axis, 0)
        result = np.moveaxis((transform @ data.reshape(degree+1, -1)).reshape(data.shape), 0, axis)

    # A positive integer per mass index is common to every path and phase entry.
    assert np.max(np.abs(result)) < 2**48
    result = result.astype(np.int64)
    content = np.gcd.reduce(abs(result), axis=(0, 3, 4), keepdims=True)
    assert (content > 0).all()
    return result // content


def spectral_polynomials(side):
    """Clear one common positive denominator for the 180 ordered spectral paths."""
    ring = fmpz_mpoly_ctx.get(("d", "j", "l"))
    d, j, ell = ring.gens()
    one, zero = 1+0*d, 0*d
    pn, pd = 3+4*d, 4+4*d
    levels = [(-one, one), (j, 1+j), (one, one), (side*ell, 1+ell)]
    return cleared_spectral_paths(PATHS, levels, (0, 2), pn, pd)


def cleared_spectral_paths(paths, levels, endpoints, pn, pd):
    """Kernel and overlap products with one positive denominator for all paths."""
    left, right = endpoints
    one, zero = 1+0*pn, 0*pn
    U, V = 2*pd**2-pn**2, 2*pd**2+pn**2
    factors = {"V": (V, zero)}

    def kernel(i, j):
        if i == j:
            return (one, zero), Counter()
        x, xd = levels[i]
        y, yd = levels[j]
        real = U*xd*yd
        factors[i, j] = (real, pn*pd*(x*yd-y*xd))
        return (real, zero), Counter([(i, j)])

    def overlap(i, conjugate):
        sign = -1 if conjugate else 1
        if i in endpoints:
            orientation = 1 if i == left else -1
            return (2*pd**2, sign*orientation*pn*pd), Counter(["V"])
        # c(x)=(d_h+i x) K(x,-h) K(x,h), d_h=(1+1/a)/2.
        edges = [(left, i), (right, i)] if conjugate else [(i, left), (i, right)]
        for edge in edges:
            kernel(*edge)
        x, xd = levels[i]
        return (2*pd**2*xd*U*xd, sign*pn*pd*x*U*xd), Counter(edges)

    terms = []
    common = Counter()
    for path in paths:
        pieces = [overlap(path[0], True), overlap(path[-1], False)]
        pieces.extend(kernel(i, j) for i, j in pairwise(path))
        if len(path) == 3:
            pieces.append(((U, zero), Counter(["V"])))
        numerator, denominator = (one, zero), Counter()
        for value, factors_used in pieces:
            numerator = multiply(numerator, value)
            denominator.update(factors_used)
        common |= denominator
        terms.append((numerator, denominator))

    # Reversed edges have conjugate factors with strictly positive real parts.
    assert all(common[i, j] == common[j, i] for i, j in product(range(4), repeat=2))
    result = []
    for numerator, denominator in terms:
        for key, exponent in (common-denominator).items():
            for _ in range(exponent):
                numerator = multiply(numerator, factors[key])
        result.append(numerator)
    return result


def spectral_coefficients(polys):
    """Integer lower endpoints in one binary scale per spectral monomial."""
    shape = tuple(1+max(p.degrees()[i] for pair in polys for p in pair) for i in range(3))
    shifts = np.zeros(shape, dtype=np.int32)
    for pair in polys:
        for poly in pair:
            for idx, value in poly.terms():
                shift = abs(int(value)).bit_length()-25
                if shift > shifts[idx]:
                    shifts[idx] = shift
    values = np.zeros((*shape, 2, len(PATHS)), dtype=np.int64)
    for path, pair in enumerate(polys):
        for part, poly in enumerate(pair):
            for idx, value in poly.terms():
                values[(*idx, part, path)] = int(value) >> int(shifts[idx])
    # Dividing the exact coefficient by 2^shift gives the stored integer plus
    # an error in [0,1), including for negative entries (arithmetic shift).
    return values.reshape(-1, 2, len(PATHS))


def check_block(spectral, weights):
    size = weights.shape[-1]
    # Dot products are signed int64. The same absolute sum bounds their
    # truncation error entrywise because the mass weights are exact.
    errors = abs(weights).sum(axis=0).max(axis=(-1, -2)).ravel()
    assert int(errors.max()) * int(abs(spectral).max()) < 2**62
    rows = np.ascontiguousarray(weights.reshape(len(PATHS), -1).T)
    for start in range(0, len(spectral), 128):
        part = spectral[start:start+128]
        raw = (part @ rows.T).reshape(len(part), 2, -1, size, size)
        matrices = raw.swapaxes(1, 2).copy()
        # Each exact coefficient is Hermitian by path reversal and conjugation.
        # Check the enclosures before using the upper triangle and real diagonal.
        re, im = matrices[:, :, 0], matrices[:, :, 1]
        tolerance = 2*errors[None, :, None, None]
        assert (abs(re-re.swapaxes(-1, -2)) <= tolerance).all()
        assert (abs(im+im.swapaxes(-1, -2)) <= tolerance).all()
        diag = np.arange(size)
        im[:, :, diag, diag] = 0
        assert positive(matrices, np.tile(errors, len(part)))
    return len(spectral)*len(errors)


def certify():
    if not __debug__:
        raise RuntimeError("Run the certificate without -O.")
    masses = []
    for pivot in range(3):
        polys = port_polynomials(pivot)
        masses.append([mass_matrices(polys, power) for power in (1, 2, 3)])
    total = 0
    for side in (-1, 1):
        spectral = spectral_coefficients(spectral_polynomials(side))
        for pivot, blocks in enumerate(masses):
            counts = [check_block(spectral, block) for block in blocks]
            total += sum(counts)
            print(f"Fourth level sign {side:+d}, pivot {pivot}: {counts}", flush=True)
    print(f"Verified {total:,} positive definite coefficient matrices.")


if __name__ == "__main__":
    certify()
