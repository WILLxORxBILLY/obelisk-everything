#!/usr/bin/env python3
"""tracker #214: finish a merge of the pin-removal branch into a branch that kept the old procedure.

Run from the root of the merged tree, while `git merge --no-commit <the pin-removal branch>` is in progress (this file
arrives with the merge). It does the hand steps of the merge recipe in RESULTS.md, and only those:

1. The data files the migration rewrites, and the files `make pins` regenerates, are taken from the receiving branch
   (git's "ours"), conflicted or not: theory/CLAIMS.jsonl, theory/claims-bindings.json,
   .github/scripts/research_contract.current-edition.json, .github/scripts/program_scope.json, records/runs/INDEX.md.
   This branch's versions of them are the migration's output on its own base, so nothing of this branch is lost; the
   receiving branch's edits to them (a new binding, a re-numbered line reference) are kept and then migrated.
2. In the check code whose pins this branch removed (check_all.py, test_claims_register.py), each conflicting hunk is
   resolved to this branch's side; every hunk git merged on its own (for instance new assertions of the receiving
   branch) is kept. Each "ours" side dropped this way is printed, so a person can see that it was only a re-pin.
3. migrate.py (converts any line reference the receiving branch wrote, removes the pins from its data), then
   `make pins`, and stages what they wrote.

Any other conflicted file is left as it is and named; the script then exits 1, and that file is settled by hand.
It never commits. Afterwards: `make check`, `python3 .github/scripts/check_all.py`, review, commit.
Standard library and git only.
"""
from __future__ import annotations

import subprocess
import sys
import tempfile
from pathlib import Path

ROOT = Path.cwd()
OURS = ["theory/CLAIMS.jsonl", "theory/claims-bindings.json",
        ".github/scripts/research_contract.current-edition.json", ".github/scripts/program_scope.json",
        "records/runs/INDEX.md"]
HUNKS_THEIRS = [".github/scripts/check_all.py", ".github/scripts/test_claims_register.py"]
MIGRATE = "records/runs/20261113-stable-refs/migrate.py"
# The other files `make pins` may write (record_indexes.py adds missing rows to these tables).
DERIVED = ["theory/conjectures/README.md", "theory/changes/README.md"]


def git(*args: str, check: bool = True) -> subprocess.CompletedProcess:
    return subprocess.run(["git", *args], cwd=ROOT, capture_output=True, text=True, check=check)


def stage(number: int, path: str) -> str | None:
    result = git("show", f":{number}:{path}", check=False)
    return result.stdout if result.returncode == 0 else None


def conflict_sides(text: str) -> list[str]:
    """The "ours" side of every conflict block in a file git left with markers."""
    sides, current, inside = [], [], None
    for line in text.splitlines(keepends=True):
        if line.startswith("<<<<<<< "):
            inside, current = "ours", []
        elif line.startswith("=======") and inside == "ours":
            sides.append("".join(current))
            inside = "theirs"
        elif line.startswith(">>>>>>> ") and inside == "theirs":
            inside = None
        elif inside == "ours":
            current.append(line)
    return sides


def main() -> int:
    if not (ROOT / ".git").exists() or git("rev-parse", "-q", "--verify", "MERGE_HEAD", check=False).returncode:
        print("refusing: run from the root of a tree with a merge in progress (git merge --no-commit ...)",
              file=sys.stderr)
        return 2
    unmerged = [p for p in git("diff", "--name-only", "--diff-filter=U").stdout.splitlines() if p]
    left = []
    for path in OURS:
        # `checkout HEAD -- path` writes the receiving branch's version to the index and the file, which also
        # settles a conflict on it. A path the receiving branch does not have is left as merged.
        if git("checkout", "HEAD", "--", path, check=False).returncode == 0:
            print(f"took the receiving branch's {path}")
    for path in HUNKS_THEIRS:
        if path not in unmerged:
            continue
        base, ours, theirs = stage(1, path), stage(2, path), stage(3, path)
        if None in (base, ours, theirs):
            left.append(path)
            continue
        dropped = conflict_sides((ROOT / path).read_text(encoding="utf-8"))
        with tempfile.TemporaryDirectory(prefix="resolve-214-") as directory:
            scratch = Path(directory)
            for name, text in (("base", base), ("ours", ours), ("theirs", theirs)):
                (scratch / name).write_text(text, encoding="utf-8")
            merged = subprocess.run(["git", "merge-file", "-p", "--theirs", str(scratch / "ours"),
                                     str(scratch / "base"), str(scratch / "theirs")],
                                    cwd=ROOT, capture_output=True, text=True)
        (ROOT / path).write_text(merged.stdout, encoding="utf-8")
        git("add", "--", path)
        print(f"{path}: {len(dropped)} conflicting hunk(s) resolved to this branch's side; the receiving branch's "
              f"side of each, dropped:")
        for number, side in enumerate(dropped, 1):
            print(f"--- dropped hunk {number} ({len(side.splitlines())} lines)")
            print(side, end="" if side.endswith("\n") else "\n")
    left += [p for p in git("diff", "--name-only", "--diff-filter=U").stdout.splitlines() if p and p not in left]
    if left:
        for path in left:
            print(f"NOT RESOLVED (settle by hand, then run this again): {path}", file=sys.stderr)
        return 1
    for command in ([sys.executable, MIGRATE], ["make", "pins"]):
        print("$", " ".join(command), flush=True)
        if subprocess.run(command, cwd=ROOT).returncode:
            print(f"FAILED: {' '.join(command)}", file=sys.stderr)
            return 1
    # Stage what the migration and `make pins` wrote, so the merge commit holds it.
    written = OURS + DERIVED
    git("add", "--", *[p for p in written if (ROOT / p).exists()])
    print("staged:", ", ".join(written))
    print("resolved; next: make check, python3 .github/scripts/check_all.py, review the dropped hunks, commit")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
