# tracker #60: append one tc_applied hand note to each of six register rows.
# Inserts ', "tc_applied": {...}' before the final brace of the row's line; changes nothing else.
import hashlib, json, sys
from pathlib import Path

REG = Path(sys.argv[1])
W018 = "\"expression shouldn't be considered a unit we'll just ditch expression altogether. content goes too. it's \"cells\" and those are the fundamental units.\""
W020 = "\"In theory, sliding straight out would constitute another A altogether\", clarified \"Wait I thought you meant level with A\""

def note(effect, approvals, text):
    return {"tc": "TC-024", "date": "2026-10-27", "tracker": "#60",
            "authority": {"tc": "TC-020", "approvals": approvals},
            "effect": effect, "text": text}

NOTES = {
"CL-029": note(
  "annotation only: the carrier line gained TC-020's reading sentence for section 2a; statement unchanged",
  ["W-018"],
  "The carrier, CURRENT-POSITION.md line 77, now carries inside this paragraph TC-020's sentence: 'Since 2026-10-22 (TC-020) the occupant is the cell; \"expression\" below is the adoption's own wording and reads \"cell\" except where a bullet is marked inapplicable to cells.' It applies W-018 (Will, 2026-10-22, " + W018 + "). This row's statement is the October 12 adoption's wording without that sentence. Nothing in it is made false: it names no unit; the adoption still covers the core and the conditional outside links and still selects no drawing rule; and RULES.md section E still holds the adopted formal statements in place, with TC-020's dated notes beside the rows they qualify (T22 to T24, T27, T28; RULES.md line 3). Status and statement unchanged."),
"CL-044": note(
  "annotation only: one of the row's two carrier lines gained TC-020's open-question note (D5); statement unchanged and standing",
  ["W-019"],
  "Of this row's two carrier lines, CURRENT-POSITION.md line 120 now carries TC-020's note: 'Whether L2 may instead be computed from cells by a declared aggregation was put to Will on 2026-10-22: \"Unsure\" (D5). Until ruled, this line stands; the aggregation characterization filed as evidence in TC-020 applies only if it is ever reversed.' Line 154 is unchanged. The note opens a question and reverses nothing, so S44's statement stands as written until Will rules on D5 (TC-020, 'Left open'; tracker #9). W-019 (Will, 2026-10-22, \"activation is what L2 is measuring.\") does not decide it. Status and statement unchanged."),
"CL-045": note(
  "annotation only: one of the row's two carrier lines gained TC-020's note that the agent's referent is open (D4); statement unchanged",
  ["W-018"],
  "Of this row's two carrier lines, CURRENT-POSITION.md line 122 now ends '(The agent's referent is open after TC-020, D4.)'; line 247 is unchanged. W-018 (Will, 2026-10-22, " + W018 + ") retires content and expression as units, so the agent definition W-008 has no referent until Will decides what an agent is now (D4, Will: \"Unsure\"; tracker #9), as CL-194's TC-020 note says. The statement is S48's words. No ruling reverses its second clause (L2 is never computed from agents in the theory); whether L2 may be computed from cells is the separate open question D5. Status and statement unchanged."),
"CL-104": note(
  "annotation only: narrowed for cells to height below 1, as the carrier line now says; statement unchanged",
  ["W-016", "W-020"],
  "The carrier, RULES.md line 29 (A13), now continues after the approved words (markup removed): '; for cells (TC-020, W-016, W-020): and height (place e) < 1, i.e. tilt from A in [45°, 90°)'. W-016 (Will, 2026-10-22, \"no, nothing can be placed inside the cone.\") restates the first part for cells and adds no restriction beyond A13. W-020 (Will, 2026-10-22, " + W020 + ") excludes a point level with A from the occupant domain, so every cell is below height 1. This row's statement is S52's approved encoding and stays true as written; for cells the domain is narrower. Lean: the Cells fields outside and height_lt_one (Obelisk/Cells.lean) encode the cell form; Place.Outside, the old encoding, still admits an off-axis point at height 1 (Outside_of_top, Obelisk/Boundary.lean), as RULES.md line 29 says. Status and statement unchanged."),
"CL-179": note(
  "annotation only: the carrier narrows A13's parenthesis for cells to height below 1; statement unchanged",
  ["W-020"],
  "The carrier, RULES.md line 159 (E4), now reads 'A13 (the apex is reserved for A; narrowed for cells to height < 1 by TC-020, W-020)'. W-020 (Will, 2026-10-22, " + W020 + ") excludes a point level with A from the occupant domain. The statement lists what the October 12 interior adoption left unchanged, and it stays true as that record; A13 itself is narrowed for cells, as CL-104's note says. The other items in the list are not read by this note. Status and statement unchanged."),
"CL-203": note(
  "annotation only: the carrier line gained TC-020's summary of the cell rulings; the trace ruling is untouched; statement unchanged",
  ["W-016", "W-017", "W-018", "W-019", "W-020", "W-021", "W-022", "W-023", "W-024", "W-025", "W-026", "W-027", "W-028", "W-029"],
  "The carrier, CURRENT-POSITION.md line 271, now carries after this statement TC-020's summary of the cell rulings of 2026-10-22, tagged W-016 to W-029: what they settle, what they leave open in Will's words, and the drawing field (the fan or conic rule excluded, W-021; the convex hull dropped as an L3 candidate, W-028, \"no i don't believe so\"; shadow, sector, Minkowski and fin remaining; none selected). The summary does not touch the trace ruling (W-014): the trace still enters the governing transition law and nothing else, and 'which drawing rule is used stays open' still holds. Later, W-031 (Will, 2026-10-26, \"Keep the tent as the working default; let a test on real motion decide the drawing.\") kept the drawing unselected and changed no carrier. Status and statement unchanged."),
}

def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()

order = sys.argv[2:] or list(NOTES)
for cid in order:
    before = sha(REG)
    lines = REG.read_text(encoding="utf-8").split("\n")
    idx = [i for i, l in enumerate(lines) if l and json.loads(l)["id"] == cid]
    assert len(idx) == 1, cid
    i = idx[0]
    old = lines[i]
    row = json.loads(old)
    assert "tc_applied" not in row, cid + " already has tc_applied"
    assert old.endswith("}")
    frag = json.dumps({"tc_applied": NOTES[cid]}, ensure_ascii=False)[1:-1]
    new = old[:-1] + ", " + frag + "}"
    newrow = json.loads(new)
    assert list(newrow)[:-1] == list(row) and list(newrow)[-1] == "tc_applied"
    stripped = dict(newrow); del stripped["tc_applied"]
    assert stripped == row
    lines[i] = new
    REG.write_text("\n".join(lines), encoding="utf-8")
    after = sha(REG)
    print(f"{cid} line {i+1}: sha256 before {before} after {after}")
