"""Finite observation quotients, common cuts and Obelisk's two-gate boundary."""

import re
from collections import Counter
from fractions import Fraction
from math import sqrt

from .boundary import Invalid

MAX_STATES = 256
MAX_ACTIONS = 16
MAX_INT = 2**53 - 1
LABEL = {
    "anyOf": [
        {"type": "string", "maxLength": 64},
        {"type": "integer", "minimum": -MAX_INT, "maximum": MAX_INT},
        {"type": "boolean"},
    ]
}
INDEX = {"type": "integer", "minimum": 0, "maximum": MAX_STATES - 1}


def _array(item, limit, low=1):
    return {"type": "array", "items": item, "minItems": low, "maxItems": limit}


def _schema(properties, *required):
    return {
        "type": "object",
        "properties": properties,
        "required": list(required),
        "additionalProperties": False,
    }


PAIR = _array(INDEX, 2, 2)
ACTIONS = _array(_array(INDEX, MAX_STATES), MAX_ACTIONS, 0)


def _label(value):
    if (
        (type(value) is str and len(value) <= 64)
        or (type(value) is int and abs(value) <= MAX_INT)
        or type(value) is bool
    ):
        # True and 1 have the same Python hash and compare equal.
        return type(value), value
    raise Invalid("Use short strings, safe integers or booleans as labels")


def _indices(values, n, length):
    if (
        type(values) is not list
        or len(values) != length
        or any(type(i) is not int or not 0 <= i < n for i in values)
    ):
        raise Invalid(f"Expected {length} integer state indices from 0 through {n - 1}")
    return values


def _actions(values, n):
    if type(values) is not list or len(values) > MAX_ACTIONS:
        raise Invalid("Supply up to 16 total deterministic actions")
    return [_indices(row, n, n) for row in values]


def _number(keys):
    """Canonical class IDs, in first-occurrence order."""
    classes = {}
    return [classes.setdefault(key, len(classes)) for key in keys]


def _observations(request, limit):
    labels = request.get("observations")
    if type(labels) is not list or not 1 <= len(labels) <= limit:
        raise Invalid(f"Supply observations for 1 through {limit} states")
    return _number(_label(v) for v in labels)


def _refine(initial, actions):
    """Level k identifies states agreeing on all action words up to length k."""
    levels = [initial]
    while True:
        previous = levels[-1]
        after = _number(
            (block, *(previous[action[i]] for action in actions)) for i, block in enumerate(previous)
        )
        if after == previous:
            return levels
        levels.append(after)


def _representatives(classes):
    reps = []
    for i, block in enumerate(classes):
        if block == len(reps):
            reps.append(i)
    return reps


def _distinguish(levels, actions, pair):
    """Walk backwards through the earliest separating level to get a shortest word."""
    if pair is None:
        # Prefer a pair that agrees now and splits in one step.
        if len(levels) < 2:
            return None
        reps = _representatives(levels[0])
        pair = next([reps[c], i] for i, c in enumerate(levels[0]) if levels[1][reps[c]] != levels[1][i])
    x, y = pair
    if levels[-1][x] == levels[-1][y]:
        return {"pair": pair, "equivalent": True, "word": None}
    depth = next(k for k, level in enumerate(levels) if level[x] != level[y])
    word = []
    for remaining in range(depth - 1, -1, -1):
        previous = levels[remaining]
        for j, action in enumerate(actions):
            if previous[action[x]] != previous[action[y]]:
                x, y = action[x], action[y]
                word.append(j)
                break
    return {
        "pair": pair,
        "equivalent": False,
        "word": word,
        "final_pair": [x, y],
        "final_readout_ids": [levels[0][x], levels[0][y]],
    }


def _quotient(levels, actions, pair):
    observations, classes = levels[0], levels[-1]
    reps = _representatives(classes)
    readings = [observations[i] for i in reps]
    max_hidden = max(Counter(readings).values())
    return {
        "minimum_states": len(reps),
        "minimum_bits": (len(reps) - 1).bit_length(),
        "extra_bits_given_observation": (max_hidden - 1).bit_length(),
        "observation_sufficient": len(levels) == 1,
        "classes": classes,
        "representatives": reps,
        "readout_ids": observations,
        "class_counts_by_depth": [max(level) + 1 for level in levels],
        "witness": _distinguish(levels, actions, pair),
    }


def memory(request):
    observations = _observations(request, MAX_STATES)
    n = len(observations)
    actions = _actions(request.get("actions"), n)
    pair = _indices(request["pair"], n, 2) if "pair" in request else None
    result = _quotient(_refine(observations, actions), actions, pair)
    result["quotient_actions"] = [
        [result["classes"][a[i]] for i in result["representatives"]] for a in actions
    ]
    return result


def memory_cut(request):
    """Follow an unordered pair through all words, joining endpoints by depth."""
    n = request.get("states")
    if type(n) is not int or not 2 <= n <= MAX_STATES:
        raise Invalid("Supply a state count between 2 and 256")
    actions = _actions(request.get("actions"), n)
    x, y = _indices(request.get("pair"), n, 2)
    if x == y:
        raise Invalid("Supply two distinct states")
    parent = list(range(n))
    sizes = [1] * n

    def root(i):
        while i != parent[i]:
            parent[i] = parent[parent[i]]
            i = parent[i]
        return i

    # Loops give no constraints, and a shared deterministic action keeps them loops.
    frontier = [(min(x, y), max(x, y))]
    seen = set(frontier)
    counts = []
    components = n
    while frontier:
        before = components
        for i, j in frontier:
            u, v = root(i), root(j)
            if u != v:
                if sizes[u] < sizes[v]:
                    u, v = v, u
                parent[v] = u
                sizes[u] += sizes[v]
                components -= 1
        counts.append(components)
        # Once an added level has no merger, every generator preserves components.
        if components == 1 or components == before:
            break
        following = []
        for i, j in frontier:
            for a in actions:
                edge = (min(a[i], a[j]), max(a[i], a[j]))
                if edge[0] != edge[1] and edge not in seen:
                    seen.add(edge)
                    following.append(edge)
        frontier = following
    ids = _number(root(i) for i in range(n))
    return {
        "every_nonconstant_question_separates": components == 1,
        "minimum_universal_depth": len(counts) - 1 if components == 1 else None,
        "component_counts_by_depth": counts,
        "components": ids,
        "nonconstant_hiding_questions": str(2**components - 2),
        "hiding_question": None if components == 1 else [i == 0 for i in ids],
    }


def memory_copies(request):
    """Sharp size for one observed difference between two nonempty blocks."""
    p, d = request.get("p"), request.get("d")
    if any(type(i) is not int or not 1 <= i <= MAX_INT for i in (p, d)):
        raise Invalid("Counts p and d must be positive safe integers")
    period = 2
    while d % period == 0:
        period += 1
    size = min(p + 1, period)
    capped = size == p + 1

    def state(count):
        return min(count, size) - 1 if capped else count % size

    return {
        "minimum_states": size,
        "least_nondivisor": period,
        "construction": "capped_sum" if capped else "cyclic_sum",
        "one_copy": state(1),
        "states_at_p_and_p_plus_d": [state(p), state(p + d)],
        "accepting_state": state(p),
        "table": [[state(i + j + (2 if capped else 0)) for j in range(size)] for i in range(size)],
    }


_QPATTERN = r"^[0-9]{1,12}(/[1-9][0-9]{0,11})?$"
_QINPUT = {
    "anyOf": [
        {"type": "string", "maxLength": 25, "pattern": _QPATTERN},
        {"type": "integer", "minimum": 1, "maximum": 1},
    ]
}


def _positive(value, maximum):
    if type(value) is int and value == 1:
        value = "1"
    if type(value) is not str or len(value) > 25 or not re.fullmatch(_QPATTERN, value):
        raise Invalid("Use positive rationals like '3/4' with at most twelve digits per part")
    q = Fraction(value)
    if not 0 < q <= maximum:
        raise Invalid("Require 0 < a,b <= 1 and 0 < contrast <= 1/2")
    return q


def _triangle(a, b, contrast):
    # u,v >= 1/2, u²+v²=1, 2au <= 1 and 2bv <= 1 follow from the exact threshold.
    u2 = min(Fraction(3, 4), 1 / (4 * a * a))
    u = sqrt(u2)
    c, s = sqrt((1 - u) / 2), -sqrt((1 + u) / 2)
    vertices = [
        (c, s),
        ((-c - sqrt(3) * s) / 2, (sqrt(3) * c - s) / 2),
        ((-c + sqrt(3) * s) / 2, (-sqrt(3) * c - s) / 2),
    ]

    def bary(images):
        return [[(1 + 2 * (x * p + z * q)) / 3 for p, q in images] for x, z in vertices]

    l = float(contrast)
    return {
        "precision": "numerical illustration; exact orientation via u_squared",
        "u_squared": str(u2),
        "vertices": [list(v) for v in vertices],
        "U": bary([(float(a) * x, -float(a) * z) for x, z in vertices]),
        "V": bary([(float(b) * z, float(b) * x) for x, z in vertices]),
        "preparations": bary([(l, 0), (0, l), (-l, 0), (0, -l)]),
    }


def _diamond(a, b, contrast):
    def weights(scale, destinations):
        return [
            [
                str((1 + scale) / 2 if i == j else (1 - scale) / 2 if i == (j + 2) % 4 else 0)
                for j in destinations
            ]
            for i in range(4)
        ]

    return {
        "precision": "exact rational",
        "vertices": [[1, 0], [0, 1], [-1, 0], [0, -1]],
        "U": weights(a, [0, 3, 2, 1]),
        "V": weights(b, [1, 0, 3, 2]),
        "preparations": weights(contrast, [0, 1, 2, 3]),
    }


def memory_gates(request):
    a, b = (_positive(request.get(key), 1) for key in ("a", "b"))
    contrast = _positive(request.get("contrast"), Fraction(1, 2))
    score = 1 / (a * a) + 1 / (b * b)
    word = request.get("word", "")
    if type(word) is not str or not re.fullmatch("[UV]{0,16}", word):
        raise Invalid("Use up to 16 gates U or V")
    l = contrast
    means = [(l, 0), (0, l), (-l, 0), (0, -l)]
    for gate in word:
        means = [(a * x, -a * z) for x, z in means] if gate == "U" else [(b * z, b * x) for x, z in means]
    return {
        "minimum_states": 3 if score >= 4 else 4,
        "three_state_feasible": score >= 4,
        "inverse_square_sum": str(score),
        "margin_above_four": str(score - 4),
        "model": (_triangle if score >= 4 else _diamond)(a, b, contrast),
        "final_means": [[str(x), str(z)] for x, z in means],
    }


_COUNT = {"type": "integer", "minimum": 1, "maximum": MAX_INT}

TOOLS = {
    "memory": (
        (
            "Minimize a deterministic machine over all finite action words, including empty. "
            "actions[k][i] is the next state under action k from state i. "
            "Optional pair [i,j] requests its shortest distinguishing word."
        ),
        _schema(
            {"observations": _array(LABEL, MAX_STATES), "actions": ACTIONS, "pair": PAIR},
            "observations",
            "actions",
        ),
        memory,
    ),
    "memory_cut": (
        (
            "Can every nonconstant binary readout distinguish this pair after some common "
            "action word? Include identity. actions[k][i] is the next state."
        ),
        _schema(
            {
                "states": {"type": "integer", "minimum": 2, "maximum": MAX_STATES},
                "actions": ACTIONS,
                "pair": PAIR,
            },
            "states",
            "actions",
            "pair",
        ),
        memory_cut,
    ),
    "memory_copies": (
        (
            "Minimum reusable records forced by Q(p) != Q(p+d) on identical nonempty blocks. "
            "Return a binary composition table attaining it."
        ),
        _schema({"p": _COUNT, "d": _COUNT}, "p", "d"),
        memory_copies,
    ),
    "memory_gates": (
        (
            "Minimum classical states for the Obelisk X,Z preparation diamond with damped "
            "reflections U=a(x,-z), V=b(z,x). Supply 0<a,b<=1 and 0<contrast<=1/2 as fractions. "
            "Optional word runs left to right. Threshold exact. Triangle tables approximate."
        ),
        _schema(
            {
                "a": _QINPUT,
                "b": _QINPUT,
                "contrast": _QINPUT,
                "word": {"type": "string", "pattern": "^[UV]{0,16}$", "maxLength": 16},
            },
            "a",
            "b",
            "contrast",
        ),
        memory_gates,
    ),
}
