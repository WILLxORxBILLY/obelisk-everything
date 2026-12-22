"""Reusable binary operations and occurrence versus parity under composition."""

from collections import Counter

from .boundary import Invalid
from .memory import (
    INDEX,
    LABEL,
    PAIR,
    _array,
    _distinguish,
    _indices,
    _label,
    _observations,
    _quotient,
    _refine,
    _schema,
)

MAX_TABLE = 48


def _closure(table, generators):
    """Each newly obtainable state gets an acyclic, minimum-depth construction."""
    known = dict.fromkeys(generators)
    recipes = []
    while True:
        old = list(known)
        for x in old:
            for y in old:
                z = table[x][y]
                if z not in known:
                    known[z] = None
                    recipes.append({"state": z, "operands": [x, y]})
        if len(known) == len(old):
            return {"states": sorted(known), "recipes": recipes}


def _operand_recovery(candidates, table, readout):
    """How many legal ordered operand pairs can underlie one result?"""
    counts = Counter()
    first = {}
    collision = None
    for x, y in candidates:
        r = readout[table[x][y]]
        counts[r] += 1
        if r in first and collision is None:
            collision = {"pairs": [first[r], [x, y]], "common_result_id": r}
        first.setdefault(r, [x, y])
    maximum = max(counts.values())
    return {
        "identifiable": collision is None,
        "collision": collision,
        "largest_fibre": maximum,
        "extra_bits": (maximum - 1).bit_length(),
    }


def _laws(table, n):
    comm = next(([x, y] for x in range(n) for y in range(x) if table[x][y] != table[y][x]), None)
    assoc = next(
        (
            [x, y, z]
            for x in range(n)
            for y in range(n)
            for z in range(n)
            if table[table[x][y]][z] != table[x][table[y][z]]
        ),
        None,
    )
    identity = next((e for e in range(n) if all(table[e][x] == table[x][e] == x for x in range(n))), None)
    return {
        "commutative": comm is None,
        "commutativity_failure": comm,
        "associative": assoc is None,
        "associativity_failure": assoc,
        "two_sided_identity": identity,
    }


def composition(request):
    observations = _observations(request, MAX_TABLE)
    n = len(observations)
    table = request.get("table")
    if type(table) is not list or len(table) != n:
        raise Invalid("Supply one row for each state in the composition table")
    for row in table:
        _indices(row, n, n)
    pair = _indices(request["pair"], n, 2) if "pair" in request else None
    generators = request.get("generators", list(range(n)))
    if type(generators) is not list or not 1 <= len(generators) <= n:
        raise Invalid("Supply between one and n generators")
    _indices(generators, n, len(generators))
    candidates = request.get("candidates")
    if "candidates" not in request:
        candidates = [(x, y) for x in range(n) for y in range(n)]
    else:
        if type(candidates) is not list or not 1 <= len(candidates) <= n**2:
            raise Invalid("Supply between one and n squared candidate pairs")
        candidates = sorted({tuple(_indices(p, n, 2)) for p in candidates})

    # Adding both sets of translations gives exactly the congruence for
    # evaluating arbitrary binary trees, with no associativity assumption.
    right = [list(col) for col in zip(*table)]
    left = table
    actions = right + left
    result = _quotient(_refine(observations, actions), actions, pair)
    classes = result["classes"]
    reps = result["representatives"]
    result["quotient_table"] = [[classes[table[x][y]] for y in reps] for x in reps]
    for side, translations in (("right", right), ("left", left)):
        levels = _refine(observations, translations)
        result[side] = {
            "congruent": len(levels) == 1,
            "minimum_states": max(levels[-1]) + 1,
            "classes": levels[-1],
            "failure": _distinguish(levels, translations, None),
        }
    if result["witness"] and not result["witness"]["equivalent"]:
        result["witness"]["contexts"] = [
            {"side": "right" if i < n else "left", "state": i % n} for i in result["witness"]["word"]
        ]
    result.update(
        {
            "laws": _laws(table, n),
            "generated_closure": _closure(table, generators),
            "operand_recovery": {
                "candidate_count": len(candidates),
                "from_state": _operand_recovery(candidates, table, range(n)),
                "from_observation": _operand_recovery(candidates, table, observations),
            },
        }
    )
    return result


def _audit(keys, answers):
    first = {}
    for i, (key, answer) in enumerate(zip(keys, answers)):
        j = first.setdefault(key, i)
        if answers[j] != answer:
            return {"recovers": False, "collision_rows": [j, i]}
    # An attained decoder represented by row indices avoids copying arbitrary labels.
    return {"recovers": True, "decoder_rows": list(first.values())}


def composition_trace(request):
    rows = request.get("rows")
    if type(rows) is not list or not 1 <= len(rows) <= 256:
        raise Invalid("Supply 1 through 256 tagged rows")
    keys, parity, occurrence = [], [], []
    for row in rows:
        if type(row) is not dict:
            raise Invalid("A row requires a record and supplied trace")
        keys.append(_label(row.get("record")))
        trace = row.get("trace")
        if type(trace) is not list or len(trace) > 64 or any(type(bit) is not bool for bit in trace):
            raise Invalid("Trace must contain at most 64 boolean flags")
        p = j = False
        for bit in trace:
            p ^= bit
            # Positive-edge comparison of the complementary encodings in Join.lean.
            j = not ((not j) and (not bit))
        parity.append(p)
        occurrence.append(j)
    return {
        "rows": len(rows),
        "parity": parity,
        "occurrence": occurrence,
        "from_record": _audit(keys, occurrence),
        "from_parity": _audit(parity, occurrence),
        "from_record_and_parity": _audit(zip(keys, parity), occurrence),
        "from_persistent_join": _audit(occurrence, occurrence),
    }


TOOLS = {
    "composition": (
        (
            "Minimize reusable binary composition on the full carrier. table[x][y] is x*y. "
            "Check both translations, quotient, laws and operand recovery. Optional generators "
            "only affect closure. Optional candidates only restrict operand recovery. "
            "A pair requests a shortest distinguishing context."
        ),
        _schema(
            {
                "observations": _array(LABEL, MAX_TABLE),
                "table": _array(_array(INDEX, MAX_TABLE), MAX_TABLE),
                "pair": PAIR,
                "generators": _array(INDEX, MAX_TABLE),
                "candidates": _array(PAIR, MAX_TABLE**2),
            },
            "observations",
            "table",
        ),
        composition,
    ),
    "composition_trace": (
        (
            "For supplied rows compare occurrence recovery from static records, XOR parity "
            "and the persistent OR join. Trace flags are supplied evidence. "
            "The result only covers the listed alternatives."
        ),
        _schema(
            {
                "rows": _array(
                    _schema(
                        {"record": LABEL, "trace": _array({"type": "boolean"}, 64, 0)}, "record", "trace"
                    ),
                    256,
                )
            },
            "rows",
        ),
        composition_trace,
    ),
}
