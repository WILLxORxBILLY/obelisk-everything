"""Exact pullback certificate for (1,sigma,tau,1), both amplitudes in [0,1].

Run with .venv/bin/python engine/coherent_bridge/verify_four_level_amplitude_square.py.
Pairs of integers use the basis (1, i sqrt(2)). See four-level-amplitude-square.md.
"""

from fractions import Fraction
from functools import cache
from itertools import pairwise, product
from math import comb, lcm, prod

import numpy as np
from flint import fmpz_mpoly_ctx

from certificates.spacing_triangle import verify_spacing_triangle as spacing
from verify_four_level_spacing import positive
from verify_fourth_level_pullback import cleared_spectral_paths


def port_blocks():
    """Exact path weights in R=max(sigma,tau)^2 and K=min/max squared."""
    ring = fmpz_mpoly_ctx.get(("R", "K", "z", "y", "Z", "Y", "E"))
    R, K, z, y, Z, Y, E = ring.gens()
    one, zero = 1+0*R, 0*R
    weights = (one, R, R*K, one, E)
    v = (one, one, one, one, zero)
    u = (-1-R*z-R*K*y, z, y, one, one)
    uc = [p.compose(R, K, Z, Y, z, y, E) for p in u]
    nv = 2+R+R*K
    nu = sum(w*a*b for w, a, b in zip(weights, u, uc))
    source = [[nv*u[i]*uc[j]-nu*v[i]*v[j] for j in range(5)] for i in range(5)]

    for site in range(4):
        polys = [zero for _ in spacing.paths]
        for length in (3, 4):
            for path in product(range(5), repeat=length):
                if path[0] == 4 or path[-1] == 4:
                    continue
                term = prod(weights[i] for i in path)*prod(source[i][j] for i, j in pairwise(path))
                if length == 3:
                    term *= nu*nv
                level_path = tuple(site if i == 4 else i for i in path)
                polys[spacing.path_index[level_path]] += term
        coefficients = [p.to_dict() for p in polys]
        for i, p in enumerate(polys):
            assert p.compose(R, K, Z, Y, z, y, E) == polys[spacing.path_index[spacing.paths[i][::-1]]]
        for e in range(4):
            if site and not e:
                continue
            monomials = [(i, j) for i in range(4-e) for j in range(4-e-i)]
            upper = [(i, j) for i in range(len(monomials)) for j in range(i, len(monomials))]
            columns = {monomials[j]+monomials[i]: col for col, (i, j) in enumerate(upper)}
            terms = []
            for path, polynomial in enumerate(coefficients):
                for (power, k, i, j, a, b, order), value in polynomial.items():
                    assert order <= 3 and max(i+j, a+b) <= 3-order
                    if order != e or (i, j, a, b) not in columns:
                        continue
                    if e == 0 and power == 0:
                        # The reassembled R=0 endpoint form vanishes identically.
                        assert k == i == j == a == b == 0
                        continue
                    terms.append((power-int(e == 0), k, path, columns[i, j, a, b], int(value)))
            shape = (1+max(t[0] for t in terms), 1+max(t[1] for t in terms), len(polys), len(upper))
            data = np.zeros(shape, dtype=object)
            for r, k, path, col, value in terms:
                data[r, k, path, col] = value
            yield site, e, upper, data


@cache
def bernstein(degree, lo, hi):
    """Integer rows, each a positive multiple of a Bernstein coefficient map."""
    rows = []
    for i in range(degree+1):
        row = [sum(Fraction(comb(i, m)*comb(j, m), comb(degree, m))*lo**(j-m)*(hi-lo)**m
                   for m in range(min(i, j)+1)) for j in range(degree+1)]
        denominator = lcm(*(v.denominator for v in row))
        rows.append([int(v*denominator) for v in row])
    return np.array(rows, dtype=object)


def mass_coefficients(data, lo, hi, hessian):
    dr, dk = data.shape[0]-1, data.shape[1]-1
    a = (bernstein(dr, lo, hi) @ data.reshape(dr+1, -1)).reshape(data.shape).swapaxes(0, 1)
    a = (bernstein(dk, Fraction(0), Fraction(1)) @ a.reshape(dk+1, -1)).reshape(a.shape)
    for i, row in enumerate(a.swapaxes(0, 1)):
        if hessian and lo == 0 and i == 0:
            continue  # Keep the whole R=0 second variation, for all K and spacings.
        for j, weights in enumerate(row):
            yield i, j, weights


def normalized_weights(weights, upper):
    """Positive diagonal congruence, with a componentwise error below one."""
    diag = [max(abs(x) for x in weights[:, col]) for col, (i, j) in enumerate(upper) if i == j]
    live = [i for i, norm in enumerate(diag) if norm]
    powers = [norm.bit_length()//2 for norm in diag]
    columns, indices = [], []
    for col, (i, j) in enumerate(upper):
        if i not in live or j not in live:
            assert not weights[:, col].any()
            continue
        shift = powers[i]+powers[j]-38
        columns.append([x >> shift if shift >= 0 else x << -shift for x in weights[:, col]])
        indices.append((live.index(i), live.index(j)))
    assert max(abs(x) for col in columns for x in col) < 2**43
    return np.array(columns, dtype=np.int64).T, indices, len(live)


def geometry(side):
    """Tensor Bernstein in |s|, |t| and nonnegative powers in the diameter chart."""
    ring = fmpz_mpoly_ctx.get(("d", "j", "l"))
    d, j, ell = ring.gens()
    one = 1+0*d
    levels = [(-one, one), (-j, 1+j), (side*ell, 1+ell), (one, one)]
    polys = cleared_spectral_paths(spacing.paths, levels, (0, 3), 3+4*d, 4+4*d)
    dp, ds, dt = [max(int(p.degrees()[i]) for pair in polys for p in pair) for i in range(3)]
    # The projective numerators already include the spatial degree denominators.
    # Dividing by binomials converts their monomial weights to Bernstein weights.
    common = [lcm(*(comb(n, i) for i in range(n+1))) for n in (ds, dt)]
    scales = [[(common[0]//comb(ds, i))*(common[1]//comb(dt, j)) for j in range(dt+1)]
              for i in range(ds+1)]
    bits = [0]*(dp+1)
    for pair in polys:
        for poly in pair:
            for (d, i, j), value in poly.terms():
                bits[d] = max(bits[d], abs(int(value)*scales[i][j]).bit_length())
    rows = np.zeros((dp+1, ds+1, dt+1, 2, len(spacing.paths)), dtype=np.int64)
    for path, pair in enumerate(polys):
        for part, poly in enumerate(pair):
            for (d, i, j), value in poly.terms():
                rows[d, i, j, part, path] = (-int(value)*scales[i][j]) >> max(0, bits[d]-42)
    return rows


LIMB = 2**21


def limbs(array):
    """Small integer operands for exact dot products in binary64."""
    return tuple(np.ascontiguousarray(a, dtype=np.float64) for a in (array//LIMB, array%LIMB))


def contract(geo, weights):
    high, low = geo
    a, b = limbs(weights)
    assert abs(a).max() <= 2**22 and len(weights) == 320
    # Each partial dot and the sum of the two mixed dots use integers of
    # absolute sum < 2^53, so every addition and multiplication is exact.
    return (high @ a).astype(np.int64) + (high @ b + low @ a).astype(np.int64)//LIMB


def halve(data, axis):
    a = data.swapaxes(axis, 0)
    left, right = np.empty_like(a), np.empty_like(a)
    for i in range(len(left)):
        left[i], right[-1-i] = a[0], a[-1]
        a = (a[1:]+a[:-1])//2
    return left.swapaxes(axis, 0), right.swapaxes(axis, 0)


def cover(data, error, cell=(0, 1, 0, 1), depth=0):
    """Return counts of accepted boxes and tested matrices; all cuts are dyadic."""
    left, right, bottom, top = cell
    if left >= 7/8 and bottom >= 7/8:
        return 0, 0  # The spectral criterion applies to the full physical form.
    if positive(data, error):
        return 1, prod(data.shape[:3])
    if depth == 12:
        raise ArithmeticError(f"Inconclusive integer test on spacing rectangle {cell}")
    axis = 1+depth%2
    degree = data.shape[axis]-1
    lmid, bmid = (left+right)/2, (bottom+top)/2
    cells = (((left, lmid, bottom, top), (lmid, right, bottom, top)) if axis == 1
             else ((left, right, bottom, bmid), (left, right, bmid, top)))
    counts = [cover(a, error+degree, c, depth+1) for a, c in zip(halve(data, axis), cells)]
    return counts[0][0]+counts[1][0], counts[0][1]+counts[1][1]


def certify():
    if not __debug__:
        raise RuntimeError("Run the certificate without -O.")
    blocks = list(port_blocks())
    boxes = matrices = 0
    for side in (-1, 1):
        rows = geometry(side)
        packed = limbs(rows.reshape(-1, len(spacing.paths)))
        assert abs(packed[0]).max() <= 2**21
        for site, e, upper, block in blocks:
            parts = 4 if e == 0 else 1
            for part in range(parts):
                lo, hi = Fraction(part, parts), Fraction(part+1, parts)
                for i, j, w in mass_coefficients(block, lo, hi, e == 0):
                    weights, live, size = normalized_weights(w, upper)
                    values = contract(packed, weights).reshape(*rows.shape[:-1], -1)
                    data = np.zeros((*rows.shape[:-1], size, size), dtype=np.int64)
                    for col, (r, c) in enumerate(live):
                        data[..., r, c] = values[..., col]
                    # After dividing by LIMB^2, the 320 omitted low-low products
                    # cost <320. Input truncations cost <320*(3+2^-42), and
                    # one final floor costs <1. Path reversal makes the diagonal real.
                    error = 2048
                    diag = np.arange(size)
                    assert abs(data[..., 1, diag, diag]).max() <= error
                    data[..., 1, diag, diag] = 0
                    try:
                        b, m = cover(data, error)
                    except ArithmeticError as exc:
                        raise ArithmeticError(f"side {side}, site {site}, E^{e}, part {part}, indices {(i,j)}") from exc
                    boxes += b
                    matrices += m
            print(f"Side {side:+d}, exterior site {site}, E^{e} passed.", flush=True)
    print(f"Verified {matrices:,} coefficient matrices on {boxes:,} accepted boxes.")


if __name__ == "__main__":
    certify()
