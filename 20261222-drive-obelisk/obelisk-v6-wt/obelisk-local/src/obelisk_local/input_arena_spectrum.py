"""Exact rational dual-sheet, Schur, PBH and all-strength witness calculators."""

import itertools
from fractions import Fraction as F
from math import lcm

from .input_arena_types import Q, array, integer, matrix, need, obj, out, vector

MAT = matrix(Q, 12)
SCHEMA = obj(
    {
        "matrix": MAT,
        "read": MAT,
        "second": MAT,
        "second_read": MAT,
        "perturbation": MAT,
        "strength": Q,
        "prime": integer(2, 99991),
        "outer": vector(integer(0, 11), 12),
        "minor_rows": vector(integer(0, 143), 12),
        "extra_minors": vector(vector(integer(0, 143), 12), 5),
    },
    "matrix",
    "read",
)
EXAMPLE = {
    "matrix": [[-1, 1, 0], [1, -3, 2], [0, 2, -2]],
    "read": [[1, 0, 0], [0, 1, 1]],
    "second": [[-2, 2], [2, -2]],
    "second_read": [[1, 0], [0, 1]],
    "perturbation": [[-1, 0, 1], [0, 0, 0], [1, 0, -1]],
    "strength": "1/4",
    "outer": [0, 1],
    "prime": 5,
}


def spectrum(d):
    import sympy as sp

    x, g = sp.symbols("x g")
    p = d.get("prime", 101)
    need(sp.isprime(p), "prime must be a prime number.")

    def M(rows, w=None):
        a = array(rows, w)
        need(lcm(*(v.denominator for v in a.flat)).bit_length() <= 36, "Use a smaller common denominator.")
        return sp.Matrix(a.tolist())

    def polynomial(expr, var=x):
        return sp.Poly(expr, var, domain=sp.QQ)

    def coefficients(poly):
        return [str(a) for a in poly.all_coeffs()]

    def nonzero(poly):
        while poly.degree() > 0 and not poly.nth(0):
            poly = poly.exquo(polynomial(x))
        return poly

    def krylov(a, r):
        rows = []
        for _ in range(a.rows):
            rows.append(r)
            r = r * a
        return sp.Matrix.vstack(*rows)

    def newton(poly):
        def valuation(n):
            count = 0
            while n and n % p == 0:
                count += 1
                n //= p
            return count

        hull = []
        for i in range(poly.degree() + 1):
            q = poly.nth(i)
            if not q:
                continue
            y = valuation(int(q.p)) - valuation(int(q.q))
            while len(hull) > 1:
                (a, b), (c, e) = hull[-2:]
                if (y - e) * (c - a) > (e - b) * (i - c):
                    break
                hull.pop()
            hull.append((i, y))
        return [str(F(b - e, c - a)) for (a, b), (c, e) in itertools.pairwise(hull) for _ in range(c - a)]

    def stats(a, r):
        n = a.rows
        poly = polynomial(a.charpoly(x).as_expr())
        red = nonzero(poly)
        K = krylov(a, r)
        pivots = K.T.rref()[1]
        staircase = [sum(k < (j + 1) * r.rows for k in pivots) for j in range(n)]
        # PBH via the characteristic polynomial of the exact invariant kernel.
        ker = K.nullspace()
        if ker:
            b = sp.Matrix.hstack(*ker)
            ii = list(b.T.rref()[1])
            blind = b[ii, :].inv() * (a * b)[ii, :]
            hidden = polynomial(blind.charpoly(x).as_expr())
        else:
            hidden = polynomial(1)
        row = {
            "characteristic": coefficients(poly),
            "nonzero_roots_squarefree": red.gcd(red.diff()).degree() == 0,
            "pbh_hidden": coefficients(hidden),
            "blind_dimension": len(ker),
            "ranks": staircase,
            "root_valuations": newton(red),
            "pivot_rows": list(pivots),
        }
        return row, red, K

    n = len(d["matrix"])
    a = M(d["matrix"], n)
    r = M(d["read"], n)
    need("second_read" not in d or "second" in d, "Need second operator.")
    result = {}
    if "perturbation" in d:
        b = M(d["perturbation"], n)
        need(
            b.rows == n,
            "Affine pencil requires matching square operators through dimension twelve.",
        )
        need(n == len(d.get("minor_rows", range(n))), "Need one minor row index per column.")
        # Degree <= sum of selected derivative orders. Interpolate exactly over Q.
        indices = d.get("minor_rows")

        def K(t):
            return krylov(a + t * b, r)

        if indices is None:
            for t in [0, 1, -1, 2, 3]:
                pivots = list(K(t).T.rref()[1])
                if len(pivots) == n:
                    indices = pivots
                    break
        cert = {"scope": "No full-size witness selected. This does not imply a rank defect."}

        def interpolate(rows):
            deg = sum(i // r.rows for i in rows)

            def determinant(t):
                if t not in samples:
                    samples[t] = K(t)
                return samples[t][rows, :].det(method="domain-ge")

            diffs = [determinant(t) for t in range(deg + 1)]
            value, term = polynomial(0, g), polynomial(1, g)
            for i in range(deg + 1):
                value += term.mul_ground(diffs[0])
                diffs = [v - u for u, v in itertools.pairwise(diffs)]
                term *= polynomial((g - i) / (i + 1), g)
            need(value.eval(-2) == determinant(-2), "Minor interpolation failed its independent check.")
            return value, {"degree_bound": deg, "minor_rows": rows, "determinant": coefficients(value)}

        samples = {}
        if indices is None:
            need("extra_minors" not in d, "Choose a primary minor before adding more rows.")
        else:
            minors = [indices, *d.get("extra_minors", [])]
            need(
                all(len(rows) == len(set(rows)) == n and max(rows) < n * r.rows for rows in minors),
                "Select n distinct rows from the stacked derivative orders for each minor.",
            )
            need(
                sum(i // r.rows for rows in minors for i in rows) <= 144,
                "Sum of derivative orders across all minors must be at most 144.",
            )
            value, cert = interpolate(indices)
            roots = None if value.is_zero else list(map(str, value.ground_roots()))
            cert.update(
                exceptional_rational_strengths=roots,
                full_rank_every_rational_strength=roots == [],
                scope="An exceptional root kills this minor. Other minors may survive.",
            )
            common = value
            others = []
            for rows in minors[1:]:
                other, proof = interpolate(rows)
                others.append(proof)
                common = common.gcd(other)
            if others:
                cert.update(
                    extra_minors=others,
                    common_factor=coefficients(common),
                    full_rank_every_complex_strength=common.degree() == 0,
                    common_rational_roots=None if common.is_zero else list(map(str, common.ground_roots())),
                )
        result["pencil"] = cert
        a = a + sp.Rational(F(d.get("strength", 0))) * b
    else:
        need(
            not ({"strength", "minor_rows", "extra_minors"} & d.keys()),
            "Provide the perturbation for a pencil.",
        )
    result["first"], pa, _ka = stats(a, r)
    if "outer" in d:
        outer = d["outer"]
        need(
            len(outer) == r.rows and max(outer) < n and len(set(outer)) == len(outer) < n,
            "Select a proper outer set giving a square sensor block.",
        )
        inner = [j for j in range(n) if j not in outer]
        po = r[:, outer]
        need(po.det() != 0, "Outer sensor block must be invertible.")
        schur = a[inner, inner] - a[inner, outer] * po.inv() * r[:, inner]
        sb = polynomial(schur.charpoly(x).as_expr())
        result["schur"] = {
            "sensor_det": str(po.det()),
            "characteristic": coefficients(sb),
            "nonzero_gcd": coefficients(pa.gcd(sb)),
            "sufficient_exclusion": pa.gcd(sb).degree() == 0,
        }
    if "second" in d:
        m = len(d["second"])
        need(m + n <= 20, "At most 20 joint states.")
        b = M(d["second"], m)
        s = M(d.get("second_read", d["read"]), m)
        need(r.rows == s.rows, "Sensor row counts differ.")
        result["second"], pb, _kb = stats(b, s)
        joint = krylov(sp.diag(a, b), r.row_join(s))
        gcd, h = pa.gcd(pb), set(newton(pa)) & set(newton(pb))
        u, v, w = pa.gcdex(pb)
        result["s2"] = {
            "gcd": coefficients(gcd),
            "separate_nonzero_spectra": gcd.degree() == 0,
            "bezout": [coefficients(z) for z in (u, v, w)],
            "shared_valuations": sorted(h),
            "joint_blind_dimension": n + m - joint.rank(),
            "joint_kernel": [[str(x) for x in z] for z in joint.nullspace()],
        }
    result.update(
        prime=p,
        scope="Exact over Q. Polynomial coefficients descend. PBH lists the characteristic polynomial on the blind subspace. S2 removes all zero eigenvalues. Bezout gives u,v,w with u*f+v*g=w.",
    )
    return out(result)
