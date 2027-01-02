"""Bounded data interfaces to the original repair, phase, packet and binary-fold calculations."""

from itertools import combinations, islice, product
from ._native.duality import fold, packets, phase, records, repair, switch
from .boundary import Invalid
from .orthogonal import array, panel
from .snapshot import schema
from .recovery import recover


def nat(top, low=0):
    return {"type": "integer", "minimum": low, "maximum": top}


LIT = {"type": "integer", "minimum": -48, "maximum": 48, "not": {"const": 0}}
CNF = array(array(LIT, 48), 128)
TRIPLE = array(nat(47), 3, 3)


def clause_masks(n, clauses):
    edges = [3 << (2 * i) for i in range(n)]
    for row in clauses:
        mask = 0
        for x in row:
            if abs(x) > n:
                raise Invalid("Literal exceeds variable count.")
            mask |= 1 << (2 * (abs(x) - 1) + int(x > 0))
        edges.append(mask)
    return edges


def as_relation(n, edges):
    return {
        "records": [i for i in range(len(edges)) for _ in range(2)],
        "targets": [0, 1] * len(edges),
        "probes": [[v for e in edges for v in (0, e >> i & 1)] for i in range(2 * n)],
    }


def components(n, edges):
    left = (1 << n) - 1
    while left:
        block = left & -left
        while True:
            prev = block
            for edge in edges:
                if block & edge:
                    block |= edge
            if prev == block:
                break
        left &= ~block
        yield from (i for i in range(n) if (block >> i) & 1)


def frontier(n, edges, order):
    # An admissible threshold repair chooses exactly one of each variable pair.
    # Keep a single suffix problem per unsatisfied clause mask, preserving counts.
    effects = [sum(1 << i for i, e in enumerate(edges) if e >> j & 1) for j in range(2 * n)]
    future = [0] * (n + 1)
    for k in reversed(range(n)):
        j = 2 * order[k]
        future[k] = future[k + 1] | effects[j] | effects[j + 1]
    live = {(1 << len(edges)) - 1: (1, 0)}
    peak = 1
    expansions = 0
    for k, i in enumerate(order):
        new = {}
        expansions += len(live)
        for state, (count, mask) in live.items():
            for bit in (0, 1):
                rem = state & ~effects[2 * i + bit]
                if rem & ~future[k + 1]:
                    continue
                candidate = mask | (bit << i)
                old, first = new.get(rem, (0, candidate))
                new[rem] = old + count, min(first, candidate)
                if len(new) > 32768:
                    raise Invalid("Exact frontier exceeded 32768 states. No verdict.")
        live = new
        peak = max(peak, len(live))
    count, witness = live.get(0, (0, 0))
    return {
        "count": count,
        "assignment": [witness >> i & 1 for i in range(n)] if count else None,
        "peak": peak,
        "expanded": expansions,
    }


def decide(data):
    n = data["variables"]
    edges = clause_masks(n, data["clauses"])
    order = data.get("order")
    if order is None:
        supports = [sum(1 << i for i in range(n) if e & (3 << (2 * i))) for e in edges[n:]]
        order = list(components(n, supports))
    if sorted(order) != list(range(n)):
        raise Invalid("Order must permute the variable indices.")
    result = frontier(n, edges[n:], order)
    result.update(
        order=order,
        satisfiable=bool(result["count"]),
        scope="Exact threshold n and assignment count. Exponential worst case.",
    )
    if data.get("parity"):
        result["parity"] = parity_probe(n, data["clauses"], True)
    if n <= 6:
        ref = recover(as_relation(n, edges))["probe_search"]
        if (ref.get("optimal_count", 0) if ref["minimum"] == n else 0) != result["count"]:
            raise Invalid("Probe and frontier results disagree.")
        result["probe_search"] = ref
    return result


def bounded_refutation(clauses, width):
    # Saturate width-limited resolution. Discard tautologies and supersets.
    pool = set()
    for c in clauses:
        if not c:
            return True
        if len(c) <= width and all(-x not in c for x in c):
            pool.add(c)
    # Only a single complementary pair can give a non-tautological resolvent.
    # Pop short clauses first. A known subset already suffices.
    by_literal = {}
    known = set(pool)
    while pool:
        a = min(pool, key=len)
        pool.remove(a)
        for x in a:
            for b in by_literal.get(-x, ()):
                r = (a - {x}) | (b - {-x})
                if not r:
                    return True
                if len(r) > width or r in known or any(-t in r for t in r):
                    continue
                if any(frozenset(c) in known for k in range(1, len(r)) for c in combinations(r, k)):
                    continue
                known.add(r)
                pool.add(r)
            by_literal.setdefault(x, []).append(a)
    return False


def tests(n, rows):
    cs = [frozenset(row) for row in rows]
    counts = [sum((i in c) - (-i in c) for c in cs) for i in range(1, n + 1)]
    majority = [x >= 0 for x in counts]
    probes = []
    for assignment in ([False] * n, [True] * n, majority, [not x for x in majority]):
        probes.append(int(all(any(assignment[abs(x) - 1] == (x > 0) for x in c) for c in cs)))
    for width in range(1, 5):
        probes.append(int(bool(probes[-1] and width > 1) or bounded_refutation(cs, width)))
    return probes


def parity_probe(n, rows, merge=False):
    """Extract entailed XORs, then use the original Obelisk binary elimination with witnesses."""
    from .charges import _eliminate

    cs = {frozenset(row) for row in rows}
    cs = {c for c in cs if not any(-x in c for x in c)}
    if merge:
        # Resolve only literal twins. Adding all their resolvents once is polynomial.
        cs |= {c - {x} for c in cs for x in c if (c - {x}) | {-x} in cs}
    blocks = {}
    for c in cs:
        support = sum(1 << (abs(x) - 1) for x in c)
        parity = sum(x < 0 for x in c) % 2
        k = (support, parity)
        blocks[k] = blocks.get(k, 0) + 1
    equations = []
    for (mask, forbidden), count in sorted(blocks.items()):
        if mask == 0 or count == 1 << (mask.bit_count() - 1):
            # Mask 0 from an empty clause always forbids zero.
            equations.append(mask | ((1 - forbidden) << n))
    pivots = _eliminate(equations)
    row = pivots.get(n)
    return {
        "refuted": bool(row),
        "equations": [[v & ((1 << n) - 1), v >> n] for v in equations],
        "contradiction_rows": [i for i in range(len(equations)) if row and (row[1] >> i) & 1],
    }


def affine(data):
    """Detect support blocks that forbid an affine hyperplane, with exact GF(2) certificates."""
    from .charges import _eliminate, _kernel

    n = data["variables"]
    clause_masks(n, data["clauses"])
    groups = {}
    for row in data["clauses"]:
        c = set(row)
        if any(-x in c for x in c):
            continue
        support = sum(1 << (abs(x) - 1) for x in c)
        forbidden = sum(1 << (abs(x) - 1) for x in c if x < 0)
        groups.setdefault(support, set()).add(forbidden)
    equations = []
    skipped = []
    for mask, values in sorted(groups.items()):
        k = mask.bit_count()
        if len(values) == 1 << k:
            equations.append((0, 1, mask))
            continue
        if len(values) * 2 == 1 << k:
            base = min(values)
            basis = _eliminate(sorted(v ^ base for v in values))
            if len(basis) == k - 1:
                normal = next(x for x in _kernel(basis, n) if x & mask)
                equations.append((normal, 1 ^ ((normal & base).bit_count() % 2), mask))
                continue
        skipped.append(mask)
    pivots = _eliminate([x | y << n for x, y, _ in equations])
    out = {
        "equations": [list(r) for r in equations],
        "skipped_supports": skipped,
        "rank": len(pivots) - (n in pivots),
        "scope": "Original binary elimination on exact affine blocks. Each row is [mask,right side,source support].",
    }
    if n in pivots:
        out.update(
            verdict="unsatisfiable",
            count=0,
            contradiction_rows=[i for i in range(len(equations)) if pivots[n][1] >> i & 1],
        )
    elif skipped:
        out.update(verdict="unknown")
    else:
        assignment = [pivots.get(i, (0,))[0] >> n for i in range(n)]
        assert all(any(assignment[abs(x) - 1] == (x > 0) for x in row) for row in data["clauses"])
        out.update(verdict="satisfiable", assignment=assignment, count=1 << (n - len(pivots)))
    return out


def study(data):
    n = data["variables"]
    cases = data["formulas"]
    if sum(map(len, cases)) > 8500:
        raise Invalid("Use at most 8500 clauses per batch.")
    values = []
    labels = []
    for rows in cases:
        edges = clause_masks(n, rows)
        res = frontier(n, edges[n:], list(range(n)))
        labels.append(int(res["count"] > 0))
        values.append(tests(n, rows))
    names = ["zeros", "ones", "majority", "opposite", "refute_1", "refute_2", "refute_3", "refute_4"]
    if data.get("parity"):
        names += ["xor", "twin_xor"]
        for v, rows in zip(values, cases):
            v.extend(int(parity_probe(n, rows, mode)["refuted"]) for mode in (False, True))
    if data.get("affine"):
        names.append("affine_refutation")
        for v, rows in zip(values, cases):
            v.append(int(affine({"variables": n, "clauses": rows})["verdict"] == "unsatisfiable"))
    cols = list(map(list, zip(*values)))
    output = panel({"tests": cols, "target": labels})
    output.update(test_names=names, tests=cols, target=labels)
    return output


def decompose(clauses):
    """Condition shared vertices, then use the original simultaneous solver per independent piece."""
    rows, pts, (r, t, o, s, left, right), variables = repair.compile_records(clauses)
    if len(variables) > 10:
        raise Invalid("For decomposition use at most ten distinct variables.")
    for fixed, q in (
        ({i for i, p in enumerate(pts) if p[0] == repair.b}, left),
        ({i for i, p in enumerate(pts) if p[1] == repair.a}, right),
    ):
        graph = repair.residual(rows, fixed)
        assert s in graph[r] and q in graph[r] and q in graph[s] and repair.unilateral(rows, fixed) is None
    assert all(repair.matches(repair.a, repair.b, [pts[i] for i in row], False) for row in rows)
    # r,t,o form a triangle. The last record forces s != r. As s != o, s=t.
    pins = {r: 0, t: 1, o: 2, s: 1, s + 1: 0}
    for x, y in variables.values():
        pins.update({x: 0, y: 1})
    parents = list(range(len(pts)))

    def root(x):
        while x != parents[x]:
            parents[x] = parents[parents[x]]
            x = parents[x]
        return x

    for row in rows:
        free = [i for i in row if i not in pins]
        for i in free[1:]:
            parents[root(i)] = root(free[0])
    groups = {}
    for row in rows:
        key = next((root(i) for i in row if i not in pins), -1)
        groups.setdefault(key, []).append(row)
    blocks = []
    for group in groups.values():
        keys = {i for row in group for i in row}
        local = {i: j for j, i in enumerate(sorted(keys - pins.keys()), 3)}
        blocks.append((group, sorted(keys & pins.keys()), local, {}))
    for bits in product((0, 1), repeat=len(variables)):
        for (x, y), bit in zip(variables.values(), bits):
            pins[x], pins[y] = bit, 1 - bit
        solution = {i: repair.CELLS[v] for i, v in pins.items()}
        for group, boundary, local, cache in blocks:
            key = tuple(pins[i] for i in boundary)
            if key not in cache:
                ids = local | dict(zip(boundary, key))
                triples = [tuple(ids[i] for i in row) for row in group]
                cache[key] = (
                    None
                    if any(len(set(row)) != 3 for row in triples)
                    else repair.simultaneous([(0, 1, 2), *triples], 3 + len(local))
                )
            witness = cache[key]
            if witness is None:
                break
            solution.update({i: witness[j] for i, j in local.items()})
        else:
            result = [solution[i] for i in range(len(pts))]
            assert all(repair.matches(repair.a, repair.b, [result[i] for i in row]) for row in rows)
            return rows, pts, result, dict(zip(variables, map(bool, bits)))
    return rows, pts, None, None


def native(data):
    clauses = data["clauses"]
    split = data.get("decompose", False)
    rows, pts, answer, values = decompose(clauses) if split else repair.run(clauses)
    g, palette, (s, bar), variables = switch.compile_formula(
        [[(abs(i) - 1, i < 0) for i in row] for row in clauses]
    )
    modes = []
    for bit in range(2):
        pins = [*zip(palette, range(3)), (s, bit)]
        if split:
            if bit and values is None:
                continue
            pins.extend((x, int(values[i + 1]) if bit else 0) for i, (x, _) in variables.items())
        colors = switch.coloring(g, pins)
        if split and colors is None:
            raise Invalid("Missing phase witness for the supplied repair.")
        if colors is not None:
            normalized, click, raw = phase.compare(g, colors, palette[0], bar)
            modes.append(dict(switch=bit, normalized=str(normalized), click=str(click), raw=str(raw)))
    if (len(modes) == 2) != (answer is not None):
        raise Invalid("Phase and repair disagree.")
    out = {
        "search": "conditioned components, phase witness uses repair assignment"
        if split
        else "original independent searches",
        "minimum_interior": int(answer is None),
        "assignment": {str(k): v for k, v in values.items()} if values is not None else None,
        "names": len(pts),
        "records": len(rows),
        "phase_modes": modes,
        "forced_positive": len(modes) == 1,
        "scope": "Exact modeled click probabilities and calibrated response. Search can take exponential time.",
    }
    if data.get("witness"):
        out.update(
            triples=[list(t) for t in rows],
            supplied=[(repair.C, repair.A, repair.B, repair.I).index(p) for p in pts],
            repaired=[repair.CELLS.index(p) for p in answer] if answer is not None else None,
        )
    return out


def triple(data):
    n = data["labels"]
    try:
        r = fold.solve(n, data["triples"], data.get("tree"))
        result = dict(count=r.count, rank=r.rank, width=r.width, peak=r.max_states, span_rank=len(r.span))
        if r.count:
            result.update(classes=r.classes(), example=list(r.colors(r.samples[0])))
            if "pair" in data:
                x = r.witness(*data["pair"])
                result["separating_witness"] = None if x is None else list(x)
        return result
    except (ValueError, TypeError, IndexError):
        raise Invalid("Invalid label, triple, pair or fold tree.") from None


def endpoint(data):
    try:
        return records.reconstruct([[a, b, *map(str, row)] for a, b, *row in data["records"]])
    except (ValueError, ZeroDivisionError):
        raise Invalid("Check depths, seeds and triple labels.") from None


def packet(data):
    try:
        if "triples" in data:
            if "packets" in data or "baseline" in data or "q" not in data:
                raise ValueError
            record = packets.reduction(data["q"], data["triples"], data.get("uniform", True))
        else:
            if "q" in data or "uniform" in data:
                raise ValueError
            ps = {
                str(i): dict(hits=list(map(str, p["hits"])), early=p["early"], sign=p["sign"])
                for i, p in enumerate(data["packets"])
            }
            record = dict(
                counters=sorted(set(x for p in ps.values() for x in p["hits"])),
                packets=ps,
                baseline=list(map(str, data["baseline"])),
            )
        if sum(1 for _ in islice(packets.histories(record), 513)) > 512:
            raise Invalid("More than 512 compatible histories.")
        return packets.report(record, data.get("mode", "early"), data["n"])
    except (KeyError, ValueError) as e:
        if isinstance(e, Invalid):
            raise
        raise Invalid(
            "Supply either q and triples, or packets and a valid baseline. Check n and mode."
        ) from None


DEPTH = {"type": "string", "pattern": "^[0-9]{1,12}(/[1-9][0-9]{0,11}|[.][0-9]{1,12})?$", "maxLength": 26}
P = schema(
    {
        "hits": array(nat(127), 128, 1),
        "early": {"type": "boolean"},
        "sign": {"enum": [-1, 1], "type": "integer"},
    },
    "hits",
    "early",
    "sign",
)
TOOLS = {
    "affine_cnf": (
        "Detect exact affine structure among clauses sharing variables. Solve covered systems with Obelisk binary elimination. Return unknown for uncovered blocks unless a contradiction is already certified.",
        schema({"variables": nat(48, 1), "clauses": CNF}, "variables", "clauses"),
        affine,
    ),
    "probe_sat": (
        "Exact CNF threshold repair by variable-pair folding. Signed literals starting at one. Optional zero-based order. Cross-check against recovery for up to six variables.",
        schema(
            {
                "variables": nat(48, 1),
                "parity": {"type": "boolean"},
                "clauses": CNF,
                "order": array(nat(47), 48),
            },
            "variables",
            "clauses",
        ),
        decide,
    ),
    "duality_study": (
        "Run both finite objectives on supplied CNFs. Learn a minimum decoder and find opposite examples that defeat growing fixed polynomial test panels. Exact labels cost exponential time.",
        schema(
            {
                "variables": nat(16, 1),
                "affine": {"type": "boolean"},
                "parity": {"type": "boolean"},
                "formulas": array(CNF, 256, 1),
            },
            "variables",
            "formulas",
        ),
        study,
    ),
    "joint_repair": (
        "Original 3-CNF joint endpoint repair, three-color switch and exact phase comparison. Each row contains three nonzero signed literals. Optional witness uses C,A,B,I as 0,1,2,3.",
        schema(
            {
                "clauses": array(array(LIT, 3, 3), 32),
                "witness": {"type": "boolean"},
                "decompose": {"type": "boolean"},
            },
            "clauses",
        ),
        native,
    ),
    "binary_fold": (
        "Count three-label codes for arbitrary triples. Supply an optional nested binary tree of label indices, and a pair to test forced equality.",
        schema(
            {"labels": nat(16, 3), "triples": array(TRIPLE, 96, 1), "tree": {}, "pair": array(nat(15), 2, 2)},
            "labels",
            "triples",
        ),
        triple,
    ),
    "endpoint_records": (
        "Reconstruct exact overlapping records. Rows [a,b,x,y,z] use rational depth strings and integer labels. Returns counts and equality classes.",
        schema(
            {
                "records": array(
                    {
                        "type": "array",
                        "minItems": 5,
                        "maxItems": 5,
                        "prefixItems": [DEPTH, DEPTH, nat(11), nat(11), nat(11)],
                    },
                    48,
                    1,
                )
            },
            "records",
        ),
        endpoint,
    ),
    "packet_histories": (
        "Compute extrema and minimum additional packet inspections. Supply integer counter hits per packet and baseline indices, or q and triples on 3q elements. n is calibration capacity.",
        schema(
            {
                "packets": array(P, 18, 1),
                "baseline": array(nat(17), 18),
                "q": nat(5, 1),
                "triples": array(TRIPLE, 24),
                "uniform": {"type": "boolean"},
                "n": nat(100000, 2),
                "mode": {"enum": ["neutral", "early", "signed"]},
            },
            "n",
        ),
        packet,
    ),
}
