# tracker #105: TC-028 applies Will's four approved wordings of 2026-10-15 (W-004, W-006, W-009, W-011) to
# theory/THEORY.md and theory/formalization/RULES.md. Each edit checks the exact old line and its line number
# first and refuses otherwise. No line is added, removed or moved: the line count of each file is unchanged
# (THEORY.md's "- energy;" line is replaced by the next item, and the freed line carries the dated note as a
# continuation of the last list item). Usage: python3 -I apply_carriers.py <root>
import sys
from pathlib import Path

root = Path(sys.argv[1])

EDITS = {
    "theory/THEORY.md": [
        (343, "- energy;", "- change in residual volume."),
        (344, "- change in residual volume.",
         "  *Applied 2026-10-29 (TC-028, W-011):* Will's revised wording of 2026-10-15 (\"2. approve revision\") is "
         "applied: \"energy\" is no longer in this list."),
        (379,
         "The formal encoding makes choices such as Euclidean coordinates and measurable regions. Those choices support "
         "precise statements and volume calculations. They do not supply an empirical coordinate reader, a population, "
         "or a causal mechanism.",
         "The formal encoding makes choices such as Euclidean coordinates and measurable regions. Those choices support "
         "precise statements and volume calculations. *Applied 2026-10-29 (TC-028, W-006):* Will's word of 2026-10-15, "
         "\"nix the last sentence\", is applied: the sentence that followed here is removed."),
    ],
    "theory/formalization/RULES.md": [
        (121,
         "**Still ADDED (encoding choices, not ruled):** the bookkeeping words appeared, ceased, persists, moved in, "
         "moved out, outermost; and \"finitely many expressions per state\" where a theorem says so.",
         "Encoding choices: the bookkeeping words appeared, ceased, persists, moved in, moved out and outermost; and "
         "\"finitely many expressions per state\" where a theorem says so. *Applied 2026-10-29 (TC-028, W-009):* Will's "
         "revised wording of 2026-10-15 (\"and okay\") replaces the earlier wording of this line."),
        (163,
         "With the ruled pairing and the pole placement of G29 (S49), at A's own level **input opposes output and local "
         "opposes global**: poles half a turn apart are more than a right angle apart at A. S49 said only \"a placement, "
         "not a claim of independence\". This follows from the ruling; it is not a separate choice. It is listed for "
         "Will with the §2 wording (SECTION2-DRAFT.md).",
         "With the ruled pairing and the pole placement of S49, at A's own level input opposes output and local opposes "
         "global: poles half a turn apart are more than a right angle apart at A. This follows from the ruling; it is "
         "not a separate choice. *Applied 2026-10-29 (TC-028, W-004):* Will's revised wording of 2026-10-15 "
         "(\"4. recommended revision\") replaces the earlier text of this line."),
    ],
}

for rel, edits in EDITS.items():
    path = root / rel
    text = path.read_text(encoding="utf-8")
    assert text.endswith("\n")
    lines = text.split("\n")
    before = len(lines)
    for number, old, new in edits:
        assert lines[number - 1] == old, f"{rel}:{number} does not hold the expected text: {lines[number - 1]!r}"
        lines[number - 1] = new
    assert len(lines) == before
    path.write_text("\n".join(lines), encoding="utf-8")
    print(f"{rel}: {len(edits)} lines replaced, line count unchanged ({before - 1})")
