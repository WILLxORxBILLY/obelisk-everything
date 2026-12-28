# Review: FixedCells.lean (a cell is a fixed place)

Reviewer: Starscream (agent-written). 2026-11-10. No tracker issue (per brief). Reviewed the working-tree files as they stood (HEAD ce12dcf, the module and run folder untracked, so no committed version exists to name; the brief waives the tracker, not this caveat).

## Verdict: pass with changes

The Lean is sound and says what it proves. The problems are in framing: the "cannot hold" section and the sorting in lean-RESULTS read as a result about the theory when they are a result about one frame, and one of Will's quotes is cut in a way that hides a word.

## Reproduced

- `lake build Obelisk.FixedCells`: success, 8959 jobs, no warnings in FixedCells.lean (warnings only from upstream Cells.lean etc.).
- `lake env lean check/FixedCellsAxioms.lean`: 129 lines (matches the report), every line `[propext, Classical.choice, Quot.sound]`; spot-checked the full sorted output for any other axiom set: none.
- grep for `sorry|admit|axiom` as declarations in both files: none (hits are theorem names containing "admitted"). No existing theorem was edited by this module (it is a new file; only imports).

## Findings

### Should fix

1. **Quote truncated, hiding "fills" in Will's own earlier words.** The header (line 27) and lean-RESULTS quote him: "think about cells in an excel sheet. they never actually move". In the cylinder-talk transcript (cee128fc) the sentence continues: "they never actually move it's just what fills them and how it relates to the rest of the cells that have a nonzero expression." Presented as verbatim, the cut drops the one word the module says is "not his model word" and "never to be written as his". He did write "what fills them" earlier that day, then asked "who ever said fills?". Either he meant the question about the session's own sentence, or he forgot; the module cannot decide that. Quote to the end of the sentence, or mark the cut with an ellipsis, and soften "not his model word" (header line 24, brief, lean-RESULTS, ledger row `dec-20261110-cell-is-a-fixed-place`) to what he said: he objected to "fills it" in that question. The ledger's "his words for what a place carries are 'charge' and 'expression'" is fine as a statement of what he used, but "fills" is not safely excluded. The excel quote is also not in `decisions.jsonl` (only in the transcript); cite its source.

2. **§6 "Motion laws that cannot hold of fixed cells" overclaims relative to his coordinate-transformation statement and ConeField §4.** Each theorem is correctly worded (`not_fixed_of_moves`, `slide_not_fixed`: "never a fixed-cell history"), and all are one or two lines from the definition of `IsFixed`: they say a history with place-per-label-per-moment varying is not a history with a constant place per label. That is a statement about the label-to-place description. ConeField §4 (`occ`, `followsStep_iff_occ`) shows the same history is, at fixed places, occupancy following the transported law, so the laws are not refuted or lost. FixedCells.lean never mentions this: no "coordinate" anywhere in the file or lean-RESULTS, and no pointer to ConeField §4. The ledger row `dec-20261110-fixed-is-coordinate-transformation` itself says the "cannot hold" conclusion "under a coordinate reading is the wrong conclusion" and "nothing changed yet". Specific lines to reword:
   - Module docstring item 6 and the §6 heading ("Motion laws that cannot hold of fixed cells"), lean-RESULTS §4 heading "Cannot hold of fixed cells (each moves a place)" and the "Survive / cannot hold" split: say "histories in which a labelled cell's place varies are not histories of labelled fixed places; in the fixed frame the same history is occupancy changing (ConeField §4)".
   - lean-RESULTS line 88: "under the fixed-place reading they apply to no fixed history except the trivial ones" is true only for label-fixed histories; it invites the reading that the laws are dead.
   - lean-RESULTS "The picture", last sentence: "a shape change between two moments now needs a change of presence". This holds because `exprState` is unread and labels cannot move; under occupancy the configuration of occupied places can change with no label "appearing". It is a property of this encoding, not of the model. Likewise "What changes meaning" item 5 and the "contrast" under Survive ("admission can only be lost").

3. **"Cell" versus what sits in the space (his correction `dec-20261110-expression-sits-cell-is-unit`).** In `FixedCells`, a `Label` is a cell that is "present" at moments, `Appeared`/`Ceased`, and may share a place with another (`sameCells_not_injective`). That is the entity-in-space reading: what appears, ceases and occupies a place is, by his correction, expression, and "cell" is the unit of space (which does not appear or cease, and is the place itself). The module also puts "the state of their expression" on the cell (`exprState`), which fits his statement, but then presence of a labelled cell and the cell's expression state are two records for what he now describes as one thing. Not an error of proof; the encoding names the occupant "cell". Add a note in the header that `Label` and `present` are the agent's occupant bookkeeping and that, on his correction, the unit of space is `Place` and the thing that sits is the expression, with ConeField's occupancy as the bridge. Nothing in the module claims otherwise, but nothing flags it either, and the docstring "cells sit inside the cylinder (W-088)" now reads ambiguously.

### Note

4. **Trivial results listed as results.** `placesAt_eq`, `not_drewIn`/`not_drewOut`/`not_tiltRose`/`not_tiltFell`/`not_turned` (`lt_irrefl`, `rfl`), `place_every_moment`, `departure_const`, `relDepCone_const`, `relDepRoom_const`, `pot_const`, `toCells_withState`, `twoCells_isFixed` etc., `followsSignal_transport` (`:= h`), `fixed_accord_iff` (holds for any `Cells`), `fixed_excluded_stays` and `fixed_admission_dichotomy` (mention no cells at all; about a place and monotone facts) are definitional or restatements of earlier theorems at a constant place. The docstring and lean-RESULTS present them under "Survive" as results about the fixed-place model; honest, but they are bookkeeping, and the "Survive" table gives the impression that modules were checked against fixed cells when most were only restated at a constant place. The substantive ones are `fixed_followsStep_iff`, `slide_fixed_iff`, `projects_fixed_iff`, `gated_fixed_forces`, `aim_fixed_forces`, `admittedHeld_change_needs_persuasion`, `isFixed_iff_*`/`fixedEquiv`. `exists_withState` is `⟨_, rfl, rfl⟩`, true of any structure extension, so "no law" is a property of the encoding, not a finding.

5. **Labels otherwise clean.** Every definition checked (`FixedCells`, `IsFixed`, `toCells`, `ofCells`, `fixedEquiv`, `FixedModelCells`, `FixedCellsWithState`, `withState`, `MagnitudeIllustration`, `FollowsStep`, `FollowsContentHeld`, `staleOver`, `persuasionOver`) carries "ADDED candidate encoding, adopts nothing" or ADDED/illustration. His ruling is the ledger text, kept apart from the statements, and statements are marked "not rulings". "Magnitude" and "gradient" are labelled his examples only. No "fill" attributed to him in the module's own prose. Ruling's id is not cited as W-090 in the file (the ledger and ConeField use it); harmless.

6. **Not done by design, correct:** no `reproduce.sh` step; module outside the build root.

## Adversarial case tried

Looked for a deliberately bad input: `sameCells_not_followsContent` and `slide_not_fixed` use hypotheses that cannot be vacuous (the sameCells witness is checked against the real `ContentLink` lemma; the slide hypothesis needs a positive rate and positive departure). The empty-clock branch of `isFixed_iff_exists` is handled by `restCell`. `placesAt_eq_iff` needs the explicit injectivity hypothesis, and `sameCells_not_injective` shows it is not free. No bad input passes.

## Not checked

- W-088 and W-017/W-018/W-020 quotations against `APPROVALS.jsonl` text (relied on the file's wording).
- The 43 upstream warnings, the other modules' theorems used (`StaleFactspace.transport`, `FollowsAim`, etc.) beyond what Lean accepts.
- ConeField §4's proofs (only read its prose for finding 2).
- The other run-folder files (TC-035-DRAFT, CURRENT-POSITION.PROPOSED, LINE-TABLE, DOWNSTREAM, etc.); this review covers the Lean module, its axiom check and lean-RESULTS.
- That the two excerpted transcript quotes are the whole of what he said on the topic.


## RECHECK, 2026-11-13 (starscream; tracker #211, workstream C2)

Agent-written 2026-11-13 by starscream, independent reviewer. I wrote none of the fixes. Read-only recheck against HEAD `b7a8733e` (branch `claude/head-b7231f99-20261113`). Files under `theory/`, and the formal statement and panel brief, were read with `git show b7a8733e:<path>`, because another agent (alpha-trion, workstream P2) is editing them now; the verdicts below hold for b7a8733e, not for that agent's later edits. No Lean was built or compiled: no Lean line was in question, and every fix rechecked here is prose or comment. Adopts nothing, approves nothing.

**What was reviewed.** The untracked working tree over `ce12dcf`. The fixes are in `lean-RESULTS.md` ("Corrected by the lead after review") and in the `FixedCells.lean` header and §6 docstring, first committed in `6dc5ee22`, with later seal notes in `de2e8b1a`.

| Finding | State | Evidence at b7a8733e |
|---|---|---|
| 1. Excel quote cut; "fills" | **partly closed** | Closed in `lean-RESULTS.md` line 8, where the quote is given in full with its source (the cylinder-talk session, 20:30 UTC), and in the Lean header (lines 64–67: "He objected to "fills it" in the question put to him; he had himself said "what fills them" earlier the same day"). **Not closed** in two of the four places the finding named. `brief.md` line 9 still says: The word "fills" is not his model word and is never to be written as his. The ledger row `dec-20261110-cell-is-a-fixed-place` (`research/history/decisions.jsonl`) still says "it is not his model word and is not to be attributed to him". Fix, as a dated note at each: "He objected to "fills it" in the question put to him ("who ever said fills? where is that coming from?"); earlier the same day he had himself written "it's just what fills them" (cylinder-talk session `cee128fc`, 20:30 UTC), so "fills" is not safely excluded as his word." |
| 2. "Cannot hold" overclaims | **partly closed** | Closed: the §4 heading is now "Not a fixed history in the label-to-place frame", with a correction note pointing to `ConeField` §4, and the Lean §6 heading and docstring (line 571) say the same. **Not closed** in three places in `lean-RESULTS.md`: line 17, the last sentence of "The picture" ("a shape change between two moments now needs a change of presence"); line 54 ("under accumulating facts it can only be lost"); and line 90 ("under the fixed-place reading they apply to no fixed history except the trivial ones above"). Line 82, item 5, has the same issue ("'Becoming admitted' came only from motion …"). Fix: add at each "(in this encoding, for histories with a fixed place per label; read as occupancy at fixed places, `ConeField` §4, the occupied places can change with no label appearing, so this is a property of the encoding, not of the model)". |
| 3. Cell versus what sits | closed | The note is placed at the Lean §6 docstring (lines 578–580) and at the `lean-RESULTS.md` §4 note, not in the module header as I suggested. It says what was asked. |

Not applied (a note, not counted): note 4, which asked that the "Survive" results be marked as bookkeeping or definitional.

RECHECK: 2 open
