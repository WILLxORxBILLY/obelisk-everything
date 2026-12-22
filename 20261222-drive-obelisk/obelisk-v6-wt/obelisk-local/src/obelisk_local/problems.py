"""Typed calculations on new data. Source replays and their broker are separate capabilities."""

import json
from functools import lru_cache

from .boundary import MAX_REQUEST, MAX_RESULT, Invalid, check_tree, encode
from .native import JOBS
from .snapshot import schema

ID = {"type": "string", "minLength": 1, "maxLength": 120, "pattern": "^[a-z0-9_]+$"}
DATA = {
    "type": "object",
    "description": "Use exactly the data schema from problem_schema for the selected job.",
}


@lru_cache(maxsize=1)
def routes():
    from . import input_arena, input_memory, input_research, input_science

    result = {}
    for group in (input_arena, input_memory, input_research, input_science):
        if result.keys() & group.ROUTES.keys():
            raise RuntimeError("Duplicate calculation")
        result.update(group.ROUTES)
    if result.keys() != JOBS.keys():
        raise RuntimeError("Unmapped research entry")
    return result


def _find(job):
    if job not in JOBS:
        raise Invalid("Unknown calculation. Select a job ID from problem_schema.")
    return routes()[job]


def catalogue(data):
    if "job" in data:
        if len(data) != 1:
            raise Invalid("Use job alone for the input contract or query and cursor to search.")
        job = data["job"]
        family, description, fields, _, example = _find(job)
        return {
            "job": job,
            "method": family,
            "description": description,
            "schema": fields,
            "source": JOBS[job][0],
            "example": {"job": job, "data": example},
            "scope": "Use problem_run for this method. To run the original script with supplied values, use study_schema and study_run. For historical claims use native_replay separately.",
        }
    start = data.get("cursor", 0)
    query = data.get("query", "").casefold()
    entries = [
        {"job": job, "method": family, "description": desc}
        for job, (family, desc, *_) in sorted(routes().items())
        if query in " ".join((job, family, desc, JOBS[job][0])).casefold()
    ]
    return {
        "matches": len(entries),
        "items": entries[start : start + 20],
        "next_cursor": start + 20 if start + 20 < len(entries) else None,
        "usage": "Supply an exact job to problem_schema to get its input schema and example. Some jobs share a method.",
    }


def run(data):
    from .registry import Strict

    job = data["job"]
    family, desc, fields, func, _ = _find(job)
    inp = data["data"]
    bad = next(Strict(fields).iter_errors(inp), None)
    if bad is not None:
        path = ".".join(
            str(k) for k in bad.absolute_path if type(k) is int or k in fields.get("properties", {})
        )
        raise Invalid(f"Invalid data at {path or 'root'} ({bad.validator}). See problem_schema for {job}.")
    # Reject implicit defaults in lieu of a supplied problem.
    if not inp:
        raise Invalid("Supply a nonempty problem object.")
    try:
        answer = func(inp)
        if type(answer) is not dict:
            raise Invalid("A calculation did not return an object.")
        if len(encode(answer)) > MAX_RESULT:
            raise Invalid("The answer is too large. Reduce the model size.")
    except Invalid:
        raise
    except (
        AssertionError,
        ValueError,
        IndexError,
        KeyError,
        TypeError,
        ArithmeticError,
        RuntimeError,
    ) as exc:
        raise Invalid(
            f"The {family} calculation could not verify this input. Check assumptions, dimensions and ranges."
        ) from exc
    return {"job": job, "method": family, "description": desc, "source": JOBS[job][0], "result": answer}


def _resolve(x, outputs):
    if type(x) is list:
        return [_resolve(y, outputs) for y in x]
    if type(x) is not dict:
        return x
    if "$step" not in x:
        return {k: _resolve(v, outputs) for k, v in x.items()}
    i = x["$step"]
    path = x.get("path", [])
    if (
        set(x) - {"$step", "path"}
        or type(i) is not int
        or not 0 <= i < len(outputs)
        or type(path) is not list
        or len(path) > 16
    ):
        raise Invalid("References require an earlier step and a short JSON path.")
    current = outputs[i]
    for key in path:
        if (
            type(current) is dict
            and type(key) is str
            and key in current
            or type(current) is list
            and type(key) is int
            and 0 <= key < len(current)
        ):
            current = current[key]
        else:
            raise Invalid(
                "Missing data at step reference. Use returned JSON keys or nonnegative array indices."
            )
    return current


def flow(data):
    from . import (
        analysis,
        charges,
        composition,
        duality,
        dynamics,
        encodings,
        geometry,
        links,
        memory,
        model,
        offline,
        orthogonal,
        quantum,
        recovery,
        science,
        source_adapters,
        stages,
        witness,
    )
    from .registry import dispatch

    # A positive list. No recursive dispatch, proof execution, archives, replays or CLI calls.
    allowed = {
        "problem_run",
        "corpus_run",
        "core_algebra",
        "core_apply",
        "core_compile",
        "core_exchange",
    } | {
        k
        for group in (
            analysis,
            encodings,
            links,
            source_adapters,
            charges,
            composition,
            dynamics,
            duality,
            orthogonal,
            stages,
            witness,
            geometry,
            memory,
            model,
            quantum,
            recovery,
            science,
            offline,
        )
        for k in group.TOOLS
    }
    outputs = []
    for i, step in enumerate(data["steps"]):
        if step["tool"] not in allowed:
            raise Invalid("Unsupported flow step. Use only data calculations.")
        try:
            ready = _resolve(step["input"], outputs)
            # Validate expanded trees before copying. A reference is data, never another instruction.
            check_tree(ready)
            # Referencing a large value repeatedly must not bypass the frame budget.
            encoded = bytearray()
            encoder = json.JSONEncoder(ensure_ascii=True, separators=(",", ":"), allow_nan=False)
            for chunk in encoder.iterencode(ready):
                if len(encoded) + len(chunk) > MAX_REQUEST:
                    raise Invalid("Expanded step exceeds 128 KiB.")
                encoded.extend(chunk.encode("ascii"))
            payload = json.loads(encoded)
            answer = dispatch(step["tool"], payload)
            outputs.append(json.loads(encode(answer)))
        except Invalid as exc:
            raise Invalid(f"Step {i} failed. {exc}") from exc
    selected = data.get("return_steps", [len(outputs) - 1])
    if any(i >= len(outputs) for i in selected):
        raise Invalid("Unknown result step.")
    return {
        "tools": [step["tool"] for step in data["steps"]],
        "results": [{"step": i, "output": outputs[i]} for i in selected],
    }


TOOLS = {
    "problem_schema": (
        "Find new-input methods by query, or get the exact JSON schema and example for one job. Use before problem_run.",
        schema(
            {
                "job": ID,
                "query": {"type": "string", "maxLength": 100},
                "cursor": {"type": "integer", "minimum": 0, "maximum": 1000},
            }
        ),
        catalogue,
    ),
    "problem_run": (
        "Compute on fresh data for any research job ID. Get the job-specific data contract using problem_schema. A new calculation is separate from a historical certificate.",
        schema({"job": ID, "data": DATA}, "job", "data"),
        run,
    ),
    "problem_flow": (
        "Compose up to 10 data-only calculations. Each step has tool and input. Insert an earlier result via {$step:0,path:['result','classes']}. Optionally select return_steps, default last.",
        schema(
            {
                "steps": {
                    "type": "array",
                    "minItems": 1,
                    "maxItems": 10,
                    "items": schema({"tool": ID, "input": {"type": "object"}}, "tool", "input"),
                },
                "return_steps": {
                    "type": "array",
                    "minItems": 1,
                    "maxItems": 10,
                    "uniqueItems": True,
                    "items": {"type": "integer", "minimum": 0, "maximum": 9},
                },
            },
            "steps",
        ),
        flow,
    ),
}
