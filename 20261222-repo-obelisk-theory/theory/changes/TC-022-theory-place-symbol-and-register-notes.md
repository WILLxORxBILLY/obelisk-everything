# TC-022 THEORY §8 pairs every cell's place; register rows T27 to T31 carry the cell and hull rulings

```text
id: TC-022
status: applied
from: [TC-020, TC-021]
touches: [THEORY.md §8 line 273 (dual-interior equation), CLAIMS.jsonl rows CL-168, CL-169, CL-170, CL-171, CL-172, CL-186]
level: core
ruling: none new; applies TC-020's R3 (W-018), its R2 and D3 consequence row (W-017, W-025, with W-024) and D16 (W-028) (head session obelisk-head-handover-a8d468, 2026-10-27, tracker #40)
```

tracker #40. Owner alpha-trion. Reviewer starscream (`records/runs/20261027-theory-place-fix/review.md`, pass with changes, 10 findings; errata applied, listed in RESULTS.md). Run folder `records/runs/20261027-theory-place-fix/`. First committed at `35e9bce`.

## Context

TC-020 recorded Will's cell rulings of 2026-10-22, and commit `21b654b` applied them to the prose carriers. TC-021 (tracker #38) then brought three register rows into line. Two things were still left over.

**THEORY §8, the dual-interior equation.** Commit `21b654b` changed the equation's quantifier from "for every expression $e$ in $\sigma$" to "for every cell $c$ in $\sigma$". It left the paired term as $\operatorname{place}(e)$. Read literally, the set then pairs every cone point with the place of an $e$ that the quantifier does not bind, so it does not say what the prose beside it says. #37 found this (`records/runs/20261026-research-contract/RESULTS.md`).

**Five register rows.** TC-021's "Left for the head" named four rows with no note on the cell and hull rulings, and a fifth, CL-169, has the same gap. A sixth row, CL-186, is covered further down:

- CL-168 (RULES T27) and CL-169 (RULES T28). TC-020 says these claims fail for cells.
- CL-170, CL-171 and CL-172 (RULES T29, T30 and T31). These are "hull or shadow" mathematics. TC-020 keeps them as positional facts, and it keeps the hull as their witness.

This record applies rulings already on record. It adopts nothing.

### The picture, before and after

Two cells sit at the same height on opposite sides of the cone. Each one opposes the cone points whose direction from $A$ is more than a right angle from its own. The accounted interior is what is left when both cells' opposed parts are removed.

- **Before.** The equation's text is "for every cell $c$, pair $q$ with the place of $e$". There is no $e$ in the sentence, so the formula does not say which cell each pairing uses. Read as written, it can be taken as one fixed point paired against everything.
- **After.** The text is "for every cell $c$, pair $q$ with the place of $c$". Both cells are paired, and the region is the cone minus both opposed parts. That is what the §8 prose says, and what CURRENT-POSITION §2a says in the adoption's own words. It is also what Lean computes: `exprInterior (C.placesAt s)`, where `Cells.place : Label → M → Place` is the cell's place at a moment.
- **What changes.** No shape changes and no volume changes. Only the formula now names the region the prose already described.

For the register rows, nothing about the surviving shape changes either. The rows gain notes that say:

- **CL-168 (T27).** It is a claim the cell rulings make fail. The witness is one cell whose tilt from $A$ rises while the hull gap falls.
- **CL-169 (T28).** The same. The witness is one cell, one move, with no appearance or cessation, while the interior residual rises and the hull gap falls.
- **CL-170 to CL-172 (T29 to T31).** They stand for cells. Their "hull" names the hull as a rule and as a witness, not as a candidate.

## Will's rulings relied on (verbatim, from TC-020 and APPROVALS.jsonl)

| key | date | Will's words | what it rules, as TC-020 records it |
|---|---|---|---|
| W-018 (R3) | 2026-10-22 08:36, lead session `session_01793CubZJwPoV4Gd8C5dryL` | "expression shouldn't be considered a unit we'll just ditch expression altogether. content goes too. it's "cells" and those are the fundamental units." | One unit, the cell. "Expression" survives only in historical quotations and in Lean identifiers that are not renamed. |
| W-017 (R2), W-025 (D3) | 2026-10-22 | "we're ditching the fixity of the height when measuring the departure ray."; "Different heights at different moments" | Height fixity withdrawn (A10). TC-020's consequence row for R2 and D3 says: "T27, T28 claims fail for cells under hull and shadow; T18–T21, T25, T26, T29–T32 stand as positional facts". |
| W-024 (D1) | 2026-10-22 | "Can change" | Azimuth is free. |
| W-028 (D16) | 2026-10-22, Fable research session `cranky-wright-746521` | "no i don't believe so". The question was: should two cells on opposite sides count the space between them as gap (the hull's bridge)? | The convex hull is removed from the candidates for the rule L3 is built on. It "stays as mathematics and as the witness for T29–T31". |

## Edits applied

| where | before | after | kept |
|---|---|---|---|
| THEORY.md line 273 (§8, dual interior) | `I(\sigma)=\{q\in C:\ B(q,\operatorname{place}(e))\geq0` | `I(\sigma)=\{q\in C:\ B(q,\operatorname{place}(c))\geq0` | Line 274 (the quantifier "for every cell $c$ in $\sigma$", already applied by `21b654b`). The operator name $\operatorname{place}$, which matches Lean's `Cells.place`. Every other §8 line. The line count (413). |
| CLAIMS.jsonl CL-168 (RULES T27) | no note | a `tc_applied` object: TC-022, tracker #40, authority TC-020 with W-017, W-024, W-025, W-028; effect "annotation only: inapplicable to cells; statement unchanged" | Statement, status `approved`, approval INTERIOR. "Hull and shadow qualify; reach does not" stays, because it says which rules are dominance-respecting (`hull_domResp`, `shadow_domResp`, `reach_not_domResp`). |
| CLAIMS.jsonl CL-169 (RULES T28) | no note | a `tc_applied` object: TC-022, tracker #40, authority TC-020 with W-017, W-024, W-025, W-028; effect "annotation only: inapplicable to cells; statement unchanged"; it cites the witness `cell_residuals_oppose_single` | Statement, status `approved`, approval INTERIOR. `residuals_oppose_needs_mixed` stands for `Placement`. |
| CLAIMS.jsonl CL-186 (THEORY line 284, the construction paragraph) | no note | a `tc_applied` object: TC-022, tracker #40, authority TC-020 with W-018; effect "annotation only: 'expressions' reads 'cells'; statement unchanged" | Statement, status `approved`, approval W-002 (Will, 2026-10-15, "2. approve"). THEORY.md line 284 is kept word for word as history. |
| CLAIMS.jsonl CL-170, CL-171, CL-172 (RULES T29, T30, T31) | no note | a `tc_applied` object each: TC-022, tracker #40, authority TC-020 with W-017, W-025, W-028 (the R2 and D3 row for "stands for cells", W-028 for the hull's status; review F7). Each note names the cell-form Lean theorems: `Cells.zero_sets_agree_hull`/`_shadow`, `Cells.totalGap_hull`/`_shadow`, `Cells.H1_iff_interior_hull`. CL-172's note says there is no cell-form `H1_iff_interior_shadow`, so T31's shadow side for cells rests on TC-020's reading (review F8); effect "annotation only: stands for cells as a positional fact; the hull is named as a rule and witness, not as a candidate; statement unchanged" | Statements, status `approved`, approval INTERIOR. "Hull or shadow" stays: it names no candidate, and the hull is the witness TC-020 keeps. |

**The equation edit is the smallest one that works.** The quantifier already binds $c$, so changing the one bound letter inside the pairing is enough. Two alternatives were set aside:

- Writing $B(q,c)$ would drop the operator. CURRENT-POSITION and SIGNATURE (Σ-F9) both use it, and Lean's `Cells` structure keeps it as the field `place`.
- Adding a dated note was not needed. The line states no superseded sentence; it is the second half of a formula whose first half TC-020 had already applied.

The register rows use TC-021's field `tc_applied`, because these notes are added on 2026-10-27 under TC-022. A `tc_note` would look like TC-020's own note of 2026-10-22, and none of these rows has one. Each note says the statement is unchanged, so no `revised_from` or `carrier_note` is needed. Each edited line is the old line with one field appended, and nothing else in the line moves.

## Which rows this pass annotates, and which it does not

**The rule applied.** This pass annotates:

- the rows the #38 review and #37 named, which are CL-168, CL-170, CL-171 and CL-172 (from TC-021's "Left for the head");
- two more rows found on the way: CL-169 (T28, the same TC-020 consequence as CL-168) and CL-186 (THEORY line 284, the word-for-word carrier of a sentence Will approved by name).

It is not a sweep of the register.

**What is left.** The review (F3) counted the approved rows whose statement still says "expression" and that carry no TC note. There are 24, listed below with their line in CLAIMS.jsonl, their carrier, and their THEORY.md locations.

- None is annotated by this record.
- For most of them the same authority would apply: TC-020 with W-018, "expression" reads "cell".
- Four need a per-row reading, because "expression" is not the cell sense there, so W-018's reading may not apply. They are CL-077 (the ordinary sense), CL-024's "observed aggregate expression" sentence, CL-197 (the observed aggregate) and CL-039 (a historical label). Recheck R2.
- Annotating them is a separate pass.
- Some carriers are already covered by CURRENT-POSITION §2a's blanket note at line 77, so their carrier text is consistent. Their register statements are not annotated.

| row | CLAIMS.jsonl line | carrier | THEORY.md location | approval | status of note |
|---|---|---|---|---|---|
| CL-007 | 7 | CURRENT-POSITION.md 27 | 49 | S49 | not annotated; same authority would apply; a separate pass |
| CL-016 | 16 | CURRENT-POSITION.md 49 | 75–84, 100–104 | S49 | not annotated; same authority would apply; a separate pass |
| CL-021 | 21 | CURRENT-POSITION.md 59 | 73, 82 | S49 | not annotated; same authority would apply; a separate pass |
| CL-024 | 24 | CURRENT-POSITION.md 65 | 140, 284 | S40 | not annotated; needs a per-row reading: 'expression' is not the cell sense here (in "The observed aggregate expression is distinct from that reference", the first of its two 'expression' sentences; its later "fixed by the expressions" is the unit sense); a separate pass |
| CL-031 | 31 | CURRENT-POSITION.md 83 | 258–282 | INTERIOR | not annotated; same authority would apply; a separate pass |
| CL-039 | 39 | CURRENT-POSITION.md 110 | 146, 166 | S41 | not annotated; needs a per-row reading: 'expression' is not the cell sense here ("the later expression/state clarification" is a historical label); a separate pass |
| CL-077 | 77 | CURRENT-POSITION.md 231 | 51, 409 | S32 | not annotated; needs a per-row reading: 'expression' is not the cell sense here ("Gene expression and verbal expression illustrate the intended scope of “expression”" is the ordinary sense); a separate pass |
| CL-079 | 79 | CURRENT-POSITION.md 239 | 367 | S35 | not annotated; same authority would apply; a separate pass |
| CL-140 | 140 | formalization/RULES.md 95 | — | S52 | not annotated; same authority would apply; a separate pass |
| CL-146 | 146 | formalization/RULES.md 105 | — | INTERIOR | not annotated; same authority would apply; a separate pass |
| CL-147 | 147 | formalization/RULES.md 106 | — | INTERIOR | not annotated; same authority would apply; a separate pass |
| CL-149 | 149 | formalization/RULES.md 108 | — | INTERIOR | not annotated; same authority would apply; a separate pass |
| CL-155 | 155 | formalization/RULES.md 119 | — | INTERIOR | not annotated; same authority would apply; a separate pass |
| CL-156 | 156 | formalization/RULES.md 121 | — | W-009 | not annotated; same authority would apply; a separate pass |
| CL-159 | 159 | formalization/RULES.md 129 | — | INTERIOR | not annotated; same authority would apply; a separate pass |
| CL-160 | 160 | formalization/RULES.md 130 | — | INTERIOR | not annotated; same authority would apply; a separate pass |
| CL-165 | 165 | formalization/RULES.md 135 | — | INTERIOR | not annotated; same authority would apply; a separate pass |
| CL-193 | 193 | CURRENT-POSITION.md 31 | 53, 59–61 | S54 | not annotated; same authority would apply; a separate pass |
| CL-195 | 195 | CURRENT-POSITION.md 69 | 116–125, 127–138 | S54 | not annotated; same authority would apply; a separate pass |
| CL-197 | 197 | CURRENT-POSITION.md 269 | 393–401 | S54 | not annotated; needs a per-row reading: 'expression' is not the cell sense here ("reconstruction of the aggregate expression" is the observed aggregate, not a unit); a separate pass |
| CL-198 | 198 | CURRENT-POSITION.md 275 | — | S54 | not annotated; same authority would apply; a separate pass |
| CL-199 | 199 | CURRENT-POSITION.md 85–87 | 258–282 | INTERIOR | not annotated; same authority would apply; a separate pass |
| CL-205 | 205 | formalization/RULES.md 156 | — | W-015 | not annotated; same authority would apply; a separate pass |
| CL-207 | 207 | CURRENT-POSITION.md 102 | 61, 296, 329, 398, 405 | W-015 | not annotated; same authority would apply; a separate pass |

## Not changed, and why

- **CL-173 (T32, the cylinder) needs no note.** It does not name the hull, and TC-020 lists it among the results that stand.
- **THEORY line 284 is kept word for word.** It reads "does not compute $A$ from the expressions", and it is the whole carrier of CL-186, which Will approved by name (W-002, 2026-10-15, "2. approve"). An in-place edit was tried first. It made `claims_register.py check` report `theory/APPROVALS.jsonl: W-002 rules on unknown or retired id 'CL-186'`, so it was reverted. On the head's decision, the reading under W-018 is carried by CL-186's `tc_applied` note instead. This follows `21b654b`'s practice of leaving the carrier lines of ruled sentences verbatim.
- **THEORY line 28 is left as it is, on the head's instruction.** It reads "The model does not infer or select the axiom from the observed expressions."
- **THEORY line 49 is now known to be inaccurate, and nothing in THEORY.md says so.** It reads "The word "expression" is kept in this document only where a historical ruling is quoted". Lines 28 and 284 use the word outside any quotation.
  - Line 284's reading is recorded only in CL-186's register note, which a reader of THEORY.md does not see.
  - Correcting line 49, or marking lines 28 and 284, is left for a separate tracker item (review F4).
  - That item may need a line-neutral edit, or a question to Will about his approved sentence at line 284.
- **Line 294 is left as it is.** It quotes a superseded sentence inside a dated note, which line 49 permits.
- **CURRENT-POSITION line 87** keeps "for every expression e in config(σ), ⟨⟨q,place(e)⟩⟩". Its §2a carries a blanket note at line 77: "expression" below is the adoption's own wording and reads "cell". That is that file's own convention, so the line is consistent and unchanged.
- **The candidate lists.** The register (CL-166) names the shadow and the reach. The TC-020 notes in CURRENT-POSITION line 271 and RULES E3 line 139, and THEORY §8 line 316, name the shadow, sector, Minkowski and fin. Neither list is changed. They are set out for Will in the run folder's RESULTS.md.
- **No Lean, no claim map, no approval carrier** is touched.

## Consequences

| ruling | consequence | carriers | Lean |
|---|---|---|---|
| W-018 | the §8 dual-interior formula pairs each cell's place, as its quantifier and prose already say; the register records that CL-186's "expressions" reads "cells" | THEORY.md line 273; CLAIMS.jsonl CL-186 | none: `Cells` and `exprInterior (C.placesAt s)` already encode the cell form |
| W-017, W-024, W-025 | the register rows for T27 and T28 say the claims fail for cells | CLAIMS.jsonl CL-168, CL-169 | none: `cell_tilt_bookkeeping_fails_hull` and `cell_residuals_oppose_single` are the witnesses; `two_routes` and `residuals_oppose_needs_mixed` stand for `Placement` |
| W-017, W-025, W-028 | the register rows for T29 to T31 say their hull is a rule and witness, not a candidate, and that they stand for cells | CLAIMS.jsonl CL-170, CL-171, CL-172 | none: `zero_sets_agree_*`, `totalGap_*`, `H1_iff_interior_*` stand as they are, and the cell forms `Cells.zero_sets_agree_*`, `Cells.totalGap_*`, `Cells.H1_iff_interior_hull` state them for cells; no cell-form `H1_iff_interior_shadow` exists |

## Verification boundary

The changes are:

- one symbol in THEORY.md (line 273);
- one appended field in each of six register rows.

No Lean source, declaration, claim-map row or approval changed.

**Checks.**

- `python3 .github/scripts/check_proofs.py` passed before these edits and after the first round. The final run fails on four errors, all caused by an untracked file from another worker in this worktree, `theory/proofs/lean/Obelisk/NeverRaisesInstances.lean` (it is not in the manifest and not imported). The head identifies it as #42's work in progress. TC-022 touches no Lean file.
- `python3 .github/scripts/claims_register.py check`, using the committed checker run with `python3 -I`, reports the same three errors before and after: two `../experiments/register` missing-index errors, and "CLAIMS.jsonl is stale".
  - While that "stale" error stands, the check cannot see statement edits. The evidence that no statement changed is the row-by-row JSON comparison in the review (`records/runs/20261027-theory-place-fix/review.md`, item 1).
- The outputs are in the run folder.

**Do not run `claims_register.py build`.** TC-021 explains why: it would retire hand-maintained rows and drop notes.

**The research contract pins THEORY.md.** Its refresh is ratchet's, afterwards (tracker #37's follow-up). The before and after sha256 are in RESULTS.md.
