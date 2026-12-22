"""Source locations for stated assumptions, invariants and corollaries.

These are references in prose. They do not establish proof dependencies.
"""

import re
import subprocess
from pathlib import Path


_BOUNDARY = re.compile(
    r"^(?:#{1,6}[ \t]+(?P<section>.+)|\*\*(?P<id>C\d+)\.[ \t]+|\*\*Count:\*\*)",
    re.MULTILINE,
)
_INLINE = re.compile(r"`([^`\n]+)`")


def axiom_sources(repo: Path, revision: str) -> list[dict]:
    """Read the source at the audited commit so even a later checkout can verify a link."""
    roles = {
        **dict.fromkeys(("P1", "P2", "P3", "P4"), "projective main theorem"),
        "P5": "complex extension", "P6": "composition",
        "E": "cited hypothesis", "S": "sandwich identifications", "R": "readings",
        **dict.fromkeys(("O1", "O2", "O3"), "operational alternative to P1 and P2"),
        **dict.fromkeys(("Q1", "Q2", "Q3"), "quadratic alternative for the real slice"),
    }
    rows = []
    for path, start, stop, pattern in (
        ("THEORY.md", "## 2. Axioms", "## 3.", r"^- \*\*([A-Z]\d*)\."),
        ("core/Obelisk/Primitives.lean", "# The invariants", "-/", r"^(\d+)\. "),
    ):
        source = subprocess.check_output(["git", "show", f"{revision}:{path}"], cwd=repo)
        lines = source.decode("utf-8").splitlines()
        first = lines.index(start) + 1
        last = next(i for i in range(first, len(lines)) if lines[i].startswith(stop))
        for i in range(first, last):
            match = re.match(pattern, lines[i])
            if not match:
                continue
            key = match[1]
            if key.isdecimal():
                key, role = f"invariant.{key}", "locked invariant"
            else:
                role = roles[key]
            end = i + 1
            while end < last and lines[end].startswith("  "):
                end += 1
            anchor = f"{path}#L{i+1}"
            fragment = anchor if end == i + 1 else f"{anchor}-L{end}"
            rows.append(dict(id=key, role=role, revision=revision, anchor=anchor,
                             line=i + 1, end_line=end, quote="\n".join(lines[i:end]),
                             url=f"https://github.com/WILLxORxBILLY/obelisk-v6/blob/{revision}/{fragment}"))
    if [row["id"] for row in rows] != [*roles, *(f"invariant.{i}" for i in range(1, 5))]:
        raise ValueError("Review the changed axiom or invariant list before publishing links")
    return rows


def catalog(repo: Path, ids: set[str]) -> list[dict]:
    """Return groups in document order, with inclusive one-based line ranges.

    Only exact inline-code matches enter refs. Keep other inline symbols,
    including abbreviations, module names and expressions, as unresolved.
    """
    text = (repo / "THEORY.md").read_text(encoding="utf-8")
    marks = list(_BOUNDARY.finditer(text))
    section = ""
    groups = []
    seen = set()
    for i, mark in enumerate(marks):
        if mark["section"]:
            section = mark["section"].strip()
        key = mark["id"]
        if key is None:
            continue
        end = marks[i + 1].start() if i + 1 < len(marks) else len(text)
        body = text[mark.end():end].rstrip()
        title, closed, _ = body.partition("**")  # C66 spans two lines.
        line = text.count("\n", 0, mark.start()) + 1
        if not closed or key in seen:
            raise ValueError(f"Malformed or duplicate {key} at THEORY.md:{line}")
        seen.add(key)
        symbols = dict.fromkeys(_INLINE.findall(body))
        group = {
            "id": key,
            "anchor": f"THEORY.md#L{line}",
            "line": line,
            "end_line": line + body.count("\n"),
            "section": section,
            "title": " ".join(title.split()).removesuffix("."),
            "refs": [name for name in symbols if name in ids],
        }
        other = [name for name in symbols if name not in ids]
        if other:
            group["unresolved"] = other
        groups.append(group)
    return groups
