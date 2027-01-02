# tracker #105: writes TC-028's register notes by hand in theory/CLAIMS.jsonl, in the form of
# records/runs/20261029-apply-tc026-027/apply_register_notes.py (tracker #103). Only note fields change: a new
# `tc_applied` on CL-180, CL-187 and CL-189, and an `addendum` inside CL-156's existing `tc_applied` (TC-023's).
# No statement, status, approval, key, carrier_note or other field is touched; claims_register.py build is not run.
# Only the four edited lines are re-serialised; each round-trips byte for byte before the edit (json.dumps,
# ensure_ascii False); every other line is left as bytes. Refuses to run twice.
# Usage: python3 -I apply_register_notes.py <root>
import json
import sys
from pathlib import Path

path = Path(sys.argv[1]) / "theory/CLAIMS.jsonl"
lines = path.read_text(encoding="utf-8").split("\n")


def note(ruling, quote, effect, text):
    return {"date": "2026-10-29", "tc": "TC-028", "tracker": "#105",
            "authority": {"tc": "TC-028", "approvals": [ruling, "W-067"]}, "effect": effect, "text": text}


EFFECT = "carrier now matches the statement; carrier_note superseded; statement, status and approval unchanged"
plan = {
    "CL-180": ("tc_applied", note("W-004", "4. recommended revision", EFFECT,
        "The carrier_note ('the carrier text predates the revision; the statement is the wording Will approved') is "
        "superseded: under W-067 (Will, 2026-10-29, \"Yes, both\"), TC-028 replaced the pre-revision text of "
        "formalization/RULES.md line 163 with this statement, the wording Will approved on 2026-10-15 (W-004, "
        "\"4. recommended revision\"), followed by a dated note. Dropped with the old text: the label G29, the bold, the "
        "sentence 'S49 said only \"a placement, not a claim of independence\"' and the sentence citing SECTION2-DRAFT.md, "
        "a file not in this repository. The TC-020 locus note on line 162 (tc_note, W-020) is unchanged and still "
        "governs the reading: the consequence holds for cells below A's level.")),
    "CL-187": ("tc_applied", note("W-011", "2. approve revision", EFFECT,
        "The carrier_note is superseded: under W-067 (Will, 2026-10-29, \"Yes, both\"), TC-028 removed \"energy\" from "
        "the list at THEORY.md lines 337-343, so the carrier lists the five quantities of this statement, the wording "
        "Will approved on 2026-10-15 (W-011, \"2. approve revision\"); line 344 now holds a dated note as a "
        "continuation of the last item, so no line moved. The carrier keeps its list layout and writes L2 as $L2$. The "
        "density sentence (line 346) and the next paragraph (line 348) still say \"energy\"; W-011 did not rule on "
        "them and TC-028 leaves them as written.")),
    "CL-189": ("tc_applied", note("W-006", "nix the last sentence", EFFECT,
        "The carrier_note is superseded: under W-067 (Will, 2026-10-29, \"Yes, both\"), TC-028 removed the last "
        "sentence of THEORY.md line 379 ('They do not supply an empirical coordinate reader, a population, or a causal "
        "mechanism.') as Will ordered on 2026-10-15 (W-006, \"nix the last sentence\"); the line now reads as this "
        "statement, followed by a dated note.")),
    "CL-156": ("addendum", note("W-009", "and okay", EFFECT,
        "The carrier_note is superseded: under W-067 (Will, 2026-10-29, \"Yes, both\"), TC-028 replaced the text of "
        "formalization/RULES.md line 121 ('**Still ADDED (encoding choices, not ruled):** ...') with this statement, the "
        "wording Will approved on 2026-10-15 (W-009, \"and okay\"), followed by a dated note. TC-023's note above "
        "stands. Line 122 (TC-020) is unchanged and still calls the Cells bookkeeping 'likewise ADDED'; W-009 predates "
        "cells and does not rule on those words.")),
}

done = set()
for i, line in enumerate(lines):
    if not line.strip():
        continue
    row = json.loads(line)
    rid = row.get("id")
    if rid not in plan:
        continue
    assert json.dumps(row, ensure_ascii=False) == line, f"{rid}: line does not round-trip"
    assert row.get("carrier_note") == "the carrier text predates the revision; the statement is the wording Will approved"
    kind, value = plan[rid]
    if kind == "tc_applied":
        assert "tc_applied" not in row, f"{rid} already has tc_applied"
        row["tc_applied"] = value
    else:
        assert "tc_applied" in row and "addendum" not in row["tc_applied"] and "addenda" not in row["tc_applied"]
        row["tc_applied"]["addendum"] = value
    lines[i] = json.dumps(row, ensure_ascii=False)
    done.add(rid)

assert done == set(plan), done
path.write_text("\n".join(lines), encoding="utf-8")
print("notes written:", ", ".join(sorted(done)))
