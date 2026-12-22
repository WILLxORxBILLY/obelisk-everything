# tracker #106: CANDIDATE ONLY, NOT APPLIED to the worktree. It edits the `key` field of three register rows in
# theory/CLAIMS.jsonl, which the brief keeps off-limits, so it waits on the head's decision (bookkeeping under W-066,
# as the head did for TC-028's candidate at 7b4f926). Tested on a scratch copy (RESULTS.md, "Register").
#
# Why it is needed. The builder names a carrier row by a hash of its carrier text (`key`). Three rows carry Will's
# 2026-10-22 words as their statement through a `rules_on` revision in APPROVALS: CL-005 (W-018), CL-022 (W-017) and
# CL-038 (W-019). Their keys are the hashes of the superseded sentences at CURRENT-POSITION lines 23, 61 and 108. The
# clean edition moves those sentences to theory/history/ and puts the current sentences (Will's words among them) on
# the same lines, so the old hashes match nothing: a rebuild would retire the three ids, and W-017, W-018 and W-019
# would rule on retired ids (`check --statements` exits INCOMPLETE).
#
# What it does: sets the `key` of each of the three rows to the hash of the carrier block now at its line, computed
# with the builder's own functions (cp_bound_blocks, match_key). The builder then finds the row by its new key, does
# not refuse the line (its key is a live row's), and re-applies the revision, so the row's statement, status and
# approval come out exactly as committed. No other field and no other row changes; the builder is not edited.
# Usage: python3 -I register_fix_candidate.py <root>
import json
import sys
from pathlib import Path

root = Path(sys.argv[1])
sys.path.insert(0, str(root / ".github/scripts"))
import claims_register as cr  # noqa: E402

assert cr.OBELISK.resolve() == root.resolve(), (cr.OBELISK, root)
approvals = cr.Approvals.load(root)
bindings = json.loads(cr.read(cr.BINDINGS_PATH, root))
blocks, errors = cr.cp_bound_blocks(cr.read(cr.CP_PATH, root), bindings.get("cp_span_approvals", []), approvals)
assert not errors, errors
at = {b.start: b for b, _ in blocks}

TARGETS = {  # row id -> (carrier line in the clean edition, the ruling that revises the row, its opening words)
    "CL-005": (23, "W-018", "Will: \"expression shouldn't be considered a unit"),
    "CL-022": (61, "W-017", "Will: \"we're ditching the fixity of the height"),
    "CL-038": (108, "W-019", "Will: \"activation is what L2 is measuring.\""),
}
new_keys = {}
for rid, (line, ruling, opening) in TARGETS.items():
    block = at[line]
    assert block.text.startswith(opening), (rid, block.text[:80])
    assert approvals.rows[ruling]["rules_on"]["id"] == rid and approvals.rows[ruling]["rules_on"]["ruling"] == "revise"
    new_keys[rid] = cr.match_key("carrier", block.text)

path = root / cr.REGISTER_PATH
lines = path.read_text(encoding="utf-8").split("\n")
done = {}
for i, line in enumerate(lines):
    if not line.strip():
        continue
    row = json.loads(line)
    if row.get("id") in new_keys:
        assert json.dumps(row, ensure_ascii=False) == line
        assert row["status"] == "approved" and row["approval"]["key"] == TARGETS[row["id"]][1]
        done[row["id"]] = (row["key"], new_keys[row["id"]])
        row["key"] = new_keys[row["id"]]
        lines[i] = json.dumps(row, ensure_ascii=False)
assert set(done) == set(new_keys)
path.write_text("\n".join(lines), encoding="utf-8")
for rid, (a, b) in sorted(done.items()):
    print(f"{rid}: key {a} -> {b}")
