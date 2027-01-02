"""Coverage and execution by sealed corpus identity. Requests carry values only."""

import gzip
import json
import math
from fractions import Fraction
from functools import lru_cache
from pathlib import Path

from .boundary import Invalid
from .snapshot import EXT_SHA, schema
from .source_vm import SourceVM


@lru_cache(maxsize=1)
def catalogue():
    raw = (Path(__file__).parent / "_corpus.json.gz").read_bytes()
    data = json.loads(gzip.decompress(raw))
    if data["snapshot"] != EXT_SHA:
        raise Invalid("Compiled inventory has a different source snapshot.")
    return data


def lookup(data):
    catalog = catalogue()["files"]
    if "id" in data:
        if str(data["id"]) not in catalog:
            raise Invalid("Unknown source-only ID. Select a result from corpus_search.")
        source = catalog[str(data["id"])].copy()
        if source["kind"] == "lean" and source["status"] == "compiled" and not source["dependencies_pinned"]:
            source["check_with"] = "lean_corpus_check"
        entries = source.pop("entries", {})
        deferred = source.pop("deferred", {})
        start = data.get("cursor", 0)
        end = start + data.get("limit", 20)
        rows = [{"name": k, "status": "encoded", **v} for k, v in entries.items()]
        rows.extend({"name": k, "status": "deferred", "reason": v} for k, v in deferred.items())
        return {
            "id": data["id"],
            **source,
            "functions": rows[start:end],
            "next_cursor": end if end < len(rows) else None,
            "functions_total": len(rows),
        }
    query = data.get("query", "").casefold()
    ids = [
        sid
        for sid, entry in catalog.items()
        if (
            not query
            or query in entry["source"].casefold()
            or any(query in n.casefold() for n in entry.get("entries", {}))
        )
        and ("kind" not in data or entry["kind"] == data["kind"])
    ]
    start = data.get("cursor", 0)
    end = start + data.get("limit", 20)
    return {
        "total": len(ids),
        "next_cursor": end if end < len(ids) else None,
        "results": [
            {
                "id": int(sid),
                "source": catalog[sid]["source"],
                "status": catalog[sid]["status"],
                "encoded_functions": len(catalog[sid].get("entries", {})),
            }
            for sid in ids[start:end]
        ],
    }


def exact(value):
    if type(value) is list:
        return [exact(v) for v in value]
    if type(value) is not dict:
        return value
    if set(value) == {"rational"}:
        parts = value["rational"]
        if (
            type(parts) is list
            and len(parts) == 2
            and all(
                type(x) is str and 0 < len(x) <= 256 and x.lstrip("-").isascii() and x.lstrip("-").isdigit()
                for x in parts
            )
        ):
            return Fraction(int(parts[0]), int(parts[1]))
        raise Invalid("Expected two integer strings in a rational value.")
    if set(value) == {"integer"}:
        x = value["integer"]
        if type(x) is str and 0 < len(x) <= 400 and x.lstrip("-").isascii() and x.lstrip("-").isdigit():
            return int(x)
        raise Invalid("Expected a decimal integer string.")
    if set(value) == {"complex"}:
        z = value["complex"]
        if type(z) is list and len(z) == 2 and all(type(x) in (int, float) and math.isfinite(x) for x in z):
            return complex(*z)
        raise Invalid("Expected two finite numerical components.")
    return {k: exact(v) for k, v in value.items()}


def evaluate(data):
    sid = str(data["id"])
    name = data["function"]
    library = catalogue()
    program = library["programs"].get(sid)
    if program is None or name not in program["entries"]:
        raise Invalid("No sealed translation for this source function.")
    entry = library["files"][sid]
    machine = SourceVM(program)
    try:
        args = exact(data.get("args", []))
        kwargs = {k: exact(v) for k, v in data.get("kwargs", {}).items()}
        result = machine.output(machine.call(machine.get(name, {}), args, kwargs))
    except (ArithmeticError, TypeError, ValueError, LookupError, AttributeError, RecursionError) as e:
        if isinstance(e, Invalid):
            raise
        raise Invalid("Source calculation is undefined for these inputs or data types.") from None
    return {
        "result": result,
        "source": entry["source"],
        "source_sha256": entry["sha256"],
        "line": entry["entries"][name]["line"],
        "scope": "Sealed translation of a source function. Input assumptions and tested ranges come from the study.",
    }


ID = {"type": "integer", "minimum": 1000000, "maximum": 1001952}
TOOLS = {
    "corpus_search": (
        "Audit status for each of the 1,910 original source-only files. Search by path or function. An ID lists provenance and available parameter names.",
        schema(
            {
                "id": ID,
                "query": {"type": "string", "maxLength": 100},
                "kind": {"enum": ["py", "lean", "cpp", "md", "tex", "js", "cjs"]},
                "limit": {"type": "integer", "minimum": 1, "maximum": 40},
                "cursor": {"type": "integer", "minimum": 0, "maximum": 2200},
            }
        ),
        lookup,
    ),
    "corpus_run": (
        "Evaluate a sealed source function on positional or named JSON arguments. Find the source ID and signature with corpus_search. No source text or arbitrary code is accepted.",
        schema(
            {
                "id": ID,
                "function": {"type": "string", "pattern": "^[A-Za-z_]\\w*$", "maxLength": 120},
                "args": {"type": "array", "maxItems": 32},
                "kwargs": {"type": "object", "maxProperties": 32},
            },
            "id",
            "function",
        ),
        evaluate,
    ),
}
