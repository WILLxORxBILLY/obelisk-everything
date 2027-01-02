"""Critical transfer-margin certificate on ordered-gap sectors of two mass profiles."""

from itertools import permutations
from pathlib import Path
import sys

from flint import fmpz_mpoly_ctx

sys.path.insert(
    0, str(Path(__file__).resolve().parent / "certificates" / "spacing_triangle")
)
import verify_spacing_triangle as s
from critical_quartic_completion import (
    R,
    add,
    inner,
    inv,
    mul,
    norm,
    overlap,
    scale,
    star,
)

# Set the highest diameter terms directly, with common diameter factor cancelled.
s.edge_factor.cache_clear()
s.q = 1 + s.left * 0
s.vden = 3 * s.q
s.drive = s.q
s.a0 = s.b0 = s.q
ctx = fmpz_mpoly_ctx.get(("z", "y", "Z", "Y", "E"))
z, y, Z, Y, E = ctx.gens()
one = 1 + 0 * z
geom = s.cleared_kernel_path(((0, 0),) * 6)[0] * 48
keys = [(i, j, 0) for i in range(23) for j in range(23 - i)]
rowindex = {p: i for i, p in enumerate(keys)}
G = [s.fmpz_mat(len(keys), len(s.paths)) for _ in range(2)]
for col, path in enumerate(s.paths):
    for mat, pol in zip(G, s.geometry_polynomial(path)):
        for key, val in (pol * s.base**2).terms():
            mat[rowindex[key], col] = val


def numeric_power(value, exponent):
    result = (1, 0)
    for _ in range(exponent):
        result = mul(result, value)
    return result


def reference(amplitudes, site, gaps=(2, 1, 3)):
    # Chart left=2,right=3, exterior weight 2, phase pair 1+i sqrt(2), 2-i sqrt(2).
    a, b, c, k = amplitudes
    v = [a, b, c, k, 0]
    u = [(-b - 2 * c - k, c - b), (a, a), (2 * a, -a), (a, 0), (1, 0)]
    left, middle, right = gaps
    total = left + middle + right
    x = [-R(1), -1 + R(2 * left, total), 1 - R(2 * right, total), R(1)]
    x.append(x[site])
    weights = [1, 1, 1, 1, 2]
    nv = sum(t * t for t in v)
    nu = sum(norm(z) * t for z, t in zip(u, weights))
    kernel = [[inv((R(1), y - z)) for z in x] for y in x]
    X = [
        [
            mul(K, add(scale(mul(ui, star(uj)), R(1, nu)), (-R(vi * vj, nv), 0)))
            for K, uj, vj in zip(row, u, v)
        ]
        for row, ui, vi in zip(kernel, u, v)
    ]

    def action(vec):
        return [
            inner([scale(star(k), t) for k, t in zip(row, weights)], vec) for row in X
        ]

    w = [scale(overlap(y), vi) for y, vi in zip(x, v)]
    phi = action(w)
    F = (
        sum(
            wt * (mul(star(p), r)[0] + norm(p) / 3)
            for wt, p, r in zip(weights, phi, action(phi))
        )
        / nv
    )
    moment = (
        sum(y * vi * z[0] for y, vi, z in zip(x, v, u)),
        sum(y * vi * z[1] for y, vi, z in zip(x, v, u)),
    )
    majorant = R(8, 9) * (1 - norm(moment) / (nu * nv)) + sum(
        wt * (R(norm(z), nu) + R(vi * vi, nv)) * (1 - y * y) / 2
        for y, vi, z, wt in zip(x, v, u, weights)
    )
    return F, majorant, nu, nv


def verify(amps, num, den):
    a, b, c, k = amps
    v = [a, b, c, k]
    u = [-b * z - c * y - k, a * z, a * y, a * one]
    uc = [p.compose(Z, Y, z, y, E) for p in u]
    nv = sum(x * x for x in v)
    nu = sum(p * q for p, q in zip(u, uc)) + E
    mass_phase = [u[i] * uc[i] for i in range(4)]
    moments = {}
    for i in range(4):
        for j in range(4):
            moments[i, j] = (v[i] * v[j] * uc[i] * u[j] * nv**3 * nu**2).to_dict()
    core = (16 * nv**4 * nu**3).to_dict()
    evaluated = [0] * 4
    sectors = None
    for site, e, dim, upper, weights in s.port_matrices(amps):
        masses = [
            (
                nv**4 * nu**2 * (value + (E if i == site else 0))
                + nv**3 * nu**3 * v[i] ** 2
            ).to_dict()
            for i, value in enumerate(mass_phase)
        ]
        re, im = [mat * weights for mat in G]
        mods = []
        quotient = geom
        for ii, jj in upper:
            mon = [(i, j) for i in range(4 - e) for j in range(4 - e - i)]
            key = mon[jj] + mon[ii] + (e,)
            corr = 16 * sum(
                val.get(key, 0) * s.levels[i] * s.levels[j]
                for (i, j), val in moments.items()
            )
            corr -= 9 * sum(
                val.get(key, 0) * (s.base**2 - s.levels[i] ** 2)
                for i, val in enumerate(masses)
            )
            mods.append(
                (core.get(key, 0) * geom * s.base**2 - quotient * corr).to_dict()
            )
        chart = fmpz_mpoly_ctx.get(("x", "y", "z"))
        cx, cy, cz = chart.gens()
        # Check the total at a rational chart point before removing vertex terms.
        full_terms = []
        for row, (a, b, _) in enumerate(keys):
            for col, (i, j) in enumerate(upper):
                full_terms.append(
                    (
                        a,
                        b,
                        i,
                        j,
                        18 * den * re[row, col] - num * mods[col].get((a, b, 0), 0),
                        18 * den * im[row, col],
                    )
                )
        phase = (1, 1), (2, -1)
        basis = [
            mul(numeric_power(phase[0], i), numeric_power(phase[1], j)) for i, j in mon
        ]
        value = sum(
            (1 if i == j else 2)
            * 2**a
            * 3**b
            * 2**e
            * mul(mul(star(basis[i]), (vr, vi)), basis[j])[0]
            for a, b, i, j, vr, vi in full_terms
        )
        evaluated[site] += value
        if e == 0:
            for exterior_site in range(1, 4):
                evaluated[exterior_site] += value
        polys = {}
        for col, (i, j) in enumerate(upper):
            for idx, mat in enumerate((re, im)):
                polys[col, idx] = chart.from_dict(
                    {
                        (a, 22 - a - b, b): 18 * den * mat[row, col]
                        - (num * mods[col].get(key, 0) if not idx else 0)
                        for row, key in enumerate(keys)
                        for a, b, _ in [key]
                        if key[:2] not in ((0, 0), (22, 0), (0, 22))
                    }
                )
        if e:
            support = set().union(*(set(p.to_dict()) for p in polys.values()))
            if len(support) != 273:
                raise ArithmeticError("Incomplete nonvertex support.")
            for key in support:
                matrix = [[None] * dim for _ in range(dim)]
                for col, (i, j) in enumerate(upper):
                    matrix[i][j] = (polys[col, 0][key], polys[col, 1][key])
                if not s.strictly_positive(matrix):
                    raise ArithmeticError(
                        "Failed positive exterior-degree coefficient."
                    )
            continue
        sectors = []
        for sector, order in enumerate(permutations((cx, cx + cy, cx + cy + cz))):
            data = {k: v.compose(*order).to_dict() for k, v in polys.items()}
            allkeys = set().union(*[set(v) for v in data.values()])
            if len(allkeys) != 275:
                raise ArithmeticError("Incomplete ordered-sector support.")
            failures = []
            first_negative = None
            for key in sorted(allkeys):
                M = [[None] * dim for _ in range(dim)]
                for col, (i, j) in enumerate(upper):
                    M[i][j] = (data[col, 0].get(key, 0), data[col, 1].get(key, 0))
                if not s.strictly_positive(M):
                    failures.append(key)
                    failed_pivot = next(
                        M[i][i][0] for i in range(dim) if M[i][i][0] <= 0
                    )
                    if failed_pivot < 0 and first_negative is None:
                        first_negative = key
            if failures:
                # Evaluate a complete admissible symbol inside this same gap order.
                gaps = list(permutations((1, 2, 3)))[sector]
                F, majorant, _, _ = reference(amps, 0, gaps)
                if F + R(num, den) * majorant >= 0 or first_negative is None:
                    raise ArithmeticError(
                        "Expected a negative coefficient pivot and a negative full margin."
                    )
                print(
                    amps,
                    "gaps",
                    gaps,
                    "negative pivot at",
                    first_negative,
                    "full margin below zero",
                )
            sectors.append(len(failures))
    # The degree-22 common denominator is 18 times the geometry denominator times S^2.
    clearing = 18 * den * geom(2, 3, 0) * 36
    for site in range(4):
        F, majorant, nu, nv = reference(amps, site)
        if evaluated[site] != R(clearing) * nu**3 * nv**4 * (
            -F - R(num, den) * majorant
        ):
            raise ArithmeticError("Independent physical-form evaluation disagrees.")
    print(amps, "failed coefficients in six ordered sectors:", sectors)
    return sectors


if __name__ == "__main__":
    expected = {
        (1, 1, 1, 1): [0, 216, 0, 216, 0, 0],
        (2, 3, 4, 5): [160, 0, 104, 0, 0, 0],
        (1, 1, 1, 3): [0, 0, 0, 0, 0, 0],
    }
    for amplitudes, failures in expected.items():
        if verify(amplitudes, 11, 1350) != failures:
            raise ArithmeticError("Unexpected ordered-sector certificate counts.")
