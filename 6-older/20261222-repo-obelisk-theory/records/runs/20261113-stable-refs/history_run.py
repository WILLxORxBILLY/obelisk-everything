"""tracker #219 (GR2 finding 4): run the rule on new approved rows over history, without changing it.

For each of the last eight commits on main's first-parent line that changed theory/CLAIMS.jsonl, judge the register
committed there against its first parent as the base: the same pure function plain `check` and `build` use
(claims_register.unlicensed_approved_rows), fed from git instead of the working tree. Then the extra ranges named in
the brief (TC-044 from before its first commit; TC-043). Read-only: it only runs `git log`, `git show` and `git diff`.

Run from the repository root:  python3 records/runs/20261113-stable-refs/history_run.py [count] [ref]
(default 8 and main; the brief's eight are those below 719ba0a4: `history_run.py 8 719ba0a4`)
"""
import json
import sys
from pathlib import Path

ROOT = Path.cwd()
sys.path.insert(0, str(ROOT / ".github/scripts"))
import claims_register as cr  # noqa: E402


def show(rev, path):
    return cr.git_text(ROOT, "show", f"{rev}:{path}")


def judge(base, tip):
    rows = cr.jsonl_at(ROOT, tip, cr.REGISTER_PATH) or []
    base_rows = cr.jsonl_at(ROOT, base, cr.REGISTER_PATH)
    keys = cr.approval_keys_at(ROOT, base)
    approvals = {json.loads(l)["key"]: json.loads(l) for l in (show(tip, cr.APPROVALS_PATH) or "").splitlines()
                 if l.strip()}
    added = cr.added_change_records(cr.added_since(ROOT, base, tip), lambda p: show(tip, p))
    lines = cr.unlicensed_approved_rows(rows, base_rows, keys, approvals, added, lambda p: show(tip, p),
                                        lambda p: show(base, p))
    base_ids = {r.get("id") for r in base_rows or []}
    new_approved = [r["id"] for r in rows if r.get("status") == "approved" and r.get("id") not in base_ids]
    return new_approved, sorted(added or {}), lines


def main():
    count = int(sys.argv[1]) if len(sys.argv) > 1 else 8
    ref = sys.argv[2] if len(sys.argv) > 2 else "main"
    listed = cr.git_text(ROOT, "log", "--first-parent", ref, "--format=%H %P", "--", cr.REGISTER_PATH).split("\n")
    ranges = [(line.split()[1], line.split()[0], "first-parent commit") for line in listed
              if len(line.split()) >= 2][:count]
    extra = [("85689159", "48781a54", "TC-044 as one change: base = parent of 887ee79d (TC-044 and W-105 added), "
                                      "tip = 48781a54 (register rebuilt)"),
             ("887ee79d", "48781a54", "887ee79d..48781a54 as the brief writes it (base = 887ee79d itself)"),
             ("ebe28617^", "78c6c978", "TC-043's corrections as one change: base = parent of ebe28617 (the six "
                                       "corrected lines), tip = 78c6c978 (register rebuilt); W-103 and TC-043 were "
                                       "added at 5b4cd491, before the base")]
    for base, tip, what in ranges + extra:
        new_approved, added, lines = judge(base, tip)
        subject = cr.git_text(ROOT, "log", "-1", "--format=%s", tip).strip()
        verdict = "PASS" if not lines else f"FAIL ({len(lines)} rows)"
        print(f"## {base[:8]}..{tip[:8]} ({what}): {verdict}")
        print(f"   {subject[:150]}")
        print(f"   approved rows new since the base: {len(new_approved)} {new_approved}")
        print(f"   change records added since the base: {added}")
        for line in lines:
            print("   " + line[:700])
        print()


if __name__ == "__main__":
    main()
