"""Construct the five-variable pullback residual over the rational numbers."""

from collections import defaultdict
from functools import cache
from itertools import pairwise, product
from math import comb, prod
from pathlib import Path
import struct
import sys
from tempfile import NamedTemporaryFile

from flint import fmpq_mpoly_ctx, fmpz_mpoly_ctx

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))
from certificates.spacing_triangle import verify_spacing_triangle as spacing
from verify_fourth_level_pullback import cleared_spectral_paths

ring = fmpq_mpoly_ctx.get(("r", "q", "b", "tau", "D"))
r, q, b, tau, D = ring.gens()
zero, one = 0*r, 1+0*r


def conjugate(x):
    return x[0], -x[1]


def multiply_matrices(left, right):
    # Entries are pairs in the basis (1, i sqrt(2)).
    return [[tuple(map(sum, zip(*(spacing.multiply(x, y) for x, y in zip(row, col)))))
             for col in zip(*right)] for row in left]


@cache
def spectral_difference(centered=False, left_face=False):
    second = r*q if centered else r*(2*q-1)
    orientation = -1 if left_face else 1

    def paths(third):
        levels = [(x, one) for x in (-one, second, orientation*third, one)]
        rows = cleared_spectral_paths(spacing.paths, levels, (0, 3), one, one)
        scale, imaginary = rows[spacing.path_index[0, 0, 0, 0]]
        assert not imaginary
        return rows, scale

    original, A = paths(r)
    merged, B = paths(one)
    divisor = 1-r
    if centered:
        divisor *= (1+2*(second+orientation)**2)**2 * (1+2*(second-orientation)**2)**4
    difference = []
    for physical, face in zip(original, merged):
        row = []
        for x, y in zip(physical, face):
            quotient, remainder = divmod(r**12*A*y-B*x, divisor)
            assert not remainder
            row.append(quotient)
        difference.append(row)
    return difference


def monomials(e):
    return [(i, j) for i in range(4-e) for j in range(4-e-i)]


def port_polynomials(site, e, sigma_larger=False):
    """Path weights, with the exterior axis recorded by its squared mass E."""
    ctx = fmpz_mpoly_ctx.get(("sigma", "tau", "kappa", "z", "y", "Z", "Y", "E"))
    sig, t, k, z, y, Z, Y, E = ctx.gens()
    unit = 1+0*t
    weights = (unit, unit, unit, unit, E)
    v = (unit, sig, t, k, 0*t)
    u = (-k-sig*z-t*y, z, y, unit, unit)

    def star(poly):
        return poly.compose(sig, t, k, Z, Y, z, y, E)

    uc = tuple(map(star, u))
    nv = 1+sig**2+t**2+k**2
    nu = sum(w*x*y for w, x, y in zip(weights, u, uc))
    source = [[nv*u[i]*uc[j]-nu*v[i]*v[j] for j in range(5)] for i in range(5)]
    polys = [0*t for _ in spacing.paths]
    for length in (3, 4):
        for path in product(range(5 if e else 4), repeat=length):
            if path[0] == 4 or path[-1] == 4:
                continue
            weight = v[path[0]]*v[path[-1]]*prod(weights[i] for i in path)
            term = weight*prod(source[i][j] for i, j in pairwise(path))
            if length == 3:
                term *= nu*nv
            level_path = tuple(site if i == 4 else i for i in path)
            polys[spacing.path_index[level_path]] += term

    mons = monomials(e)
    upper = [(i, j) for i in range(len(mons)) for j in range(i, len(mons))]
    columns = {mons[j]+mons[i]: col for col, (i, j) in enumerate(upper)}
    sigma, third_amplitude = (tau,b*tau) if sigma_larger else (b*tau,tau)
    mass = defaultdict(lambda: zero)
    for path, poly in enumerate(polys):
        assert star(poly) == polys[spacing.path_index[spacing.paths[path][::-1]]]
        for (i, j, kpower, m, n, M, N, order), value in poly.terms():
            assert order <= 3 and max(m+n, M+N) <= 3-order
            if order == e and (m, n, M, N) in columns:
                mass[path, columns[m, n, M, N]] += int(value)*sigma**i*third_amplitude**j*(1-D)**kpower
    return mass, upper


def gram(site, e, sigma_larger=False, *, left_face=False):
    """The ring variable tau denotes the third port amplitude (second if sigma_larger).

    With left_face=True the two interior axes are in the order (r*q, -r),
    and the third axis moves to the left endpoint in the comparison form.
    """
    mass, upper = port_polynomials(site, e, sigma_larger)
    n = len(monomials(e))
    H = [[(zero, zero) for _ in range(n)] for _ in range(n)]
    paths = spectral_difference(centered=sigma_larger or left_face, left_face=left_face)
    for (path, col), weight in mass.items():
        i, j = upper[col]
        H[i][j] = tuple(h+weight*g for h, g in zip(H[i][j], paths[path]))
    for i, j in upper:
        if i == j:
            assert not H[i][j][1]
        else:
            H[j][i] = conjugate(H[i][j])
    if e == 0:
        # Translate z and y by -i/sqrt(2) times their physical v amplitudes.
        def shift(row, column):
            (i, j), (k, l) = row, column
            if i < k or j < l:
                return zero, zero
            ratio_power = j-l if sigma_larger else i-k
            value = (one*comb(i,k)*comb(j,l)*b**ratio_power, zero)
            for _ in range(i+j-k-l):
                value = spacing.multiply(value, (zero, -tau/2))
            return value
        S = [[shift(x,y) for y in monomials(e)] for x in monomials(e)]
        adjoint = [list(map(conjugate, col)) for col in zip(*S)]
        H = multiply_matrices(adjoint, multiply_matrices(H, S))
    assert all(not H[i][i][1] for i in range(n))
    return H, upper


def write_gram(path, H, upper):
    with NamedTemporaryFile(dir=path.parent, delete=False) as out:
        temp = Path(out.name)
        try:
            for col, (i, j) in enumerate(upper):
                for component, poly in enumerate(H[i][j]):
                    for powers, value in poly.terms():
                        value *= 64
                        assert value.q == 1
                        out.write(struct.pack("7B", *powers, col, component))
                        out.write(int(value.p).to_bytes(24, "little", signed=True))
            out.close()
            temp.replace(path)
        finally:
            temp.unlink(missing_ok=True)
    print(f"Generated {path.name}", flush=True)


def generate(directory):
    directory.mkdir(parents=True, exist_ok=True)
    for e in range(4):
        for site in range(4 if e else 1):
            write_gram(directory/f"H{e}{site}.bin", *gram(site, e))


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled")
    generate(Path(sys.argv[1]))
