"""Exact fold certificate, n=3,...,7. Run with Python and python-flint 0.9."""
from fractions import Fraction
from itertools import combinations
from math import prod
from pathlib import Path
import sys

from flint import fmpz_mpoly_ctx


def clamp(i, n):
    return max(0, min(n - 1, i))


def reduced_rows(q):
    """Rows of 2M, after diagonal elimination, on the strict pair basis."""
    n = len(q)
    pairs = list(combinations(range(n), 2))
    index = {pair: k for k, pair in enumerate(pairs)}

    def entries(i, j):
        i, j = sorted((clamp(i, n), clamp(j, n)))
        if i < j:
            return [index[i, j]] * 2
        if i == 0:
            return [index[0, 1]] * 2
        if i == n - 1:
            return [index[n - 2, n - 1]] * 2
        return [index[i - 1, i], index[i, i + 1]]

    for i, j in pairs:
        row = [0] * len(pairs)
        for a, b, weight in ((i, j+1, q[j]), (i, j-1, -q[j]),
                             (i+1, j, -q[i]), (i-1, j, q[i])):
            for column in entries(a, b):
                row[column] += weight
        yield row


def determinant(matrix):
    """Fraction-free Bareiss elimination over integer polynomials."""
    sign = 1
    previous = 1
    for k in range(len(matrix) - 1):
        if not matrix[k][k]:
            pivot_row = next(i for i in range(k + 1, len(matrix)) if matrix[i][k])
            matrix[k], matrix[pivot_row] = matrix[pivot_row], matrix[k]
            sign = -sign
        pivot = matrix[k][k]
        for i in range(k + 1, len(matrix)):
            for j in range(k + 1, len(matrix)):
                matrix[i][j] = (pivot * matrix[i][j] - matrix[i][k] * matrix[k][j]) / previous
        previous = pivot
    return sign * matrix[-1][-1]


def check_sector(polynomial, rays, variables, base, curved):
    coordinates = [sum(a * x for a, x in zip(row, variables)) for row in zip(*rays)]
    coefficients = polynomial.compose(*coordinates).to_dict()
    assert coefficients
    assert len({int(c > 0) for c in coefficients.values()}) == 1
    # The base is strictly positive. At least one curved ray must be present.
    # Certify a surviving monomial even when every other parameter is zero.
    for j in curved:
        assert any(all(e == 0 or k in (base, j) for k, e in enumerate(term))
                   for term in coefficients)


def verify_host(n):
    """Compare native E-minus-I rows against the stencil on every coarse basis vector."""
    from hosts import Cone3D
    host = Cone3D(n)
    q = [Fraction(1, 2*k + 1) for k in range(n)]
    addresses = sorted({tuple(sorted((host.x[s], host.y[s]))) for s in host.sites})
    for target in addresses:
        def f(i, j):
            return int(tuple(sorted((clamp(i, n), clamp(j, n)))) == target)

        values = {s: f(host.x[s], host.y[s]) for s in host.sites}
        generator = dict.fromkeys(host.sites, 0)
        for (a, b), c in host.links.items():
            flux = c * (values[b] - values[a])
            generator[a] += flux / host.vol[a]
            generator[b] -= flux / host.vol[b]
        for i, j in addresses:
            row = generator['E', j, i] - generator['I', i, j]
            if i == j:
                expected = 2*q[i]*(f(i, i-1) + f(i, i+1) - 2*f(i, i))
            else:
                expected = q[j]*(f(i, j+1)-f(i, j-1)) - q[i]*(f(i+1, j)-f(i-1, j))
            assert row == expected, (n, target, i, j)


def certify(n):
    context = fmpz_mpoly_ctx.get(tuple(f'x{i}' for i in range(n)))
    x = context.gens()
    rows = list(reduced_rows(x))
    zero = context.constant(0)
    cofactor = determinant([[entry + zero for entry in row[1:]] for row in rows[1:]])
    polynomial = cofactor / cofactor.term_content()
    assert cofactor.term_content().monoms() == [tuple(int(i >= 2) for i in range(n))]
    # Clear the denominators of the alternating left null vector.
    pairs = list(combinations(range(n), 2))
    weights = [(-1)**(i+j)*prod(x[k] for k in range(n) if k not in (i,j)) for i,j in pairs]
    assert all(sum(row) == 0 for row in rows)
    assert all(sum(w*a for w, a in zip(weights, column)) == 0 for column in zip(*rows))
    if n == 3:
        assert polynomial == x[0] - 2*x[1] + x[2] or polynomial == -(x[0] - 2*x[1] + x[2])
    levels = range(n)
    for s in levels:
        rays = [[1]*n]
        rays.extend([max(0, k-i) for i in levels] for k in range(1, s+1))
        rays.extend([max(0, i-k) for i in levels] for k in range(s, n-1))
        curved = [j for j, r in enumerate(rays)
                  if any(a - 2*b + c for a, b, c in zip(r, r[1:], r[2:]))]
        check_sector(polynomial, rays, x, 0, curved)

    tents = [[min(i*(n-1-k), k*(n-1-i)) for i in levels] for k in range(1, n-1)]
    for ramp in (list(levels), list(reversed(levels))):
        check_sector(polynomial, [[1]*n, ramp, *tents], x, 0, range(2, n))

    verify_host(n)
    print(f'n={n}  degree={polynomial.total_degree()}  monomials={len(polynomial)}'
          f'  sectors={n+2}  native rows verified', flush=True)


if __name__ == '__main__':
    sys.path.insert(0, str(Path(__file__).resolve().parents[2] / 'arena'))
    for size in range(3, 8):
        certify(size)
