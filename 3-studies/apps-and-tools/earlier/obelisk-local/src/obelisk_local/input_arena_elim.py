"""Exact elimination for new affine ring pencils or polynomial sheet data."""

import hashlib
import itertools
from fractions import Fraction

from .boundary import encode
from .input_arena_types import Q, integer, need, obj, vector

TERM = {
    "type": "array",
    "prefixItems": [integer(0, 18), integer(0, 12), integer(0, 8), Q],
    "minItems": 4,
    "maxItems": 4,
}
TERMS = vector(TERM, 100)
SCHEMA = obj(
    {
        "rings": vector(vector(Q, 2, 2), 4, 2),
        "faces": vector(vector(Q, 2, 2), 3),
        "left": TERMS,
        "right": TERMS,
        "joint": TERMS,
        "interval": vector(Q, 2, 2),
        "column": integer(0, 9),
        "bins": vector(integer(0, 3), 2, 2),
        "fix_u": Q,
        "offset": integer(0, 10000),
    }
)
EXAMPLE = {"rings": [[3, -2], [3, 0], [3, 2]], "interval": [0, 1]}


def _sheets(sp, d, x, t):
    def affine(pair):
        return sp.Rational(Fraction(pair[0])) + t * sp.Rational(Fraction(pair[1]))

    r = list(map(affine, d["rings"]))
    n = len(r)
    faces = list(map(affine, d.get("faces", []))) or [(a + b) / 2 for a, b in itertools.pairwise(r)]
    bins = d.get("bins", [0, 1])
    need(
        len(faces) == n - 1 and max(bins) < n and bins[0] != bins[1],
        "Use n-1 faces and two distinct bins below n.",
    )
    cells = [(p, q) for p in range(n) for q in range(p + 1)]
    col = d.get("column", 0)
    k = len(cells)
    need(col < k, "Invalid adjugate column.")

    def one(interior):
        matrix = sp.zeros(k, k)
        mass = [(1 if p == q else 2) * r[q if interior else p] for p, q in cells]
        for i, (p, q) in enumerate(cells):
            matrix[i, i] = x * mass[i]
            for j, (y, z) in enumerate(cells):
                if abs(y - p) + abs(z - q) != 1:
                    continue
                if interior:
                    edge = r[q] if y != p else faces[min(q, z)]
                else:
                    edge = r[p] if z != q else faces[min(p, y)]
                matrix[i, j] = -2 * edge
                matrix[i, i] += 2 * edge
        f = sp.Poly(matrix.det(method="domain-ge"), x, t).exquo(sp.Poly(x, x, t)).as_expr()
        reads = []
        for b in bins:
            w = sp.Matrix([[mass[i] * ((p == b) + (q == b)) / 2 for i, (p, q) in enumerate(cells)]])
            # Bordered determinant = w adj(matrix) e_col.
            border = matrix.row_join(sp.eye(k)[:, col]).col_join((-w).row_join(sp.zeros(1)))
            reads.append(border.det(method="domain-ge"))
        return f, reads

    left, (a, b) = one(False)
    right, (c, e) = one(True)
    return left, right, sp.expand(a * e - b * c), r + faces


def run(d):
    import sympy as sp

    x, t, u = sp.symbols("lambda t u")
    ring = "rings" in d
    if ring:
        need(
            not set(d) & {"left", "right", "joint", "fix_u"},
            "Supply ring data or polynomial terms separately.",
        )
        left, right, joint, weights = _sheets(sp, d, x, t)
    else:
        need(
            "left" in d and "right" in d and not set(d) & {"faces", "bins", "column"},
            "Supply rings, or left and right polynomial lists.",
        )

        def expr(key):
            y = sum(sp.Rational(Fraction(v)) * x**i * t**j * u**k for i, j, k, v in d[key])
            return y.subs(u, sp.Rational(Fraction(d["fix_u"]))) if "fix_u" in d else y

        left, right = expr("left"), expr("right")
        joint = expr("joint") if "joint" in d else None
    need(
        all(0 < sp.degree(f, x) <= 10 for f in (left, right)),
        "Both sheet polynomials must depend on lambda with degree 1–10.",
    )
    bivar = any(f is not None and f.has(u) for f in (left, right, joint))
    if bivar:
        need(
            "interval" not in d
            and all(f is None or sp.total_degree(f) <= 9 for f in (left, right, joint))
            and sp.degree(left, x) <= 5
            and sp.degree(right, x) <= 5,
            "For a two-parameter resultant use total degree <=9 and sheet degrees <=5. Use fix_u to isolate roots.",
        )

    def resultant(f):
        symbols = (x, t, u) if bivar else (x, t)
        return sp.Poly(left, *symbols).resultant(sp.Poly(f, *symbols))

    def terms(poly):
        items = [[*idx, str(coeff)] for idx, coeff in poly.terms()]
        start = d.get("offset", 0)
        end = start + 32
        return {
            "terms": items[start:end],
            "next_offset": end if end < len(items) else None,
            "count": len(items),
            "sha256": hashlib.sha256(encode(items)).hexdigest(),
        }

    D = resultant(right)
    out = {
        "lambda_degrees": [int(sp.degree(f, x)) for f in (left, right)],
        "parameters": ["t", "u"] if bivar else ["t"],
        "resultant": terms(D),
        "identically_zero": D.is_zero,
        "scope": "Elimination on the supplied polynomial equations. Shared factors alone do not establish a blind reading.",
    }
    if not bivar:
        lower, upper = [sp.Rational(Fraction(z)) for z in d.get("interval", [0, 1])]
        need(lower < upper, "Use an increasing interval.")
        if ring:
            out["positive_weights"] = all(
                weight.subs(t, endpoint) > 0 for weight in weights for endpoint in (lower, upper)
            )
    if D.is_zero:
        out["common_factor_degree"] = int(sp.degree(sp.gcd(left, right), x))
        return out
    if joint is not None:
        J = resultant(joint)
        out["joint_resultant"] = terms(J)
        out["common_parameter_factor"] = terms(D.gcd(J))
    if bivar:
        return out
    # Assess the actual crossing, not unrelated exceptional parameters elsewhere in D.
    obstructions = {
        "degree_preserved": [sp.Poly(f, x).LC() for f in (left, right)],
        "simple_sheets": [sp.discriminant(f, x) for f in (left, right)],
        "left_excludes_zero": [left.subs(x, 0)],
        "right_excludes_zero": [right.subs(x, 0)],
    }
    if joint is not None:
        obstructions["joint_nonvanishing"] = [J.as_expr()]
    bad = {k: [D.gcd(sp.Poly(z, t)) for z in tests] for k, tests in obstructions.items()}
    out["no_degree_loss"] = all(p.degree() == 0 for p in bad["degree_preserved"])
    out["nonzero_common_root"] = bad["left_excludes_zero"][0].gcd(bad["right_excludes_zero"][0]).degree() == 0
    out["simple_sheets_on_resultant"] = all(p.degree() == 0 for p in bad["simple_sheets"])
    if joint is not None:
        out["joint_nonvanishing_on_resultant"] = bad["joint_nonvanishing"][0].degree() == 0
    bad = {key: [p.sqf_part() for p in polys if p.degree() > 0] for key, polys in bad.items()}
    out["isolating_intervals"] = []
    for (a, b), m in D.intervals(eps=sp.Rational(1, 2**40), inf=lower, sup=upper):
        row = {"lo": str(a), "hi": str(b), "multiplicity": m}
        for key, tests in bad.items():
            # Each square-free obstruction divides D. Its sign changes across
            # this isolating interval precisely when it contains this root.
            row[key] = all(poly.eval(a) * poly.eval(b) > 0 for poly in tests)
        row["shared_nonzero"] = row["degree_preserved"] and (
            row["left_excludes_zero"] or row["right_excludes_zero"]
        )
        out["isolating_intervals"].append(row)
    return out
