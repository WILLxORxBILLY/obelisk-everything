"""tracker #219, review-219-GR4 finding 2: did honest past practice edit or remove an existing row of
theory/APPROVALS.jsonl? Read-only: for every first-parent commit on main (default: since 719ba0a4; `all` for the whole
line) that changed the file, the rule `changed_approval_rows` (claims_register.py) is run against its first parent.

  python3 records/runs/20261113-stable-refs/history_run_approvals.py [ref] [since|all]
"""
import sys
from pathlib import Path

ROOT = Path.cwd()
sys.path.insert(0, str(ROOT / ".github/scripts"))
import claims_register as cr  # noqa: E402

ref = sys.argv[1] if len(sys.argv) > 1 else "main"
scope = sys.argv[2] if len(sys.argv) > 2 else "since"
span = ref if scope == "all" else f"719ba0a4..{ref}"
listed = cr.git_text(ROOT, "log", "--first-parent", "--format=%H %P", span, "--", cr.APPROVALS_PATH) or ""
failing = 0
for line in listed.splitlines():
    parts = line.split()
    if len(parts) < 2:
        print(f"## {parts[0][:8]}: the file's first commit, nothing before it")
        continue
    commit, parent = parts[0], parts[1]
    lines = cr.changed_approval_rows(cr.git_text(ROOT, "show", f"{parent}:{cr.APPROVALS_PATH}"),
                                     cr.git_text(ROOT, "show", f"{commit}:{cr.APPROVALS_PATH}") or "")
    subject = (cr.git_text(ROOT, "log", "-1", "--format=%s", commit) or "").strip()
    print(f"## {parent[:8]}..{commit[:8]}: {'PASS' if not lines else f'FAIL ({len(lines)} rows)'}  {subject[:120]}")
    for text in lines:
        print("   " + text[:400])
    failing += bool(lines)
print(f"commits that edited or removed an existing row ({span}): {failing}")
