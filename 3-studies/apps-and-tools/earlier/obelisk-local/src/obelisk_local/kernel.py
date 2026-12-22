"""Pinned, data-only interfaces to Lean. No source strings or path arguments from clients."""

import hashlib
import io
import json
import os
import re
import subprocess
import sys
import zipfile
from pathlib import Path

from .boundary import Invalid

_CACHE = Path(sys.prefix) / "obelisk-lean"
_BINARY = str(Path.home() / ".elan/toolchains/leanprover--lean4---v4.36.0/bin/lean")
_LEAN_SHA = "a4c5d3dfc1672faf014e59bd17724035259ff0d22a4ffbdf5a75e142f564817e"
_ARCHIVE_SHA = "a18292776180f318b4447d825bb1fa21c6929f7452f20bd9a93bea71b1d1c57e"
_CATALOG_SHA = "03e923fcf6248a35488d996f986dd06f12baffb5b75003c70bd6c6ae501cad15"
_PROOFS = {
    "Recovery.lean": "7596cfaa27edf380c6372fd710030b8bda5627ea85ca3b1c3e47ca382ac57d41",
    "Otherness.lean": "143e391d2a42696721767040a2cb3c0ff567c06cec94d2487b9ad86a2257cffb",
    "Trials.lean": "a6e63e0b9b06e1bc859ae1071b335fc72abd0f1cb1fbb36bc16a11c683c416ef",
}
_DEPS = (
    "live",
    "archive",
    "mathlib",
    "physlib",
    "aesop",
    "Qq",
    "batteries",
    "proofwidgets",
    "plausible",
    "LeanSearchClient",
    "importGraph",
    "checkdecls",
    "supplement",
    "fresh",
)
_FRESH_DEPS = _DEPS[:-2] + ("fresh", "supplement")
_PIN = "b52ee00427ee9f7ac1e694f1b616ac3aac4450c8"


def _checked(path, digest):
    try:
        content = path.read_bytes()
    except OSError:
        raise Invalid(
            "This installation lacks the pinned arm64 Lean 4.36.0 toolchain or prepared cache."
        ) from None
    if hashlib.sha256(content).hexdigest() != digest:
        raise Invalid("The Lean toolchain or input does not match the expected digest.")
    return content


def _catalogue():
    return json.loads(_checked(_CACHE / "catalogue.json", _CATALOG_SHA))


def _proofs():
    return (
        "\n".join(
            line
            for key, digest in _PROOFS.items()
            for line in _checked(_CACHE / key, digest).decode().splitlines()
            if not line.startswith("import ")
        )
        + "\n"
    )


def _lean(source, timeout=10, *, fresh=False):
    _checked(Path(_BINARY), _LEAN_SHA)
    deps = _FRESH_DEPS if fresh else _DEPS
    env = {"LEAN_PATH": os.pathsep.join(str(_CACHE / x) for x in deps), "LANG": "C", "PATH": "/usr/bin:/bin"}
    try:
        p = subprocess.run(
            [_BINARY, "-j1", "-DwarningAsError=true", "--stdin"],
            input=source,
            text=True,
            capture_output=True,
            cwd="/",
            env=env,
            close_fds=True,
            timeout=timeout,
            check=False,
        )
    except subprocess.TimeoutExpired:
        raise Invalid("Lean exceeded the bounded verification time. No result certified.") from None
    except OSError:
        raise Invalid("Pinned Lean 4.36.0 is unavailable to this process.") from None
    if p.returncode or "error:" in p.stdout or re.search(r"\b(sorryAx|ofReduceBool|ofReduceNat)\b", p.stdout):
        raise Invalid(
            "Lean check did not complete cleanly. No result certified. Check cache availability and limits."
        )
    return p.stdout.strip()


def _case(data):
    # Validate through the existing computation schemas. Never dispatch a caller-selected extra capability.
    from .registry import dispatch

    name = data["tool"]
    if name not in ("recovery", "finite_model", "analyze"):
        raise Invalid("Unsupported finite problem type.")
    answer = dispatch(name, data["input"])
    if name == "analyze":
        answer = answer["current"]
    pairs = sorted(set(zip(answer["classes"], answer["target_ids"], strict=True)))
    if len(pairs) > 96 or any(type(k) is not int or not 0 <= k <= 511 for pair in pairs for k in pair):
        raise Invalid("Lean replay accepts up to 96 distinct class-target pairs with IDs in 0 through 511.")
    support = "[" + ",".join(f"({x},{y})" for x, y in pairs) + "]"
    if answer["verdict"] not in ("collision", "recovers"):
        raise Invalid("Expected a definite recovery verdict.")
    neg = "" if answer["verdict"] == "recovers" else "¬ "
    return (
        neg,
        support,
        {
            "verdict": answer["verdict"],
            "pairs": [list(p) for p in pairs],
            "cases": answer["cases"],
            "collision": answer["collision"],
        },
    )


def _batch(cases, single=False):
    records = [_case(data) for data in cases]
    if sum(len(rec["pairs"]) for _, _, rec in records) > 96:
        raise Invalid("Supply at most 96 distinct support pairs across the batch.")
    body = [
        _proofs().split("/-- Two adjacent XOR changes", 1)[0],
        "end Trial",
        "set_option maxHeartbeats 1000000",
        "set_option maxRecDepth 4096",
    ]
    names = []
    for i, (neg, support, _) in enumerate(records):
        name = "local_support" if single else f"local_support_{i}"
        names.append(name)
        body.append(f"""
theorem {name} : {neg}Trial.recoverable {support} := by
  rw [← Trial.table]
  decide
#print axioms {name}
""")
    result = _lean("\n".join(body))
    rows = []
    for name, (_, _, record) in zip(names, records, strict=True):
        line = next((s for s in result.splitlines() if s.startswith(f"'{name}'")), None)
        if line is None:
            raise Invalid("Lean support theorem absent.")
        rows.append({**record, "verified": True, "report": line})
    return {
        "verified": True,
        "count": len(rows),
        "trials": rows,
        "scope": "Lean 4.36.0 checked recoverability or its negation on the encoded pairs. Python supplies the model and labels.",
    }


def lean_check(data):
    batch = _batch([data], True)
    return {**batch["trials"][0], "scope": batch["scope"]}


def lean_trials(data):
    if "cases" in data:
        return _batch(data["cases"])
    report = _lean(_proofs())
    trials = re.findall(r"^'Trial\.([\w']+)'", report, re.MULTILINE)
    if len(trials) != 45 or trials[0] != "table":
        raise Invalid("Lean trial report incomplete.")
    return {
        "verified": True,
        "count": 44,
        "trials": trials[1:],
        "axiom_report": report,
        "scope": "Fresh Lean check of the 44 encoded supports, recovery, repair and finite audit theorems.",
    }


def lean_search(data):
    index = _catalogue()
    query = data.get("query", "").casefold()
    where = data.get("collection", "all")
    limit = data.get("limit", 20)
    offset = data.get("offset", 0)
    hits = []
    for name, (module, kind) in index["rows"].items():
        group = "archive" if module.startswith("ObeliskArchive.") else "live"
        if where not in ("all", group) or data.get("kind", kind) != kind:
            continue
        if query not in name.casefold() and query not in module.casefold():
            continue
        hits.append((name, module, kind))
    return {
        "commit": _PIN,
        "matches": len(hits),
        "items": [{"name": n, "module": m, "kind": k} for n, m, k in hits[offset : offset + limit]],
        "next_offset": offset + limit if offset + limit < len(hits) else None,
        "scope": "Guarded definitions and theorems. Search itself performs no proof check.",
    }


def _by_source(member_id):
    # Resolve only pinned archive records. Check modules without invoking any program's main.
    with zipfile.ZipFile(io.BytesIO(_checked(_CACHE / "sources.zip", _ARCHIVE_SHA))) as z:
        members = sorted(z.namelist())
        if type(member_id) is not int or not 0 <= member_id < len(members):
            raise Invalid("Unknown snapshot ID.")
        member = members[member_id]
        if not member.endswith(".lean"):
            raise Invalid("The selected snapshot entry is not a Lean module.")
        source = z.read(member).decode()
        aggregate = member == "obelisk-v6/archive/ArchiveGuardrails.lean"
        if aggregate:
            # This file only imports two guard lists. Recheck their commands together
            # against their dependency union without writing .olean files in a request.
            parts = [
                z.read("obelisk-v6/archive/ArchiveGuardrails/" + k + ".lean").decode() for k in ("V1", "V3")
            ]
            imports, body = [], []
            for part in parts:
                for line in part.splitlines():
                    (imports if line.startswith("import ") else body).append(line)
            source = "\n".join(imports + body)
    report = _lean(
        source + "\n#check True.intro\n",
        timeout=55,
        fresh=member.startswith("supplemental/Obeliskal-Theory/"),
    )
    if not report.endswith("True.intro : True"):
        raise Invalid("Incomplete source check.")
    text = report.removesuffix("True.intro : True").rstrip()
    return {
        "source_id": member_id,
        "source": member,
        "commit": _PIN,
        "report": text[:10000],
        "truncated": len(text) > 10000,
        "source_rechecked": True,
        "combined_archive_guards": aggregate,
        "scope": (
            "Rechecked the two imported guard lists together against their dependency union."
            if aggregate
            else "Re-elaborated the pinned module against installed dependencies. Program entrypoints are not invoked."
        ),
    }


def lean_declaration(data):
    if "source_id" in data:
        if len(data) != 1:
            raise Invalid("Use source_id alone to check a pinned Lean module.")
        return _by_source(data["source_id"])
    if "name" not in data:
        raise Invalid("Supply an exact name or a numeric Lean source_id.")
    index = _catalogue()
    name = data["name"]
    if name not in index["rows"]:
        from .graph import graph

        # The compiled dependency graph also has instances and auxiliary declarations.
        extra = graph()["rows"]
        if name not in extra or not re.fullmatch(r"[\w'.]+", name):
            raise Invalid("Unknown declaration. Select a complete name from lean_search or lean_graph.")
        name = next(key for key in extra if key == name)
        index["rows"][name] = extra[name][:2]
    module, kind = index["rows"][name]
    # Recover both identifiers exclusively from the pinned catalogue.
    name = next(key for key in index["rows"] if key == name)
    member = index["modules"][module]
    compiled = (
        _CACHE
        / ("archive" if module.startswith("ObeliskArchive.") else "live")
        / (module.replace(".", "/") + ".olean")
    )
    replay = data.get("recheck", False)
    if replay:
        with zipfile.ZipFile(io.BytesIO(_checked(_CACHE / "sources.zip", _ARCHIVE_SHA))) as z:
            source = z.read(member).decode() + "\n"
    else:
        if not compiled.is_file():
            raise Invalid("Compiled module unavailable. Use recheck for source with installed dependencies.")
        source = f"import {module}\n"
    command = "#print" if kind in ("definition", "def") else "#check"
    source += f"\n{command} {name}\n#print axioms {name}\n"
    report = _lean(source, timeout=55)
    if name not in report:
        raise Invalid("Lean declaration report missing.")
    if len(report) > 13000:
        report = report[:12000] + "\n[...truncated...]\n" + report[-900:]
    return {
        "name": name,
        "module": module,
        "kind": kind,
        "source": member,
        "commit": _PIN,
        "report": report,
        "source_rechecked": replay,
        "scope": (
            "Lean re-elaborated the pinned source module against installed dependencies."
            if replay
            else "Lean inspected the installed declaration and its axioms. No source rebuild."
        ),
    }


def lean_supplement(data):
    from .snapshot import CHAIN, LOGIC, extensions

    extra = [CHAIN[3], CHAIN[0], CHAIN[1], CHAIN[2], *LOGIC]
    if data.get("id", 0) >= 54:
        member = extra[data["id"] - 54]
        with extensions() as z:
            source = z.read(member).decode()
        report = _lean(source + "\n#check True.intro\n", timeout=55)
        if not report.endswith("True.intro : True") or (
            data["id"] == 54 and "'Asymptotic.classes' depends on axioms" not in report
        ):
            raise Invalid("Incomplete supplemental proof check.")
        return {
            "id": data["id"],
            "source": member,
            "source_rechecked": True,
            "report": report[-14000:],
            "scope": "Original Lean module with pinned dependencies. Scope is limited to the declarations in this source.",
        }
    with zipfile.ZipFile(io.BytesIO(_checked(_CACHE / "sources.zip", _ARCHIVE_SHA))) as z:
        members = sorted(p for p in z.namelist() if p.startswith("supplemental/") and p.endswith(".lean"))
        if "id" not in data:
            return {
                "items": [{"id": i, "source": member} for i, member in enumerate(members + extra, 1)],
                "scope": "Select a numeric id to recheck that supplemental Lean file.",
            }
        i = data["id"]
        if type(i) is not int or not 1 <= i <= len(members):
            raise Invalid("Unknown supplemental proof.")
        member = members[i - 1]
        source = z.read(member).decode()
    fresh = member.startswith("supplemental/Obeliskal-Theory/")
    report = _lean(source + "\n#check True.intro\n", timeout=55, fresh=fresh)
    if not report.endswith("True.intro : True"):
        raise Invalid("Incomplete supplemental Lean report.")
    return {
        "id": i,
        "source": member,
        "source_rechecked": True,
        "report": report.removesuffix("True.intro : True").rstrip()[:13000],
        "scope": "Lean re-elaborated this supplemental source against installed dependencies. The report includes any axiom checks in the file.",
    }


def lean_corpus_check(data):
    from .corpus import catalogue
    from .snapshot import extensions, sanitized

    row = catalogue()["files"].get(str(data["id"]), {})
    if row.get("kind") != "lean" or row.get("status") != "compiled" or row["dependencies_pinned"]:
        raise Invalid("This source has no standalone check with the installed dependency order.")
    with extensions() as archive:
        raw = archive.read(row["source"])
    if hashlib.sha256(raw).hexdigest() != row["sha256"]:
        raise Invalid("The original Lean source hash differs from the audit.")
    marker = "True.intro : True"
    report = _lean(raw.decode() + "\n#check True.intro\n", timeout=55)
    if not report.endswith(marker):
        raise Invalid("Original module did not complete its Lean recheck.")
    return {
        "source": row["source"],
        "source_sha256": row["sha256"],
        "source_rechecked": True,
        "report": sanitized(report.removesuffix(marker).strip())[-12000:],
        "scope": "Re-elaboration of the original module. Axiom reports are those the source requests.",
    }


def _schema(props, *required):
    return {"type": "object", "properties": props, "required": list(required), "additionalProperties": False}


_CASE = _schema(
    {
        "tool": {"type": "string", "enum": ["recovery", "finite_model", "analyze"]},
        "input": {
            "type": "object",
            "description": "Input of the chosen tool, validated by its schema.",
        },
    },
    "tool",
    "input",
)

TOOLS = {
    "lean_corpus_check": (
        "Recheck a standalone compiled extension source by its immutable corpus ID. Find it with corpus_search.",
        _schema({"id": {"type": "integer", "minimum": 1000000, "maximum": 1001952}}, "id"),
        lean_corpus_check,
    ),
    "lean_supplement": (
        "List 85 supplemental Lean proofs, or recheck the entire file for one selected id with pinned local Lean.",
        _schema({"id": {"type": "integer", "minimum": 1, "maximum": 85}}),
        lean_supplement,
    ),
    "lean_check": (
        "Fresh kernel check of a finite recovery, finite_model or analyze current record. Supply the original tool and its input. At most 96 distinct pairs.",
        _CASE,
        lean_check,
    ),
    "lean_trials": (
        "Check your own cases (1–44 lean_check inputs, at most 96 distinct pairs in total) together in Lean, or omit cases to replay the original 44 trials.",
        _schema({"cases": {"type": "array", "minItems": 1, "maxItems": 44, "items": _CASE}}),
        lean_trials,
    ),
    "lean_search": (
        "Find guarded theorem and definition names by substring in live v6 and archived v1/v3. Use lean_declaration for a live kernel report.",
        _schema(
            {
                "query": {"type": "string", "maxLength": 160},
                "collection": {"type": "string", "enum": ["live", "archive", "all"]},
                "kind": {"type": "string", "enum": ["theorem", "definition"]},
                "offset": {"type": "integer", "minimum": 0, "maximum": 25079},
                "limit": {"type": "integer", "minimum": 1, "maximum": 50},
            }
        ),
        lean_search,
    ),
    "lean_declaration": (
        "Inspect a name from lean_search or lean_graph and its axioms. recheck=true also rechecks the module. Alternatively, pass source_id alone from research_search to recheck a pinned Lean file.",
        _schema(
            {
                "name": {"type": "string", "minLength": 1, "maxLength": 120},
                "recheck": {"type": "boolean"},
                "source_id": {"type": "integer", "minimum": 0, "maximum": 2345},
            },
        ),
        lean_declaration,
    ),
}
