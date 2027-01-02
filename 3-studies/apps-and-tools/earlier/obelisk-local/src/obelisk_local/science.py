"""New finite instances of the v6 game, sandwich, information and emergence engines."""

import re
from collections import Counter
from fractions import Fraction as F
from itertools import combinations, product
from math import log2, sqrt

from . import science_fusion as fu
from . import science_game as game
from . import science_pairing as gram
from . import science_pencil as pencil
from .boundary import Invalid


def _array(item, max_items, min_items=1):
    return {"type": "array", "minItems": min_items, "maxItems": max_items, "items": item}


def _fixed(item, n):
    return _array(item, n, n)


def _object(props, *required):
    return {"type": "object", "properties": props, "additionalProperties": False, "required": list(required)}


def _int(low, high):
    return {"type": "integer", "minimum": low, "maximum": high}


def _bits(n):
    return {"type": "string", "minLength": 1, "maxLength": n, "pattern": "^[01]+$"}


_PATTERN = r"^-?(0|[1-9][0-9]{0,5})(/[1-9][0-9]{0,5})?$"
_RATIONAL = {"anyOf": [_int(-999999, 999999), {"type": "string", "maxLength": 14, "pattern": _PATTERN}]}
_PAIR = _fixed(_RATIONAL, 2)
_MAT2 = _fixed(_PAIR, 2)
_TABLE = _array(_array(_int(0, 7), 8), 8)
_TRIPLE = _fixed(_RATIONAL, 3)


def _frac(x):
    if type(x) not in (int, str) or not re.fullmatch(_PATTERN, str(x)):
        raise Invalid("Use integers or exact rational strings with up to six digits per part.")
    return F(x)


def _vec(x):
    return [_frac(t) for t in x]


def _show(row):
    return list(map(str, row))


def _rref(rows):
    pivots = {}
    for value in rows:
        while value:
            top = value.bit_length() - 1
            if top in pivots:
                value ^= pivots[top]
            else:
                pivots[top] = value
                break
    return len(pivots)


def replicator(data):
    a = [_vec(row) for row in data["payoffs"]]
    mix = _vec(data["mix"])
    if min(mix) < 0 or sum(mix) != 1:
        raise Invalid("The mix must be a probability vector.")
    normalized = [[a[i][j] - a[j][j] for j in range(3)] for i in range(3)]
    zerosum = all(a[i][j] == -a[j][i] for i in range(3) for j in range(3))
    edges = []
    for i, j in combinations(range(3), 2):
        p, q = normalized[i][j], normalized[j][i]
        if not p and not q:
            edges.append({"edge": [i, j], "entire_edge": True})
        elif p * q > 0:
            edges.append({"edge": [i, j], "first_share": str(p / (p + q))})
    u, v, w = normalized
    point = game.cross(pencil.sub([u], [v])[0], pencil.sub([v], [w])[0])
    full = [x / sum(point) for x in point] if sum(point) else None
    full = full if full and min(full) > 0 else None
    score = game.app(a, mix)
    return {
        "fitness": _show(score),
        "field": _show(game.field(a, mix)),
        "rest": game.rest(a, mix),
        "nash": max(score) == sum(game.quad(a, mix)),
        "zero_sum": zerosum,
        "column_normalized": [_show(row) for row in normalized],
        "nonvertex_edge_rests": edges,
        "unique_interior_rest": _show(full) if full else None,
        "dependent_payoff_differences": not any(point),
    }


def ports(data):
    edges = data["edges"]
    if any(a == b for a, b in edges):
        raise Invalid("Choose distinct ports on every edge.")
    m = len(edges)
    shares = _vec(data.get("shares", ["1/2"] * m))
    if len(shares) != m or min(shares) < 0 or max(shares) > 1:
        raise Invalid("Supply one share in [0,1] per agent.")
    degree = Counter(v for e in edges for v in e)
    field = game.rep(edges, shares)
    best = m * m + 1
    moves = 0
    minima = []
    for profile in product(*edges):
        load = Counter(profile)
        cost = sum(v * v for v in load.values())
        if cost < best:
            best = cost
            minima = []
        if cost == best:
            minima.append(profile)
        moves += int(all(load[chosen] <= 1 + load[a + b - chosen] for chosen, (a, b) in zip(profile, edges)))
    return {
        "half_mix_rest": all(degree[a] == degree[b] for a, b in edges),
        "congestion_field": _show(field),
        "coordination_field": _show([-x for x in field]),
        "pure_nash_count": moves,
        "minimum_squared_load": best,
        "minimizers": len(minima),
        "one_minimizer": list(minima[0]),
        "forced_ports": [row[0] if len(set(row)) == 1 else None for row in zip(*minima)],
    }


def _pauli_product(words):
    from .algebra import pauli_product

    return pauli_product(words)


def _commute(a, b):
    return _pauli_product([a, b]) == _pauli_product([b, a])


def xor_game(data):
    masks = data["masks"]
    n = len(masks[0])
    targets = data["targets"]
    if (
        len(masks) != len(targets)
        or any(len(s) != n or set(s) - {"0", "1"} for s in masks)
        or set(targets) - {"0", "1"}
    ):
        raise Invalid("Supply equal-width binary masks and one target bit per mask.")
    eqs = [(int(row[::-1], 2), int(rhs)) for row, rhs in zip(masks, targets)]
    score, code = min((sum((a & v).bit_count() % 2 != b for a, b in eqs), v) for v in range(1 << n))
    result = {
        "maximum_satisfied": len(eqs) - score,
        "frustration": score,
        "one_assignment": format(code, f"0{n}b")[::-1],
        "uniform_success": str(F(len(eqs) - score, len(eqs))),
    }
    if "paulis" in data:
        words = data["paulis"]
        if len(words) != n or len({len(w) for w in words}) != 1 or any(set(w) - set("IXYZ") for w in words):
            raise Invalid("Use one equal-width Hermitian Pauli word per variable.")
        verified = []
        for row, b in eqs:
            selected = [w for i, w in enumerate(words) if row >> i & 1]
            verified.append(
                all(_commute(u, v) for u, v in combinations(selected, 2))
                and _pauli_product(selected) == (0, 0, b * 2)
            )
        result.update(operator_identities=verified, all_contexts_exact=all(verified))
    if "bell_axes" in data:
        if len(data["bell_axes"]) != n or any(row.bit_count() != 2 for row, _ in eqs):
            raise Invalid(
                "A Bell correlation needs one real axis per variable and exactly two terms per mask."
            )
        axes = []
        for row in data["bell_axes"]:
            x, z = _vec(row)
            norm = sqrt(x * x + z * z)
            if not norm:
                raise Invalid("Bell axes must be nonzero.")
            axes.append((float(x) / norm, float(z) / norm))
        signs = []
        for mask, b in eqs:
            a, c = [vec for j, vec in enumerate(axes) if mask >> j & 1]
            signs.append((-1) ** b * sum(x * y for x, y in zip(a, c)))
        result["bell_correlation_sum"] = sum(signs)
        result["bell_mean_success"] = min(1.0, max(0.0, 0.5 + sum(signs) / (2 * len(eqs))))
    return result


def _boundary(gens):
    from . import science_codes as codes

    c = codes.span([codes.encode(row) for row in gens])
    d = codes.perp(c, codes.BETA)
    info = {
        "order": len(c),
        "perp_order": len(d),
        "self_dual": c == d,
        "isotropic": c <= d,
        "residue_rank": codes.residue_rank(c),
    }
    if c == d:
        odd = any(codes.q(x) for x in c)
        info["odd"] = odd
        if odd:
            k = {x for x in c if codes.q(x) == 0}
            reps = sorted({min(codes.add(x, y) for y in k) for x in codes.perp(k, codes.BETA)})
            lookup = {codes.add(r, y): i for i, r in enumerate(reps) for y in k}
            info.update(
                residual=codes.residual(c),
                shadow=codes.digits(codes.shadow(c)),
                fusion_representatives=[codes.digits(x) for x in reps],
                fusion_table=[[lookup[codes.add(a, b)] for a in reps] for b in reps],
            )
    return c, info


def boundary(data):
    from . import science_codes as codes

    c, left = _boundary(data["generators"])
    result = {"first": left}
    if "other" in data:
        d, right = _boundary(data["other"])
        result.update(second=right, intersection_order=len(c & d))
        if left["self_dual"] and right["self_dual"]:
            result["annulus_count"] = len(c & d)
        if left.get("odd") and right.get("odd"):
            result["ramond_trace"] = codes.ramond_trace(c, d)
    return result


def _faces(tup, g):
    yield tup[1:]
    for k in range(len(tup) - 1):
        yield (*tup[:k], g[tup[k]][tup[k + 1]], *tup[k + 2 :])
    yield tup[:-1]


def _index(tup, n):
    x = 0
    for a in tup:
        x = x * n + a
    return x


def cocycle(data):
    # Generalization of sandwich/gapped_boundaries.py::gt_solve_gf2_coboundary.
    g, k = data["table"], data["degree"]
    n = len(g)
    if any(len(row) != n or sorted(row) != list(range(n)) or row[0] != i for i, row in enumerate(g)) or g[
        0
    ] != list(range(n)):
        raise Invalid("Supply a group table with identity 0.")
    if any(g[a][g[b][c]] != g[g[a][b]][c] for a, b, c in product(range(n), repeat=3)):
        raise Invalid("Group multiplication must be associative.")
    support = {tuple(t) for t in data["ones"]}
    if len(support) != len(data["ones"]) or any(len(t) != k or max(t) >= n for t in support):
        raise Invalid("Give distinct tuples of the selected degree within the group.")
    for t in product(range(n), repeat=k + 1):
        if sum(face in support for face in _faces(t, g)) % 2:
            return {"closed": False, "failure": list(t), "coboundary": False}
    pivots = {}
    for t in product(range(n), repeat=k):
        row, rhs = 0, int(t in support)
        for face in _faces(t, g):
            row ^= 1 << _index(face, n)
        while row:
            p = row.bit_length() - 1
            if p not in pivots:
                pivots[p] = (row, rhs)
                break
            a, b = pivots[p]
            row ^= a
            rhs ^= b
        if not row and rhs:
            return {"closed": True, "coboundary": False}
    answer = 0
    for pivot, (row, rhs) in sorted(pivots.items()):
        if (answer & row).bit_count() % 2 != rhs:
            answer |= 1 << pivot
    return {
        "closed": True,
        "coboundary": True,
        "primitive_ones": [list(t) for t in product(range(n), repeat=k - 1) if (answer >> _index(t, n)) & 1],
    }


def pairing(data):
    n = data["endpoints"]
    if n % 2:
        raise Invalid("Use an even number of endpoints.")
    if "partners" in data:
        ps = data["partners"]
        for row in ps:
            if len(row) != n or any(v >= n or v == j or row[v] != j for j, v in enumerate(row)):
                raise Invalid("Each partner list must be a fixed-point-free involution.")
    else:
        if n > 10:
            raise Invalid("Beyond ten endpoints give at most 42 explicit pairings.")
        ps = gram.nc_pairings(n)
    loops = gram.loop_table(ps)
    rank = gram.qd_rank([[gram.qd_pow_delta(v) for v in row] for row in loops])
    return {
        "basis": [list(r) for r in ps],
        "loop_counts": loops,
        "gram_rank": rank,
        "nullity": len(ps) - rank,
        "loop_weight": "sqrt(2)",
    }


def fusion(data):
    if "ring" in data:
        if "characters" in data or "radicand" in data:
            raise Invalid("Use a ring name or an explicit character table.")
        name = data["ring"]
        rows = fu.rings()[name]
    else:
        if "characters" not in data:
            raise Invalid("Supply a ring name or character rows.")
        name = "custom"
        d = data.get("radicand", 2)
        rows = [[fu.Q(_frac(x), _frac(y), d) for x, y in r] for r in data["characters"]]
    n = len(rows)
    if any(len(r) != n or r[0] != 1 for r in rows):
        raise Invalid("Require a square table with unit label in column 0.")
    if any(sum((a * b for a, b in zip(u, v)), u[0] * 0) != 0 for u, v in combinations(rows, 2)):
        raise Invalid("Character rows must be orthogonal.")
    table = []
    negative = False
    for a in range(n):
        slab = []
        for b in range(n):
            values = []
            for c in range(n):
                entry = sum(
                    (r[a] * r[b] * r[c] / sum((x * x for x in r), r[0] * 0) for r in rows), rows[0][0] * 0
                )
                if entry.b or entry.a.denominator != 1 or entry.a < 0:
                    negative = True
                values.append(repr(entry))
            slab.append(values)
        table.append(slab)
    result = fu.report(name, rows)
    result.update(
        shadow=[list(map(repr, r)) for r in fu.shadow(rows)],
        multiplicities=table,
        nonnegative_integral=not negative,
    )
    if "word" in data:
        if any(i >= n for i in data["word"]) or negative:
            raise Invalid("Products need valid labels and nonnegative integer structure constants.")
        vector = [1] + [0] * (n - 1)
        for a in data["word"]:
            vector = [sum(v * int(table[a][i][j]) for i, v in enumerate(vector)) for j in range(n)]
        result["product"] = list(map(str, vector))
    return result


def information(data):
    table = data["counts"]
    n, m = len(table), len(table[0])
    if any(len(row) != m for row in table):
        raise Invalid("Use a rectangular count table.")
    total = sum(map(sum, table))
    if total == 0:
        raise Invalid("At least one count must be positive.")
    p = [[F(x, total) for x in row] for row in table]
    rows = list(map(sum, p))
    cols = list(map(sum, zip(*p)))
    residual = [[x - rows[i] * cols[j] for j, x in enumerate(row)] for i, row in enumerate(p)]
    chi = sum(
        (residual[i][j] ** 2 / (r * c) for i, r in enumerate(rows) for j, c in enumerate(cols) if r * c), F()
    )
    # Sum over the 2x2 permanents, as in information/check.py.
    q = sum(
        (
            residual[i][j] * residual[k][l] + residual[i][l] * residual[k][j]
            for i, k in combinations(range(n), 2)
            for j, l in combinations(range(m), 2)
        ),
        F(),
    )

    def entropy(dist):
        return -sum(float(v) * log2(v) for v in dist if v)

    h1, h2, h = entropy(rows), entropy(cols), entropy(x for row in p for x in row)
    return {
        "independent": chi == 0,
        "chi_squared_divergence": str(chi),
        "permanent_sum": str(q),
        "uniform_margins": len(set(rows)) == len(set(cols)) == 1,
        "row_marginal": _show(rows),
        "column_marginal": _show(cols),
        "joint_bits": h,
        "mutual_information_bits": max(0.0, h1 + h2 - h),
        "conditional_column_bits": max(0.0, h - h1),
    }


def area(data):
    words = data["generators"]
    n = len(words)
    if any(len(w) != n or set(w) - set("IXYZ") for w in words):
        raise Invalid("Supply n Pauli generator words of width n.")
    labels = []
    for w in words:
        x, z, _ = _pauli_product([w])
        labels.append(x | (z << n))
    if _rref(labels) != n or any(not _commute(a, b) for a, b in combinations(words, 2)):
        raise Invalid("The generators must be independent and mutually commuting.")
    answers = []
    for cut in data["cuts"]:
        if len(set(cut)) != len(cut) or any(i >= n for i in cut):
            raise Invalid("Cuts list distinct zero-based site indices.")
        mask = sum((1 << i) | (1 << (n + i)) for i in cut)
        internal = n - _rref(w & ~mask for w in labels)
        external = n - _rref(w & mask for w in labels)
        crossing = n - internal - external
        answers.append(
            {
                "left_only_rank": internal,
                "right_only_rank": external,
                "crossing_rank": crossing,
                "entropy_bits": crossing // 2,
            }
        )
    return {"qubits": n, "cuts": answers}


def memory_pencil(data):
    a, b = ([_vec(row) for row in data[name]] for name in ("a", "b"))
    det = pencil.det2(pencil.sub(b, a))
    q = pencil.q(a, b)
    unit = [[1, 0], [0, 1]]
    result = {
        "commutator": [_show(row) for row in pencil.comm(a, b)],
        "separation_determinant": str(det),
        "commutator_square": str(q),
        "memory_invariant": str(pencil.inv(a, b)) if det else None,
        "spectral_action": str(pencil.action_AB(a, b)),
        "dualities": all(pencil.tr(x) == 0 and pencil.mul(x, x) == unit for x in (a, b)),
        "rank_one_idempotents": all(pencil.tr(x) == 1 and pencil.mul(x, x) == x for x in (a, b)),
    }
    if result["rank_one_idempotents"]:
        result["transition_trace"] = str(pencil.tr(pencil.mul(a, b)))
    return result


def tomography(data):
    from . import science_tomography as t

    kind = data["field"]
    width = 2 if kind == "quaternionic" else 1
    u = {"real": t.I2, "complex": None, "quaternionic": t.kron(t.Y2, t.I2)}[kind]
    matrices = t.strings(width)
    words = ["".join(w) for w in product("IXZY", repeat=width)]
    fixed = t.fixed_basis(2**width, u, matrices)
    # The conjugate action fixes or negates every Pauli word. Its tensor
    # square also fixes each product whose two local signs are negative.
    plus = {w for w, m in zip(words, matrices) if m in fixed}
    if t.rank([t.realvec(m) for m in fixed]) != len(plus):
        raise ArithmeticError("Unexpected linear dependence.")
    joint = {x + y for x in words for y in words if (x in plus) == (y in plus)}
    products = {a + b for a in plus for b in plus}
    measured = set(data.get("probes", products))
    if not measured <= joint:
        raise Invalid("Joint probes must have the correct width and be fixed by the composite symmetry.")
    measured.add("I" * (2 * width))
    return {
        "single_basis": sorted(plus),
        "single_rank": len(plus),
        "composite_rank": len(joint),
        "local_products_rank": len(products),
        "missing_local": sorted(joint - products),
        "observed_rank_including_trace": len(measured),
        "missing_after_measurement": sorted(joint - measured),
        "complete_including_trace": measured == joint,
    }


def gram_completion(data):
    a, b = (_frac(data[k]) for k in ("a", "b"))
    if abs(a) > 1 or abs(b) > 1:
        raise Invalid("Unit-vector inner products must lie in [-1,1].")
    center = a * b
    radius_sq = (1 - a * a) * (1 - b * b)
    result = {
        "center": str(center),
        "radius_squared": str(radius_sq),
        "unique": not radius_sq,
        "interval_approx": [float(center) - sqrt(radius_sq), float(center) + sqrt(radius_sq)],
    }
    if "c" in data:
        c = _frac(data["c"])
        det = radius_sq - (c - center) ** 2
        result.update(determinant=str(det), feasible=abs(c) <= 1 and det >= 0)
    return result


_PAULI = {"type": "string", "minLength": 1, "maxLength": 32, "pattern": "^[IXYZ]+$"}
_CODES = _array(_fixed(_int(0, 3), 4), 16, 0)
_SCHEMA_XOR = _object(
    {
        "masks": _array(_bits(14), 64),
        "targets": _bits(64),
        "paulis": _array(_PAULI, 14),
        "bell_axes": _array(_PAIR, 14),
    },
    "masks",
    "targets",
)
TOOLS = {
    "science_replicator": (
        "Three-strategy symmetric game. Supply a 3x3 payoff table and probability mix. Exact replicator field, Nash test and rest candidates.",
        _object({"payoffs": _fixed(_TRIPLE, 3), "mix": _TRIPLE}, "payoffs", "mix"),
        replicator,
    ),
    "science_ports": (
        "Congestion game. Each edge is an agent choosing one of two ports. Find all pure equilibrium counts, forced minima and replicator field.",
        _object({"edges": _array(_fixed(_int(0, 63), 2), 14), "shares": _array(_RATIONAL, 14)}, "edges"),
        ports,
    ),
    "science_xor": (
        "Weighted equally, each binary mask selects variables whose XOR must match its target bit. Find the classical optimum. Optional Pauli contexts or real Bell axes.",
        _SCHEMA_XOR,
        xor_game,
    ),
    "science_boundary": (
        "Self-dual code test for gapped boundaries in (Z/4)^4. Supply generators [a1,a2,b1,b2]. Optional second boundary for annulus and Ramond overlap.",
        _object({"generators": _CODES, "other": _CODES}, "generators"),
        boundary,
    ),
    "science_cocycle": (
        "Test a finite group cochain with trivial GF(2) coefficients for closure and exactness. Give multiplication table, degree and tuples valued one. Identity is 0.",
        _object(
            {"table": _TABLE, "degree": _int(2, 4), "ones": _array(_array(_int(0, 7), 4, 2), 4096, 0)},
            "table",
            "degree",
            "ones",
        ),
        cocycle,
    ),
    "science_pairing": (
        "Ising Gram matrix rank for noncrossing pairings or custom partner rows. Entries are sqrt(2) to the loop count.",
        _object({"endpoints": _int(2, 32), "partners": _array(_array(_int(0, 31), 32, 2), 42)}, "endpoints"),
        pairing,
    ),
    "science_fusion": (
        "Recover fusion multiplicities, products and stochastic shadows from a named ring or orthogonal character rows over Q(sqrt(d)). Each entry is [a,b] for a+b sqrt(d).",
        _object(
            {
                "ring": {"type": "string", "enum": list(fu.rings())},
                "characters": _array(_array(_PAIR, 6), 6),
                "radicand": {"type": "integer", "enum": [2, 3, 5, 6, 7, 10, 11, 13]},
                "word": _array(_int(0, 5), 32, 0),
            }
        ),
        fusion,
    ),
    "science_information": (
        "Joint count matrix. Compute exact chi-square divergence from independent marginals and hidden permanent sum, and numerical Shannon information in bits.",
        _object({"counts": _array(_array(_int(0, 1000000), 16), 16)}, "counts"),
        information,
    ),
    "science_area": (
        "Pure stabilizer entropies across cuts. Supply n independent commuting Pauli words and lists of retained qubit indices.",
        _object(
            {"generators": _array(_PAULI, 32), "cuts": _array(_array(_int(0, 31), 32, 0), 128)},
            "generators",
            "cuts",
        ),
        area,
    ),
    "science_pencil": (
        "Two real 2x2 rational matrices. Compare BM-012 memory invariant with the spectral action of AB and check the duality conditions.",
        _object({"a": _MAT2, "b": _MAT2}, "a", "b"),
        memory_pencil,
    ),
    "science_tomography": (
        "Which joint Pauli readings are invisible to local products? Choose two identical cells and optionally a replacement set of measured joint Pauli words.",
        _object(
            {
                "field": {"type": "string", "enum": ["real", "complex", "quaternionic"]},
                "probes": _array(_PAULI, 256, 0),
            },
            "field",
        ),
        tomography,
    ),
    "science_gram": (
        "Recover the allowed third inner product of three real unit vectors from two rational readings a,b. Test optional c for feasibility.",
        _object({"a": _RATIONAL, "b": _RATIONAL, "c": _RATIONAL}, "a", "b"),
        gram_completion,
    ),
}


def parity(data):
    from math import atanh, log

    n = data["agents"]
    lam = _frac(data["bias"])
    if abs(lam) > 1:
        raise Invalid("Parity bias must be in [-1,1].")

    def f(a):
        if a == 1:
            return 1.0
        return ((1 + a) * log2(1 + a) + (1 - a) * log2(1 - a)) / 2

    # games/parity_wyner.py, evaluated numerically in bits
    lo, hi = 0.0, 1.0
    if n > 2:
        for _ in range(50):
            m = (lo + hi) / 2
            if m * atanh(m) / log(2) < n * f(m):
                lo = m
            else:
                hi = m
    r = float(abs(lam))
    z = lo**n
    source = n * f(r ** (1 / n))
    envelope = n * f(lo) * r / z if r < z else source
    return {
        "even_probability": str((1 + lam) / 2),
        "joint_entropy_bits": n - f(r),
        "total_correlation_bits": f(r),
        "wyner_bits_estimate": envelope - f(r),
        "single_source_bits": source - f(r),
        "linear_region_ends_at_abs_bias": z,
    }


def gluing(data):
    edges = data["edges"]
    r = _vec(data["weights"])
    a, b = data["ports"]
    if a == b or any(u == v for u, v in edges) or len(r) != len(edges) or any(abs(x) > 1 for x in r):
        raise Invalid("Use distinct endpoints and one weight in [-1,1] per edge.")
    num = den = F(0)
    # games/two_port_gluing.py, fix spin zero to remove the global sign
    for rest in product([1, -1], repeat=max(a, b, max(map(max, edges)))):
        spins = (1, *rest)
        w = F(1)
        for (u, v), x in zip(edges, r):
            w *= 1 + x * spins[u] * spins[v]
        num += w * spins[a] * spins[b]
        den += w
    if not den:
        raise Invalid("No positive-weight spin configuration.")
    c = num / den
    result = {"correlation": str(c), "dual": str((1 - c) / (1 + c)) if c != -1 else None}
    if "other" in data:
        y = _frac(data["other"])
        if abs(y) > 1:
            raise Invalid("Other correlation must be in [-1,1].")
        result.update(
            series=str(c * y),
            parallel=str((c + y) / (1 + c * y)) if c * y != -1 else None,
            agreement_probability=str((1 + c * y) / 2),
        )
    return result


def transport(data):
    from . import science_transport as t

    ports = [[t.C(*_vec(x)) for x in row] for row in data["ports"]]
    cells = data["cells"]
    for a, b in cells:
        if max(a, b) >= len(ports) or t.br(ports[a], ports[b]).iszero():
            raise Invalid("Each cell needs two independent, defined ports.")
    steps = []
    for left, right in zip(cells, cells[1:] + cells[:1]):
        shared = set(left) & set(right)
        if len(shared) != 1:
            raise Invalid("Successive cells including the last and first must share one port.")
        s = shared.pop()
        steps.append((ports[sum(left) - s], ports[s], ports[sum(right) - s]))
    h = t.hol(steps)
    return {
        "holonomy": [[x.js() for x in row] for row in h],
        "trace": t.tr(h).js(),
        "determinant": t.det(h).js(),
        "projectively_flat": any(t.is_scalar(h, t.C(k)) for k in [-1, 1]),
        "quarter_turn": t.is_scalar(t.mm(h, h), t.C(-1)),
    }


_EDGE = _fixed(_int(0, 9), 2)
TOOLS.update(
    {
        "science_parity": (
            "Noisy parity law for n agents. Positive bias favors even parity. Exact parity mass and numerical Wyner common information in bits.",
            _object({"agents": _int(2, 12), "bias": _RATIONAL}, "agents", "bias"),
            parity,
        ),
        "science_gluing": (
            "Exact two-port spin correlation for a weighted network. Optionally glue to another correlation in series and parallel.",
            _object(
                {
                    "edges": _array(_EDGE, 16),
                    "weights": _array(_RATIONAL, 16),
                    "ports": _EDGE,
                    "other": _RATIONAL,
                },
                "edges",
                "weights",
                "ports",
            ),
            gluing,
        ),
        "science_transport": (
            "Exact holonomy for a closed sequence of cells sharing one port per step. Each port contains two complex coordinates represented by [real,imaginary] rationals.",
            _object({"ports": _array(_MAT2, 10, 3), "cells": _array(_EDGE, 12, 3)}, "ports", "cells"),
            transport,
        ),
    }
)
