#!/usr/bin/env python3
"""Add the missing index rows of the record folders' README tables (tracker #214).

theory/conjectures/README.md and theory/changes/README.md each keep a table with one row per record (C-NNN, TC-NNN);
claims_register.py's check fails when a record has no row. This writes the missing rows, and only those: a row is
made from the record's own heading and header, and placed after the last row with a smaller identifier. Rows already
in a table are never changed, so a row rewritten by hand stays as written. Only the record files git tracks are read
(staged ones count), as claims_register.py reads them. Deterministic, and a second run changes nothing.

Usage: python3 .github/scripts/record_indexes.py [--check]
  --check  write nothing; exit 1 and name the records that have no row.
`make pins` runs it before rebuilding the claims register. Standard library only.
"""
from __future__ import annotations

import argparse
import re
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import claims_register as cr  # noqa: E402

ROOT = HERE.parents[1]
# Columns after ID and Title, by record kind: each is a header field, a list shown comma-separated, '—' when empty.
COLUMNS = {
    "C": ("status", "claim-map", "lean"),
    "TC": ("status", "from", "touches", "ruling"),
}
TITLE = re.compile(r"^#\s+(?:(?:H|C|I|E|L|TC)-\d{3,})?\s*[—:-]?\s*(.*?)\s*$")


def cell(value: str) -> str:
    value = (value or "").strip()
    if value.startswith("[") and value.endswith("]"):
        value = ", ".join(v.strip() for v in value[1:-1].split(",") if v.strip())
    value = value.replace("|", "\\|")
    return value or "—"


def title_of(text: str) -> str:
    for line in text.splitlines():
        if line.startswith("# "):
            return cell(TITLE.match(line).group(1))
    return "—"


def row_for(prefix: str, rid: str, path: Path) -> str:
    text = path.read_text(encoding="utf-8")
    header = cr.parse_header(text) or {}
    values = [rid, title_of(text)] + [cell(header.get(name, "")) for name in COLUMNS[prefix]]
    return "| " + " | ".join(values) + " |"


def number(rid: str) -> int:
    return int(rid.split("-", 1)[1])


def missing_rows(root: Path = ROOT) -> dict[Path, list[tuple[str, str]]]:
    """{README path: [(id, new row)]} for every tracked record its folder's index does not list."""
    out: dict[Path, list[tuple[str, str]]] = {}
    for prefix, path in cr.record_files(root):
        if prefix not in COLUMNS:
            continue
        header = cr.parse_header(path.read_text(encoding="utf-8")) or {}
        rid = header.get("id", "")
        if not cr.RECORD_ID.match(rid) or not rid.startswith(prefix + "-"):
            continue  # claims_register.py check reports a bad header; nothing to index
        readme = root / cr.RECORD_FOLDERS[prefix][0] / "README.md"
        if not readme.is_file():
            continue
        listed = re.findall(rf"^\| ({prefix}-\d{{3,}}) \|", readme.read_text(encoding="utf-8"), re.M)
        if rid not in listed:
            out.setdefault(readme, []).append((rid, row_for(prefix, rid, path)))
    return out


def insert(text: str, prefix: str, rows: list[tuple[str, str]]) -> str:
    lines = text.split("\n")
    for rid, row in sorted(rows, key=lambda r: number(r[0])):
        indexed = [(i, m.group(1)) for i, line in enumerate(lines)
                   if (m := re.match(rf"^\| ({prefix}-\d{{3,}}) \|", line))]
        before = [i for i, other in indexed if number(other) < number(rid)]
        at = (before[-1] if before else indexed[0][0] - 1) + 1 if indexed else len(lines)
        lines.insert(at, row)
    return "\n".join(lines)


def main(argv=None) -> int:
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("--check", action="store_true")
    args = parser.parse_args(argv)
    found = missing_rows(ROOT)
    if args.check:
        for readme, rows in found.items():
            for rid, _ in rows:
                print(f"{readme.relative_to(ROOT)}: no index row for {rid}: run `make pins`")
        print("record indexes complete" if not found else "FAIL: records without an index row")
        return 1 if found else 0
    for readme, rows in found.items():
        prefix = rows[0][0].split("-", 1)[0]
        readme.write_text(insert(readme.read_text(encoding="utf-8"), prefix, rows), encoding="utf-8")
        for rid, _ in rows:
            print(f"added the index row of {rid} to {readme.relative_to(ROOT)}")
    if not found:
        print("record indexes complete; nothing written")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
