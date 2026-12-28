"""tracker #219, review-219-GR4 finding 4, for the 30 rows TC-046 retired.

`main` moved to 604eeede while this fix was made, and it holds the 30 rows retired with the note "archived by TC-046
(Will, <date>, W-0xx); ...", the form GR4 finding 4 says claims too much. They are now retired at the base, and the
history rules keep every field of a row retired at the base, its note included: a rebuild may not rewrite it (and
`check` fails if it is rewritten by hand). What the rules allow is adding a hand field, so each of the 30 rows gains
"notes" with the corrected statement, the form `build` now writes for any new declaration. Nothing else changes.

Reads theory/CLAIMS.jsonl as committed on main and the retirements in theory/claims-bindings.json; writes
theory/CLAIMS.jsonl. Run from the repository root:  python3 records/runs/20261113-stable-refs/gr4_notes.py
"""
import json
import subprocess
import sys
from pathlib import Path

sys.path.insert(0, str(Path.cwd() / ".github/scripts"))
import claims_register as cr  # noqa: E402

rows = [json.loads(l) for l in subprocess.run(["git", "show", f"main:{cr.REGISTER_PATH}"], capture_output=True,
                                              text=True, check=True).stdout.splitlines() if l.strip()]
declared = {d["id"]: d for d in json.loads(Path(cr.BINDINGS_PATH).read_text(encoding="utf-8"))[cr.RETIREMENTS_KEY]}
approvals = cr.Approvals.load(Path.cwd()).rows
changed = 0
for row in rows:
    d = declared.get(row["id"])
    if d is None or row.get("status") != "retired" or row.get("retirement_tc") != d["tc"] or "notes" in row:
        continue
    corrected = cr.retired_row({"id": row["id"]}, d, approvals)["note"]
    row["notes"] = (f"Read the note as: {corrected}. That the named ruling bears on this row is TC-046's statement, "
                    "for that change record and its review; the check confirmed the declaration's form and that the "
                    "words are kept (review-219-GR4 finding 4; added 2026-11-14, agent-written, ratchet, tracker #219).")
    changed += 1
Path(cr.REGISTER_PATH).write_text(cr.render(rows), encoding="utf-8")
print(f"rows given the corrected note as a hand field: {changed}")
