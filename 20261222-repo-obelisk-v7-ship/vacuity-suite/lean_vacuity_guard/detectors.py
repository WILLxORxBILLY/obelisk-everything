# Copyright 2026 lean-vacuity-guard contributors
# SPDX-License-Identifier: Apache-2.0

"""The five vacuity detectors."""

from __future__ import annotations

import re
from dataclasses import dataclass
from pathlib import Path

from lean_vacuity_guard.graph import Components, ExportRow
from lean_vacuity_guard.rational import contradiction_reason
from lean_vacuity_guard.scan import (
    Decl,
    binder_map,
    contains_name,
    hypothesis_types,
    iter_binders,
    statement_type,
)

TRACKED = (
    "Classical.choice",
    "propext",
    "Quot.sound",
    "native_decide",
    "sorry",
    "axiom",
)

_GENERAL_HEADS = {"Nat", "ℕ", "Int", "ℤ", "Rat", "ℚ", "Real", "ℝ", "Type", "Sort"}
_FINITE_HEADS = {"Bool", "Unit", "Empty", "PUnit", "Fin"}
_DECIDE = re.compile(r"^by\s+(native_decide|decide)\s*$")
_CASES = re.compile(r"\b(?:cases|match)\s+([A-Za-z_][A-Za-z0-9_']*)")
_CTOR = re.compile(r"(?m)^[ \t]*\|[ \t]*([A-Za-z_][A-Za-z0-9_']*)(.*)$")


@dataclass(frozen=True)
class Finding:
    id: str
    file: str
    line: int
    decl: str
    message: str

    def to_json(self) -> dict[str, object]:
        return {
            "id": self.id,
            "class": self.id,
            "file": self.file,
            "line": self.line,
            "decl": self.decl,
            "message": self.message,
        }


def display_path(path: Path) -> str:
    try:
        return path.resolve().relative_to(Path.cwd().resolve()).as_posix()
    except ValueError:
        return path.as_posix()


def detect_contradictory(decls: list[Decl]) -> list[Finding]:
    findings: list[Finding] = []
    for decl in decls:
        if decl.kind not in ("theorem", "lemma"):
            continue
        reason = contradiction_reason(hypothesis_types(decl))
        if reason is None:
            continue
        findings.append(
            Finding(
                id="contradictory-hypothesis",
                file=display_path(decl.path),
                line=decl.line,
                decl=decl.name,
                message=f"contradictory hypotheses: {reason}",
            )
        )
    return findings


def _is_parametric(decl: Decl) -> bool:
    if decl.kind not in ("structure", "class"):
        return False
    return bool(iter_binders(decl.header, decl.kind))


def _is_witness(decl: Decl, struct_name: str) -> bool:
    if decl.kind == "instance":
        if ("Inhabited" in decl.header or "Nonempty" in decl.header) and contains_name(
            decl.header, struct_name
        ):
            return True
    if decl.kind in ("example", "def", "theorem", "lemma"):
        statement = statement_type(decl.header, decl.kind)
        if not contains_name(statement, struct_name):
            return False
        if decl.kind in ("example", "def"):
            return True
        if "Nonempty" in statement or "Inhabited" in statement:
            return True
    return False


def _used_as_carrier(decl: Decl, struct_name: str) -> bool:
    if decl.kind not in ("theorem", "lemma"):
        return False
    for names, typ in iter_binders(decl.header, decl.kind):
        if names and _head(typ) == struct_name:
            return True
        if not names and _head(typ) == struct_name:
            return True
    return False


def _head(typ: str) -> str:
    i = 0
    while i < len(typ) and typ[i].isspace():
        i += 1
    if i < len(typ) and typ[i] == "@":
        i += 1
    j = i
    if j < len(typ) and (typ[j].isalpha() or typ[j] == "_"):
        j += 1
        while j < len(typ) and (typ[j].isalnum() or typ[j] in "_'"):
            j += 1
        return typ[i:j]
    return ""


def detect_uninhabited(decls: list[Decl]) -> list[Finding]:
    structs = [decl for decl in decls if _is_parametric(decl)]
    findings: list[Finding] = []
    for struct in structs:
        if any(_is_witness(decl, struct.name) for decl in decls):
            continue
        users = [decl for decl in decls if _used_as_carrier(decl, struct.name)]
        if not users:
            continue
        user = sorted(users, key=lambda item: (display_path(item.path), item.line, item.name))[0]
        findings.append(
            Finding(
                id="uninhabited-carrier",
                file=display_path(user.path),
                line=user.line,
                decl=user.name or struct.name,
                message=(
                    f"parametric {struct.kind} {struct.name} is used as a carrier "
                    "with no Inhabited instance, Nonempty witness, or example def "
                    "in the file set"
                ),
            )
        )
    return findings


def _finite_inductives(decls: list[Decl]) -> set[str]:
    names: set[str] = set()
    for decl in decls:
        if decl.kind != "inductive":
            continue
        ctors = _CTOR.findall(decl.proof)
        if not ctors:
            continue
        nullary = True
        for _name, rest in ctors:
            rest = rest.strip()
            if rest.startswith(("(", "{", "[")):
                nullary = False
                break
            if "→" in rest or "->" in rest:
                nullary = False
                break
        if nullary:
            names.add(decl.name)
    return names


def _is_general(decl: Decl) -> bool:
    for _names, typ in iter_binders(decl.header, decl.kind):
        head = _head(typ)
        if head in _GENERAL_HEADS:
            return True
        stripped = typ.strip()
        if stripped and stripped[0].islower() and " " not in stripped and stripped not in _FINITE_HEADS:
            return True
    statement = statement_type(decl.header, decl.kind)
    if re.search(r"(?:∀|forall)\b", statement):
        return True
    return False


def _finite_lookup(decl: Decl, finite_names: set[str]) -> bool:
    proof = decl.proof.strip()
    if not proof.startswith("by"):
        return False
    body = proof[2:]
    if re.search(r"\binduction\b", body) or re.search(r"\bcalc\b", body):
        return False
    if re.search(r"\bsucc\b", body) or re.search(r"\bih\b", body):
        return False
    targets = _CASES.findall(body)
    if not targets:
        return False
    mapped = binder_map(decl)
    finite = _FINITE_HEADS | finite_names
    matched = False
    for target in targets:
        if _head(mapped.get(target, "")) in finite:
            matched = True
    if not matched:
        return False
    return _is_general(decl)


def detect_lookup(decls: list[Decl]) -> list[Finding]:
    finite_names = _finite_inductives(decls)
    findings: list[Finding] = []
    for decl in decls:
        if decl.kind not in ("theorem", "lemma", "def"):
            continue
        if not _is_general(decl):
            continue
        proof = decl.proof.strip()
        match = _DECIDE.match(proof)
        if match:
            findings.append(
                Finding(
                    id="lookup-wrapper",
                    file=display_path(decl.path),
                    line=decl.line,
                    decl=decl.name,
                    message=f"general statement proved entirely by {match.group(1)}",
                )
            )
            continue
        if _finite_lookup(decl, finite_names):
            findings.append(
                Finding(
                    id="lookup-wrapper",
                    file=display_path(decl.path),
                    line=decl.line,
                    decl=decl.name,
                    message=(
                        "general statement proved by an exhaustive match on a "
                        "finite type with no inductive step"
                    ),
                )
            )
    return findings


def detect_drift(
    decls: list[Decl],
    lean_files: list[Path],
    sources: dict[Path, str],
    rows: list[ExportRow],
    root: Path,
) -> list[Finding]:
    findings: list[Finding] = []
    by_name: dict[str, list[ExportRow]] = {}
    for row in rows:
        by_name.setdefault(row.name, []).append(row)
    for name in sorted(by_name):
        hashes = {row.type_hash for row in by_name[name]}
        if len(hashes) < 2:
            continue
        first = min(by_name[name], key=lambda row: (row.source, row.line, row.file))
        shown = ", ".join(sorted(hashes))
        findings.append(
            Finding(
                id="declaration-drift",
                file=first.source,
                line=first.line,
                decl=name,
                message=f"duplicate declaration {name} has differing type hashes: {shown}",
            )
        )
    if lean_files and root.exists():
        try:
            components = Components(lean_files, sources, root)
        except ValueError:
            components = None
        if components is not None:
            structs = [decl for decl in decls if decl.kind in ("structure", "class") and decl.name]
            for struct in structs:
                for decl in decls:
                    if decl.kind not in ("theorem", "lemma"):
                        continue
                    if decl.path.resolve() == struct.path.resolve():
                        continue
                    if not _used_as_carrier(decl, struct.name):
                        continue
                    if components.same(decl.path, struct.path):
                        continue
                    findings.append(
                        Finding(
                            id="declaration-drift",
                            file=display_path(decl.path),
                            line=decl.line,
                            decl=decl.name,
                            message=(
                                f"theorem {decl.name} uses carrier {struct.name}, "
                                "which lies in a different import-graph component"
                            ),
                        )
                    )
    return findings


def count_uses(blanked: str) -> dict[str, int]:
    return {
        "Classical.choice": len(re.findall(r"\bClassical\.choice\b", blanked)),
        "propext": len(re.findall(r"\bpropext\b", blanked)),
        "Quot.sound": len(re.findall(r"\bQuot\.sound\b", blanked)),
        "native_decide": len(re.findall(r"\bnative_decide\b", blanked)),
        "sorry": len(re.findall(r"\bsorry\b", blanked)),
        "axiom": len(re.findall(r"(?m)(?:^|\s)axiom\b", blanked)),
    }


def compare_footprint(
    files: list[Path],
    sources: dict[Path, str],
    decls: list[Decl],
    baseline: dict[str, int],
) -> list[Finding]:
    totals = {name: 0 for name in TRACKED}
    per_file: dict[Path, dict[str, int]] = {}
    for path in files:
        counts = count_uses(sources.get(path.resolve(), ""))
        per_file[path] = counts
        for name in TRACKED:
            totals[name] += counts[name]
    additions = [
        (name, totals[name], baseline.get(name, 0))
        for name in TRACKED
        if totals[name] > baseline.get(name, 0)
    ]
    if not additions:
        return []
    added = {name for name, _got, _base in additions}
    chosen = sorted(files, key=lambda path: path.as_posix())[0]
    for path in sorted(files, key=lambda item: item.as_posix()):
        if any(per_file[path][name] > 0 for name in added):
            chosen = path
            break
    decl_name = ""
    decl_line = 1
    for decl in decls:
        if decl.path.resolve() != chosen.resolve():
            continue
        blob = decl.header + "\n" + decl.proof
        if any(name != "axiom" and name in blob for name in added) or (
            "axiom" in added and decl.kind == "axiom"
        ):
            decl_name = decl.name
            decl_line = decl.line
            break
    detail = ", ".join(f"{name} {got} > {base}" for name, got, base in additions)
    return [
        Finding(
            id="axiom-footprint",
            file=display_path(chosen),
            line=decl_line,
            decl=decl_name,
            message=f"axiom footprint additions: {detail}",
        )
    ]
