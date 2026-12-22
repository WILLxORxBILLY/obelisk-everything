#!/usr/bin/env python3
"""tracker #214, for review finding R2-2 of tracker #213: the six corrected lines of TC-043, written in the
quoted-words format. Agent-written by ratchet for the head session b7231f99, 2026-11-13; which of the two parts to
apply is the head's call (W-066), so each needs its own flag.

The six approved lines of theory/CURRENT-POSITION.md corrected in 06be791d (at lines 279, 281, 283, 285, 290 and 291
when written) retire CL-230, CL-231, CL-232, CL-234, CL-237 and CL-238 when the register rebuilds, and new rows are
minted for them (CL-239 to CL-244 on the head's branch at 98c2b451 merged with tracker #214).

--successions  adds six claim_successions to theory/claims-bindings.json, each naming its successor by the line's
               first words (no line number) under W-103, with the review's reason. On a rebuild the retired row gets
               successor_id, successor_approval and succession_reason. The new rows themselves carry nothing of it:
               the builder lists an earlier approval under `supersedes` only when it differs from the governing one,
               and here both are W-103.
--notes        adds a tc_note with the same reason to each successor row in theory/CLAIMS.jsonl (a hand field, which
               the builder never derives and carries forward by id), so that the new rows say it too. Needs the
               successions, or a rebuild that has minted the rows: run after --successions.

Each part is idempotent and ends with `make pins`. Run from the repository root of the merged tree. Standard library.
"""
from __future__ import annotations

import argparse
import json
import subprocess
import sys
from pathlib import Path

ROOT = Path.cwd()
sys.path.insert(0, str(ROOT / ".github/scripts"))
import claims_register as cr  # noqa: E402

# The review's reason, verbatim (records/runs/20261113-change-record-draft/review.md, finding R2-2 (a)).
REASON = ("Wording corrected after review (TC-043, 'Corrections after review'); his word for the corrected wording is "
          "'Yes, push it' (ledger dec-20261113-yes-push-tc043-with-fixes, row 482), recorded in W-103's binding; he "
          "was not shown the lines word for word.")
# Each successor's first words, as few as name one line of CURRENT-POSITION.md and one live row (migrate.py's rule).
SUCCESSIONS = [
    {"from": "CL-230", "to_carrier": "theory/CURRENT-POSITION.md",
     "to_text": "On 2026-11-13 Will asked, in a pasted block, for", "approval": "W-103", "reason": REASON},
    {"from": "CL-231", "to_carrier": "theory/CURRENT-POSITION.md",
     "to_text": "Items 1 to 3 are on the cone", "approval": "W-103", "reason": REASON},
    {"from": "CL-232", "to_carrier": "theory/CURRENT-POSITION.md",
     "to_text": "1. **The threshold is a range, not a", "approval": "W-103", "reason": REASON},
    {"from": "CL-234", "to_carrier": "theory/CURRENT-POSITION.md",
     "to_text": "3. **Round the axis, hidden information can rise.**", "approval": "W-103", "reason": REASON},
    {"from": "CL-237", "to_carrier": "theory/CURRENT-POSITION.md",
     "to_text": "5. **Four 45° conditions in one metric.** For", "approval": "W-103", "reason": REASON},
    {"from": "CL-238", "to_carrier": "theory/CURRENT-POSITION.md",
     "to_text": "6. **In one flat slice, hidden information does", "approval": "W-103", "reason": REASON},
]
NOTE = {"approvals": ["W-103"], "date": "2026-11-13",
        "effect": "note only; the row's statement, status and approval are unchanged", "tc": "TC-043",
        "text": REASON}


def make_pins() -> None:
    print("$ make pins", flush=True)
    if subprocess.run(["make", "pins"], cwd=ROOT).returncode:
        raise SystemExit("make pins failed")


def add_successions() -> None:
    path = ROOT / cr.BINDINGS_PATH
    data = json.loads(path.read_text(encoding="utf-8"))
    listed = {s.get("from") for s in data.get("claim_successions", [])}
    added = [s for s in SUCCESSIONS if s["from"] not in listed]
    data.setdefault("claim_successions", []).extend(added)
    if added:
        path.write_text(json.dumps(data, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    print(f"claim_successions added: {', '.join(s['from'] for s in added) or 'none (already there)'}")
    make_pins()


def add_notes() -> None:
    rows = cr.load_register(ROOT)
    by_id = {r.get("id"): r for r in rows}
    noted = []
    for succession in SUCCESSIONS:
        old = by_id.get(succession["from"])
        successor = by_id.get((old or {}).get("successor_id"))
        if successor is None or successor.get("status") != "approved":
            raise SystemExit(f"{succession['from']}: no approved successor in the register; run --successions first")
        if "tc_note" not in successor:
            successor["tc_note"] = dict(NOTE)
            noted.append(successor["id"])
    if noted:
        (ROOT / cr.REGISTER_PATH).write_text(cr.render(rows), encoding="utf-8")
    print(f"tc_note added: {', '.join(noted) or 'none (already there)'}")
    make_pins()


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    parser.add_argument("--successions", action="store_true")
    parser.add_argument("--notes", action="store_true")
    args = parser.parse_args()
    if not (args.successions or args.notes):
        parser.error("name --successions, --notes or both")
    if args.successions:
        add_successions()
    if args.notes:
        add_notes()
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
