# TC-042 His answers of 13 November: the top point, the right-angle cast and "fixed" enter the text; the bookkeeping they settle

```text
id: TC-042
status: applied
from: [TC-031, TC-035, TC-037, TC-038, TC-039, TC-040, TC-041]
touches: [CURRENT-POSITION.md (three paragraphs added, no existing line changed: line 27, after line 25; line 267, in "The surface — open conjecture" after his surface sentence; line 273, at the end of that subsection; 301 to 307 lines); APPROVALS.jsonl (W-099, W-100, W-101, W-102 added; dated notes appended to W-096's binding and to W-098's topic and binding); claims-bindings.json (pointer_rows added; two line references moved by two); CLAIMS.jsonl (CL-226 to CL-228, by the register's builder); dated notes in carriers, candidate records and two run pages (listed under Consequences); proofs/lean/Obelisk.lean and .github/scripts/check_proofs.py (ConeDynamics out of the build root)]
level: core
ruling: W-099, W-100, W-101, W-102: Will's pasted answer of 2026-11-13 to the head session's list (ledger dec-20261113-answers-to-the-list-pasted, row 472 of research/history/decisions.jsonl; a paste with no typed words of his outside it, read as his direction because the message is nothing but this paste), verbatim below
tracker: #212
```

Agent-written 2026-11-13 by an alpha-trion subagent of the head session `b7231f99` (tracker #212), on the head's brief to carry his answers to the head's list into the theory of record. Applied in the same step, as TC-040 and TC-041 were. Every sentence here is agent wording except his words in quotation marks, which are copied from the ledger `research/history/decisions.jsonl`, and the session's words in quotation marks, which are copied from the head session's transcript and labelled as the session's. Nothing here is adopted beyond his recorded words, nothing is read as activation, and no meaning is proposed for anything he holds.

## Will's answer (verbatim, a paste)

On 2026-11-13 at 12:49:52Z the head session listed eighteen items waiting on him, "with my pick where I have one" (head transcript `~/.claude/projects/-Users-will-Developer-obelisk/b7231f99-3b1b-42bc-9c17-de59801065a9.jsonl`, not in the repository, line 4478; the session's wording). At 12:55:46Z (line 4482, message `983f6e85-f668-437b-a27c-3d92863f1c8c`) his whole message was a pasted block. The ledger records it as a paste, not as words he is known to have typed (`dec-20261113-answers-to-the-list-pasted`). Its first two items, which this record carries:

> 1. Accept your picks on 1, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 16, 17, and 18, and keep the three things already done on your reading at the bottom.
>
> 2. On #2 (The top point): Do NOT truncate the cone into a frustum with a gap. The receiving surface runs all the way up to A as a punctured cone (L1 > 0 approaching 0 with no arbitrary cutoff distance), while the top point A itself (L1 = 0) remains the strict vacuum state that nothing lands on or moves into. Record that exact distinction.

Its items 3 to 5 (the comments route and the CLAUDE.md paragraph, a literature note beside ConeMirror and the trunk, the viewer build) are carried by others under tracker #212 and not by this record. The list's items 11 to 18 are housekeeping or questions that touch no theory carrier and are not carried here either.

## The ten items carried, and where

| list item, in the session's words (abridged) | his answer | carried here as |
|---|---|---|
| 1. "Symmetric arms": each place sends the same amount down each of its two arms? Pick: yes. | pick accepted | dated notes: W-098's topic and binding; TC-041; C-054, C-059, C-061; FORMAL-STATEMENT J6″; PANEL-BRIEF section 2 |
| 2. The top point: does the surface run all the way up to the point at the top, or stop short? No pick. | his item 2, above | approved text, line 273; W-099 |
| 3. Your step-by-step rule: stand as given, or only that the stepping must add none of its own? Pick: the second. | pick accepted | dated notes: W-096's binding; C-072; C-080 (outside its "Known law"); TC-041 |
| 4. The right-angle cast into the approved text in your words? Pick: yes. | pick accepted | approved text, line 267; W-100 |
| 5. "Fixed" cells as a change of coordinates, in your words? Pick: yes. | pick accepted | approved text, line 27; W-101; dated notes where it was recorded as open (tracker #152) |
| 6. A dated note beside each older line picturing cells moving, quoting "a fixed place"? Pick: yes. | pick accepted | dated notes beside 18 lines (below; tracker #137) |
| 7. Seventeen old experiment entries: keep as pointers or retire? Pick: keep as pointers. | pick accepted | W-102; `claims-bindings.json` key `pointer_rows` (tracker #48) |
| 8. The cone-motion proof file: leave, move out, or keep in with a note? Pick: move it out and mark it. | pick accepted | `Obelisk.lean`, `check_proofs.py`, module header, records (tracker #140) |
| 9. The 9 November notes: keep or take out? Pick: keep them. | pick accepted | dated note in TC-031 (tracker #155) |
| 10. The seven reading-plan choices: retired with the real-text line? Pick: confirm. | pick accepted | dated note in the reader protocol's section 11 (tracker #5) |

## The picture, before and after

Cut the cone through its centre line and look at one half: A at the top, the surface running down at 45° to the rim, places outside it.

- **The top point.** *Before*, the approved text said that the apex is A and is reserved for A (line 29, [S49]) and that no cell sits at A's height (line 29, [W-020]); it did not say how far up the surface that receives what is cast reaches. The formal records worked both ways: bands of surface right up to A, or with a neighbourhood of A left out (C-059 item 7, C-061 item 6, C-066 item 6). *After*, the approved text records his distinction: the receiving surface runs all the way up to A, with no cutoff short of it, and A itself receives nothing. Picture an ice-cream cone whose tip is a single missing point, not a cone with its top sliced off.
- **The cast.** *Before*, the approved text named "the two arms" (TC-040's paragraph) and nowhere said what they are; his sentence was a statement in the ledger. *After*, his sentence stands in the approved text just before that paragraph: from each point, one line straight down and one straight across, meeting the cone at two points, at a right angle to each other.
- **"Fixed".** *Before*, the approved text said a cell is "a fixed place". *After*, beside it, his caution that in the physics sense this is a coordinate transformation. The same stretch of time can be drawn twice: dots that travel, or a fixed grid where nothing travels and what each square holds changes. His words do not say which picture, or which coordinates.
- **Does the surviving shape change?** No. The cone, its surface, A, the places and the two arms are where they were. The top-point answer settles which part of the surface counts as receiving: all of it but one point, rather than possibly a band cut away near A. The cast and "fixed" add his words beside what was there.

## The change, exactly

Three paragraphs inserted in `theory/CURRENT-POSITION.md`; no existing line changes; 301 lines to 307. Nothing moves to `theory/history/CURRENT-POSITION-superseded.md`: no sentence of the approved text said any of the three things otherwise.

After line 25 (`Will: "cell is "a fixed place"." [W-090]`), as line 27, beside it as tracker #152's question proposed:

```
Will, 2026-11-10: "i want to err on the side of caution calling cells "fixed". in the physics sense yes we are doing coordinate transformation which i want to make clear." [W-101]
```

In the subsection "The surface — open conjecture", after his surface sentence (line 265) and before the paragraph of TC-040 (now line 269), as line 267:

```
Will, 2026-11-10: "there is only the law that the points in expressionspace are cones which must cast a 90 degree angle straight down and straight across to reach two points on the cone." [W-100]
```

At the end of the same subsection, after the paragraph of TC-041 (now line 271), as line 273:

```
Asked on 2026-11-13 "does the surface that receives what is cast run all the way up to the point at the top, or stop a little short of it?" (a session's question), Will answered with a pasted block that asks for this distinction to be recorded exactly: "The receiving surface runs all the way up to A as a punctured cone (L1 > 0 approaching 0 with no arbitrary cutoff distance), while the top point A itself (L1 = 0) remains the strict vacuum state that nothing lands on or moves into." (pasted text) [W-099]
```

Sources of each quotation, checked by script against the ledger and the transcript:

- Line 27: the first two sentences of his typed message of 2026-11-10 in the Claude Code session `62d1a55c` (ledger `dec-20261110-fixed-is-coordinate-transformation`; script-checked against that session's transcript, line 3973, message `cdb781ac-feb2-4170-a3ae-126d483ac003`, 2026-11-10T22:14:51.302Z UTC, where his typed text follows the message's system reminders byte for byte. *Corrected 2026-11-13 (agent-written; tracker #212, review finding 10b):* this line first said "agent-recorded from the live session, not machine-checked against the transcript"; the review of tracker #212 checked the quote against that transcript line, and the fix pass checked it again). The message's third sentence, "is that how it is reflected currently?", is a question to the session about the record and is not carried. The session's paraphrase in the list ("a change of coordinates, not cells that can't move") is not carried.
- Line 267: one sentence of his typed message of 2026-11-10T23:53:21Z in the session `62d1a55c` (transcript line 4867; ledger `dec-20261110-no-cylinder-only-right-angle-law`, script-checked). The words before it in that message, "you're still missing it. there is no cylinder.", are covered by W-092 at line 71 and are not repeated; the question after it is not carried.
- Line 273: the question is the head session's (item 2 of its list, its bold label "The top point:" dropped); the quotation is the second and third sentences of item 2 of his paste, which the paste itself asks to be recorded exactly. The paste's first sentence of that item ("Do NOT truncate the cone into a frustum with a gap.") and its last ("Record that exact distinction.") are directions to the session, given whole in W-099's `verbatim`; the paragraph's "asks for this distinction to be recorded exactly" refers to the last.

The other words of the three paragraphs are this record's attribution: "Will, 2026-11-10:" (twice), "Asked on 2026-11-13", "(a session's question), Will answered with a pasted block that asks for this distinction to be recorded exactly:" and "(pasted text)".

## Check of item 2 against what is approved (done before writing; the brief's condition)

Read: lines 11 to 33 of the approved text (L1, A, the apex, the cell domain), the State Law (lines 162 to 187), lines 55 to 63 (height), line 77 (H1), `theory/formalization/RULES.md` (A4, D4, T7, A13), `theory/THEORY.md` §"Operativity: L1", and APPROVALS S49, W-020, W-022, W-023, W-082, W-083.

**Agrees.** "Nothing lands on or moves into" A agrees with "expressions may sit exactly on the surface, except at the apex, which is A itself and reserved for A." [S49], with RULES A13 ("the apex is reserved for A"), and with W-020's cell domain, height < 1 ("In theory, sliding straight out would constitute another A altogether"). "No arbitrary cutoff distance" contradicts no approved sentence: none sets a cutoff, and S49 lets expressions sit on the surface everywhere except the apex. W-082 and W-083 (activation) say nothing about the apex or the surface, and the paste says nothing about activation.

**Conflicts, or goes beyond what is approved. Recorded, not resolved; the paste is not reworded.**

1. **L1.** In the approved text L1 is whether the axiom is operative with respect to its space (line 17, [C02]): "L1 = 1" when it is (line 15), and the State Law's conditions and reports take L1 as 1 or 0 at each moment of a window ("L1 = 1 throughout W", "Inoperative: A fixed; L1 = 0 at some time in W", lines 169 and 178; "Windows are cut at every change of L1", line 181); RULES encodes it as a predicate of an axiom at a moment (D4: `L1 a s`), and THEORY.md says "L1=1: A is operative. L1=0: A is not operative." The paste gives L1 values at places on the surface, "L1 > 0 approaching 0" toward A, and the value "L1 = 0" at A itself. The approved L1 has no value at a point of the surface, takes no values between 0 and 1, and at value 0 means that A is not operative, which is not what the paste says of A. The two uses do not agree. Which quantity the paste's "L1" names is not said by him; it is recorded as pasted.
2. **"State".** In the approved text a state is "what the next moment depends on" at a moment (line 33, [S47; S54]). The paste calls the point A "the strict vacuum state". A point is not a state in that sense, and "vacuum" appears nowhere in the approved text. What "the strict vacuum state" means is not said by him and is not given a meaning here.
3. **"Remains".** The paste says A "remains" the vacuum state. No approved sentence has called A a vacuum before; "remains" is the paste's word.
4. **"Moves into".** A cell is "a fixed place" (line 25, [W-090]). The paste's "nothing ... moves into" A does not say what would move; it is consistent with nothing being placed or sent there, and it does not by itself say that anything moves elsewhere.
5. **Not a conflict, but adjacent and held by him.** H1, "the surface is an asymptotic limit" (line 77), is about whether the gap between expressions and the surface reaches zero; the paste is about how far up the receiving surface runs. Nothing here connects the two.

## What it is and is not

- **Line 273** is his answer, as pasted, to whether the receiving surface reaches A. It says the surface runs up to A with no cutoff and A receives nothing. It stays inside the subsection "The surface — open conjecture", which stays an open conjecture. It gives no meaning to A, to "vacuum", or to the paste's L1, and decides nothing about the five points above.
- **Line 267** is his sentence of the cast, in his words, so that "the two arms" named in the next paragraph have his words in the approved text (TC-040's question, widened by TC-041). It is placed in the surface subsection because the arms are what reach the surface; that placement does not decide whether the sentence, which he calls "the law", is a law of the theory or part of the open conjecture beside which it stands. It does not define "expressionspace", nor what it means that its points "are cones"; the approved text's cell is "a fixed place" (W-090), one fixed spot like a pixel or voxel (W-093). It imposes no landing rule: his "i don't yet want to impose any rule on whether the cast from expressionspace onto the cone can't land on "nothing"" (ledger `dec-20261110-cast-landing-on-nothing-not-ruled`) stands. It gives no meaning to the 45° angle (line 104). The records' encoding of the cast, one arm straight down and one straight across from each place (FORMAL-STATEMENT row C1), stays an agent's.
- **Line 27** is his caution, in his words, beside "a fixed place". It does not say which coordinates are transformed into which, what a fixed place carries, or what changes between moments (left open by W-090's binding). His statement of the same day that what the coordinates "fundamentally represent is gradients of energy" (ledger `dec-20261110-coordinates-represent-gradients-of-energy`) stays his statement. Nothing here relates the Lean modules that read "fixed" literally (`FixedCells`) or move cells (`ConeDynamics`, the slide laws) to a coordinate reading.
- **The even split (item 1)** is now his confirmed meaning of "symmetric arms": each place sends the same amount down each of its two arms. The approved text's paragraph of TC-041 already quotes "an even split between the two arms" as the session's words, which it still is; no approved line changes. It gives no meaning to the 45° angle.
- **His step-by-step rule (item 3)** is read, from this date, as: the stepping must add no hidden structure of its own. What the cone's shape creates when counted round the axis, without steps, is not ruled out by it. It stays a requirement on how step-by-step laws are written, chooses no law, and changes no approved line. How the stepping's own share is separated from the shape's round the axis is not said by him and is not proved.
- **The pointer rows (item 7)** stay exactly as recorded; their record statuses are those records' own and adopt nothing.
- **ConeDynamics (item 8)** leaves the build root; its proofs stand as mathematics; it adopts nothing, as before.
- **The 9 November notes (item 9)** stay; **the reading-plan choices (item 10)** are recorded as retired with the real-text line.
- Nothing here is read as activation. Nothing he holds (the third reading, its product with activation, the room left around the cone, the density line, "approached but never reached", the 45° angle, A) is given a meaning.

## Bookkeeping, item by item

- **Item 1.** Dated notes where a record called the even split the session's reading: W-098's binding (and its topic), TC-041 (its "What it is and is not"), C-054, C-059, C-061; and FORMAL-STATEMENT J6″, PANEL-BRIEF section 2.
- **Item 3.** Dated notes: W-096's binding; C-072 (after its notes of 2026-11-13); C-080, in "Why it matters for tests" and "Corrections this record makes" (its "Known law" section is not touched); TC-041 ("What follows" and "What stays open").
- **Item 5.** Dated notes where his coordinate words were listed as not yet in the text: FORMAL-STATEMENT B5; TC-038 (its list of what is not decided); PANEL-BRIEF section 2 (a row). Tracker #152.
- **Item 6 (tracker #137).** One note beside each line, of this form, and nothing else changed: `*Note 2026-11-13 (agent-written; tracker #137, #212):* Will: "cell is "a fixed place"." (W-090)`. Lines (in the files as they stood before this change, which these notes do not renumber except where said):
  - `theory/THEORY.md` line 47 (a cell's position may differ between moments; a turned cell is the same cell);
  - `theory/CONNECTED-RESEARCH.md` line 156 (a cell's direction and height may change between moments; circular movement); line 21 already carries such a note, at line 23 (tracker #211);
  - `theory/formalization/ONTOLOGY.md` line 134 (height and direction may differ; a turned cell is the same cell), and line 49, an edge label inside the diagram, by a note placed after the diagram (new line 126; the lines after it move down by two);
  - `theory/formalization/ONTOLOGY.json`: the node `Cell`, the edges `placedAt` and `presentAt`, the invariant `I34` (a field `note_2026_11_13` in each);
  - `theory/formalization/RULES.md` lines 122 (a turn is a live case) and 158 ("same cell" after a turn);
  - `theory/formalization/GAPS.md` line 390 (a cell's height and direction may differ between moments);
  - `theory/proofs/CLAIM-MAP.md`, sections `cells` and `cell-rules`: the summary (one cell moving), the `Cells` bullet (azimuth free), the witness move, `moveModel` (the cell drew in, tilt rose), `turnModel`, the `cell-rules` summary (cells with free azimuth, turned out, drew in) and the `ADom` bullet (a turned cell is the "same cell").
  - *Added 2026-11-13 (agent-written; tracker #137, #212, review finding 3), in the same form and with nothing else changed:* `theory/formalization/LEAN.md` §8, the bullet "What the witnesses state" (line 324 at `967fb327`, 322 before this change: one cell moving from (3,0,0) to (0.05,0,0.99)), the note at the end of the bullet; `theory/proofs/claim-map.json`, the claims `cells` and `cell-rules`, the JSON twins of the `CLAIM-MAP.md` paragraphs above, a field `note_2026_11_13` in each, as in `ONTOLOGY.json`: on `cells` beside its summary (one cell moving), and on `cell-rules` beside its summary (cells with free azimuth, turned out, drew in) and its `ADom` assumption (a turned cell is the "same cell"), which is a string in a list and cannot carry a field of its own. No summary, assumption or other field changed.
  Not noted, and why: the approved text (outside this item, by the brief); dated history, sources, change records and run records (records of their time); the candidate records under `theory/conjectures/` (their own encodings, each already carrying its standing); `THEORY.md` lines 61 and 301 and the other "identity is by label (W-026)" lines, which rest on an answer W-090 withdrew but do not picture a cell moving; lines restating W-054's "moves cells", which is approved text (line 37) and not withdrawn (W-090's binding); Lean module comments (the root's `Core.lean` restates W-054; `Cells.lean` and `CellRules.lean` already carry W-090 notes; a comment change in `Core.lean` recompiles the whole root). *Added 2026-11-13 (agent-written; tracker #137, #212, review finding 3):* `THEORY.md` lines 298 and 299 (the two witnesses: one cell moving from (3,0,0) to (0.05,0,0.99), and two cells whose azimuths turn) and line 292 ("Moving farther out on a horizontal line at fixed height"), which picture cells moving as line 47 does. Not noted because `THEORY.md` is pinned whole by the research contract (`tc042Refresh`'s successor sha256 in `.github/scripts/research_contract.current-edition.json`): a note would need that block re-measured, which the fix pass of review finding 3 was not to do. Named for the head.
- **Item 7 (tracker #48).** W-102; `theory/claims-bindings.json` gains the key `pointer_rows`, which records the decision and is not read by the builder. `theory/CLAIMS.jsonl` rows H-001 to H-017 are unchanged; the builder already keeps them as recorded (`POINTER_ROWS` in `.github/scripts/claims_register.py`). Its docstring and the statement check's printed line still say a rebuild "would retire them" and name tracker #48 as undecided; that file is not this record's to edit *(Dated note, 2026-11-13, tracker #212: since corrected in the fix pass; the script now names W-102 and the pointer rows.)*.
- **Item 8 (tracker #140).** `theory/proofs/lean/Obelisk.lean` no longer imports `Obelisk.ConeDynamics` (nothing else in the root imports it: checked by walking the import graph of every other root import); a dated note heads the root. `.github/scripts/check_proofs.py`: `Obelisk/ConeDynamics.lean` added to `OUT_OF_ROOT_MODULES`, kept in `AXIOM_REPORT_MODULES`. `.github/scripts/test_check_proofs.py`: the one assertion that it is not out of the root becomes an assertion that it is (dated comment); that test file is not on this record's list of files and is named here for the head. `theory/proofs/reproduce.sh`: its step kept, with a dated comment and a relabelled echo. Dated notes: the module header, `theory/proofs/claim-map.json` (its `added_files` entry), `theory/formalization/LEAN.md` and `theory/proofs/CLAIM-MAP.md` (a thirty-fourth build-layout note). `LevelMotionFacts`, outside the root, still imports it.
- **Item 9 (tracker #155).** A dated note in TC-031.
- **Item 10 (tracker #5).** A dated note at the head of section 11 of `records/runs/20261022-ratification-reader/PROTOCOL.md`, where the seven choices are recorded.

## What follows, as research and not as his words

- **The cast lands exactly on his punctured cone.** Take a place at radius r from the centre line and height h, outside the cone (r > 1 − h) and in the cell domain (h < 1, W-020); a place on the centre line below A is inside the cone, so r > 0. Its arm straight across meets the surface at height h; its arm straight down, when r ≤ 1, meets it at height 1 − r (both arms have length r − (1 − h), its departure; C-041). Both heights are below 1, so no arm meets the surface at A. Conversely every surface point at a height h₀ with 0 ≤ h₀ < 1 is met by the across arm of every place at that height outside the cone. So the set of points the cast reaches is the whole lateral surface except A: exactly the punctured cone, with no height short of A above which nothing lands. Under the cast as encoded (C1) and W-020's domain, his distinction is what the geometry already gives; this is an agent's derivation, not a Lean theorem and not his words.
- **Records with a neighbourhood of A left out become examples of a surface not taken.** C-059 item 7, C-061 item 6, and C-066 item 6's statements with the cut-off are true as stated, for a surface that stops short of A, which is not the theory's receiving surface. The statements without the cut-off are the ones on the theory's surface. Each record carries a dated note. Nothing proved changes.
- **His step-by-step rule on the theory's count.** C-080's T7 (Lean, two bands, one encoding of a medium the same in every direction) and the #203 ring run (floats, three to eight bands) show the cone's shape creating hidden information without steps. Under the reading of item 3 that is not against his rule; what remains unproved is a statement, round the axis, of what the stepping adds beyond the shape.

## Routing evidence

Read before writing:

- `research/history/decisions.jsonl` rows 472 (`dec-20261113-answers-to-the-list-pasted`), 471, 186 (`dec-20261110-fixed-is-coordinate-transformation`), 195 (`dec-20261110-no-cylinder-only-right-angle-law`), 215, and the rows the earlier records cite.
- The head session's transcript, lines 4478 to 4482 (the list and the paste; nothing of his between them).
- `theory/CURRENT-POSITION.md` (301 lines before this change, sha256 `d6f9d8504beb7ff2a1e2537899eb01655f09579d687c614ba108e693d3b36bc7`); `theory/APPROVALS.jsonl` (S49, W-018, W-020, W-022, W-023, W-082, W-083, W-090 to W-098); `theory/formalization/RULES.md`; `theory/THEORY.md`; `theory/claims-bindings.json`.
- `theory/changes/TEMPLATE.md`, TC-031, TC-035, TC-037 to TC-041 and the index; `theory/conjectures/` C-054, C-059, C-061, C-066, C-072, C-080.
- `records/runs/20261113-register-sync/RESULTS.md` (the register's procedure); `records/runs/20261111-seal/CONEDYNAMICS-REVIEW.md`; `records/runs/20261111-cell-pixel-expression/DOWNSTREAM.md` (the earlier list of lines for tracker #137); `records/runs/20261022-ratification-reader/PROTOCOL.md` section 11 and `records/runs/20261029-real-text-close/QUEUE-CUT.md` item 8.
- The tracker issues #5, #48, #137, #140, #152, #155 and #212 (read only).

## New prediction

None of his. Within the encodings already proved: a record whose receiving surface stops short of A is not a record of the theory's surface, and on the theory's surface the cast reaches points arbitrarily close to A (above).

## Options

At most three. The first is the one applied.

1. **His words where they belong: "fixed" beside "a fixed place"; the cast before the paragraph that names the arms; the top point at the end of the surface subsection** (applied). Each stands in his words or as pasted, with the question it answers quoted as the session's.
2. All three paragraphs at the end of the surface subsection. Not done: the coordinate caution belongs beside "a fixed place" (tracker #152's question said "beside that sentence"), and "the two arms" would keep coming before his sentence that gives them.
3. The cast in section 2, beside the cone's geometry. Not done: it would read as part of what the cone is, approved as geometry, where the question put to him was only whether his sentence goes into the text so that the arms have his words; the surface subsection keeps its standing open.

## Recommendation

Option 1.

## Consequences

- **Carrier.** `theory/CURRENT-POSITION.md`: three paragraphs and three blank lines; 301 to 307 lines. Lines from the old 26 on move down by two; from the old 264 on by four; from the old 268 on by six.
- **Approvals.** Four rows: W-099 (the top point), W-100 (the cast), W-101 ("fixed"), each `tc` TC-042, kind theory; W-102 (the pointer rows), kind process. Dated notes appended to W-096's binding and to W-098's topic and binding; no verbatim, input, scope or key of an existing row changed, and no other row touched.
- **Claims list.** The register's procedure (`records/runs/20261113-register-sync/RESULTS.md`) run once after all text edits. Before it, the two line references in `theory/claims-bindings.json` that point into the approved text below line 25 were moved by two (`claim_successions` for CL-011 and CL-184, line 35 to 37; the claim-map binding of h1, `CP L75` to `CP L77`); without that the rebuild reported invalid successions and an h1 difference. The builder then adds CL-226 (line 27, W-101), CL-227 (line 267, W-100) and CL-228 (line 273, W-099), each under its own tag; no row is removed or changed in a compared field. Pins re-written by `pins.py --write`. Counts in the verification section.
- **Records and pages**, each with a dated, agent-written note: TC-031, TC-038, TC-040, TC-041; C-054, C-059, C-061, C-066, C-072, C-080; FORMAL-STATEMENT (B5, C1, a new row E7, J5c, J6″, K5f, and the list of what is not established); PANEL-BRIEF (section 2, three rows and a note; section 4's C-041 row; section 7); the reader protocol's section 11; the carriers of item 6.
- **Research contract.** `THEORY.md` changed (line 47), so a refresh block records its new section and file hashes (theory math unchanged); this record is one more pinned document. `atCommit` is to be set at the commit.
- **Checks' configuration** (bookkeeping, each with a dated comment): `.github/scripts/test_claims_register.py` and `.github/scripts/check_all.py` (the register pins, written by `pins.py --write`; three tests find lines by text); `.github/scripts/test_check_proofs.py` (one assertion); `.github/scripts/test_research.mjs` (the allow-list); `.github/scripts/research_contract.current-edition.json` (`checkedDocuments` 354 to 355, and `tc042Refresh`). None is on this record's own list of files; each change follows from the theory edits and is named for the head.
- **Not changed here.** No Lean statement, definition or proof. `STATUS.md`, `CLAUDE.md`, `AGENTS.md`, `TESTING.md`, `research/` (the ledger row's disposition is the head's). `theory/decisions.md` and `theory/current.md`, which stop at W-094 and W-093 respectively. C-080's "Known law" section (skyfire's). `.github/scripts/claims_register.py` and `records_index.py` (their wording on tracker #48 and on D1 to D7).

## Verification

Run in the working copy `/Users/will/Developer/obelisk/.claude/worktrees/head-b7231f99` (branch `claude/head-b7231f99-20261113`, HEAD `98cc235a`, with this change and other agents' uncommitted work of tracker #212 outside `theory/`), 2026-11-13.

- Toolchain: Lean 4.34.0 (commit `293d5d0c0c3f`), Lake 5.0.0-src+293d5d0, `leanprover/lean4:v4.34.0`; pinned Mathlib; no `lake update`, no `lake exe cache get`, nothing downloaded.
- `lake build` (root, `theory/proofs/lean`): exit 0, "Build completed successfully (8979 jobs)", 54 warning lines (deprecations and linters, all replayed from unchanged modules), no `sorry`; the log names no ConeDynamics job. sha256 of the log `e96c341fffbc71fa19ba8581b07f207d45fccff88ca0d3a8186edec3bf06e5b7`.
- `lake build Obelisk.ConeDynamics`: exit 0, "Build completed successfully (8939 jobs)", 43 warning lines, no `sorry`; log sha256 `b5325bf25a063ae41cf97f1dfd064dd6da9dc38c7e577739a7c92fed66c64dcf`.
- `lake env lean check/ConeDynamicsAxioms.lean`: exit 0; 70 lines, one per theorem and lemma: 66 depend on `[propext, Classical.choice, Quot.sound]`, 3 on `[propext, Quot.sound]`, 1 (`forwardSteps_lt`) on no axioms; no `sorryAx`; log sha256 `f9c937987a53410b63720d5f3066d061ddde2efd120f53a1f0d7c500fa7f69a1`.
- The Lean change is one deleted import and comments; no declaration was added or changed, so no new declaration needs an axiom report beyond the module's own.
- `lake build Obelisk.LevelMotionFacts` (outside the root; it imports ConeDynamics, whose header changed): exit 0, 8940 jobs; `check/LevelMotionFactsAxioms.lean`: exit 0, 134 lines, only `propext`, `Classical.choice`, `Quot.sound`, no `sorryAx`.
- Claims register, by its procedure: `rekey.py` nothing to change; the statement check before the build listed 22 differences, the 3 added rows and the 19 refused lines (the same 19 as before, renumbered where the text moved); `rowdiff.py`: 351 rows to 354, added CL-226 to CL-228, none removed, 88 changed only in `carriers` and `approval.carrier` line numbers, no line marked COMPARED. `build`: exit 0, 354 rows (195 approved, 45 retired, 114 unapproved), sha256 `e4303b2ec86f2235554f9f6be61cb75ebcd966308cf4670f792b91b19281faa2`, equal to the checked rebuild; a second build wrote the same bytes. `pins.py --write`: 19 differences, sha256 `3d63cb521f49f24558579f4f51b6e9fab84656a5b89be35957b91afe49efb0e2`; both maps `16f21754cd159999a6fe5937b5001815498577d6126ac6552f07855f89537c11`. `check`: PASS (354 rows). `check --citations`: PASS. `python3 -m unittest test_claims_register test_check_all test_claim_succession test_reconciliation_bindings`: 96 run, OK, 17 skipped, after three tests in `test_claims_register.py` were changed to find CURRENT-POSITION lines by their text instead of by number (lines 27 and 71 had moved, and a second line now starts "Asked on 2026-11-13"); the three new tagged lines were added to the test's list.
- `python3 .github/scripts/check_proofs.py`: PASS. `python3 -m unittest test_check_proofs`: 48 run, OK.
- `python3 .github/scripts/check_docs.py`: PASS (local links). `python3 -m unittest test_check_docs`: 16 run, OK.
- `node .github/scripts/check_research.mjs`: PASS. `node --test .github/scripts/test_research.mjs`: 18 of 18 pass when this record is tracked (run with a temporary copy of the git index in which it was added with intent-to-add; the real index was not touched); with it untracked, 17 of 18, the documents pin counting it (355 pinned, sha256 `b48ce71042d5822582f223f45e2581331dc4651d453a2566f06ed83de24206a7`). The refresh-block allow-list in that test gains `tc042Refresh`.

## What stays open

- **For Will, in plain words, if he wishes to say; next in his one-at-a-time queue, since the approved text now uses one name for two incompatible things:** "Your pasted answer about the top point gives a number that is above zero on the surface near the top and zero at the top point itself, and calls it by the name the approved text uses for whether A is in force at all (one when it is, zero when it is not). Did the paste mean that same thing, or a different quantity, such as distance from the top point?" Recorded as pasted until then. *Reworded 2026-11-13 (agent-written; tracker #212, review finding 4):* the first draft asked him about the quantity by its label, which the rule of 2026-10-22 keeps out of questions put to him.
- What "the strict vacuum state" means, and in what sense A "remains" it.
- Whether his cast sentence is a law of the theory or part of the surface conjecture; what "expressionspace" is and what it means that its points "are cones"; what becomes of a cast that lands on nothing.
- Which coordinates his "coordinate transformation" relates; what a fixed place carries and what changes between moments.
- How the stepping's own hidden structure is separated from the shape's, round the axis (item 3).
- Tracker #155: the list's item 9 described the notes as "dated notes quoting your activation words were added to nine proof records". In TC-031 the nine proof-record notes quote his W-073 words, and his activation words (W-082, W-083) were added beside the activation sentence (now line 112) and Σ-F18. Both stay as they are. Whether his "keep" also settles #155's first part, the activation notes, is the head's reading to make.
- Everything listed under "What it is and is not" as not said.
