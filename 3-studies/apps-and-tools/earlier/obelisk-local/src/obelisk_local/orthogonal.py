"""Exact finite signed calculus and infinite eventual agreement in a unary automaton model."""

from .boundary import Invalid
from .recovery import recover
from .snapshot import schema

BIT = {"type": "integer", "minimum": 0, "maximum": 1}


def array(item, high, low=0):
    return {"type": "array", "items": item, "minItems": low, "maxItems": high}


COLUMN = array(BIT, 512, 1)


def panel(data):
    tests, target = data["tests"], data["target"]
    n = len(target)
    if any(len(c) != n for c in tests):
        raise Invalid("Each test must cover the same cases as target.")
    # Recover exactly the weakest signed formula support using Obelisk's selector.
    optimum = recover({"records": [0] * n, "targets": target, "probes": tests})["probe_search"]
    masks = [sum(c[i] << j for j, c in enumerate(tests)) for i in range(n)]
    trace = []
    for width in range(len(tests) + 1):
        groups = {}
        conflicts = 0
        witness = None
        for i, key in enumerate(masks):
            block = groups.setdefault(key & ((1 << width) - 1), [[], []])
            side = target[i]
            opposite = block[1 - side]
            conflicts += len(opposite)
            if opposite and witness is None:
                witness = [opposite[0], i] if side == 0 else [i, opposite[0]]
            block[side].append(i)
        trace.append(
            {"tests": width, "classes": len(groups), "opposite_pairs": conflicts, "escape_pair": witness}
        )
    result = {
        "scope": "Exact for this table. A collision can repeat forever against this panel only.",
        "minimum_support": optimum,
        "prefixes": trace,
        "in_double_complement": optimum["sufficient"],
    }
    if not optimum["sufficient"]:
        result["constant_escape"] = trace[-1]["escape_pair"]
        return result
    from .algebra import compile_bits

    dag = compile_bits(tests, optimum["one_optimum"], target)
    root = dag["roots"][0]
    nodes = dag["branches"]
    result["decoder"] = {
        "root": root,
        "branches": nodes,
        "encoding": "0,1 constants. Node i+2 = [test,yes,no] at branches[i]. Evaluate no XOR (test AND (yes XOR no)).",
    }
    return result


def orbit(f, start):
    seen = {}
    states = []
    while start not in seen:
        seen[start] = len(states)
        states.append(start)
        start = f[start]
    return states, seen[start]


def eventual(data):
    # Input relation D(q,n) is read synchronously on unary q and n, padding
    # just the shorter word. After position q only stage-only steps remain.
    d = data["different"]
    both, index, stage = (data[k] for k in ("both", "test_only", "stage_only"))
    if any(len(f) != len(d) or max(f) >= len(d) for f in (both, index, stage)):
        raise Invalid("Supply three total maps on the disagreement states.")
    diag, repeat = orbit(both, 0)
    rows = []
    bad = None
    last = -1
    uniform = True
    for q, x in enumerate(diag):
        tail, cycle = orbit(stage, x)
        recurrent = next((k for k in range(cycle, len(tail)) if d[tail[k]]), None)
        if recurrent is not None and bad is None:
            bad = {"test": q, "first_stage": q + recurrent, "period": len(tail) - cycle}
        latest = max((k for k, y in enumerate(tail) if d[y]), default=-1)
        # For n<q, reach test-only states from the diagonal at n.
        early = any(d[y] for y in orbit(index, x)[0])
        if recurrent is not None or (q >= repeat and (early or latest >= 0)):
            uniform = False
        if early:
            last = max(last, q)
        if latest >= 0:
            last = max(last, q + latest)
        rows.append(
            {
                "test": q,
                "state": x,
                "tail_period": len(tail) - cycle,
                "safe_offset": None if recurrent is not None else latest + 1,
            }
        )
    target = data["target_cycle"]
    return {
        "in_annihilator": bad is None,
        "violating_progression": bad,
        "uniform_threshold": last + 1 if uniform else None,
        "target_orthogonal": not any(target),
        "separates": bad is None and any(target),
        "target_differs_every_stage": all(target) and all(data.get("target_prefix", [])),
        "diagonal_cycle_start": repeat,
        "tests": rows,
        "scope": "Infinite unary relation from state 0. After diagonal repetition reuse offsets with N(q)=q+safe_offset. Target bits encode disagreement. No complexity class membership inferred.",
    }


MAP = array({"type": "integer", "minimum": 0, "maximum": 255}, 256, 1)
TOOLS = {
    "orthogonal_panel": (
        "Compute exact finite double complement, minimum signed formula and opposing pairs surviving each test prefix. Binary columns, in test order.",
        schema({"tests": array(COLUMN, 12), "target": COLUMN}, "tests", "target"),
        panel,
    ),
    "asymptotic_orthogonality": (
        "Decide eventual agreement for infinitely many tests and stages. From state 0 apply both min(q,n) times, test_only q-n or stage_only n-q for the excess. different is disagreement by state. Compare to an ultimately periodic target disagreement.",
        schema(
            {
                "both": MAP,
                "test_only": MAP,
                "stage_only": MAP,
                "different": array(BIT, 256, 1),
                "target_prefix": array(BIT, 512),
                "target_cycle": COLUMN,
            },
            "both",
            "test_only",
            "stage_only",
            "different",
            "target_cycle",
        ),
        eventual,
    ),
}
