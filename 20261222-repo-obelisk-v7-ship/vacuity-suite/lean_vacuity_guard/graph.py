# Copyright 2026 lean-vacuity-guard contributors
# SPDX-License-Identifier: Apache-2.0

"""Import graph and the line-oriented compiled-export format.

One declaration per line: ``name|kind|typeHash|file``. Blank lines and lines
starting with ``#`` are ignored. Type hashes are opaque strings.
"""

from __future__ import annotations

import re
from dataclasses import dataclass
from pathlib import Path


@dataclass(frozen=True)
class ExportRow:
    name: str
    kind: str
    type_hash: str
    file: str
    source: str
    line: int


def parse_export(text: str, source: str) -> list[ExportRow]:
    rows: list[ExportRow] = []
    for line_no, raw in enumerate(text.splitlines(), start=1):
        line = raw.strip()
        if not line or line.startswith("#"):
            continue
        parts = [part.strip() for part in line.split("|")]
        if len(parts) < 4:
            continue
        name, kind, type_hash = parts[0], parts[1], parts[2]
        file = "|".join(parts[3:]).strip()
        if not name or not type_hash:
            continue
        rows.append(
            ExportRow(
                name=name,
                kind=kind,
                type_hash=type_hash,
                file=file,
                source=source,
                line=line_no,
            )
        )
    return rows


_IMPORT = re.compile(r"(?m)^[ \t]*import\s+([A-Za-z_][A-Za-z0-9_.']*)")


def module_name(path: Path, root: Path) -> str:
    rel = path.resolve().relative_to(root.resolve()).with_suffix("")
    return ".".join(rel.parts)


class Components:
    def __init__(self, files: list[Path], sources: dict[Path, str], root: Path) -> None:
        self.root = root
        self.parent: dict[Path, Path] = {}
        self.by_module: dict[str, Path] = {}
        for path in files:
            resolved = path.resolve()
            self.parent[resolved] = resolved
            self.by_module[module_name(path, root)] = resolved
        for path in files:
            text = sources.get(path.resolve(), "")
            for match in _IMPORT.finditer(text):
                target = self.by_module.get(match.group(1))
                if target is not None:
                    self.union(path.resolve(), target)

    def find(self, path: Path) -> Path:
        seen = path.resolve()
        while self.parent[seen] != seen:
            self.parent[seen] = self.parent[self.parent[seen]]
            seen = self.parent[seen]
        return seen

    def union(self, left: Path, right: Path) -> None:
        ra = self.find(left)
        rb = self.find(right)
        if ra != rb:
            self.parent[rb] = ra

    def same(self, left: Path, right: Path) -> bool:
        return self.find(left) == self.find(right)
