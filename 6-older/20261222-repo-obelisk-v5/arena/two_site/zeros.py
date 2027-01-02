"""Drive one setpoint of a cell and read the other: exact transfer zeros on every arena host.

Standard library only. A cell with exterior bins (i, j), i > j, has its two setpoints on the
surface bins (j, j) and (i, i). On the two-sided hosts a surface pad is both halves of a surface
bin and on the tables and the cylinder it is the bin itself; here every pad is a single site, one
surface half on one sheet, so that it matches the point pads of the tree statement below. Heat
enters pad P in proportion to site volume and is read as the volume-weighted sum over pad Q:

    W(s) = chi_Q^T M (s M + L)^-1 M chi_P,

with M the site volumes and L the link Laplacian. The numerator of W, after cancelling its common
factors with det(s M + L), is found exactly by rational evaluation and interpolation. Its distinct
real zeros are counted exactly with a Sturm sequence on its squarefree part.

For a tree (a chain included) with positive masses and conductances, driven and read at single nodes,
every zero is real. By Cramer's rule
the (P, Q) cofactor of s M + L is, up to sign, the product of the conductances on the P-Q path times
the determinant of s M + L restricted to the vertices off the path. That restriction is a symmetric
pencil s M' + L' with L' a grounded Laplacian, so its zeros are real. A transfer with a non-real zero
therefore has no positive tree or chain rival with point pads. Signed couplings are outside this class. The script also checks this on random trees.

Run with --check to assert the counts below.
"""
import random
import sys
from fractions import Fraction as F
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
import hosts as H  # noqa: E402

# Polynomials are coefficient lists over Fraction, constant term first.


def trim(p):
    p = list(p)
    while p and p[-1] == 0:
        p.pop()
    return p


def mul(p, q):
    out = [F(0)] * (len(p) + len(q) - 1) if p and q else []
    for i, a in enumerate(p):
        for j, b in enumerate(q):
            out[i + j] += a * b
    return trim(out)


def divmod_poly(p, q):
    p, q = trim(p), trim(q)
    out = [F(0)] * max(len(p) - len(q) + 1, 0)
    while len(p) >= len(q) and p:
        shift, factor = len(p) - len(q), p[-1] / q[-1]
        out[shift] = factor
        p = trim([a - (factor * q[i - shift] if 0 <= i - shift < len(q) else 0) for i, a in enumerate(p)])
    return trim(out), p


def gcd(p, q):
    p, q = trim(p), trim(q)
    while q:
        p, q = q, divmod_poly(p, q)[1]
    return [a / p[-1] for a in p]


def derivative(p):
    return trim([i * a for i, a in enumerate(p)][1:])


def interpolate(xs, ys):
    """Newton form, expanded to coefficients."""
    coeffs = list(ys)
    for level in range(1, len(xs)):
        for i in range(len(xs) - 1, level - 1, -1):
            coeffs[i] = (coeffs[i] - coeffs[i - 1]) / (xs[i] - xs[i - level])
    poly = [coeffs[-1]]
    for i in range(len(xs) - 2, -1, -1):
        poly = mul(poly, [-xs[i], F(1)])
        poly = trim([poly[0] + coeffs[i]] + poly[1:]) if poly else [coeffs[i]]
    return trim(poly)


def distinct_real_roots(p):
    """Sturm count of distinct real zeros of a nonzero polynomial."""
    p = divmod_poly(p, gcd(p, derivative(p)))[0] if len(p) > 2 else trim(p)
    chain = [p, derivative(p)]
    while trim(chain[-1]):
        remainder = divmod_poly(chain[-2], chain[-1])[1]
        if not remainder:
            break
        chain.append([-a for a in remainder])

    def changes(at_plus_infinity):
        signs = []
        for q in chain:
            q = trim(q)
            if not q:
                continue
            lead = q[-1]
            if not at_plus_infinity and (len(q) - 1) % 2:
                lead = -lead
            signs.append(lead > 0)
        return sum(a != b for a, b in zip(signs, signs[1:]))

    return changes(False) - changes(True), len(p) - 1


def transfer_numerator(sites, vol, links, P, Q):
    idx = {x: a for a, x in enumerate(sites)}
    N = len(sites)
    L = [[F(0)] * N for _ in range(N)]
    for (a, b), c in links.items():
        i, j = idx[a], idx[b]
        L[i][i] += c; L[j][j] += c; L[i][j] -= c; L[j][i] -= c
    m = [F(vol[x]) for x in sites]
    rhs = [m[i] if sites[i] in P else F(0) for i in range(N)]
    points, numerators, determinants = [], [], []
    for k in range(N + 2):
        sv = F(k + 1)
        A = [[(sv * m[i] if i == j else F(0)) + L[i][j] for j in range(N)] + [rhs[i]] for i in range(N)]
        det = F(1)
        for c in range(N):
            p = next(r for r in range(c, N) if A[r][c] != 0)
            if p != c:
                A[c], A[p] = A[p], A[c]; det = -det
            det *= A[c][c]
            for r in range(c + 1, N):
                f = A[r][c] / A[c][c]
                if f:
                    for q in range(c, N + 1):
                        A[r][q] -= f * A[c][q]
        x = [F(0)] * N
        for r in range(N - 1, -1, -1):
            x[r] = (A[r][N] - sum(A[r][q] * x[q] for q in range(r + 1, N))) / A[r][r]
        points.append(sv)
        numerators.append(sum(m[i] * x[i] for i in range(N) if sites[i] in Q) * det)
        determinants.append(det)
    num, den = interpolate(points, numerators), interpolate(points, determinants)
    return divmod_poly(num, gcd(num, den))[0] if num else []


def nonreal(poly):
    if not trim(poly) or len(trim(poly)) == 1:
        return 0, 0
    real, degree = distinct_real_roots(poly)
    return degree, degree - real


def sheet(host, side):
    """Sites and links of one sheet of a two-sided host, or the whole host if it has one sheet."""
    if ("E", 0, 0) not in host.vol:
        return host.sites, host.links, (lambda k: (k, k))
    sites = [x for x in host.sites if x[0] == side]
    links = {k: v for k, v in host.links.items() if k[0][0] == side and k[1][0] == side}
    return sites, links, (lambda k: (side, k, k))


def random_tree(size, rng):
    sites = list(range(size))
    vol = {x: F(rng.randint(1, 9), rng.randint(1, 9)) for x in sites}
    links = {(rng.randrange(x), x): F(rng.randint(1, 9), rng.randint(1, 9)) for x in sites[1:]}
    return sites, vol, links


CELLS = [(a, b) for a in range(4) for b in range(a + 1, 4)]
# Distinct non-real zeros at n = 4, single-site pads on one sheet (E = exterior, I = interior;
# one-sheet hosts in the E column), for the cell whose setpoints are on surface bins a and b.
EXPECTED = {
    "OrderedTable":             {"E": [2, 2, 0, 4, 2, 2]},
    "FlatMeridian":             {"E": [0, 2, 0, 4, 2, 0], "I": [0, 2, 0, 4, 2, 0]},
    "MatchedCylinder":          {"E": [0, 2, 0, 4, 2, 0]},
    "Cone3D":                   {"E": [2, 2, 0, 4, 2, 2], "I": [0, 2, 0, 4, 2, 0]},
    "WeightedTable":            {"E": [0, 2, 0, 4, 2, 0]},
    "OrderedTableHalfDiagonal": {"E": [0, 2, 0, 4, 2, 0]},
    "Cone3DExactArea":          {"E": [2, 2, 0, 4, 2, 2], "I": [0, 2, 0, 4, 4, 0]},
}


def main(check):
    failures = 0
    print("cells (a,b): " + " ".join(f"({a},{b})" for a, b in CELLS))
    for make in H.HOSTS:
        host = make(4)
        if host.name not in EXPECTED:
            continue
        for side, expected in EXPECTED[host.name].items():
            sites, links, pad = sheet(host, side)
            counts = [nonreal(transfer_numerator(sites, host.vol, links, [pad(a)], [pad(b)]))[1] for a, b in CELLS]
            ok = counts == expected
            failures += not ok
            label = host.name + ("" if len(EXPECTED[host.name]) == 1 else f" {side} sheet")
            print(f"{'ok ' if ok else 'BAD'} {label}: distinct non-real zeros {counts}")
    rng = random.Random(20261205)
    worst = 0
    for _ in range(200):
        sites, vol, links = random_tree(rng.randint(3, 9), rng)
        P, Q = rng.sample(sites, 2)
        worst = max(worst, nonreal(transfer_numerator(sites, vol, links, [P], [Q]))[1])
    ok = worst == 0
    failures += not ok
    print(f"{'ok ' if ok else 'BAD'} 200 random positive trees with point pads: most non-real zeros {worst}")
    if check and failures:
        sys.exit(f"{failures} check(s) failed")


if __name__ == "__main__":
    main("--check" in sys.argv)
