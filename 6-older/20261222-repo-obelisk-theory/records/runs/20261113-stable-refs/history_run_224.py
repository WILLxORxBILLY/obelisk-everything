"""tracker #224 part A (and #219 after review-219-GR3): run the two rules on approved claims over history, read-only.

For each commit on main's first-parent line that changed theory/CLAIMS.jsonl (from the oldest of the GR2 run's eight,
below 719ba0a4, up to main), judge the register committed there against its first parent as the base, with the same
pure functions plain `check` and `build` use (claims_register.unlicensed_approved_rows for new claims, unretired_rows
for claims that leave), fed from git instead of the working tree. Then the extra ranges the GR2 run judged (TC-044 and
TC-043 as one change each), the ledger tie of the approvals W-103, W-104 and W-105 (GR3 finding 6, the head's point E),
and the three refused_rewordings declarations on main against the complete-words form of condition (h) (point B).
It only runs `git log`, `git show` and `git diff`.

Run from the repository root:  python3 records/runs/20261113-stable-refs/history_run_224.py [ref]   (default main)
"""
import json
import sys
from pathlib import Path

ROOT = Path.cwd()
sys.path.insert(0, str(ROOT / ".github/scripts"))
import claims_register as cr  # noqa: E402


def show(rev, path):
    return cr.git_text(ROOT, "show", f"{rev}:{path}")


def approvals_at(rev):
    return {json.loads(l)["key"]: json.loads(l) for l in (show(rev, cr.APPROVALS_PATH) or "").splitlines() if l.strip()}


def licences(base, tip):
    added = cr.added_since(ROOT, base, tip)
    at_base = set((cr.git_text(ROOT, "ls-tree", "-r", "--name-only", base, "--", "theory/changes") or "").split())

    def state(tc):
        return "at the base" if any(p.startswith(f"theory/changes/{tc}-") for p in at_base) else "missing"
    return cr.Licences(cr.jsonl_at(ROOT, base, cr.REGISTER_PATH) or [], cr.approval_keys_at(ROOT, base),
                       approvals_at(tip), cr.added_change_records(added, lambda p: show(tip, p)),
                       cr.ledger_rows(lambda p: show(tip, p)), state)


def judge(base, tip):
    rows = cr.jsonl_at(ROOT, tip, cr.REGISTER_PATH) or []
    lic = licences(base, tip)
    new = cr.unlicensed_approved_rows(rows, lic)
    # The declared retirements as `check` settles them, fed from git (tracker #219, GR4: the merge of #224 itself).
    tracked = set((cr.git_text(ROOT, "ls-tree", "-r", "--name-only", tip) or "").split("\n")) - {""}
    bindings = json.loads(show(tip, cr.BINDINGS_PATH) or "{}")
    retirements = cr.settle_retirements(bindings.get(cr.RETIREMENTS_KEY, []), cr.retirements_at(ROOT, base),
                                        lic.base_rows, rows, lic.approval_rows, cr.added_since(ROOT, base, tip),
                                        lambda p: show(tip, p), tracked)
    left = cr.unretired_rows(rows, lic, retirements)
    claims = [r.get("id") for r, _, _ in cr.new_claims(rows, lic)]
    return claims, new, left


def main():
    ref = sys.argv[1] if len(sys.argv) > 1 else "main"
    listed = cr.git_text(ROOT, "log", "--first-parent", ref, "--format=%H %P", "--", cr.REGISTER_PATH).split("\n")
    pairs = [(line.split()[1], line.split()[0]) for line in listed if len(line.split()) >= 2]
    since = cr.git_text(ROOT, "rev-list", "--first-parent", f"719ba0a4..{ref}").split()
    # every first-parent commit since 719ba0a4 that changed the register, then the GR2 run's eight below 719ba0a4
    after = [(b, t, "since 719ba0a4") for b, t in pairs if t in since]
    before = [(b, t, "GR2 run's eight, below 719ba0a4") for b, t in pairs if t not in since][:8]
    extra = [("85689159", "48781a54", "TC-044 as one change (base = parent of 887ee79d)"),
             ("ebe28617^", "78c6c978", "TC-043's corrections as one change")]
    failed = 0
    for base, tip, what in after + before + extra:
        claims, new, left = judge(base, tip)
        subject = cr.git_text(ROOT, "log", "-1", "--format=%s", tip).strip()
        verdict = "PASS" if not new and not left else f"FAIL ({len(new)} new without a licence, {len(left)} left)"
        failed += bool(new or left)
        print(f"## {base[:8]}..{tip[:8]} ({what}): {verdict}")
        print(f"   {subject[:150]}")
        print(f"   approved claims new since the base: {len(claims)} {claims}")
        for line in new + left:
            print("   " + line[:600])
        print()
    print("## the ledger tie of W-103, W-104 and W-105 (rule E), at " + ref)
    ledger = cr.ledger_rows(lambda p: show(ref, p))
    approvals = approvals_at(ref)
    for key in ("W-103", "W-104", "W-105"):
        print(f"   {key}: {cr.ledger_problem(approvals[key], ledger) or 'tied: its input names a ledger row quoting its verbatim'}")
    print()
    print("## the refused_rewordings declarations on " + ref + " against the complete-words condition (h)")
    bindings = json.loads(show(ref, cr.BINDINGS_PATH))
    refused = [json.loads(l) for l in (show(ref, cr.REFUSED_PATH) or "").splitlines() if l.strip()]
    for d in bindings.get(cr.REWORDINGS_KEY, []):
        entries = cr.pinned(refused, d["carrier"], d["to_text"], d["to_sha256"])
        records = [p for p in (cr.git_text(ROOT, "ls-tree", "-r", "--name-only", ref, "--", "theory/changes") or "").split()
                   if p.startswith(f"theory/changes/{d['tc']}-")]
        text = show(ref, records[0]) if records else ""
        ok = len(entries) == 1 and cr.contains_words(text, entries[0]["text"])
        print(f"   {d['approval']} / {d['tc']} {d['to_text'][:50]!r}: "
              + ("the record holds the new entry's complete words" if ok else
                 f"the record does NOT hold the new entry's complete words ({len(entries)} entries pinned)"))
    print()
    print(f"commits or ranges failing: {failed}")


if __name__ == "__main__":
    main()
