"""Certify the pullback for v proportional to (1,1,tau,1), 0 <= tau <= 1.

Run with .venv/bin/python engine/coherent_bridge/verify_four_level_amplitude_segment.py.
Integer pairs represent real parts and coefficients of i sqrt(2).
"""

from functools import reduce
from math import comb, gcd

import numpy as np
from flint import fmpq, fmpq_mat, fmpz_mat

from certificates.spacing_triangle import verify_spacing_triangle as spacing
from verify_four_level_spacing import positive


TAU_DEGREE = 14
SPACING_DEGREE = 20
GAP_DEGREE = 56


def amplitude_blocks():
    """Interpolate path weights exactly and return their Bernstein coefficients."""
    d = TAU_DEGREE
    vandermonde = fmpq_mat([[fmpq(i, d)**j for j in range(d+1)] for i in range(d+1)])
    bernstein = fmpq_mat([[fmpq(comb(i, j), comb(d, j)) if j <= i else 0
                           for j in range(d+1)] for i in range(d+1)])
    transform, denominator = (bernstein * vandermonde.inv()).numer_denom()
    assert denominator > 0
    # Common port scaling keeps all evaluations in the same polynomial chart.
    samples = [spacing.port_matrices((d, d, i, d)) for i in range(d+1)]
    for block in zip(*samples, strict=True):
        site, power, size, upper, first = block[0]
        assert all(entry[:4] == block[0][:4] for entry in block)
        matrices = []
        for k in range(d+1):
            weights = sum((transform[k, j]*entry[-1] for j, entry in enumerate(block)
                           if transform[k, j]), 0*first)
            content = reduce(gcd, weights.entries())
            assert content > 0
            values = [int(x // content) for x in weights.entries()]
            assert max(map(abs, values))*len(spacing.paths) < 2**60
            matrices.append(np.array(values, dtype=np.int64).reshape(len(spacing.paths), -1))
        yield site, power, size, upper, matrices


def geometry(minimum, smaller_excess):
    """Homogenize in the three spacings, then chart by their smallest gap."""
    degree = SPACING_DEGREE
    keys = [(i, j, k) for i in range(degree) for j in range(degree-i)
            for k in range(GAP_DEGREE+1)]
    index = {key: i for i, key in enumerate(keys)}
    left, right = spacing.left, spacing.right
    if smaller_excess == 0:
        right += left
    elif smaller_excess == 1:
        left += right
    parts = [fmpz_mat(len(keys), len(spacing.paths)) for _ in range(2)]
    for col, path in enumerate(spacing.paths):
        for part, polynomial in zip(parts, spacing.geometry_polynomial(path), strict=True):
            terms = {}
            for (i, j, k), value in polynomial.terms():
                powers = [i, degree-i-j, j]
                assert min(powers) >= 0 and k <= GAP_DEGREE
                del powers[minimum]
                terms[(*powers, k)] = value
            # Set the smallest gap to 1 and the other gaps to 1+L and 1+N.
            shifted = spacing.space.from_dict(terms).compose(left+1, right+1, spacing.gap)
            for powers, value in shifted.terms():
                if powers[0]+powers[1] < degree:
                    part[index[powers], col] = value

    # All real and imaginary path coefficients in a row share one positive scale.
    rows = np.empty((len(keys), 2, len(spacing.paths)), dtype=np.int64)
    for i in range(len(keys)):
        values = [int(part[i, j]) for part in parts for j in range(len(spacing.paths))]
        shift = max(0, max(abs(x).bit_length() for x in values)-27)
        rows[i] = np.array([x >> shift for x in values]).reshape(2, -1)
    return rows


def certify_block(rows, size, upper, weights):
    error = int(abs(weights).sum(axis=0).max())
    assert int(abs(rows).max())*error < 2**62
    columns = np.ascontiguousarray(weights.T)
    for start in range(0, len(rows), 256):
        values = rows[start:start+256] @ columns.T
        data = np.zeros((len(values), 2, size, size), dtype=np.int64)
        for j, (r, c) in enumerate(upper):
            data[:, :, r, c] = values[:, :, j]
        # Path reversal proves the exact diagonal is real. Every truncated
        # spectral component differs by less than one from its scaled value.
        diag = np.arange(size)
        assert abs(data[:, 1, diag, diag]).max() <= error
        data[:, 1, diag, diag] = 0
        if not positive(data, error):
            raise ArithmeticError(f"Inconclusive Schur bound starting at row {start}")


def certify():
    if not __debug__:
        raise RuntimeError("Run the certificate without -O.")
    blocks = list(amplitude_blocks())
    assert len(blocks) == 13
    total = 0
    for minimum, smaller in ((0, None), (1, None), (2, 0), (2, 1)):
        rows = geometry(minimum, smaller)
        for site, power, size, upper, matrices in blocks:
            for k, weights in enumerate(matrices):
                try:
                    certify_block(rows, size, upper, weights)
                except ArithmeticError as exc:
                    raise ArithmeticError(f"Chart {(minimum, smaller)}, site {site}, E^{power}, Bernstein {k}") from exc
                total += len(rows)
        print(f"Spacing chart {(minimum, smaller)}: all amplitude coefficients passed.", flush=True)
    assert total == 9_336_600
    print(f"Verified {total:,} positive definite coefficient matrices.")


if __name__ == "__main__":
    certify()
