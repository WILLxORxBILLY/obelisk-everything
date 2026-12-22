"""Bound experiment inputs to numerical sites in the digest-pinned scripts."""

import hashlib
import json
import re
from functools import lru_cache

from .boundary import Invalid, encode
from .native import JOBS, NOTES, PATCHES, replay
from .snapshot import ROOT, schema

DIGEST = "1a3c342d1706f1d68b831a3fbcffd08fbfee36d5328368aabc1c5995465d5edc"


@lru_cache(maxsize=1)
def catalogue():
    raw = (ROOT / "_studies.json").read_bytes()
    if hashlib.sha256(raw).hexdigest() != DIGEST:
        raise Invalid("Study definition integrity check failed.")
    return json.loads(raw)


def lookup(job):
    if job not in JOBS:
        raise Invalid("Unknown original job.")
    return catalogue()[job]


def describe(data):
    job = data["job"]
    entry = lookup(job)
    return {
        "job": job,
        "source": JOBS[job][0],
        "base_adjusted": JOBS[job][0] in PATCHES,
        "preset_note": NOTES.get(job),
        "inputs": entry["inputs"],
        "measurements": entry.get("readouts", {}),
        "example": {"job": job, "values": entry["example"]},
        "usage": "Use study_run. Replace named inputs with JSON numbers, fractions as strings or nested arrays. Other inputs retain original values. Records support sparse numeric edits using an indices array and value. For call_ inputs use {edits:[],at:0} to measure the first invocation, or edits with indices beginning with a listed parameter to change that invocation. Up to four calls. Observe the original checks and output, including failures. Numeric changes may invalidate the original assumptions.",
    }


def number(x):
    if type(x) in (float, int) and abs(x) <= 10**9:
        return
    if type(x) is str and re.fullmatch(
        r"-?(?:0|[1-9][0-9]{0,103})(?:/[1-9][0-9]{0,103}|[.][0-9]{1,100})?", x
    ):
        return
    if type(x) is list and 0 < len(x) <= 2048:
        for v in x:
            number(v)
        return
    raise Invalid("Use only bounded numeric values, decimal or fraction strings and nonempty numeric arrays.")


def validate(job, values):
    config = lookup(job)
    if (
        type(values) is not dict
        or not values
        or values.keys() - config["inputs"].keys()
        or len(encode(values)) > 60000
    ):
        raise Invalid("Use declared study inputs only, within 60000 bytes.")
    if sum("parameters" in config["inputs"][k] for k in values) > 4:
        raise Invalid("Select at most four function calls.")
    for k, v in values.items():
        if k == "gt_support":
            if (
                "gt_bits" in values
                or type(v) is not list
                or any(
                    type(row) is not list
                    or len(row) != 4
                    or any(type(u) is not int or not 0 <= u <= 31 for u in row)
                    for row in v
                )
            ):
                raise Invalid("Use GT quadruples with indices 0..31 or gt_bits separately.")
            continue
        if k in ("gt_bits", "d_bits"):
            if (
                type(v) is not list
                or len(v) > 4096
                or any(type(t) is not int or not 0 <= t < 4096 for t in v)
            ):
                raise Invalid("Expected set bit positions from 0 through 4095.")
            continue
        if k in ("branch", "certificate", "cover", "local_data") and type(v) is not dict:
            raise Invalid("Use sparse edits for a stored numeric record.")
        spec = config["inputs"][k]
        probe = "parameters" in spec
        if probe and type(v) is not dict:
            raise Invalid("A function call takes numeric edits and an optional invocation index.")
        if type(v) is dict:
            allowed = {"edits", "at"} if probe else {"edits"}
            if (
                v.keys() - allowed
                or type(v.get("at", 0)) is not int
                or not 0 <= v.get("at", 0) <= 100000
                or type(v.get("edits")) is not list
                or not (0 if probe else 1) <= len(v["edits"]) <= 128
            ):
                raise Invalid("Expected numeric data or an edits list.")
            seen = set()
            for edit in v["edits"]:
                if (
                    type(edit) is not dict
                    or set(edit) != {"indices", "value"}
                    or type(edit["indices"]) is not list
                    or not 1 <= len(edit["indices"]) <= 12
                ):
                    raise Invalid("Each edit requires indices and value.")
                for key in edit["indices"]:
                    if not (
                        type(key) is int
                        and 0 <= key <= 100000
                        or type(key) is str
                        and re.fullmatch(r"[a-zA-Z0-9][ a-zA-Z0-9_-]{0,60}", key)
                    ):
                        raise Invalid("Invalid numeric record index.")
                path = tuple(edit["indices"])
                if any(path[: len(other)] == other or other[: len(path)] == path for other in seen):
                    raise Invalid("Duplicate or overlapping edits.")
                seen.add(path)
                if probe and edit["indices"][0] not in spec["parameters"]:
                    raise Invalid("Unknown numerical function argument.")
                number(edit["value"])
        else:
            number(v)
        if "min" in spec and (type(v) is not int or not spec["min"] <= v <= spec["max"]):
            raise Invalid("Integer study setting outside the published range.")


def execute(data):
    validate(data["job"], data["values"])
    return replay({"job": data["job"]}, values=data["values"])


JOB = {"type": "string", "maxLength": 120, "pattern": "^[a-z0-9_]+$"}
TOOLS = {
    "study_schema": (
        "List mathematical inputs for the actual original study. Supply a job ID from native_jobs. Inspect the linked source, assumptions and example before using study_run.",
        schema({"job": JOB}, "job"),
        describe,
    ),
    "study_run": (
        "Run the source study in a disposable sandbox with new numerical data using the study_schema contract. Check applied inputs, status, outputs and assertions. Never interpret a changed study as the historical certificate.",
        schema(
            {
                "job": JOB,
                "values": {
                    "type": "object",
                    "description": "Only parameters listed by study_schema, numeric data or sparse edits.",
                },
            },
            "job",
            "values",
        ),
        execute,
    ),
}


def prepare(job, values, root, args):
    # Only runs inside the same sandbox as the original program. No user-selected path,
    # source span or code. All insertion strings are prebuilt from trusted sources.
    import os

    validate(job, values)
    definition = lookup(job)
    applied = []
    hashes = {}
    args = list(args)
    alternate = None
    for relative, record in definition["files"].items():
        path = root / relative
        data = path.read_bytes()
        if hashlib.sha256(data).hexdigest() != record["sha256"]:
            raise Invalid("Study source changed.")
        patches = []
        for site in record["sites"]:
            if site["name"] not in values and not site.get("readout"):
                continue
            if "fixture" in site:
                from .study_values import sparse

                original = root / site["fixture"]
                raw = original.read_bytes()
                if hashlib.sha256(raw).hexdigest() != site["digest"]:
                    raise Invalid("Study fixture changed.")
                candidate = json.loads(raw)
                for edit in values[site["name"]]["edits"]:
                    candidate = sparse(candidate, edit["indices"], edit["value"])
                dest = root / site.get("destination", site["fixture"])
                dest.write_bytes(encode(candidate))
                hashes[str(dest.relative_to(root))] = hashlib.sha256(dest.read_bytes()).hexdigest()
                applied.append(site["name"])
                if "start" not in site:
                    continue
            if "argument" in site:
                args[site["argument"]] = str(values[site["name"]])
                applied.append(site["name"])
            else:
                patches.append((site["start"], site["end"], site["text"]))
        last = len(data)
        for start, end, text in sorted(patches, reverse=True):
            if end > last:
                raise Invalid("Overlapping study fields. Select one.")
            data = data[:start] + text.encode() + data[end:]
            last = start
        if patches:
            if job in {"bm009", "bm010"}:
                # The scripts check the original source files against a manifest. Keep
                # those files intact and launch the measured variant beside the original.
                path = path.with_name("_study_entry.py")
                alternate = str(path)
            path.write_bytes(data)
        hashes[relative] = hashlib.sha256(data).hexdigest()
    (root / "values.json").write_bytes(encode(values))
    (root / "applied").write_text("".join(k + "\n" for k in applied))
    os.environ["OBELISK_CASE"] = str(root)
    return (
        alternate,
        args,
        {"study_sha256": hashes, "input_sha256": hashlib.sha256(encode(values)).hexdigest()},
    )
