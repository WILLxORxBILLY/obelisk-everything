# tracker #105: CANDIDATE ONLY, NOT APPLIED to the worktree. It goes beyond TC-028's brief (it edits
# .github/scripts/claims_register.py and the `key` field of four register rows), so it waits on the head's decision.
# It was tested on a scratch copy of the applied state (RESULTS.md, "Register: what applying the wordings does to the
# check").
#
# Why it is needed. The register builder names a carrier row by a hash of its carrier text (`key`), and APPROVALS
# re-applies each 15 October ruling to the row with that id. TC-028 put the approved words into the carriers, so the
# hashes changed: a rebuild would retire CL-156, CL-180, CL-187 and CL-189 and mint new ids, and W-004, W-006, W-009 and
# W-011 would point at retired ids (`check --statements` exits INCOMPLETE). For RULES line 121 the builder also only
# recognises a line starting "**Still ADDED", which the approved wording no longer does.
#
# What it does:
#   1. claims_register.py, rules_claims(): the E1 encoding-choices line is recognised by its old start or by
#      "Encoding choices:" (one condition widened; nothing else in the builder changes).
#   2. CLAIMS.jsonl: the `key` of each of the four rows is set to the hash of its carrier text as it now stands,
#      computed with the builder's own functions (match_key over the text the builder reads). No other field changes.
# Usage: python3 -I register_fix_candidate.py <root>
import json
import sys
from pathlib import Path

root = Path(sys.argv[1])
script = root / ".github/scripts/claims_register.py"
src = script.read_text(encoding="utf-8")
old = '        if line.startswith("**Still ADDED"):\n'
new = '        if line.startswith("**Still ADDED") or line.startswith("Encoding choices:"):\n'
assert src.count(old) == 1, "parser line not found"
script.write_text(src.replace(old, new), encoding="utf-8")

sys.path.insert(0, str(root / ".github/scripts"))
import claims_register as cr  # noqa: E402  (imported after the edit, from the root given)

assert cr.OBELISK.resolve() == root.resolve(), (cr.OBELISK, root)
rules = {c["ref"]: c for c in cr.rules_claims(cr.read(cr.RULES_PATH, root))}
theory = cr.read(cr.THEORY_PATH, root).splitlines()
bindings = json.loads(cr.read(cr.BINDINGS_PATH, root))
editorial = {e["ref"]: e["lines"] for e in bindings["unapproved_editorial"]}


def theory_text(ref):
    a, b = editorial[ref]
    return "\n".join(theory[a - 1:b]).strip()


new_keys = {
    "CL-156": cr.match_key("carrier", rules["RULES E1 added 121"]["statement"]),
    "CL-180": cr.match_key("carrier", rules["RULES E5 163"]["statement"]),
    "CL-187": cr.match_key("editorial", theory_text("TH L337-344 (comparison H1, K8)")),
    "CL-189": cr.match_key("editorial", theory_text("TH L379 (comparison I3)")),
}
path = root / cr.REGISTER_PATH
lines = path.read_text(encoding="utf-8").split("\n")
done = {}
for i, line in enumerate(lines):
    if not line.strip():
        continue
    row = json.loads(line)
    if row.get("id") in new_keys:
        assert json.dumps(row, ensure_ascii=False) == line
        done[row["id"]] = (row["key"], new_keys[row["id"]])
        row["key"] = new_keys[row["id"]]
        lines[i] = json.dumps(row, ensure_ascii=False)
assert set(done) == set(new_keys)
path.write_text("\n".join(lines), encoding="utf-8")
for rid, (a, b) in sorted(done.items()):
    print(f"{rid}: key {a} -> {b}")
