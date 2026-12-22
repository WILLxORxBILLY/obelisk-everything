#!/usr/bin/env python3
"""tracker #214, recheck: the register's history rules after the recheck fixes (R2-1 to R2-3), run over every committed
revision of theory/CLAIMS.jsonl. Agent-written by ratchet for the head session b7231f99, 2026-11-13.

Run from the repository root: python3 records/runs/20261113-stable-refs/evidence/recheck-fixes/history_rules_over_history.py

For each commit that changed the register (all refs, side branches and merges included, `git log --all --full-history`):
- a commit with one parent: its register against the parent's, as plain `check` would compare a tree with its base;
- a merge: its register against the merge-base of its first two parents (the base) and both parents (HEAD and
  MERGE_HEAD), as plain `check` compares a merge in progress, where a row has to keep to only one parent.
Rule (v) here uses the ids of the registers compared (no walk). Then the tree as it is now, with the walk, as plain
`check` runs it. Prints every finding; read-only. With --literal, a hand field must be unchanged once committed (the
literal reading of "may only be added, never removed or changed"), instead of only added to (claims_register.extends).
"""
import subprocess
import sys

sys.path.insert(0, ".github/scripts")
import claims_register as cr  # noqa: E402


if "--literal" in sys.argv:
    cr.extends = lambda old, new: old == new


def git(*args):
    return subprocess.run(["git", *args], capture_output=True, text=True).stdout


def reg(rev):
    return cr.jsonl_at(cr.OBELISK, rev, cr.REGISTER_PATH)


def ids(rows):
    return {r["id"] for r in rows or []}


commits = git("log", "--all", "--full-history", "--format=%H %P", "--", cr.REGISTER_PATH).splitlines()
findings = 0
for line in reversed(commits):
    commit, *parents = line.split()
    rows = reg(commit)
    if rows is None or not parents:
        continue
    if len(parents) == 1:
        before = reg(parents[0])
        if before is None:
            continue
        history = cr.History(parents[0], f"its parent {parents[0][:8]}", base_rows=before,
                             committed=ids(before) | ids(rows))
    else:
        base = git("merge-base", parents[0], parents[1]).strip()
        sides = [reg(p) or [] for p in parents[:2]]
        history = cr.History(base, f"the merge-base of its parents {base[:8]}", base_rows=reg(base) or [],
                             committed=ids(reg(base)) | ids(sides[0]) | ids(sides[1]), merging=True,
                             tips=[("HEAD (first parent)", sides[0]), ("MERGE_HEAD (second parent)", sides[1])])
    errors = cr.history_errors(rows, history)
    if errors:
        findings += 1
        print(commit[:8], "against", history.how, f"({len(errors)})")
        for error in errors:
            print("   ", cr.short(error, 220))
print("commits that changed the register:", len(commits), "with a finding:", findings)
history = cr.register_history(cr.OBELISK)
errors = cr.history_errors(cr.load_register(cr.OBELISK), history)
print("the tree now,", cr.history_scope(history), "->", errors or "no finding")
