#!/usr/bin/env python3
# SPDX-License-Identifier: MIT
"""tracker #214: a reminder that a change of the approved text comes with a change record or an approval.

The hand-kept pins on the theory text (THEORY.md's section digests and whole-file hash, the register's snapshot) were
re-pinned by the same editor after every edit, so they caught nothing the diff did not show, and tracker #214 removed
them. This check does not replace what they guarded. It is a reminder against forgetting the record: if any of

    theory/CURRENT-POSITION.md, theory/THEORY.md, theory/formalization/RULES.md, theory/APPROVALS.jsonl

differs between the base and the tree being checked, then a change record (a file theory/changes/TC-*) must have been
added or modified in that range (a deleted one does not count), or theory/APPROVALS.jsonl must hold a key it did not
hold at the base (an edit of an existing row does not count). Otherwise it fails with "approved text changed without a
change record or approval".

What it does not show (recheck R2-4, records/runs/20261113-stable-refs/review.md): that the record or the approval fits
the edit, or names it. Any change record touched in the range satisfies it, and so does any new approval key, so on a
branch that has already added or changed a TC record every later edit of the approved text passes. A sentence or
formula of THEORY.md can change with every check passing (review note 7). Whether the record fits the edit is review's
job.

The base is the merge-base of HEAD with main (local main, else a remote's main; tracker #219, GR4 finding 3: never HEAD's
first parent, and with no main it is not checked, exit 2); the output
names it (claims_register.history_base). The tree being checked is the working tree as git tracks it (staged and
unstaged edits of tracked files, and staged new files); an untracked file counts for nothing, as in every other check.

Exit 0 pass, 1 fail, 2 not checked (git cannot say). Standard library only. Never writes.
Agent-written by ratchet for the head session b7231f99, 2026-11-13 (review of tracker #214, note 7; recheck R2-4).
"""
from __future__ import annotations

import json
import re
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import claims_register as cr  # noqa: E402

ROOT = Path(__file__).resolve().parents[2]
APPROVED_TEXT = (cr.CP_PATH, cr.THEORY_PATH, cr.RULES_PATH, cr.APPROVALS_PATH)
CHANGE_RECORD = re.compile(r"^theory/changes/TC-\d+[^/]*$")
FAIL_LINE = "approved text changed without a change record or approval"


def changed_paths(root: Path, base: str, diff_filter: str | None = None) -> list[str] | None:
    """Tracked paths whose content differs between ``base`` and the working tree (staged new files included); with
    ``diff_filter`` (git's --diff-filter, e.g. "AM"), only those changed that way."""
    out = cr.git_text(root, "diff", "--name-only", "--no-renames", "-z",
                      *([f"--diff-filter={diff_filter}"] if diff_filter else []), base, "--")
    if out is None:
        return None
    return sorted(name for name in out.split("\0") if name)


def approval_keys(text: str | None) -> set[str]:
    keys = set()
    for line in (text or "").splitlines():
        if line.strip():
            try:
                row = json.loads(line)
            except json.JSONDecodeError:
                continue
            if isinstance(row, dict) and isinstance(row.get("key"), str):
                keys.add(row["key"])
    return keys


def check(root: Path = ROOT) -> tuple[int, list[str]]:
    base, how = cr.history_base(root)
    if base is None:
        return 2, [f"NOT CHECKED: approved-text governance needs git: {how}"]
    changed = changed_paths(root, base)
    if changed is None:
        return 2, [f"NOT CHECKED: git could not list the changes since the base, {how}"]
    edited = [path for path in APPROVED_TEXT if path in changed]
    lines = [f"base: {how}"]
    if not edited:
        lines.append("PASS: the approved text is unchanged since the base")
        return 0, lines
    # Recheck R2-4: only a change record added or modified counts; deleting one is not a record of the edit.
    added_or_modified = changed_paths(root, base, "AM")
    if added_or_modified is None:
        return 2, [f"NOT CHECKED: git could not list the changes since the base, {how}"]
    records = [path for path in added_or_modified if CHANGE_RECORD.match(path)]
    approvals = root / cr.APPROVALS_PATH
    now = approvals.read_text(encoding="utf-8") if approvals.is_file() else ""
    new_keys = sorted(approval_keys(now) - approval_keys(cr.git_text(root, "show", f"{base}:{cr.APPROVALS_PATH}")))
    lines.append(f"approved text changed since the base: {', '.join(edited)}")
    lines.append(f"change records added or modified in that range: {', '.join(records) if records else 'none'}")
    lines.append(f"new approval keys in {cr.APPROVALS_PATH} in that range: {', '.join(new_keys) if new_keys else 'none'}")
    if records or new_keys:
        lines.append("PASS (a reminder only): a change record or a new approval came with the approved-text change. "
                     "This does not show that it fits the edit or names it, and any record touched since the base "
                     "satisfies it; that is for review")
        return 0, lines
    lines.append(f"FAIL: {FAIL_LINE}: {', '.join(edited)} differ from the base ({how}), and no theory/changes/TC-* "
                 f"record was added or modified with them and no new key was added to {cr.APPROVALS_PATH}. Record the "
                 "change in its TC- record (or add the approval row it rests on), or undo the edit.")
    return 1, lines


def main(argv: list[str] | None = None, root: Path = ROOT) -> int:
    code, lines = check(root)
    stream = sys.stderr if code == 1 else sys.stdout
    print("Approved-text governance check (tracker #214):")
    for line in lines:
        print(f"  {line}", file=stream if line.startswith("FAIL") else sys.stdout)
    return code


if __name__ == "__main__":
    raise SystemExit(main())
