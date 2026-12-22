# TC-023 Where "expression" still stands: THEORY's line-49 sentence qualified; 24 register rows carry the cell reading or a not-the-unit note

```text
id: TC-023
status: applied
from: [TC-020, TC-022]
touches: [THEORY.md §3 line 49 (dated qualification appended), CLAIMS.jsonl rows CL-007, CL-016, CL-021, CL-024, CL-031, CL-039, CL-077, CL-079, CL-140, CL-146, CL-147, CL-149, CL-155, CL-156, CL-159, CL-160, CL-165, CL-193, CL-195, CL-197, CL-198, CL-199, CL-205, CL-207]
level: core
ruling: none new; applies TC-020's R3 (W-018) with W-017, W-020, W-021, W-024, W-025, W-026, W-028, W-029 where a row touches them (head session obelisk-head-handover-a8d468, 2026-10-27, tracker #47)
```

tracker #47. Owner alpha-trion. Reviewer starscream (`records/runs/20261027-expression-residue/review.md`, pass with changes, 5 findings; F1-F4 applied, listed in RESULTS.md; F5 is ratchet's contract refresh). Run folder `records/runs/20261027-expression-residue/` (brief, RESULTS, check outputs). Committed by the head at `298ef8a`; the review fixes are applied after it.

## Context

TC-020 (Will, 2026-10-22, W-018: "expression shouldn't be considered a unit we'll just ditch expression altogether. content goes too. it's "cells" and those are the fundamental units.") made the cell the one unit. Commit `21b654b` applied it to the prose and wrote, in THEORY §3 (line 49): "The word "expression" is kept in this document only where a historical ruling is quoted." TC-022 (tracker #40) found that sentence false at line 28 and line 284 and counted 24 approved register rows whose statements still say "expression" with no TC note (TC-022, "Which rows this pass annotates"). This record closes both items. It adopts nothing.

### The picture, before and after

Nothing about the shape changes. Take a state with two cells at the same height on opposite sides of the cone. Before and after this record, the accounted interior is the cone minus the two parts the cells oppose, the drawn region is whatever unselected rule draws it, and every volume is the same.

- **Before.** A reader of THEORY.md is told the word "expression" survives only inside quotations, then meets it unquoted in §2, §8 and §10 with nothing to say how to read it. A reader of the register meets 24 approved statements that say "expression", with no note, and four of them use the word in a sense that a mechanical "expression → cell" pass would turn into nonsense ("gene cell").
- **After.** THEORY §3 says where the word still stands and why (dated note, same line). Each of the 24 rows carries one `tc_applied` note: 20 say which phrase reads "cell(s)" and name the cell-form Lean where it exists. CL-039 and CL-197 say the word is not the unit there and is not read as a cell. CL-024 and CL-077 use both senses and say which is which: in CL-077 "gene expression" and "verbal expression" are the everyday sense, while the quoted term is the unit, and its scope point carries over to cells (review F1).

## Will's rulings relied on (verbatim, from TC-020 and APPROVALS.jsonl)

| key | Will's words | used for |
|---|---|---|
| W-018 (R3) | "expression shouldn't be considered a unit we'll just ditch expression altogether. content goes too. it's "cells" and those are the fundamental units." | every note; the line-49 qualification |
| W-017 (R2), W-025 (D3) | "we're ditching the fixity of the height when measuring the departure ray."; "Different heights at different moments" | rows on departure and height (CL-016, CL-021, CL-160), the T20, T21 and T26 rows (TC-020's R2/D3 consequence row lists them as standing), and CL-156's "outermost" |
| W-020 (R5) | "In theory, sliding straight out would constitute another A altogether" (clarified "Wait I thought you meant level with A") | CL-007, CL-140, CL-205, CL-207: the cell domain is height below 1 |
| W-024 (D1), W-026 (D7) | "Can change"; "same cell" | CL-016 (direction may change), CL-156 (route list not complete) |
| W-021 (R6), W-028 (D16) | "Well yes L3 will have measurably changed but that's the point"; "no i don't believe so" | the two state-space rows CL-195, CL-198: the drawing field |
| W-029 (D2) | "Idk yet" (to "must the envelope contain every cell?") | CL-195, CL-198: "surrounds ... the configuration's cells" does not settle containment |

## Edits applied

### THEORY.md line 49 (one line, line count unchanged at 413)

The 2026-10-22 sentence is kept. Appended to the same line:

> *Qualification, 2026-10-27 (TC-023):* that last sentence is not accurate as written. The noun "expression" also stands outside quotation marks in three kinds of place. First, sentences Will approved, kept word for word as history: the construction paragraph in §8 ("does not compute $A$ from the expressions", W-002), where it reads "cells", and items 2 and 4 of the list in §10 (W-010), which the note beneath that list addresses. Second, one sentence in §2 in this document's own wording, which predates the cell rulings and is left as written: "The model does not infer or select the axiom from the observed expressions", where it reads "the observed cells". Third, places that name the retired unit, or the containment condition named after it, in order to record the ruling: §1, this section, §5 and the note beneath the §10 list. Outside these places and quotations it does not occur.

**Why a dated qualification and not a correction.** Line 49's sentence is `21b654b`'s carrier wording, not Will's, so a correction would have been allowed. The qualification keeps the 2026-10-22 text visible beside its fix, which is TC-020's convention, and it stays on line 49, so no line below moves and no register `locations` entry shifts.

**Two places where this record departs from the brief, and why.**

- **Line 28 is not Will-approved text.** The brief offered "a dated qualification naming lines 28 and 284 as kept Will-approved text". Line 284 is (CL-186, W-002). Line 28 is THEORY's own paraphrase: it is a `locations` entry of CL-001 and CL-002 (S41), whose statements are the carrier text at CURRENT-POSITION lines 13 and 15, and neither contains "from the observed expressions" (TC-022 review F4 found the same). Calling it Will-approved would be false, so the qualification calls it "this document's own wording ... left as written".
- **Lines 28 and 284 are not the only places.** A full scan finds the noun unquoted also at lines 359 and 361 (§10 items 2 and 4, W-010's approved list, already addressed by the dated note at line 367), and at lines 20, 49, 59, 146, 164 and 367, where the text names the retired unit to record the ruling. Naming only 28 and 284 would have left line 49 still false. The qualification covers all of them; it names places by section, because line numbers mean nothing to a reader of the rendered page (this record maps them: §1 = line 20; §2 = 28; §3 = 49, 59; §5 = 146, 164; §8 = 284; §10 = 359, 361, 367).
- **The verb "expressed"** (line 11, "the system's expressed state"; line 59, inside Will's W-008 agent definition) is outside the sentence's scope ("the word "expression""), and the qualification says "the noun". Whether line 11 needs its own note is not decided here (RESULTS.md, unresolved).

### CLAIMS.jsonl: 24 rows, one appended field each

Each edited line is the old line with `, "tc_applied": {...}` inserted before the final brace; no key is removed or reordered and no value changes (checked by removing the field and comparing the parsed rows; RESULTS.md). Every note says "statement unchanged". The full note texts are in the rows.

| row | line | sense of "expression" | reading recorded | approvals in `authority` | cell-form Lean named |
|---|---|---|---|---|---|
| CL-007 | 7 | unit | expressions → cells; W-020 adds, beside it, that a cell is never level with A | W-018, W-020 | `Cells` fields `outside`, `height_lt_one`; `Cells.below_top_placesAt` |
| CL-016 | 16 | unit | the expression's departure → the cell's | W-018, W-017, W-024, W-025 | `Cells.place`, `Cells.departure_nonneg` |
| CL-021 | 21 | unit | where expressions land → where cells land | W-018, W-017, W-025 | none needed (`Cells` has no ray field) |
| CL-024 | 24 | **both** | 2nd sentence ("observed aggregate expression"): not a single cell; what replaces it is left open; last sentence: the expressions → the cells | W-018 | `exprInterior (C.placesAt s)` |
| CL-031 | 31 | unit | An expression opposes → A cell opposes | W-018 | `Opp` on points; `Cells.pt` |
| CL-039 | 39 | **not the unit** | "expression/state clarification" is a historical label; no reading as "cell" | W-018 | — |
| CL-077 | 77 | **both** | "gene/verbal expression": everyday sense, not read as cells; the quoted “expression” is the unit term, and its scope point carries over to cells, as THEORY §3 line 51 already states ("The cell is not restricted to language", `21b654b`) | W-018 | — |
| CL-079 | 79 | unit | sampling expressions → sampling cells | W-018 | — |
| CL-140 | 140 | unit | input-direction expressions → cells; heights [0,1) | W-018, W-020 | none (T13 is `input_at_every_height` for `Place`) |
| CL-146 | 146 | unit | An expression opposes → A cell opposes | W-018 | `Opp`; `Cells.pt` |
| CL-147 | 147 | unit | no expression … opposes → no cell … opposes | W-018 | `exprInterior (C.placesAt s)` |
| CL-149 | 149 | unit | fixed by the expressions → by the cells | W-018 | `exprInterior (C.placesAt s)` |
| CL-155 | 155 | unit | the expression places → the cell places | W-018 | `Cdir (C.placesAt s)` in `Cells.irv_certificate` |
| CL-156 | 156 | unit | finitely many expressions → cells per state; "outermost" and "moved in/out" lose ground for cells | W-018, W-017, W-024, W-025, W-026 | `(C.present s).Finite` hypothesis, e.g. `Cells.zero_sets_agree_hull` |
| CL-159 | 159 | unit | every expression of σ → every cell of σ; stands | W-018, W-017, W-025 | `Cells.irv_eq_zero_iff`, `Cells.irv_pos_iff` |
| CL-160 | 160 | unit | One expression → One cell; stands | W-018, W-017, W-025 | `Cells.share_single_le_half`, `Cells.share_single_eq_F` |
| CL-165 | 165 | unit | An expression on the surface → A cell; stands | W-018, W-017, W-025 | none states T26 itself; T20 as `Cells.irv_eq_zero_iff`, T22's place taken by `exprInterior_tiltDom` |
| CL-193 | 193 | unit | the expressions present → the cells present (as the carrier already says) | W-018 | `Cells.placesAt` |
| CL-195 | 195 | unit | the configuration's expressions → cells; containment reopened; drawing field | W-018, W-021, W-028, W-029 | — (`StateSpace` never encoded containment; `drawn` does) |
| CL-197 | 197 | **not the unit** | "reconstruction of the aggregate expression": not a single cell; what replaces it is left open | W-018 | — |
| CL-198 | 198 | unit | as CL-195 | W-018, W-021, W-028, W-029 | — |
| CL-199 | 199 | unit | for every expression e … place(e) → for every cell c … place(c) (THEORY line 273's form, TC-022) | W-018 | `exprInterior (C.placesAt s)` |
| CL-205 | 205 | unit | one expression → one cell; height below 1 is the whole cell domain | W-018, W-020 | `Cells.share_single_eq_F` (formula: `interior_share_single`) |
| CL-207 | 207 | unit | as CL-205 | W-018, W-020 | `Cells.share_single_eq_F` |

**Authority beyond the brief's list.** The brief named W-018, plus W-017/W-025/W-028 for drawing rows. Each further approval a note cites is one that TC-020 already ties to the row's subject, in its consequence table or in its dated note on the row's carrier (or the carrier's neighbouring line); no other is added. So CL-159, CL-160 and CL-165 cite W-017 and W-025 for TC-020's R2/D3 row, which lists T18-T21 and T26 as standing; CL-007, CL-140, CL-205 and CL-207 cite W-020 (height below 1); CL-016 and CL-156 cite W-024 and W-026; and the two state-space rows cite W-029 (containment reopened), because reading "the configuration's expressions" as "the configuration's cells" without it would look like re-asserting a condition Will reopened. They cite W-028 and W-021 for the drawing field, and not W-017/W-025, because height change between moments does not bear on a drawing at one moment (TC-022 cited them for T29 to T31 only because TC-020's R2/D3 row names those results).

**"Aggregate expression" (CL-024, CL-197).** It is not a single cell, and what replaces it is left open (review F2). It is built from the unit: the formalization uses it for the expression points of a state taken together, whose enclosing region is the state space (SIGNATURE Σ-F10, GAPS G08). Whether it now reads "the cells of a state taken together" is a separate question; both notes say so and RESULTS.md lists it as unresolved.

## Not changed, and why

- **THEORY lines 28 and 284**, on the brief's instruction. Line 284 stays CL-186's verbatim carrier (W-002); line 28 stays as written.
- **Statements, statuses and approvals of all 24 rows.** No `revised_from` or `carrier_note` is needed, since no statement changed.
- **Carrier lines in CURRENT-POSITION.md and RULES.md.** Their blanket notes (CURRENT-POSITION line 77 for §2a; RULES line 3 for unmarked rows) or per-line notes already cover them; the notes point to them.
- **No Lean declaration, claim-map row or approval carrier.**

## Also in this pass (not a theory change)

`theory/proofs/lean/Obelisk/NeverRaisesInstances.lean` line 1051, the docstring of `sweepForm_deriv`: "above the floor (`0 < t ≤ 1`)" became "below A's level, floor included (`0 < t ≤ 1`, floor `t = 1`; #47)". The theorem's statement, hypotheses and proof are unchanged; the line count is unchanged (1075). This is the comment fix the #42 recheck deferred.

## Consequences

| ruling | consequence | carriers | Lean |
|---|---|---|---|
| W-018 | THEORY says truly where "expression" still stands; 20 rows record their cell reading; 2 rows record that the word is not the unit there and 2 say which of their uses are | THEORY.md line 49; CLAIMS.jsonl, 24 rows | none: the cell forms named already exist (`Obelisk/Cells.lean`) |
| W-029 with W-018 | the state-space rows' cell reading does not re-assert containment | CLAIMS.jsonl CL-195, CL-198 | none |

## Verification boundary

- `python3 -I .github/scripts/claims_register.py check`: before and after, the single error "theory/CLAIMS.jsonl is stale" (exit 1). While that error stands the check cannot see statement edits; the evidence that no statement changed is the field-removal comparison in RESULTS.md. `build` was not run.
- `python3 .github/scripts/check_proofs.py`: PASS before and after.
- `lake env lean Obelisk/NeverRaisesInstances.lean`: exit 0 after the comment edit.
- The research contract pins THEORY.md; its refresh is ratchet's. Before and after sha256 and the changed line are in RESULTS.md; the review (F5) adds that the §3 digest, the math count (163 → 164) and the pinned-document count (109 → 110, adding TC-023) also need refreshing.
- `claims_register.py build` would drop most of these hand-added notes and retire some annotated rows (review, "Context for the head"; first recorded in the #38 review). Every further hand-added note raises the cost of that eventual rebuild.
