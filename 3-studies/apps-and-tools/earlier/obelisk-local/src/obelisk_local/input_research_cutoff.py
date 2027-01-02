"""Record cutoff certificates over Q(sqrt(3)), from record-cutoffs b52ee004."""

from dataclasses import dataclass
from fractions import Fraction as F
from functools import reduce
from itertools import combinations, permutations, product
from math import gcd, isqrt

from .input_research_common import integer, require, vector
from .snapshot import schema


@dataclass(frozen=True)
class K:
    """Elements u + v*sqrt(3), with an exact real ordering."""

    u: F = F(0)
    v: F = F(0)

    def __post_init__(self):
        object.__setattr__(self, "u", F(self.u))
        object.__setattr__(self, "v", F(self.v))

    @staticmethod
    def coerce(value):
        return value if isinstance(value, K) else K(value)

    def __add__(self, other):
        z = K.coerce(other)
        return K(self.u + z.u, self.v + z.v)

    __radd__ = __add__

    def __neg__(self):
        return K(-self.u, -self.v)

    def __sub__(self, other):
        return self + (-K.coerce(other))

    def __rsub__(self, other):
        return (-self) + other

    def __mul__(self, other):
        z = K.coerce(other)
        return K(self.u * z.u + 3 * self.v * z.v, self.u * z.v + self.v * z.u)

    __rmul__ = __mul__

    def inverse(self):
        norm = self.u * self.u - 3 * self.v * self.v
        return K(self.u / norm, -self.v / norm)

    def sign(self):
        if self.v == 0:
            return (self.u > 0) - (self.u < 0)
        if self.u * self.v >= 0:
            return 1 if self.v > 0 else -1
        if self.u * self.u > 3 * self.v * self.v:
            return 1 if self.u > 0 else -1
        return 1 if self.v > 0 else -1

    def __str__(self):
        if self.v == 0:
            return str(self.u)
        op = "+" if self.v > 0 else "-"
        return f"{self.u} {op} {abs(self.v)}*sqrt(3)"


def determinant(a):
    """Row elimination over the reals of the form u + v sqrt(3) for rational u,v."""
    a = [row[:] for row in a]
    n, det = len(a), K(1)
    for j in range(n):
        i = next((i for i in range(j, n) if a[i][j] != K()), None)
        if i is None:
            return K()
        if i != j:
            a[j], a[i] = a[i], a[j]
            det = -det
        det = det * a[j][j]
        inv = a[j][j].inverse()
        for k in range(j + 1, n):
            f = a[k][j] * inv
            a[k] = [b - f * t for b, t in zip(a[k], a[j])]
    return det


ROWS = tuple(range(6))
PERMS = tuple(permutations(ROWS))
C = F(735, 1000)


def contrast_bounds(c):
    minimum = int(10000 * c / (5 + c))
    pair = int(10000 * c / 2)
    h = [int(10000 * 4 * c / (10 - abs(5 - 2 * d) + c * c + 2 * c * (d >= 3))) for d in ROWS]
    return minimum, pair, h


def moment(c, minimum, pair, h):
    # Round lower bounds down before performing the historical grid test.
    g = 100000
    h2 = 10 * h[2]
    start, stop = 10 * pair, g - 2 * h2
    report = {
        "minimum_weight_1e4": minimum,
        "minimum_pair_1e4": pair,
        "distance_bounds_1e4": h,
        "no_singleton": 5 * minimum + pair > 10000,
        "same_parity": min(h[::2]) == h[2],
        "ordinary_weight": 10000 - 2 * h[4] - minimum < 2200,
        "variance": 5 * 500**2 < 2 * minimum**2,
        "cycle": 3 * c**3 + 12 * c > 10,
        "moment_intervals": max(0, stop - start),
    }
    if start >= stop:
        return {**report, "moment_gap": None}
    for t in range(start, stop):
        q = g - t
        rad = 4 * (q - h2) ** 2 - 2 * h2 * q
        if rad < 0:
            return {**report, "moment_gap": None, "unresolved_interval": t}
        b = F(q + isqrt(q * (q - 2 * h2)) + 1, 2)
        l = F(2 * (q + h2) - isqrt(rad) - 1, 4)
        u = t + 1
        if not (b < t and u < l and 2 * u - (u - b) * (l - u) / (l - b) < g * c):
            return {**report, "moment_gap": False, "unresolved_interval": t}
    return {**report, "moment_gap": True}


def paired(M, parity):
    return sum(parity[i] for i in M) % 2 == 0


def classify(cols, contrast):
    minimum, pair, h = contrast_bounds(contrast)
    # Encode each row as a binary word. A 1 in a column denotes a negative sign.
    words = [sum(1 << k for k, col in enumerate(cols) if i in col) for i in ROWS]
    parity = [(w).bit_count() % 2 for w in words]
    short = [u for u in cols if len(u) == 2]
    if any(paired(set(ROWS) - u, parity) for u in short):
        return "paired majority"
    for u, v in combinations(short, 2):
        if len(u & v) == 1 and paired(u ^ v, parity) and len({parity[i] for i in set(ROWS) - u - v}) == 1:
            return "overlapping minorities"
    # Check sum_i (p_i + p_{perm(i)}) = 2 for all permutations.
    L = [[2 * minimum if i == j else h[(words[i] ^ words[j]).bit_count()] for j in ROWS] for i in ROWS]
    for i, j in short:
        L[i][j] = L[j][i] = max(L[i][j], pair)
    for a, b, c, d, e, f in PERMS:
        if L[0][a] + L[1][b] + L[2][c] + L[3][d] + L[4][e] + L[5][f] > 20000:
            return "pair weight contradiction"
    if not short:
        for w in ROWS:
            # Negate columns to put w on the negative side, then remove w.
            edges = [(u if w in u else set(ROWS) - u) - {w} for u in cols]
            if all(sum(i in u for u in edges) == 2 for i in ROWS if i != w):
                # Distinct edges, all degrees two and five vertices force a five-cycle.
                return "five-cycle"
    return "unresolved"


J = range(5)
I = range(6)
THRESHOLD = F(69059, 100000)
S = tuple(frozenset(((k - 1) % 5, k, 5)) for k in J)
R = tuple(tuple((k + j) % 5 for j in (1, 2, 3)) for k in J)
D = 100000


def cut(V, direction, threshold, side, index):
    """Intersect a polytope given by homogeneous vertices with one halfspace."""

    def slack(p):
        return side * (threshold.denominator * sum(p[i] for i in direction) - threshold.numerator * sum(p))

    vals = {v: slack(v) for v in V}
    flag = 1 << index
    out = {v: V[v] | (0 if a else flag) for v, a in vals.items() if a >= 0}
    for v, a in vals.items():
        if a <= 0:
            continue
        for w, b in vals.items():
            if b >= 0:
                continue
            common = V[v] & V[w]
            if (common).bit_count() < 4:
                continue
            if any(u != v and u != w and V[u] & common == common for u in V):
                continue
            z = tuple(a * y - b * x for x, y in zip(v, w))
            g = reduce(gcd, z)
            out[tuple(x // g for x in z)] = common | flag
    return out


def weight_polytope(cols, ordered=False, C=THRESHOLD):
    # Start with the six probability-simplex vertices and their active facets.
    V = {tuple(int(i == j) for i in I): 63 - 2**j for j in I}
    constraints = [((i,), C / (5 + C)) for i in I]
    if not ordered:
        constraints += [(col, C / 2) for col in cols if len(col) == 2]
    for i, j in combinations(I, 2):
        d = sum((i in col) != (j in col) for col in cols)
        constraints.append(((i, j), 4 * C / (10 - abs(5 - 2 * d) + C * C + 2 * C * (d >= 3))))
    if ordered:
        # p_i >= p_j iff p_i + sum_{h != j} p_h >= 1.
        for i, j in [(0, h) for h in range(1, 5)] + [(1, 4)]:
            constraints.append(((i,) + tuple(h for h in I if h != j), F(1)))
    for k, (indices, rhs) in enumerate(constraints, 6):
        V = cut(V, indices, rhs, 1, k)
    return V


def definite(w, p):
    """Positive pivots of -W on the basis p5 e_i - p_i e5 of p-perp."""
    n = p[5]
    a = [[w[i][5] * p[j] + w[j][5] * p[i] - n * w[i][j] for j in J] for i in J]
    for k in J:
        if a[k][k] <= 0:
            return False
        for i in range(k + 1, 5):
            for j in range(i, 5):
                a[i][j] = a[k][k] * a[i][j] - a[k][i] * a[k][j]
    return True


def parse(x):
    if type(x) is int:
        return K(x)
    a, b, c = x
    require(c > 0, "Expected a positive denominator.")
    return K(F(a, c), F(b, c))


def simplex(data):
    V = [[parse(x) for x in row] for row in data["responses"]]
    n = len(V)
    w = list(map(parse, data["weights"]))
    require(
        len(w) == n and all(len(row) == n - 1 for row in V),
        "For n responses supply n weights and n-1 coordinates.",
    )
    require(
        all((1 - x * x).sign() >= 0 for row in V for x in row) and all(x.sign() > 0 for x in w),
        "Use cube coordinates and positive weights.",
    )
    total = sum(w)
    p = [t * total.inverse() for t in w]
    mean = [sum(a * b for a, b in zip(p, col)) for col in zip(*V)]
    cov = [[sum(p[i] * V[i][j] * V[i][k] for i in range(n)) for k in range(n - 1)] for j in range(n - 1)]
    c = cov[0][0]
    ok = (
        all(not m.sign() for m in mean)
        and c.sign() > 0
        and all(cov[j][k] == (c if j == k else K()) for j, k in product(range(n - 1), repeat=2))
    )
    result = {
        "zero_mean_isotropic": ok,
        "mean": list(map(str, mean)),
        "second_moment": [list(map(str, row)) for row in cov],
    }
    if ok:
        result["contrast"] = str(c)
        result["preparations"] = [
            [str(p[i] * (1 + s * V[i][j])) for i in range(n)] for j, s in product(range(n - 1), (1, -1))
        ]
    if "multipliers" in data:
        coords = list(product(range(n), range(n - 1)))
        active = [(i, j) for i, j in coords if V[i][j] * V[i][j] == K(1)]
        free = [ij for ij in coords if ij not in active]
        a = list(map(parse, data["multipliers"]))
        require(
            len(a) == len(active) and all(x.sign() > 0 for x in a),
            "Need one positive multiplier per saturated coordinate in row-major order.",
        )

        def coeff(j, i, k, l):
            return w[k] * V[j][l] * (V[j][i] * V[k][i] - 1)

        checks = []
        for k, l in coords:
            x = sum((a[t] * coeff(j, i, k, l) for t, (j, i) in enumerate(active)), K())
            checks.append(x == K() if (k, l) in free else (x * V[k][l]).sign() > 0)
        result["local_dual_stationary"] = all(checks)
        if "minor_rows" in data:
            rows = data["minor_rows"]
            require(
                len(rows) == len(free) and max(rows) < len(active) and len(set(rows)) == len(rows),
                "Supply as many distinct active row indices as free coordinates.",
            )
            matrix = [[3 * coeff(*active[t], k, l) for k, l in free] for t in rows]
            result["minor_det"] = str(determinant(matrix))
    else:
        require("minor_rows" not in data, "Provide multipliers for local analysis.")
    return result


def signs(data):
    cols = list(map(frozenset, data["negative_sets"]))
    require(
        all(len(c) == len(row) for c, row in zip(cols, data["negative_sets"])) and len(set(cols)) == 5,
        "Use five distinct sets with no repeated entries.",
    )
    require(all(len(c) < 3 or 0 in c for c in cols), "Orient balanced columns with row 0 negative.")
    c = F(data.get("threshold_1e5", 69059), 100000)
    out = {
        "classification_at_0_735": classify(cols, C),
        "classification": classify(cols, c),
        "checks": moment(c, *contrast_bounds(c)),
        "scope": "Pattern classes and individual bounds only. An unresolved interval does not refute a cutoff.",
    }
    poly = weight_polytope(cols, C=c)
    out.update(
        weight_vertices=len(poly),
        threshold=str(c),
        first_vertices=[list(map(str, v)) for v in list(poly)[:3]],
    )
    if "edge_weights" in data:
        w = [[0] * 6 for _ in I]
        for (i, j), v in zip(combinations(I, 2), data["edge_weights"]):
            w[i][j] = w[j][i] = v
        out["negative_on_vertex_perps"] = bool(poly) and all(definite(w, p) for p in poly)
    return out


value = {"anyOf": [integer(-10000, 10000), vector(integer(-10000, 10000), 3)]}
_simplex = schema(
    {
        "responses": vector(vector(value, 1, 5), 2, 6),
        "weights": vector(value, 2, 6),
        "multipliers": vector(value, 0, 30),
        "minor_rows": vector(integer(0, 29), 1, 15),
    },
    "responses",
    "weights",
)
_pattern = schema(
    {
        "negative_sets": vector(vector(integer(0, 5), 2, 3), 5),
        "threshold_1e5": integer(1, 100000),
        "edge_weights": vector(integer(1, 10000), 15),
    },
    "negative_sets",
)
ROUTES = {}
for tag in ("simplex", "local"):
    ROUTES["record_cutoffs_six_" + tag] = (
        "weighted_simplex",
        "Check cube responses and preparations over Q(sqrt(3)). Scalars are integers or [a,b,c] for (a+b sqrt(3))/c. Optional saturated dual multipliers and row minor.",
        _simplex,
        simplex,
        {"responses": [[-1], [1]], "weights": [1, 1], "multipliers": [1, 1]},
    )
for tag in ("signs", "sharp"):
    ROUTES["record_cutoffs_six_" + tag] = (
        "sign_polytope",
        "Five negative row sets on six records. Evaluate pattern classification, moment inequalities and the weight polytope at your contrast in units of 1/100000. Optional edge weights in lexicographic order.",
        _pattern,
        signs,
        {"negative_sets": [[0, 1], [0, 2], [0, 3], [0, 4], [0, 5]]},
    )
