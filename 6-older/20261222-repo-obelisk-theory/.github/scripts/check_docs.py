"""Check local file targets in tracked Markdown. No model code runs here."""

from __future__ import annotations

import json
import os
import re
import subprocess
import sys
from pathlib import Path
from urllib.parse import unquote, urlsplit

LINK = re.compile(r"\]\(([^\s)]+)\)")
SCOPE = json.loads(Path(__file__).with_name("program_scope.json").read_text(encoding="utf-8"))


UNAVAILABLE: list[str] = []
# tracker #149, review finding 3: the only literals an 'elided' list may name.
ELISION_MARKS = frozenset({"...", "\u2026"})


def link_bases(root: Path, scope=None) -> tuple[dict[Path, Path], list[str]]:
    """tracker #149: the declared folder each listed run-folder copy's links were written against (program_scope.json
    'linkBases'). Returns {document: folder} and errors for a listed file or folder that is missing or outside root.
    tracker #214: entries carry no sha256 pin any more (each edit of a listed file meant a re-pin by hand); a listed
    file may change, and every link in it must still resolve, from its own folder or the declared one. A 'sha256' left
    on an entry is not read."""
    scope = SCOPE if scope is None else scope
    root = root.resolve()
    bases, errors = {}, []
    for entry in scope.get("linkBases", []):
        name, folder = entry.get("file", ""), entry.get("linksRelativeTo", "")
        document, base = (root / name).resolve(), (root / folder).resolve()
        if not name or not document.is_relative_to(root) or not document.is_file():
            errors.append(f"program_scope.json linkBases: listed file missing or outside the repository: {name}")
        elif not folder or not base.is_relative_to(root) or not base.is_dir():
            errors.append(f"program_scope.json linkBases: {name}: folder missing or outside the repository: {folder}")
        else:
            bases[document] = base
    return bases, errors


def link_elisions(root: Path, scope=None) -> tuple[dict[Path, frozenset[str]], list[str]]:
    """tracker #149: literal link targets that a listed copy writes as an elision mark (for example `(...)` in a quoted
    line), declared per file as 'elided' on its linkBases entry. Only that file skips them; anywhere else they fail. Each
    value must be an elision mark ('...' or '…') that occurs as a link target in that file (review finding 3)."""
    scope = SCOPE if scope is None else scope
    root = root.resolve()
    elisions, errors = {}, []
    for entry in scope.get("linkBases", []):
        if "elided" not in entry:
            continue
        name, elided = entry.get("file", ""), entry["elided"]
        if not isinstance(elided, list) or not elided or not all(isinstance(e, str) and e in ELISION_MARKS for e in elided):
            errors.append(f"program_scope.json linkBases: {name}: 'elided' must be a non-empty list of elision marks "
                          "('...' or '…')")
            continue
        document = (root / name).resolve()
        targets = set(LINK.findall(document.read_text(encoding="utf-8"))) if document.is_file() else set()
        absent = [e for e in elided if e not in targets]
        if absent:
            errors.append(f"program_scope.json linkBases: {name}: elided target does not occur in the file: {absent}")
            continue
        elisions[document] = frozenset(elided)
    return elisions, errors


def check_document(document: Path, root: Path, base: Path | None = None,
                   elided: frozenset[str] = frozenset()) -> list[str]:
    errors = []
    unavailable = UNAVAILABLE
    root = root.resolve()
    document = document.resolve()
    for target in LINK.findall(document.read_text(encoding="utf-8")):
        if target in elided:
            continue
        parsed = urlsplit(target)
        if parsed.scheme in {"http", "https", "mailto"}:
            continue
        if not parsed.path:
            continue
        destination = (document.parent / unquote(parsed.path)).resolve()
        if base is not None and not destination.exists():
            # A declared copy (tracker #149): the link was written for the folder named in linkBases. It is
            # resolved there and must exist there; every check below applies to that destination.
            declared = (base / unquote(parsed.path)).resolve()
            if declared.exists():
                destination = declared
        external = any(destination.is_relative_to((root / prefix).resolve()) for prefix in SCOPE["external"])
        if parsed.scheme or parsed.netloc or not (destination.is_relative_to(root) or external):
            errors.append(
                f"{os.path.relpath(document, root)}: link outside the repository: {target}"
            )
        elif not destination.exists() and not _sealed_link_resolves(document, root, unquote(parsed.path)):
            # A target under a declared unavailable root is correct locally but cannot resolve
            # in a clean checkout, because that root is gitignored run evidence. Report it as
            # unavailable rather than broken; any other missing target is still an error.
            rel = os.path.relpath(destination, root)
            normalized = rel.replace(os.sep, "/")
            if any(normalized.startswith(prefix.rstrip("/")) for prefix in SCOPE.get("linkUnavailable", [])):
                unavailable.append(
                    f"{os.path.relpath(document, root)}: target unavailable in a clean checkout: {target}"
                )
            else:
                also = f" (also missing relative to {os.path.relpath(base, root)}/)" if base is not None else ""
                errors.append(
                    f"{os.path.relpath(document, root)}: missing local target: {target}{also}"
                )
    return errors


def _sealed_link_resolves(document: Path, root: Path, target: str) -> bool:
    """Frozen run folders and the theory tree keep their bytes after a move; their links resolve through the relocation records."""
    repository = root.parents[1]
    if not (document.is_relative_to(repository / "oversight/experiments/runs") or document.is_relative_to(root / "theory")):
        return False
    if not (repository / "oversight/records/checks/tools/relocation.py").is_file():
        return False
    sys.path.insert(0, str(repository))
    from oversight.records.checks.tools.relocation import link_resolves

    return link_resolves(document, target, repository)


def in_program(name: str) -> bool:
    """Return False for sealed records and other non-program files (program_scope.json)."""
    if any(name.startswith(prefix) for prefix in SCOPE["included"]):
        return True
    return not any(name == prefix or name.startswith(prefix) for prefix in SCOPE["excluded"])


def main() -> int:
    root = Path(__file__).resolve().parents[2]
    # tracker #214: what git tracks (the index, so staged files count), never untracked files on disk: a draft not yet
    # added cannot fail this check, and a link that resolves here resolves in every clone.
    result = subprocess.run(
        ["git", "ls-files", "-z", "--cached", "--deduplicate", "--", "*.md"],
        cwd=root,
        capture_output=True,
        text=True,
        check=True,
    )
    paths = [root / name for name in result.stdout.split("\0") if name and in_program(name)]
    for prefix in SCOPE["external"]:
        listed = subprocess.run(
            ["git", "ls-files", "-z", "--cached", "--deduplicate", "--", prefix + "*.md"],
            cwd=root,
            capture_output=True,
            text=True,
            check=True,
        )
        paths += [root / name for name in listed.stdout.split("\0") if name and in_program(name)]
    if not paths:
        print("FAIL: no tracked Markdown files", file=sys.stderr)
        return 1
    bases, errors = link_bases(root)
    elisions, elision_errors = link_elisions(root)
    errors += elision_errors
    UNAVAILABLE.clear()
    for path in dict.fromkeys(paths):
        if not path.is_file():
            errors.append(f"Missing tracked document: {path}")
        else:
            errors.extend(check_document(path, root, bases.get(path.resolve()),
                                         elisions.get(path.resolve(), frozenset())))
    if errors:
        print("\n".join(errors), file=sys.stderr)
        return 1
    print(f"PASS: local file links in {len(paths)} tracked Markdown documents")
    if UNAVAILABLE:
        print(f"Unavailable in a clean checkout (gitignored run evidence): {len(UNAVAILABLE)}")
    print("External URLs and heading fragments are not checked.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
