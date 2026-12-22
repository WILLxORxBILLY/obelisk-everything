"""Causal and essential-class arithmetic adapted from b52ee004."""

from collections import Counter
from itertools import combinations, product
from math import isqrt as sqrt

import numpy as np

from .input_research_common import integer, obj, require, vector
from .snapshot import schema


def local_spaces():
    spaces = {frozenset([0])}
    for mask in range(1, 16):
        spaces |= {space | {x ^ mask for x in space} for space in spaces}
    return spaces


def commutes(a, b):
    cross = ((a & 3) & (b >> 2)) ^ ((b & 3) & (a >> 2))
    return (cross).bit_count() % 2 == 0


def carrier(space):
    radical = [a for a in space if all(commutes(a, b) for b in space)]
    return sqrt(len(space) * len(radical))


COORDINATES = list(combinations(range(6), 2))
STANDARD = sum(1 << j for j, (a, b) in enumerate(COORDINATES) if a // 2 == b // 2)
PETERSEN = (
    [(i, (i + 1) % 5) for i in range(5)]
    + [(5 + i, 5 + (i + 2) % 5) for i in range(5)]
    + [(i, i + 5) for i in range(5)]
)


def wedge(a, b):
    def coefficient(i, j):
        return (((a >> i) & (b >> j)) ^ ((a >> j) & (b >> i))) & 1

    return sum(coefficient(i, j) << slot for slot, (i, j) in enumerate(COORDINATES))


def pairing(a, b):
    return sum((((a >> i) & (b >> (i + 1))) ^ ((b >> i) & (a >> (i + 1)))) & 1 for i in (0, 2, 4)) % 2


def form_assignments(edges, planes, extensions, first_only=False):
    vertices = range(max(max(pair) for pair in edges) + 1)
    incidence = [[i for i, ends in enumerate(edges) if v in ends] for v in vertices]
    assert all(len(row) == 3 for row in incidence)
    initial = [0] * len(edges)
    for edge, axis in zip(incidence[0], (0, 2, 4)):
        initial[edge] = wedge(1 << axis, 2 << axis)
    visits = Counter()

    def count(labels):
        holes = [[e for e in row if labels[e] == 0] for row in incidence]
        pending = [(len(row), v) for v, row in enumerate(holes) if row]
        if not pending:
            return 1
        size, vertex = min(pending)
        visits[size] += 1
        require(sum(visits.values()) < 180000, "Form enumeration exceeded 180000 visits.")
        remainder = STANDARD
        for e in incidence[vertex]:
            remainder ^= labels[e]
        if size == 1:
            candidates = [(remainder,)] if remainder in planes else []
        else:
            assert size == 2  # graph connected, starting from a completed root
            candidates = extensions[STANDARD ^ remainder]
        total = 0
        for values in candidates:
            updated = labels.copy()
            for edge, value in zip(holes[vertex], values):
                updated[edge] = value
            if any(
                updated[a] and updated[b] and updated[c] and updated[a] ^ updated[b] ^ updated[c] != STANDARD
                for a, b, c in incidence
            ):
                continue
            total += count(updated)
            if first_only and total:
                break
        return total

    return count(initial), visits


def monos(n, d):
    if n == 1:
        yield (d,)
        return
    for k in range(d + 1):
        for r in monos(n - 1, d - k):
            yield (k,) + r


def sq1_mono(m):  # derivation, Sq1 x = x^2: Sq1 x^k = k x^{k+1}
    out = {}
    for i, k in enumerate(m):
        if k % 2:
            t = list(m)
            t[i] += 1
            t = tuple(t)
            out[t] = out.get(t, 0) ^ 1
    return {k for k, v in out.items() if v}


def rank(rows):
    rows = [r for r in rows if r]
    piv = {}
    basis = []
    for r in rows:
        r = set(r)
        while r:
            p = max(r)
            if p in piv:
                r ^= piv[p]
            else:
                piv[p] = r
                basis.append(r)
                break
    return basis


def restrict(poly, n, l):
    # substitute x_j = sum of others along l: pick pivot j (largest index with l_j=1), x_j = sum_{i!=j, l_i} x_i
    j = max(i for i in range(n) if l[i])
    others = [i for i in range(n) if l[i] and i != j]
    res = {}
    for m in poly:
        # expand (sum others)^{m_j} over F2: multinomial mod 2
        terms = {tuple(0 for _ in range(n)): 1}
        for _ in range(m[j]):
            new = {}
            for t in terms:
                for o in others:
                    u = list(t)
                    u[o] += 1
                    u = tuple(u)
                    new[u] = new.get(u, 0) ^ 1
            terms = {k: 1 for k, v in new.items() if v}
        base = list(m)
        base[j] = 0
        for t in terms:
            u = tuple(base[i] + t[i] for i in range(n))
            res[u] = res.get(u, 0) ^ 1
    return frozenset(k for k, v in res.items() if v)


def solve_f2(rows, ncols, target_row):
    # find z (set of cols) with rows·z = 0 and target·z = 1; rows as int bitmasks
    # Gaussian elimination on [rows; target] seeking combination: dual approach:
    # z exists iff target not in span(rows). Find z via nullspace of rows not orthogonal to target.
    piv = {}
    for r in rows:
        x = r
        while x:
            p = x.bit_length() - 1
            if p in piv:
                x ^= piv[p]
            else:
                piv[p] = x
                break
    t = target_row
    while t:
        p = t.bit_length() - 1
        if p in piv:
            t ^= piv[p]
        else:
            break
    if t == 0:
        return None
    # reduce piv to RREF to get nullspace basis
    cols = sorted(piv)
    for p in cols:
        for q in cols:
            if q != p and (piv[q] >> p) & 1:
                piv[q] ^= piv[p]
    free = [c for c in range(ncols) if c not in piv]
    best = None
    for fcol in free:
        z = {fcol}
        for p, r in piv.items():
            if (r >> fcol) & 1:
                z.add(p)
        if sum((target_row >> c) & 1 for c in z) % 2 == 1 and (best is None or len(z) < len(best)):
            best = z
    return best


def network(data):
    edges = [tuple(sorted(e)) for e in data["edges"]]
    n = max(map(max, edges)) + 1
    require(len(set(edges)) == len(edges) and all(a < b for a, b in edges), "Expected a simple graph.")
    require(
        all(sum(v in e for e in edges) == 3 for v in range(n)),
        "Use a cubic graph with contiguous vertex numbers from zero.",
    )
    seen = {0}
    for _ in range(n):
        for a, b in edges:
            if a in seen or b in seen:
                seen.update([a, b])
    require(len(seen) == n, "Expected a connected graph.")
    planes = {wedge(a, b) for a in range(64) for b in range(a) if pairing(a, b)}
    extensions = {
        p: [(q, STANDARD ^ p ^ q) for q in sorted(planes) if STANDARD ^ p ^ q in planes] for p in planes
    }
    cuts = [
        sum(((mask >> a) ^ (mask >> b)) & 1 for a, b in edges)
        for mask in range(1 << n)
        if mask.bit_count() % 2
    ]
    count, visits = form_assignments(edges, planes, extensions, first_only=True)
    return {
        "odd_cut": min(cuts),
        "odd_subsets": len(cuts),
        "root_fixed_completion": bool(count),
        "visits": [visits[1], visits[2]],
    }


def square(weights):
    """Bell mixture with arbitrary weights. Exact integer numerators before diagonalization."""
    require(sum(weights) > 0, "Provide nonzero Bell weights.")
    matrices = []
    spectra = []
    for a, b, c, d in [(0, 1, 2, 3), (0, 2, 1, 3), (0, 3, 1, 2)]:
        rho = np.zeros((16, 16), dtype=np.int64)
        for (s, t), w in zip(product(range(2), repeat=2), weights):
            v = np.zeros(16, dtype=np.int64)
            for i, j in product(range(2), repeat=2):
                bits = {a: i, b: i ^ s, c: j, d: j ^ s}
                v[sum(bits[k] << (3 - k) for k in range(4))] = (-1) ** (t * (i + j))
            rho += w * np.outer(v, v)
        matrices.append(rho)
        eig = []
        for b in range(4):
            # Partial transpose of a singleton subsystem.
            m = rho.reshape([2] * 8).swapaxes(b, b + 4).reshape((16, 16))
            eig.append(np.linalg.eigvalsh(m / (4 * sum(weights))).round(13).tolist())
        spectra.append(eig)
    return {
        "identical_pairings": all(np.array_equal(m, matrices[0]) for m in matrices),
        "singleton_pt_spectra": spectra,
    }


def controls(data, spaces):
    out = {}
    if "logical" in data:
        logical = {0}
        for x in data["logical"]:
            logical |= {y ^ x for y in logical}
        qubit = [s for s in spaces if carrier(s) <= 2]
        out["bell_qubit_pair_feasible"] = any(
            logical <= {(a & 3) | ((a ^ b) & 12) for a, b in product(left, right) if (a & 3) == (b & 3)}
            for left, right in product(qubit, repeat=2)
        )
    if "bell_weights" in data:
        out["square"] = square(data["bell_weights"])
    if "shifts" in data:
        # Encode a Weyl permutation by (output index, exponent mod 3) on each ket.
        ops = [[((j + a) % 3, b * j % 3) for j in range(3)] for a, b in data["shifts"]]
        gram = []
        decoded = True
        for x in ops:
            row = []
            for y in ops:
                phases = Counter((d - b) % 3 for (i, b), (k, d) in zip(x, y) if i == k)
                row.append([phases[0] - phases[2], phases[1] - phases[2]])
                for j, (k, d) in enumerate(y):
                    u = next(a for a, (z, _) in enumerate(y) if z == k)
                    m, b = x[u]
                    v = next(a for a, (z, _) in enumerate(x) if z == m)
                    decoded &= v == j and (d - y[u][1] + b - x[v][1]) % 3 == 0
            gram.append(row)
        out["weyl_gram"] = gram
        out["orthogonal"] = all(
            v == [3 * int(i == j), 0] for i, row in enumerate(gram) for j, v in enumerate(row)
        )
        out["decoded_matrix_units"] = decoded
    return out


def causal(data):
    stabilizers = {0}
    for x in data["generators"]:
        stabilizers |= {y ^ x for y in stabilizers}

    def normal(x):
        return all(commutes(x >> 4, s >> 4) == commutes(x & 15, s & 15) for s in stabilizers)

    require(all(normal(x) for x in stabilizers), "Stabilizer generators must commute.")
    quotient = {min(x ^ s for s in stabilizers) for x in range(256) if normal(x)}
    spaces = local_spaces()
    costs = {s: carrier(s) for s in spaces}
    feasible = {}
    for left, right in product(spaces, repeat=2):
        price = costs[left], costs[right]
        if price in feasible or len(left) * len(right) < len(quotient):
            continue
        represented = {min(((a << 4) | b) ^ s for s in stabilizers) for a, b in product(left, right)}
        if quotient <= represented:
            feasible[price] = [sorted(left), sorted(right)]
    frontier = sorted(
        p for p in feasible if not any(q != p and q[0] <= p[0] and q[1] <= p[1] for q in feasible)
    )
    return {
        **controls(data, spaces),
        "logical_cosets": len(quotient),
        "frontier": [{"cost": list(p), "spaces": feasible[p]} for p in frontier],
    }


def essential(data):
    n, d = data["variables"], data["degree"]
    ls = data.get("hyperplanes") or [list(l) for l in product(range(2), repeat=n) if any(l)]
    require(
        all(len(l) == n and any(l) for l in ls),
        "Each hyperplane needs a nonzero normal of the indicated width.",
    )
    image = rank([sq1_mono(m) for m in monos(n, d)])
    cols = [{(i, e) for i, l in enumerate(ls) for e in restrict(b, n, l)} for b in image]
    exhaustive = len(set(map(tuple, ls))) == 2**n - 1
    out = {
        "class_dimension": len(image),
        "kernel_dimension": len(image) - len(rank(cols)),
        "all_hyperplanes": exhaustive,
    }
    if "polynomial" in data:
        poly = set()
        for m in data["polynomial"]:
            require(
                len(m) == n and sum(m) == d, "Each input monomial must have the supplied degree and width."
            )
            poly ^= sq1_mono(m)
        out.update(sq1=[list(t) for t in sorted(poly)], vanishes=[not restrict(poly, n, l) for l in ls])
    return out


def klein(data):
    # Bilinear cocycle on the given rank-two subgroup.
    mat = data["omega"]
    n = len(mat)
    u, w = data["basis"]
    require(
        u != w and max(u, w) < 2**n and all(len(row) == n for row in mat),
        "Expected a square matrix and independent basis masks.",
    )
    v = (0, u, w, u ^ w)
    o = [
        [
            sum(((x >> i) & 1) * ((y >> j) & 1) * mat[i][j] for i, j in product(range(n), repeat=2)) % 2
            for y in v
        ]
        for x in v
    ]

    def sq(a, b, c):
        return ((o[b][c] - o[a ^ b][c] + o[a][b ^ c] - o[a][b]) // 2) % 2

    def f(a, b, c, d, e):
        return o[a][b] * sq(c, d, e)

    def faces(t):
        return [t[1:]] + [t[:i] + (t[i] ^ t[i + 1],) + t[i + 2 :] for i in range(len(t) - 1)] + [t[:-1]]

    def df(t):
        return sum((-1) ** i * f(*x) for i, x in enumerate(faces(t)))

    t6 = list(product(range(4), repeat=6))
    t5 = {t: i for i, t in enumerate(product(range(4), repeat=5))}
    rows = [0] * len(t5)
    target = 0
    for i, x in enumerate(t6):
        for face in faces(x):
            rows[t5[face]] ^= 1 << i
        if df(x) // 2 % 2:
            target |= 1 << i
    z = solve_f2(rows, len(t6), target)
    out = {"omega_on_basis_group": o, "anticommute": o[1][2] != o[2][1], "nontrivial": z is not None}
    if z is not None:
        terms = [t6[i] for i in sorted(z)]
        total = sum(df(t) for t in terms)
        require(
            total % 4 == 2 and all(c % 2 == 0 for c in Counter(y for x in terms for y in faces(x)).values()),
            "Cycle check failed.",
        )
        out.update(cycle=[list(t) for t in terms], sum_mod_four=total % 4)
    else:
        piv = {}
        for x in product(range(4), repeat=3):
            mask = 0
            for a, b in faces(x):
                mask ^= 1 << (4 * a + b)
            val = sq(*x)
            while mask:
                p = mask.bit_length() - 1
                if p not in piv:
                    piv[p] = (mask, val)
                    break
                mask ^= piv[p][0]
                val ^= piv[p][1]
            require(mask or not val, "No primitive for this restriction.")
        kap = 0
        for p in sorted(piv):
            mask, b = piv[p]
            kap |= ((b + (mask & kap).bit_count()) % 2) << p

        def primitive(a, b, c, d):
            return o[a][b] * ((kap >> (4 * c + d)) & 1)

        require(all((sum(primitive(*t) for t in faces(x)) - f(*x)) % 2 == 0 for x in t5), "Primitive failed.")
        out["kappa_support"] = [[i // 4, i % 4] for i in range(16) if (kap >> i) & 1]
    return out


bit = integer(0, 1)
ROUTES = {
    "causal_boundary_rigidity_check": (
        "pauli_frontier",
        "Full-algebra carrier minima for two local two-qubit Pauli systems. Generator byte = left nibble then right. Each nibble is ZZXX bits.",
        schema(
            {
                "generators": vector(integer(0, 255), 0, 8),
                "logical": vector(integer(0, 15), 1, 4),
                "bell_weights": vector(integer(0, 10000), 4),
                "shifts": vector(vector(integer(0, 2), 2), 1, 9),
            },
            "generators",
        ),
        causal,
        {
            "generators": [51, 204],
            "logical": [1, 2],
            "bell_weights": [1, 1, 1, 1],
            "shifts": [[0, 0], [1, 2]],
        },
    ),
    "causal_boundary_rigidity_petersen": (
        "cubic_network",
        "Three-copy edge forms on any connected simple cubic graph with up to 12 vertices, stopping after the first completion.",
        obj(edges=vector(vector(integer(0, 11), 2), 6, 18)),
        network,
        {"edges": [[i, j] for i in range(3) for j in range(3, 6)]},
    ),
    "essential_classes_essential": (
        "essential_restriction",
        "Sq1 and its restriction kernel over F2. Optional polynomial as exponent lists, hyperplanes as binary normal vectors.",
        schema(
            {
                "variables": integer(2, 4),
                "degree": integer(1, 16),
                "hyperplanes": vector(vector(bit, 2, 4), 1, 15),
                "polynomial": vector(vector(integer(0, 16), 2, 4), 1, 32),
            },
            "variables",
            "degree",
        ),
        essential,
        {"variables": 3, "degree": 5, "polynomial": [[2, 1, 2]]},
    ),
    "essential_classes_klein": (
        "klein_restriction",
        "Restrict omega cup Sq1 omega to a rank-two subgroup. Give a binary bilinear form and two nonzero independent generator masks.",
        obj(omega=vector(vector(bit, 2, 8), 2, 8), basis=vector(integer(1, 255), 2)),
        klein,
        {"omega": [[0, 0, 0], [1, 0, 0], [1, 1, 0]], "basis": [1, 2]},
    ),
}
