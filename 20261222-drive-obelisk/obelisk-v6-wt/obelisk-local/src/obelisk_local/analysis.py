"""Compose several calculations only on one explicitly shared indexing of cases."""

from collections import Counter

from . import charges, composition, dynamics, memory, quantum, recovery
from .boundary import Invalid


def _without(schema, *keys):
    return {**schema, "properties": {k: v for k, v in schema["properties"].items() if k not in keys}}


def analyze(data):
    targets = data["targets"]
    n = len(targets)
    sources = []
    output = {"states": n}
    if "records" in data:
        sources.append(data["records"])
    if "quantum" in data:
        q = quantum.quantum({**data["quantum"], "targets": list(map(str, recovery.group(targets)))})
        sources.append(q["stages"][-1]["recovery"]["records"])
        output["quantum"] = {k: q[k] for k in ["scope", "dimension", "digits"]}
        output["quantum"]["stages"] = [
            {k: v for k, v in s.items() if k not in ("probabilities", "recovery")}
            | {"verdict": s["recovery"]["verdict"]}
            for s in q["stages"]
        ]
        output["quantum"]["final_records"] = sources[-1]
    if "charges" in data:
        result = charges.charges(data["charges"])
        sources.append([row["record"] for row in result["examples"]])
        output["charges"] = {
            k: result[k] for k in ("charge_dimension", "record_rank", "missing_bits", "domain", "verdict")
        }
    if not sources or any(len(src) != n for src in sources):
        raise Invalid(
            "Use records, quantum states or charge words, with one entry per target for each source."
        )
    ids = recovery.group([list(row) for row in zip(*sources)])

    def audit(values):
        return recovery.recover({"records": values, "targets": targets})

    output["current"] = recovery.recover(
        {"records": ids, "targets": targets, **({"probes": data["probes"]} if "probes" in data else {})}
    )
    actions = memory._actions(data.get("actions", []), n)
    contexts = actions.copy()
    if "table" in data:
        table = data["table"]
        comp = composition.composition({"observations": ids, "table": table})
        output["composition"] = {
            k: comp[k] for k in ("minimum_states", "observation_sufficient", "classes", "witness")
        }
        contexts.extend(map(list, zip(*table)))
        contexts.extend(table)
    if contexts:
        pair = output["current"]["collision"]
        m = memory._quotient(memory._refine(ids, contexts), contexts, pair)
        mappings = []
        for i in range(len(contexts)):
            if i < len(actions):
                mappings.append(["action", i])
            else:
                side, j = divmod(i - len(actions), n)
                mappings.append(["left_operand" if side else "right_operand", j])
        m["context_key"] = mappings
        m["scope"] = (
            "Smallest deterministic record preserving all future observations under the listed contexts."
        )
        output["memory"] = m
        output["from_all_contexts"] = audit(m["classes"])
    if "process" in data:
        p = data["process"]
        if len(p["transition"]) != n:
            raise Invalid("Transition matrix must use the same case order and dimension.")
        counts = Counter(ids)
        r = [[int(i == k) for i in ids] for k in range(len(counts))]
        j = [[f"1/{counts[k]}" if i == k else 0 for k in range(len(counts))] for i in ids]
        output["dynamics"] = dynamics.dynamics({**p, "read": r, "lift": j})
        output["dynamics"]["preparation"] = "Uniform within each current record class."
    output["scope"] = (
        "Targets concern supplied states. Quantum columns are rounded probabilities. "
        "Actions, composition and stochastic transitions are supplied independently."
    )
    return output


FIELDS = {
    "records": recovery.VECTOR,
    "targets": {**recovery.VECTOR, "minItems": 1, "maxItems": 256},
    "probes": recovery.SCHEMA["properties"]["probes"],
    "actions": memory.ACTIONS,
    "table": composition.TOOLS["composition"][1]["properties"]["table"],
    "process": _without(dynamics.TOOLS["dynamics"][1], "read", "lift"),
    "quantum": _without(quantum.TOOLS["quantum"][1], "targets", "return_states"),
    "charges": {**charges.TOOLS["charges"][1], "required": ["comparison", "words"]},
}
TOOLS = {
    "analyze": (
        (
            "Integrated Obelisk. One target per state. Combine any records, charge words and final quantum probability "
            "bins by state index. Optionally test probe repairs, closure under deterministic actions and binary composition, "
            "and a separate stochastic transition on those same indices with uniform within-class lift."
        ),
        {"type": "object", "additionalProperties": False, "required": ["targets"], "properties": FIELDS},
        analyze,
    )
}
