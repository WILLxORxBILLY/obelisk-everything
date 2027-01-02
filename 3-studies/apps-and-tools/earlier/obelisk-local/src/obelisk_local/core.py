"""Exact, bounded encodings. Model-specific inputs stay explicit."""

from math import gcd

from . import algebra as alg
from . import analysis, charges, memory, recovery
from .boundary import Invalid
from .orthogonal import array
from .snapshot import schema


def algebra(data):
    ops = []
    out = {"frame": alg.frame(), "order": "Products act rightmost first. i^p X^x Z^z. Cell zero on the left."}
    width = None
    if "comparison" in data:
        form = data["comparison"]
        cells = charges.charges({"comparison": form})["cell_pairs"]
        ops = charges.coordinates(list(map(charges._row, form)), cells)
        width = len(cells)
        out.update(cell_pairs=cells, checked_pairs=len(form) ** 2)
    for word in data.get("words", []):
        if isinstance(word, str):
            size = len(word)
            if set(word) - set("IXZYJ"):
                raise Invalid("Use only IXZYJ.")
            op = alg.pauli_product([word])
        else:
            size = len(word["x"])
            if len(word["z"]) != size or set(word["x"] + word["z"]) - set("01"):
                raise Invalid("Expected equal-length binary strings.")
            op = (charges._row(word["x"] or "0"), charges._row(word["z"] or "0"), word["p"])
        if width is not None and size != width:
            raise Invalid("Use the same number of cells for every word.")
        width = size
        ops.append(op)

    def public(op):
        x, z, p = op
        return {"x": charges._word(x, width), "z": charges._word(z, width), "p": p}

    products = []
    for indices in data.get("products", []):
        if any(i >= len(ops) for i in indices):
            raise Invalid("Unknown word index.")
        w = alg.I
        for i in indices:
            w = alg.mul(w, ops[i])
        # Independent check on zero and the generators of the affine phase.
        for pos in [0] + [1 << k for k in range(width or 0)]:
            j, phase = pos, 0
            for i in reversed(indices):
                j, extra = alg.act(ops[i], j)
                phase += extra
            alg.require(alg.act(w, pos) == (j, phase % 4))
        products.append(public(w))
    return dict(out, words=list(map(public, ops)), products=products)


def _decode(result):
    ids, answers = result["classes"], result["target_ids"]
    if result["collision"] is not None:
        i, j = result["collision"]
        alg.require(ids[i] == ids[j] and answers[i] != answers[j])
        return {"collision": [i, j]}
    return {"decoder": alg.factor(ids, answers)}


def compile_problem(data):
    report = analysis.analyze(data)
    current = report["current"]
    observed = current["classes"]
    result = {
        "record_ids": observed,
        "target_ids": current["target_ids"],
        "current": _decode(current),
        "scope": "Exact on supplied rows. Memory preserves future observations. Target IDs are outputs only.",
    }
    for key in ("charges", "quantum", "dynamics"):
        if key in report:
            result[key] = report[key]
    if "quantum" in report or "dynamics" in report:
        result["scope"] += (
            " Quantum bins and the transition model are supplied assumptions. Exactness begins at the record IDs."
        )
    if "probe_search" in current:
        repair = current["probe_search"].copy()
        if repair["sufficient"]:
            ids = recovery.group(
                [[r] + [data["probes"][j][i] for j in repair["one_optimum"]] for i, r in enumerate(observed)]
            )
            repair.update(record_ids=ids, decoder=alg.factor(ids, current["target_ids"]))
        result["repair"] = repair
    if "memory" in report:
        classes = report["memory"]["classes"]
        reps = memory._representatives(classes)
        m = len(reps)
        # Each action uses the same input bits.
        q = {
            "states": m,
            "state_ids": classes,
            "representatives": reps,
            "observe": alg.factor(classes, observed),
            "target": _decode(report["from_all_contexts"]),
        }
        actions = data.get("actions", [])
        if actions:
            q["actions"] = [alg.factor(classes, [classes[j] for j in a]) for a in actions]
        if "table" in data:
            table = data["table"]
            # Feed *every* original pair. Incompatible representatives cannot compile.
            bits = (m - 1).bit_length()
            keys = [u + (v << bits) for u in classes for v in classes]
            values = [classes[k] for row in table for k in row]
            q["compose"] = dict(alg.factor(keys, values), size=m, right_shift=bits)
        result["memory"] = q
    return result


def _line(pair):
    u, v = pair
    if u == v == 0:
        raise Invalid("A projective position needs a nonzero coordinate.")
    d = gcd(u, v)
    if (v or u) < 0:
        d = -d
    return u // d, v // d


def exchange(a, b, z):
    if a == b:
        return z
    r, s = a
    t, u = b
    x, y = z
    # [a b] Z [a b]^-1 up to the common determinant.
    return _line(((r * u + s * t) * x - 2 * r * t * y, 2 * s * u * x - (s * t + r * u) * y))


def projective(data):
    a, b, c, x, y, z = (_line(data[k]) for k in "abcxyz")
    if a in (b, c):
        raise Invalid("The common anchor must differ from b and c.")

    def f(t):
        return exchange(a, b, t)

    def g(t):
        return exchange(a, c, t)

    def sample(k):
        if k not in data:
            return b
        t = _line(data[k])
        p = exchange(t, f(t), g(b))
        if t in (a, b) or p == a:
            raise Invalid("Invalid sample witness.")
        return p

    p, q = sample("t"), sample("u")
    pull = z if p == b else f(exchange(a, exchange(b, p, a), z))
    push = z if q == b else exchange(a, exchange(b, q, a), f(z))
    left = f(exchange(x, y, g(pull)))
    right = exchange(f(x), f(y), push)

    def show(pt):
        return list(map(str, pt))

    return {
        "p": show(p),
        "q": show(q),
        "pull": show(pull),
        "push": show(push),
        "left": show(left),
        "right": show(right),
        "equal": left == right,
        "b_eq_c_or_z_eq_a": b == c or z == a,
        "law_at_input": (left == right) == (b == c or z == a),
        "scope": "One instance of One.Law on rational projective lines. No universal inference.",
    }


def apply_program(data):
    program = data["program"]
    roots, nodes, size = program["roots"], program["branches"], program["size"]
    shift = program.get("right_shift")
    right = data.get("right")
    if (shift is None) != (right is None) or (
        right is not None and (len(right) != len(data["ids"]) or shift != (size - 1).bit_length())
    ):
        raise Invalid("Use one right operand per input only for a binary program.")
    width = (size - 1).bit_length() * (1 if shift is None else 2)
    if any(root >= 2 + len(nodes) for root in roots):
        raise Invalid("Missing output node.")
    depths = [0, 0]
    for i, (q, yes, no) in enumerate(nodes, 2):
        if q >= width or max(yes, no) >= i:
            raise Invalid("Use existing input bits and earlier nodes only.")
        depths.append(1 + max(depths[yes], depths[no]))
        if depths[-1] > width:
            raise Invalid("Decision depth exceeds the input width.")

    def read(key, node):
        if node < 2:
            return node
        q, yes, no = nodes[node - 2]
        bit = (key >> q) & 1
        return alg.branch(bit, read(key, yes) if bit else 0, 0 if bit else read(key, no))

    outputs = []
    for i, key in enumerate(data["ids"]):
        if key >= size or (right is not None and right[i] >= size):
            raise Invalid("Input ID outside the compiled domain.")
        if right is not None:
            key += right[i] << shift
        outputs.append(sum(read(key, node) << bit for bit, node in enumerate(roots)))
    return {
        "outputs": outputs,
        "scope": "Evaluation of the supplied decisions. Check provenance against the compilation receipt.",
    }


def index(high, low=0):
    return {"type": "integer", "minimum": low, "maximum": high}


IDS = array(index(255), 256, 1)
PROGRAM = schema(
    {
        "size": index(256, 1),
        "right_shift": index(8),
        "roots": array(index(6001), 8, 1),
        "branches": array(array(index(6001), 3, 3), 6000),
    },
    "size",
    "roots",
    "branches",
)

BITS = {"type": "string", "pattern": "^[01]*$", "maxLength": 64}
FORM = schema({"x": BITS, "z": BITS, "p": {"type": "integer", "minimum": 0, "maximum": 3}}, "x", "z", "p")
LINE = array({"type": "integer", "maximum": 10**6, "minimum": -(10**6)}, 2, 2)
TOOLS = {
    "core_apply": (
        "Run a core_compile decoder, action, observation or composition on integer IDs. For composition supply a parallel right array.",
        schema({"program": PROGRAM, "ids": IDS, "right": IDS}, "program", "ids"),
        apply_program,
    ),
    "core_algebra": (
        "Compose exact signed words. J=XZ, Y=iJ. Optional comparison inserts one representative per name first. Products are index arrays. Reuse output words directly.",
        schema(
            {
                "comparison": charges.TOOLS["charges"][1]["properties"]["comparison"],
                "words": array(
                    {
                        "oneOf": [
                            {"type": "string", "pattern": "^[IXZYJ]+$", "maxLength": 64, "minLength": 1},
                            FORM,
                        ]
                    },
                    128,
                ),
                "products": array(array({"type": "integer", "minimum": 0, "maximum": 191}, 128, 1), 128),
            }
        ),
        algebra,
    ),
    "core_compile": (
        "Compile exact observations into signed binary decisions. Returns decoder or collision, minimum probe repair and closed memory under actions and both table slots. Inputs share one row order.",
        schema(analysis.FIELDS, "targets"),
        compile_problem,
    ),
    "core_exchange": (
        "Evaluate the exchange biconditional on rational lines [numerator,denominator]. Optional t,u generate samples p,q. Omission selects b. Outputs are exact decimal string pairs.",
        schema({k: LINE for k in "abcxyztu"}, *"abcxyz"),
        projective,
    ),
}
