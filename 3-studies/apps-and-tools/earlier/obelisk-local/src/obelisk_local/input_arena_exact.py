from collections import defaultdict

"""Rational arena certificates, adapted from v6 b52ee004, excluding all CLI and file logic."""
from fractions import Fraction
from fractions import Fraction as F
from itertools import combinations, pairwise
from math import factorial

import numpy as np

from .dynamics_hosts import Cone3D, fine_pooled, generator
from .input_arena_heat import ranks
from .input_arena_spectrum import spectrum
from .input_arena_types import Q, array, integer, need, obj, out, vector

PRIME = 65537


def matvec(A, u):
    return [sum((x * y for x, y in zip(row, u) if y), F(0)) for row in A]


def defect(load, sites, n):
    out = [F(0)] * n
    for s, z in zip(sites, load):
        if not z:
            continue
        tag, i, j = s
        if i != j:
            den = 2 * (2 * i + 1)
            if i == 0:
                out[0] -= z / den
                out[1] += z / den
            elif i == n - 1:
                out[n - 2] -= z / den
                out[n - 1] += z / den
            else:
                out[i - 1] -= z / den
                out[i + 1] += z / den
        elif tag == "E" and i < n - 1:
            out[i] -= z / (2 * i + 1)
            out[i + 1] += z / (2 * i + 1)
        elif tag == "I" and i > 0:
            out[i] += z / (2 * i + 1)
            out[i - 1] -= z / (2 * i + 1)
    return out


def bonds(d):
    return [-sum(d[: j + 1]) for j in range(len(d) - 1)]


def witnesses(n):
    apex = {
        ("E", 0, 0): F(1),
        ("I", 0, 0): F(1),
        ("E", 1, 1): F(1),
        ("I", 1, 1): F(1),
        ("E", 1, 0): F(-2),
        ("I", 0, 1): F(-2),
    }
    out = [apex]
    for k in range(n - 2):
        out.append(
            {
                ("E", k + 1, k): F(1),
                ("E", k + 1, k + 1): F(-1),
                ("E", k + 2, k): F(-1),
                ("E", k + 2, k + 1): F(1),
                ("I", k, k + 1): F(1),
                ("I", k + 1, k + 1): F(-1),
                ("I", k, k + 2): F(-1),
                ("I", k + 1, k + 2): F(1),
            }
        )
    return out


def expected(n, k):
    """Return the full bond vector of plaquette k."""
    c = [F(0)] * (n - 1)
    if k == 0:
        c[:3] = [F(-17, 90), F(1, 18), F(-1, 30)]
        return c
    c[k - 1] = F(1, 2 * (2 * k + 1) * (2 * k + 3))
    c[k] = F(-(6 * k + 17), 2 * (2 * k + 3) ** 2 * (2 * k + 5))
    if k <= n - 4:
        c[k + 1] = F(6 * k + 1, 2 * (2 * k + 1) * (2 * k + 3) ** 2)
        c[k + 2] = F(-1, 2 * (2 * k + 3) * (2 * k + 5))
    else:
        assert k == n - 3
        c[k + 1] = F(6 * n - 17, 2 * (2 * n - 3) ** 2 * (2 * n - 5))
    return c


def residual(n):
    return F(
        48 * n**4 - 416 * n**3 + 1192 * n**2 - 1304 * n + 499,
        (2 * n - 7) * (2 * n - 5) ** 2 * (2 * n - 3) ** 2 * (2 * n - 1),
    )


EVEN = obj({"n": integer(4, 16), "weights": vector(Q, 15), "exchange": Q}, "n")


def even(d):
    n = d["n"]
    g = F(d.get("exchange", 0))
    need(g >= 0, "Exchange must be nonnegative.")
    h = Cone3D(n)
    law = generator(h, g)
    r = fine_pooled(h)
    w = array([d.get("weights", [1] * (n - 1))], n - 1)[0]
    images = []
    for entry in witnesses(n):
        v = [entry.get(site, F(0)) for site in h.sites]
        need(not any(matvec(r, v)), "Invalid zero-read witness.")
        images.append(bonds(defect(matvec(law, v), h.sites, n)))
    formulas = [[F(-7, 9), F(1, 9)] + [F(0)] * (n - 3)] + [expected(n, k) for k in range(n - 2)]
    rank = ranks(np.array(images, dtype=object), np.zeros((n - 1, n - 1), dtype=object))[0]
    return out(
        {
            "images": images,
            "bond_combination": w @ np.array(images, dtype=object),
            "closed_forms_match": images == formulas,
            "rank": rank,
            "boundary_residual": residual(n) if n >= 5 else None,
            "scope": "Exact images of apex and neighboring even plaquettes and actual rank. The quartic residual alone is insufficient for a general-rank proof.",
        }
    )


def modular_det(rows):
    det = 1
    for j, row in enumerate(rows):
        pivot = next((i for i in range(j, len(rows)) if rows[i][j]), None)
        if pivot is None:
            return 0
        if pivot != j:
            rows[j], rows[pivot] = rows[pivot], row
            det = -det
        row = rows[j]
        det = det * row[j] % PRIME
        inverse = pow(row[j], -1, PRIME)
        for later in rows[j + 1 :]:
            scale = later[j] * inverse % PRIME
            if scale:
                for k in range(j + 1, len(row)):
                    later[k] = (later[k] - scale * row[k]) % PRIME
    return det


def checked_polynomials(n):
    """Build exact recurrence rows and check both Bessel ODEs coefficient by coefficient."""
    exact = [[1]]
    for i in range(n):
        previous = exact[i - 1] if i else [1]
        following = [0] + [(2 * i + 1) * a for a in exact[i]]
        for j, a in enumerate(previous):
            following[j] += a
        exact.append(following)
    facts = [factorial(k) for k in range(2 * n + 1)]
    for k, polynomial in enumerate(exact):
        for j, a in enumerate(polynomial):
            assert a * (2**j * facts[j] * facts[k - j]) == facts[k + j]
            following = polynomial[j + 1] if j < k else 0
            assert 2 * (j + 1) * following == (k * (k + 1) - j * (j + 1)) * a
        if k:
            m = k - 1
            boundary = [a - b for a, b in zip(polynomial, exact[k - 1] + [0])]
            assert boundary[0] == 0
            for j, a in enumerate(boundary[1:]):
                assert a * (2**j * facts[j] * facts[m - j]) == facts[m + 1 + j]
                following = boundary[j + 2] if j < m else 0
                assert 2 * (j + 1) * following == (m * (m + 2) - j * (j + 2)) * a
    return [[a % PRIME for a in polynomial] for polynomial in exact]


def residue_det(n, polys):
    boundary = [(a - b) % PRIME for a, b in zip(polys[n], polys[n - 1] + [0])]
    assert boundary[0] == 0 and boundary[-1] != 0
    leading_inverse = pow(boundary[-1], -1, PRIME)
    modulus = [a * leading_inverse % PRIME for a in boundary[1:]]
    degree = n - 1
    rows = []
    for polynomial in polys[:degree]:
        square = [0] * (2 * len(polynomial) - 1)
        for i, a in enumerate(polynomial):
            for j, b in enumerate(polynomial):
                square[i + j] += a * b
        # The kth diagonal generator divided by x is (x p_k(x)^2)'.
        remainder = [(j + 1) * a % PRIME for j, a in enumerate(square)]
        for i in range(len(remainder) - 1, degree - 1, -1):
            leading = remainder[i]
            for j in range(degree):
                index = i - degree + j
                remainder[index] = (remainder[index] - leading * modulus[j]) % PRIME
        rows.append((remainder + [0] * degree)[:degree])
    return modular_det(rows)


def addresses(n):
    return [(i, j) for i in range(n) for j in range(i + 1)]


def difference_rows(weights, midpoint=False):
    """Independent reciprocal q-stencil or physical midpoint faces with radial w."""
    n = len(weights)
    sites = addresses(n)
    pos = {site: k for k, site in enumerate(sites)}
    rows = [[0] * len(sites) for _ in sites]
    for row, (i, j) in zip(rows, sites):
        for k, l, axis, step, sign in (
            (i + 1, j, i, 1, 1),
            (i - 1, j, i, -1, 1),
            (i, j + 1, j, 1, -1),
            (i, j - 1, j, -1, -1),
        ):
            if (k, l) not in pos:
                continue
            if midpoint:
                rate = Fraction(weights[axis + step] - weights[axis], 2 * weights[axis])
            else:
                rate = weights[axis] * step
            coefficient = sign * rate * (2 if midpoint and i == j else 1)
            row[pos[k, l]] += coefficient
            row[pos[i, j]] -= coefficient
    return rows


def apply_rows(rows, drive):
    return [sum(a * b for a, b in zip(row, drive)) for row in rows]


RESIDUE = obj({"radial": vector(Q, 12, 2), "drive": vector(Q, 78), "order": integer(2, 96)}, "radial")


def residue(d):
    w = array([d["radial"]])[0]
    need(min(w) > 0, "Give positive radial weights.")
    n = len(w)
    m = len(addresses(n))
    u = array([d.get("drive", list(range(m)))], m)[0]
    reciprocal = difference_rows([1 / x for x in w])
    physical = difference_rows(w, midpoint=True)

    def info(mat):
        return {
            "value": apply_rows(mat, u),
            "rank": ranks(np.array(mat, dtype=object), np.zeros((m, m), dtype=object))[0],
        }

    order = d.get("order", n)
    return out(
        {
            "addresses": addresses(n),
            "reciprocal": info(reciprocal),
            "midpoint": info(physical),
            "canonical_order": order,
            "residue_prime": PRIME,
            "canonical_residue": residue_det(order, checked_polynomials(order)),
            "scope": "Exact custom radial stencils. The separate Bessel recurrence and modular residue determinant use the canonical cone at the chosen order.",
        }
    )


SHEET = obj({"rings": vector(Q, 4, 2), "faces": vector(Q, 3), "prime": integer(2, 99991)}, "rings")


def sheet(d):
    import sympy as sp

    r = array([d["rings"]])[0]
    n = len(r)
    f = array([d["faces"]], n - 1)[0] if "faces" in d else (r[1:] + r[:-1]) / 2
    need(min(r) > 0 and min(f) > 0, "Use positive faces and ring weights.")
    cs = addresses(n)
    size = len(cs)
    sensor = [[F((p == k) + (q == k), 2) for p, q in cs] for k in range(n)]

    def build(interior):
        mass = [r[q if interior else p] / (2 if p == q else 1) for p, q in cs]
        law = np.full((size, size), F(0), dtype=object)
        for i, (p, q) in enumerate(cs):
            for v in [(p + 1, q), (p, q + 1)]:
                if v not in cs:
                    continue
                j = cs.index(v)
                edge = (r[q] if interior else f[p]) if v[0] > p else (f[q] if interior else r[p])
                for k, l in [(i, j), (j, i)]:
                    law[k, l] += edge / mass[l]
                    law[l, l] -= edge / mass[l]
        return law

    a, b = build(False), build(True)

    def adj(m):
        A = sp.Matrix(m.tolist())
        R = sp.Matrix(sensor)
        coeff = A.charpoly().all_coeffs()
        # adj(xI-A) by the characteristic polynomial recurrence.
        c = R
        blocks = [R]
        for q in coeff[1:-1]:
            c = c * A + q * R
            blocks.append(c)
        need((c * A + coeff[-1] * R).is_zero_matrix, "Adjugate identity failed.")
        x = sp.Symbol("x")
        reduced = sp.Poly.from_list(coeff[:-1], x, domain=sp.QQ)
        return max(
            reduced.gcd(sp.Poly.from_list([z[i, j] for z in blocks], x, domain=sp.QQ)).degree()
            for i in range(n)
            for j in range(size)
        )

    result = spectrum(
        {
            "matrix": a.tolist(),
            "second": b.tolist(),
            "read": sensor,
            "prime": d.get("prime", 101),
            "outer": list(range(size - n, size)),
        }
    )
    result.update(addresses=cs, adjugate_entry_gcd_degrees=[int(adj(a)), int(adj(b))])
    return result


def heat_rows(host):
    address = {s: tuple(sorted((host.x[s], host.y[s]))) for s in host.sites}
    fibers = defaultdict(list)
    rows = {s: defaultdict(F) for s in host.sites}
    for site, pair in address.items():
        fibers[pair].append(site)
    for (a, b), conductance in host.links.items():
        for u, v in ((a, b), (b, a)):
            rate = conductance / host.vol[u]
            rows[u][address[v]] += rate
            rows[u][address[u]] -= rate
    return fibers, rows


def face(d):
    n = d["n"]
    host = Cone3D(n)
    fibers, heat = heat_rows(host)
    q = [F(1, 2 * i + 1) for i in range(n)]
    edges = {}
    lap = defaultdict(lambda: defaultdict(F))

    def bond(a, b, weight):
        edges[a, b] = weight
        for u, v in ((a, b), (b, a)):
            lap[u][u] += weight
            lap[u][v] -= weight

    for i, j in fibers:
        parity = (-1) ** (i + j)
        if j + 1 < n:
            bond((i, j), (i, j + 1), -parity / q[i])
        if i < j:
            bond((i, j), (i + 1, j), parity / q[j])
    for i, j in fibers:
        ext, inner = heat["E", j, i], heat["I", i, j]
        scale = F((-1) ** (i + j), 2 if i == j else 1) / (q[i] * q[j])
        native = {v: scale * (ext.get(v, 0) - inner.get(v, 0)) for v in ext.keys() | inner.keys()}
        row = lap[i, j]
        assert all(native.get(v, 0) == row.get(v, 0) for v in row.keys() | native.keys())

    faces = list(combinations(range(n - 1), 2))
    assert len(faces) == len(edges) - len(fibers) + 1
    incident = defaultdict(list)
    for i, j in faces:
        cycle = [(i, j), (i + 1, j), (i + 1, j + 1), (i, j + 1), (i, j)]
        for a, b in pairwise(cycle):
            edge = tuple(sorted((a, b)))
            incident[edge].append(((i, j), 1 if a < b else -1))
    matrix = defaultdict(F)
    for edge, uses in incident.items():
        for f, orientation in uses:
            for g, other in uses:
                matrix[f, g] += (-1) ** sum(f) * orientation * other / edges[edge]
    for i, j in faces:
        f = (i, j)
        diagonal = q[i + 1] - q[i] - q[j + 1] + q[j]
        assert matrix[f, f] == diagonal < 0
    for (f, g), value in matrix.items():
        if f != g:
            assert value == -matrix[g, f]
    if n == 2:
        assert len(edges) == 2 and not faces
    if n == 3:
        assert matrix[(0, 1), (0, 1)] == -F(8, 15)

    v = array([d.get("coefficients", [1] * len(faces))], len(faces))[0] if faces else []
    need(faces or "coefficients" not in d, "No faces for n=2.")
    return out(
        {
            "faces": faces,
            "diagonal": [matrix[f, f] for f in faces],
            "face_image": [sum(x * matrix[f, g] for x, g in zip(v, faces)) for f in faces],
            "native_stencil": True,
        }
    )


FACE = obj({"n": integer(2, 10), "coefficients": vector(Q, 36)}, "n")


def rational_path(atoms, pad_mass):
    """Stieltjes recurrence on values at the atoms, with the first atom at zero."""
    previous = [F(0)] * len(atoms)
    p = [F(1)] * len(atoms)
    previous_norm = F(1)
    volumes, edges = [], []
    for degree in range(len(atoms)):
        norm = sum(w * v * v for (_, w), v in zip(atoms, p))
        volumes.append(pad_mass * p[0] ** 2 / norm)
        if degree:
            edges.append(pad_mass * abs(previous[0] * p[0]) / previous_norm)
        alpha = sum(rate * w * v * v for (rate, w), v in zip(atoms, p)) / norm
        following = [
            (rate - alpha) * v - norm / previous_norm * u for (rate, _), v, u in zip(atoms, p, previous)
        ]
        previous, p, previous_norm = p, following, norm
    return volumes, edges


PATH = obj(
    {"rates": vector(Q, 10, 2), "weights": vector(Q, 10, 2), "pad_mass": Q}, "rates", "weights", "pad_mass"
)


def path(d):
    rates, weights = array([d["rates"], d["weights"]])
    mass = F(d["pad_mass"])
    need(
        mass > 0
        and min(weights) > 0
        and sum(weights) == 1
        and rates[0] == 0
        and min(rates) == 0
        and len(set(rates)) == len(rates),
        "Specify distinct nonnegative rates starting at zero, positive normalized weights and a positive mass.",
    )
    v, c = rational_path(list(zip(rates, weights)), mass)
    return out(
        {
            "volume": v,
            "edges": c,
            "clock_multiplier": 1,
            "equilibrium": v[0] / sum(v),
            "scope": "Exact conservative path realization for supplied spectral atoms in generator units.",
        }
    )


CAP = obj(
    {
        "volumes": vector(Q, 2, 2),
        "share": Q,
        "share_error": Q,
        "tolerance": Q,
        "scale": Q,
        "gain": vector(Q, 2, 2),
        "settling": Q,
        "read_error": Q,
        "reading": Q,
    },
    "volumes",
    "share",
    "tolerance",
)


def capacity(d):
    e, i = map(F, d["volumes"])
    share = F(d["share"])
    err = F(d.get("share_error", 0))
    lo, hi = share - err, share + err
    tol = F(d["tolerance"])
    scale = F(d.get("scale", 1))
    gl, gh = map(F, d.get("gain", [1, 1]))
    settle = F(d.get("settling", 0))
    rw = F(d.get("read_error", 0))
    need(
        min(e, i, scale) > 0
        and 0 < gl <= gh
        and 0 <= lo <= hi <= 1
        and 0 <= tol < 1
        and min(settle, rw) >= 0,
        "Invalid capacity or uncertainty bounds.",
    )

    def interval(l, h):
        low = l / (1 + tol) / scale - settle
        high = h / (1 - tol) / scale + settle
        return [min(gl * low, gh * low) - rw, gh * high + rw]

    def value(p):
        return p * p / e + (1 - p) ** 2 / i

    eq = 1 / (e + i)
    spans = {
        "connected": interval(eq, eq),
        "disconnected": interval(value(max(lo, min(hi, e / (e + i)))), max(value(lo), value(hi))),
    }
    response = {"bounds": spans, "gap": spans["disconnected"][0] - spans["connected"][1]}
    if "reading" in d:
        response["memberships"] = [k for k, (l, u) in spans.items() if l <= F(d["reading"]) <= u]
    return out(response)
