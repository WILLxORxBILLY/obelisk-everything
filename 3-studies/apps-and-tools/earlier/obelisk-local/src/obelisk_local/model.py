"""Enumerate a bounded, declarative finite model and apply exact recovery."""

from itertools import product

from .boundary import Invalid
from .recovery import recover

_LIMIT = 2**31 - 1
_ARITY = dict.fromkeys(("eq", "ne", "lt", "le", "and", "or", "xor", "add", "sub", "mul", "mod"), 2)
_ARITY.update({"if": 3, "not": 1})
_FIELDS = {"domains", "records", "target", "constraints", "probes"}
_SCALAR = {
    "anyOf": [
        {"type": "integer", "minimum": -_LIMIT, "maximum": _LIMIT},
        {"type": "boolean"},
        {"type": "string", "maxLength": 64},
    ]
}


def _seq(values, maximum, minimum=0):
    if type(values) is not list or not minimum <= len(values) <= maximum:
        raise Invalid(f"Expected an array of length {minimum} through {maximum}.")
    return values


def _bounded(value):
    if type(value) is not int or abs(value) > _LIMIT:
        raise Invalid("Integer magnitude exceeds 2147483647.")
    return value


def _kind(value):
    if type(value) is int:
        _bounded(value)
    elif type(value) is str:
        if len(value) > 64:
            raise Invalid("Use string labels up to 64 characters.")
    elif type(value) is not bool:
        raise Invalid("Use integers, booleans or short strings as labels.")
    return type(value)


def _check(node, kinds, budget, depth=1):
    """Validate every branch and type before processing any assignments."""
    budget[0] -= 1
    if depth > 7 or budget[0] < 0:
        raise Invalid("Use at most 128 expression nodes total and seven levels per tree.")
    if type(node) is not dict:
        return _kind(node)
    if node.keys() == {"var"}:
        i = node["var"]
        if type(i) is not int or not 0 <= i < len(kinds):
            raise Invalid("Variable index is outside the declared domains.")
        return kinds[i]
    if node.keys() != {"op", "args"} or type(node["op"]) is not str or node["op"] not in _ARITY:
        raise Invalid("Expected a variable or an allowed operation and its arguments.")
    op = node["op"]
    arity = _ARITY[op]
    args = _seq(node["args"], arity, arity)
    types = tuple(_check(a, kinds, budget, depth + 1) for a in args)
    if op in ("eq", "ne"):
        return bool
    if op == "if" and types[0] is bool and types[1] is types[2]:
        return types[1]
    if op in ("and", "or", "xor", "not") and all(t is bool for t in types):
        return bool
    if op in ("add", "sub", "mul", "mod", "xor", "lt", "le") and types == (int, int):
        return bool if op in ("lt", "le") else int
    raise Invalid("Operand types do not match the requested operation.")


def _value(node, values):
    if type(node) is not dict:
        return node
    if "var" in node:
        return values[node["var"]]
    op, args = node["op"], node["args"]
    x = _value(args[0], values)
    if op == "if":
        return _value(args[1] if x else args[2], values)
    if op == "not":
        return not x
    y = _value(args[1], values)
    if op in ("eq", "ne"):
        same = type(x) is type(y) and x == y
        return same if op == "eq" else not same
    if op == "lt":
        return x < y
    if op == "le":
        return x <= y
    if op == "and":
        return x and y
    if op == "or":
        return x or y
    if op == "xor":
        return x ^ y if type(x) is bool else _bounded(x ^ y)
    if op == "add":
        return _bounded(x + y)
    if op == "sub":
        return _bounded(x - y)
    if op == "mul":
        return _bounded(x * y)
    if op == "mod":
        if y <= 0:
            raise Invalid("Use a strictly positive modulus.")
        return x % y
    raise Invalid("Unknown operation.")


def finite_model(data):
    if type(data) is not dict or data.keys() - _FIELDS or not {"domains", "records", "target"} <= data.keys():
        raise Invalid("Supply domains, records, target and optional constraints and probes.")
    domains = _seq(data["domains"], 12, 1)
    kinds = []
    size = 1
    for domain in domains:
        _seq(domain, 64, 1)
        kind = _kind(domain[0])
        if any(_kind(v) is not kind for v in domain) or len(set(domain)) != len(domain):
            raise Invalid("Give each variable distinct values of the same scalar type.")
        kinds.append(kind)
        size *= len(domain)
        if size > 4096:
            raise Invalid("Cartesian product exceeds 4096 assignments before constraints.")
    constraints = _seq(data.get("constraints", []), 16)
    records = _seq(data["records"], 16)
    probes = _seq(data.get("probes", []), 12)
    target = data["target"]
    budget = [128]
    for expr in constraints:
        if _check(expr, kinds, budget) is not bool:
            raise Invalid("Constraints must return booleans.")
    for expr in [*records, target, *probes]:
        _check(expr, kinds, budget)

    accepted = []
    readouts = []
    answers = []
    columns = [[] for _ in probes]
    for indices in product(*(range(len(d)) for d in domains)):
        values = [d[i] for d, i in zip(domains, indices)]
        # Check all constraints on every tuple, even after one is false.
        flags = [_value(c, values) for c in constraints]
        if not all(flags):
            continue
        if len(accepted) >= 512:
            raise Invalid("More than 512 assignments satisfy the constraints.")
        accepted.append(list(indices))
        readouts.append([_value(e, values) for e in records])
        answers.append(_value(target, values))
        for col, expr in zip(columns, probes):
            col.append(_value(expr, values))
    if not accepted:
        raise Invalid("No assignment satisfies the declared constraints.")
    relation = {"records": readouts, "targets": answers}
    if "probes" in data:
        relation["probes"] = columns
    result = recover(relation)
    result.update(
        {
            "scope": "All assignments satisfying the declared finite model.",
            "cartesian_size": size,
            "case_indices": accepted,
            "collision_indices": [accepted[i] for i in result["collision"]] if result["collision"] else None,
        }
    )
    return result


def _list(items, maximum, minimum=0):
    return {"type": "array", "items": items, "minItems": minimum, "maxItems": maximum}


# Non-recursive schema for clients. _check validates every child down to the leaves.
_EXPR = {
    "description": 'A literal, {"var":0} or {"op":"eq","args":[{"var":0},1]}. Arguments are expressions.',
    "anyOf": [
        *_SCALAR["anyOf"],
        {
            "type": "object",
            "properties": {"var": {"type": "integer", "minimum": 0, "maximum": 11}},
            "required": ["var"],
            "additionalProperties": False,
        },
        {
            "type": "object",
            "properties": {"op": {"type": "string", "enum": list(_ARITY)}, "args": _list({}, 3, 1)},
            "required": ["op", "args"],
            "additionalProperties": False,
        },
    ],
}
SCHEMA = {
    "type": "object",
    "required": ["domains", "records", "target"],
    "additionalProperties": False,
    "properties": {
        "domains": {
            **_list(_list(_SCALAR, 64, 1), 12, 1),
            "description": "One domain per variable. Each contains distinct values of one scalar type.",
        },
        "records": _list(_EXPR, 16),
        "target": _EXPR,
        "constraints": {
            **_list(_EXPR, 16),
            "description": "All constraints must be true to admit an assignment.",
        },
        "probes": _list(_EXPR, 12),
    },
}
TOOLS = {
    "finite_model": (
        (
            "Enumerate up to 4096 tuples, up to 512 admissible. Test target recovery from records and "
            'optional probe repairs. Use integer, boolean or short string literals, {"var":0} and '
            '{"op":"eq","args":[{"var":0},{"var":1}]}. Operators are binary except not and if. '
            "Return row identifiers and zero-based domain indices. Scope is the declared model."
        ),
        SCHEMA,
        finite_model,
    )
}
