"""Exact target recovery on a supplied finite relation. All indices are zero-based."""

import json
from itertools import combinations

from .boundary import Invalid


def _key(value):
    # Comparing serialized, sorted JSON avoids Python's True == 1 equivalence.
    if isinstance(value, float):
        raise Invalid("For exact labels encode decimal values as canonical strings or integer bins.")
    if isinstance(value, (dict, list)):
        for child in value.values() if isinstance(value, dict) else value:
            _key(child)
    return json.dumps(value, ensure_ascii=False, sort_keys=True, separators=(",", ":"), allow_nan=False)


def group(records):
    ids = {}
    return [ids.setdefault(_key(record), len(ids)) for record in records]


def _probes(base, answers, columns):
    """Solve the minimum separating test set problem exactly via a subset transform."""
    width = len(columns)
    if any(len(col) != len(base) for col in columns):
        raise Invalid("Each probe column must have one reading per case.")
    values = [group(col) for col in columns]
    # A mask fails iff it is contained in some conflicting pair's agreement mask.
    bad = [None] * (1 << width)
    for i, j in combinations(range(len(base)), 2):
        if base[i] == base[j] and answers[i] != answers[j]:
            agree = sum(1 << k for k, col in enumerate(values) if col[i] == col[j])
            if bad[agree] is None:
                bad[agree] = [i, j]
    for k in range(width):
        bit = 1 << k
        for mask in range(len(bad)):
            if not mask & bit and bad[mask] is None:
                bad[mask] = bad[mask | bit]
    if bad[-1]:
        return {"sufficient": False, "remaining_collision": bad[-1], "minimum": None}
    minimum = min(m.bit_count() for m, witness in enumerate(bad) if witness is None)
    optimal = [m for m, w in enumerate(bad) if w is None and m.bit_count() == minimum]

    def indices(mask):
        return [k for k in range(width) if mask & (1 << k)]

    return {
        "sufficient": True,
        "minimum": minimum,
        "optimal_count": len(optimal),
        "one_optimum": indices(optimal[0]),
        "indispensable": [
            {"probe": k, "collision_without": w}
            for k in range(width)
            if (w := bad[(len(bad) - 1) ^ (1 << k)])
        ],
    }


def recover(data):
    records, targets = data["records"], data["targets"]
    if len(records) != len(targets):
        raise Invalid("Supply one target for each record.")
    groups, answers = group(records), group(targets)
    classes = {}
    first = None
    local_codes = []
    for i, (g, a) in enumerate(zip(groups, answers)):
        block = classes.setdefault(g, {})
        if block and a not in block and first is None:
            first = [next(iter(block.values()))[0], i]
        local_codes.append(block.setdefault(a, (i, len(block)))[1])
    width = max(map(len, classes.values()), default=0)
    result = {
        "verdict": "collision" if first else "recovers",
        "scope": "supplied rows only",
        "cases": len(records),
        "distinct_records": len(classes),
        "distinct_targets": len(set(answers)),
        "ambiguous_records": sum(len(c) > 1 for c in classes.values()),
        "minimum_auxiliary_symbols": width,
        "minimum_auxiliary_bits": (width - 1).bit_length() if width else 0,
        "classes": groups,
        "target_ids": answers,
        "collision": first,
    }
    # A decoder by representative row avoids echoing user-controlled text into MCP.
    # Class i maps to targets[decoder_rows[i]]. The second index is the repair code.
    if first is None:
        from .algebra import factor

        factor(groups, answers)
        result["decoder_rows"] = [next(iter(c.values()))[0] for c in classes.values()]
    else:
        result["auxiliary_codes"] = local_codes
        result["repaired_decoder_rows"] = [[row for row, _ in c.values()] for c in classes.values()]
    if "probes" in data:
        result["probe_search"] = _probes(groups, answers, data["probes"])
    return result


VECTOR = {"type": "array", "maxItems": 512, "items": {}}
SCHEMA = {
    "type": "object",
    "additionalProperties": False,
    "required": ["records", "targets"],
    "properties": {
        "records": {
            **VECTOR,
            "description": "One exact JSON label or nested record per case. Use strings for decimals.",
        },
        "targets": {**VECTOR, "description": "One demanded exact answer per case, in the same order."},
        "probes": {
            "type": "array",
            "maxItems": 12,
            "items": VECTOR,
            "description": "Optional additional probe columns, each in case order.",
        },
    },
}
TOOLS = {
    "recovery": (
        (
            "Test if retained records determine targets. Returns a decoder by row index or a conflicting pair, "
            "minimum extra bits and exact minimum probe repair. A positive result covers only supplied cases."
        ),
        SCHEMA,
        recover,
    )
}
