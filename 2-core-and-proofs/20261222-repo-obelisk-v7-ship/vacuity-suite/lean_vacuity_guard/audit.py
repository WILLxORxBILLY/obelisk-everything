# Copyright 2026 lean-vacuity-guard contributors
# SPDX-License-Identifier: Apache-2.0

"""Scan Lean sources and optional compiled-export graphs."""

from __future__ import annotations

import json
import shutil
import subprocess
from pathlib import Path

from lean_vacuity_guard.detectors import (
    TRACKED,
    Finding,
    compare_footprint,
    detect_contradictory,
    detect_drift,
    detect_lookup,
    detect_uninhabited,
    display_path,
)
from lean_vacuity_guard.errors import UsageError
from lean_vacuity_guard.graph import parse_export
from lean_vacuity_guard.scan import blank_comments, parse_decls
from lean_vacuity_guard.version import __version__


def collect(path: Path) -> tuple[list[Path], list[Path]]:
    if path.is_file():
        if path.suffix == ".lean":
            return [path], []
        if path.name.endswith(".olean-export") or path.suffix == ".export":
            return [], [path]
        raise UsageError(f"not a Lean source or export graph: {path}")
    if not path.is_dir():
        raise UsageError(f"path not found: {path}")
    leans: list[Path] = []
    exports: list[Path] = []
    for item in path.rglob("*"):
        if not item.is_file():
            continue
        if item.suffix == ".lean":
            leans.append(item)
        elif item.name.endswith(".olean-export") or item.suffix == ".export":
            exports.append(item)
    leans.sort(key=lambda item: item.as_posix())
    exports.sort(key=lambda item: item.as_posix())
    return leans, exports


def export_script() -> Path:
    candidates = [
        Path(__file__).resolve().parent.parent / "lean" / "ExportDecls.lean",
        Path.cwd() / "lean" / "ExportDecls.lean",
    ]
    for candidate in candidates:
        if candidate.is_file():
            return candidate
    raise UsageError("lean/ExportDecls.lean not found")


def invoke_lean(lean_files: list[Path]) -> str:
    """Run ``lean --run lean/ExportDecls.lean <files...>`` and return stdout."""
    lean = shutil.which("lean")
    if not lean:
        raise UsageError("lean executable not found on PATH")
    script = export_script()
    cmd = [lean, "--run", str(script), *[str(item) for item in lean_files]]
    proc = subprocess.run(cmd, capture_output=True, text=True)
    if proc.returncode != 0:
        detail = (proc.stderr or proc.stdout).strip()
        raise UsageError(f"lean --run exited {proc.returncode}: {detail}")
    return proc.stdout


def load_baseline(path: Path) -> dict[str, int]:
    if not path.is_file():
        raise UsageError(f"baseline not found: {path}")
    try:
        data = json.loads(path.read_text(encoding="utf-8"))
    except json.JSONDecodeError as exc:
        raise UsageError(f"baseline is not JSON: {path}") from exc
    uses = data.get("uses", data) if isinstance(data, dict) else None
    if not isinstance(uses, dict):
        raise UsageError("baseline must be an object of counts or {\"uses\": {...}}")
    parsed: dict[str, int] = {}
    for key, value in uses.items():
        if key not in TRACKED:
            continue
        if isinstance(value, bool) or not isinstance(value, int):
            raise UsageError(f"baseline count for {key} must be an integer")
        parsed[key] = value
    return parsed


def _baseline_groups(
    lean_files: list[Path],
    scan: Path,
    explicit: Path | None,
) -> list[tuple[dict[str, int], list[Path]]]:
    if explicit is not None:
        return [(load_baseline(explicit), lean_files)]
    groups: list[tuple[dict[str, int], list[Path]]] = []
    if scan.is_file():
        sibling = scan.parent / "baseline.json"
        candidates = [sibling] if sibling.is_file() else []
    else:
        candidates = sorted(scan.rglob("baseline.json"), key=lambda item: item.as_posix())
    for candidate in candidates:
        scoped = [
            item
            for item in lean_files
            if item.resolve().parent == candidate.resolve().parent
        ]
        groups.append((load_baseline(candidate), scoped))
    return groups


def _scan_root(path: Path) -> Path:
    return path if path.is_dir() else path.parent


def audit(
    path: str | Path,
    *,
    baseline: str | Path | None = None,
    olean_export: bool = False,
) -> dict[str, object]:
    """Audit ``path`` and return a stable report dict. Raises ``UsageError``."""
    root = Path(path)
    if not root.exists():
        raise UsageError(f"path not found: {root}")
    lean_files, export_files = collect(root)
    sources: dict[Path, str] = {}
    decls = []
    for lean_file in lean_files:
        text = lean_file.read_text(encoding="utf-8").replace("\r\n", "\n").replace("\r", "\n")
        blanked = blank_comments(text)
        sources[lean_file.resolve()] = blanked
        decls.extend(parse_decls(blanked, lean_file))
    rows = []
    for export_file in export_files:
        text = export_file.read_text(encoding="utf-8")
        rows.extend(parse_export(text, display_path(export_file)))
    if olean_export:
        rows.extend(parse_export(invoke_lean(lean_files), "<lean>"))
    findings: list[Finding] = []
    findings.extend(detect_contradictory(decls))
    findings.extend(detect_uninhabited(decls))
    findings.extend(detect_lookup(decls))
    findings.extend(detect_drift(decls, lean_files, sources, rows, _scan_root(root)))
    explicit = Path(baseline) if baseline is not None else None
    for counts, scoped in _baseline_groups(lean_files, root, explicit):
        findings.extend(compare_footprint(scoped, sources, decls, counts))
    return render(root, findings)


def render(path: Path, findings: list[Finding]) -> dict[str, object]:
    ordered = sorted(findings, key=lambda item: (item.id, item.file, item.line, item.decl, item.message))
    return {
        "tool": "lean-vacuity-guard",
        "version": __version__,
        "path": display_path(path),
        "findings": [item.to_json() for item in ordered],
    }


def dumps(report: dict[str, object]) -> str:
    return json.dumps(report, indent=2, ensure_ascii=True) + "\n"
