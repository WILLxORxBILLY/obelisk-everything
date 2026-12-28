# Results: THEORY §8 place symbol, register notes, candidate lists (tracker #40)

tracker #40. Owner alpha-trion. Reviewer starscream. Change record: `theory/changes/TC-022-theory-place-symbol-and-register-notes.md`. Brief: `brief.md` in this folder. Base: 0ddb202.

## Bookkeeping note

**Committed at `35e9bce` and `8bae623`.** The head committed rounds 1 to 3 at `35e9bce` and the errata at `8bae623`. Any "uncommitted" or "not committed" below describes the worktree before the commit named. The recheck changes R1 to R3 are applied in the worktree and are not committed (see "Recheck changes applied").
*Status correction (2026-10-29, tracker #104):* the recheck changes R1 to R3 are committed at b619c35 (on main).

While this work was in progress, the head's commit `e0fb12e` (message: tracker #44) briefly included some of these #40 files:

- THEORY.md;
- CLAIMS.jsonl;
- this folder's `brief.md` and the two `*-before.txt` files.

That commit was then replaced by `2940f03`, which has the same message and contains none of them. `e0fb12e` is now on no branch.

At the time of writing, HEAD is `e21ca30`, and every #40 file listed under "Files written" is uncommitted in the worktree. I changed no history.

## Errata applied (review: `review.md`, starscream, pass with changes, 10 findings)

Applied in the worktree after `35e9bce`, and committed by the head at `8bae623`. THEORY.md is unchanged.

| finding | what was done | where |
|---|---|---|
| F1 | The account for Will now names the cylinder, the bell and "penrosing it" (wording corrected by recheck R1, below). It says where each was listed (RECORD-PROPOSAL line 78) and dropped (line 227): the cylinder with its reason (the zero condition fails), the other two without one. It cites #38's finding that no primary source for the bell or "penrosing it" is in git. | Item 3, plain words and Sources row B |
| F2 | The Will text now reads "The record ties this list to the interior section you approved on 12 October … The earliest copy we have, from 20 October, names three". The straight-down cone's origin is no longer stated as certain. | Item 3, plain words; Sources row A |
| F3 | No further rows annotated. Stated the rule applied: the rows the #38 review and #37 named (CL-168, CL-170 to CL-172), plus CL-169 and CL-186 found on the way. Listed the 24 remaining approved rows that still say "expression" and carry no TC note, by id, with their CLAIMS.jsonl line, carrier and THEORY locations, each marked "not annotated; same authority would apply; a separate pass". | Item 2; TC-022, new section "Which rows this pass annotates, and which it does not" |
| F4 | Line 28 is now said to be left on the head's instruction, and nothing more; the wrong "location of CL-002" reason is removed. The record says line 49's sentence is now known to be inaccurate at lines 28 and 284, with nothing in THEORY.md saying so, and proposes a separate tracker item. | Item 1, round 2; TC-022 "Not changed" |
| F5 | Bookkeeping note says the head committed rounds 1 to 3 at `35e9bce`. | top |
| F6 | CURRENT-POSITION §2a note cited at line 77, not 79. | Item 1; TC-022 |
| F7 | CL-170, CL-171 and CL-172 `tc_applied.authority.approvals` changed from [W-028] to [W-017, W-025, W-028]. | CLAIMS.jsonl; TC-022 tables |
| F8 | The CL-170 to CL-172 notes now name the cell-form theorems: `Cells.zero_sets_agree_hull`/`_shadow`, `Cells.totalGap_hull`/`_shadow`, `Cells.H1_iff_interior_hull`. CL-172's note says there is no cell-form `H1_iff_interior_shadow`, so T31's shadow side for cells rests on TC-020's reading. | CLAIMS.jsonl; Item 2; TC-022 |
| F9 | "never apply … and that part is proved" became "None of the proved links … covers the straight-down cone. What is proved is that it lacks the property those proofs need, not that the links fail for it." | Item 3, plain words |
| F10 | The derivation now shows that reach images of cone points stay in the cone, and that cells lie in the slab. | Item 3, derivation |

The CLAIMS.jsonl edits for F7 and F8 change only the `tc_applied` objects of CL-170, CL-171 and CL-172 (the approvals list and one sentence added to `text`). No statement, status or other field changed.

**Register check, committed checkers, `python3 -I`.**

- **The checker at `35e9bce`.** The worktree's CLAIMS.jsonl, changes/README.md and TC-022 were copied into a `git archive 35e9bce` and checked there. Result: the three known errors, exit 1 (`register-check-after-errata-35e9bce-checker.txt`).
- **The checker at HEAD (`7708f8a`).** It includes #41's scoping change `9f7f9b8` and was run in the worktree. Result: only "theory/CLAIMS.jsonl is stale", exit 1, because #41 removed the two out-of-repo index errors (`register-check-after-errata.txt`).
- **What neither proves.** As the review's adversarial case shows, while "stale" stands the check cannot see statement edits. That no statement changed is shown by the JSON comparison, not by the check.

**Final sha256 after errata.**

- THEORY.md: `8450c6ba5907aa5c80d3ab17f5305ccc7b81dffb294ea674da3c98976d909f9b`. Unchanged since `35e9bce`; `git diff 35e9bce -- theory/THEORY.md` is empty.
- CLAIMS.jsonl: `29a2b6d2918fa8fb8cd0b9cd65544b6b41c7f4ade2b624a55b5de4cfd3d0220e`.
- changes/README.md: `121071247b0a69d68b5d7cf8ecb8ba1c8065713b2bd8ec098fb458b62b3ba622` (unchanged).
- TC-022: `b0287f90e18fa98deae7a1a89883fc9262da846f901275fcad102f5e04d89821`.

**Not mine, seen in the worktree.**

- During this round, other workers had uncommitted changes in the worktree to `theory/RECONCILIATION-20261020.md` and, later, to `theory/proofs/lean/Obelisk/WeekFacts.lean` and `check/WeekFactsAxioms.lean`. None of them is part of #40.
- `check_proofs.py` was not rerun; the head assigned its failure to #42.

## Recheck changes applied (review.md, recheck of `8bae623`, pass with changes, 3 findings)

Applied in the worktree after `8bae623`. Not committed. THEORY.md and CLAIMS.jsonl are unchanged.
*Status correction (2026-10-29, tracker #104):* committed at b619c35 (on main).

| finding | what was done | where |
|---|---|---|
| R1 | Paragraph heading now "Three items the notes attribute to you are on neither list". "your bell" and "what you called" are gone. The bell and "penrosing it" are described as mentioned in the notes, with no words of Will's found (#38 review `71cd35d` F2(b): RECORD-PROPOSAL line 78 is the only source in git, and it does not attribute "penrosing it" to Will). The cylinder is described as the measuring boundary he proposed, not as a drawing, with his quoted words from GAPS G11 and Q20c. | Item 3, plain words |
| R2 | CL-024 (its "observed aggregate expression" sentence), CL-039, CL-077 and CL-197 are marked "needs a per-row reading: 'expression' is not the cell sense here" in place of "same authority would apply". The surrounding text now says "for most of them". | Item 2 table and text; TC-022 table and text |
| R3 | The bookkeeping note and the "Errata applied" section now say the errata are committed at `8bae623`. | top; Errata applied |

**Register check, committed HEAD checker (`e78b461`, `python3 -I`, run in the worktree).** Result: "theory/CLAIMS.jsonl is stale", exit 1, the same as after the errata. The output is in `register-check-after-recheck.txt`.

**sha256 after the recheck changes.**

- CLAIMS.jsonl: `29a2b6d2918fa8fb8cd0b9cd65544b6b41c7f4ade2b624a55b5de4cfd3d0220e` (unchanged).
- THEORY.md: `8450c6ba5907aa5c80d3ab17f5305ccc7b81dffb294ea674da3c98976d909f9b` (unchanged).
- changes/README.md: `121071247b0a69d68b5d7cf8ecb8ba1c8065713b2bd8ec098fb458b62b3ba622` (unchanged).
- TC-022: computed after this file was written, and reported in the final message.

## Round 2 (head's message: CL-169, THEORY line 284, line 28 left alone)

- **CL-169: done.** It has the same `tc_applied` note as CL-168, with authority TC-020 (W-017, W-024, W-025, W-028), and it cites the witness `cell_residuals_oppose_single`. See item 2.
- **THEORY line 284: edited, then reverted. The head decided in round 3.**
  - I changed "does not compute $A$ from the expressions" to "…from the cells" (THEORY.md sha256 then `c485e2028bdfe81a70cc46465252a5b8ea960f25bc0bbcbf0bda64eb3e78ad75`).
  - `claims_register.py check` then reported a new error: `theory/APPROVALS.jsonl: W-002 rules on unknown or retired id 'CL-186'`.
  - Line 284 is the whole carrier of **CL-186**, which Will approved by name: W-002, 2026-10-15, "2. approve". The register lists that carrier under `carriers`, not under `locations`. My first-round location scan read only `locations`, so it missed this, and my first-round text wrongly presented line 284 as free of any approved row. That error is mine.
  - `21b654b` kept the carrier lines of such ruled sentences verbatim, and TC-020 keeps Will's approved sentences in place as history. So I restored the line, and the register check is back to its three known errors.
  - **Option (recommended): keep line 284 verbatim, and annotate CL-186.** Add a `tc_applied` note saying "expressions" reads "cells" under W-018, with the statement unchanged. The check stays clean.
  - **Option: edit the line, and revise CL-186 with `revised_from`.** This changes the words of a sentence Will approved one by one, and it leaves the new register-check error in place until the generator can read dated notes.
- **Line 28: left alone,** as instructed.
- **`check_proofs.py` now fails, for a reason outside this work.** An untracked file from another worker in this worktree, `theory/proofs/lean/Obelisk/NeverRaisesInstances.lean`, is not in the manifest and not imported. All four errors name it. TC-022 touches no Lean file.

## Round 3 (head: take the recommendation on line 284)

- **THEORY line 284 is kept word for word.** It is CL-186's carrier, approved by Will as W-002, and it stays as history.
- **CL-186 now has a `tc_applied` note.** It records TC-022, tracker #40 and authority TC-020 with W-018, with effect "annotation only: 'expressions' reads 'cells'; statement unchanged". The note text quotes W-018 and W-002 and says why the carrier stays verbatim. Only the new field was added.
- **`claims_register.py check`** gives the three known errors, identical to the before run, when the committed checker (HEAD `6de17b7`) is used. That run is in `register-check-after.txt`, and I repeated it with `git show HEAD:.github/scripts/claims_register.py` against the working tree.
  - Another worker has since left uncommitted edits in this worktree to `.github/scripts/claims_register.py` and four other `.github/scripts` files. With those edits, the check reports only "theory/CLAIMS.jsonl is stale": the two `../experiments/register` index errors are gone. That change is theirs, not this work's.
  - To run the committed version I wrote it to a temporary file, `.github/scripts/_head_claims_register_tmp.py`, and deleted it straight after. That was a brief write under `.github/`; no tracked file there was touched.
- **The `check_proofs.py` failure** comes from #42's in-progress Lean file (the head's identification), and I left it alone as instructed.
- **Final sha256.** THEORY.md is `8450c6ba5907aa5c80d3ab17f5305ccc7b81dffb294ea674da3c98976d909f9b` (line 273 is the only change). CLAIMS.jsonl is `65f78256ae130d25e378c445884ada26a79cbc4e78f589b77c0933132c65f81b`.

## Item 1: THEORY §8, the dual-interior equation

**Picture.** Two cells sit at one height on opposite sides of the cone.

- **Each cell's part.** Each one opposes the cone points whose direction from A is more than a right angle from its own.
- **Before.** The formula said "for every cell c, pair q with the place of e". No e is bound, so the text did not say which cell each pairing uses.
- **After.** It says "for every cell c, pair q with the place of c", so the cone loses both opposed parts. That is what the §8 prose and CURRENT-POSITION §2a already say. It is also what Lean computes: `exprInterior (C.placesAt s)`, with `Cells.place : Label → M → Place`.
- **What changes.** No shape and no volume. The formula now names the region the prose described.

**Ruling applied.** W-018 (Will, 2026-10-22 08:36): "expression shouldn't be considered a unit we'll just ditch expression altogether. content goes too. it's "cells" and those are the fundamental units." Commit `21b654b` had applied it to the quantifier on line 274 and not to the paired term on line 273.

**The edit (the only change to THEORY.md):**

| line | before | after |
|---|---|---|
| 273 | `I(\sigma)=\{q\in C:\ B(q,\operatorname{place}(e))\geq0` | `I(\sigma)=\{q\in C:\ B(q,\operatorname{place}(c))\geq0` |

**§8 lines changed, for the contract refresh:** line 273 only, and that is final. The round-2 line-284 edit was reverted. One character changed: `e` became `c` inside `\operatorname{place}(…)`. The line count is still 413, and no other line moved.

| THEORY.md | sha256 |
|---|---|
| before (0ddb202) | `c1d9b5e41c7cd7de040916ec5381a147dd2ee44f4d7822a124e11d7247e43f48` |
| after, final (working tree, uncommitted) | `8450c6ba5907aa5c80d3ab17f5305ccc7b81dffb294ea674da3c98976d909f9b` |

**Why this is the least text.** The quantifier already binds `c`, so the only change needed is the one letter inside the pairing.

- **The operator is kept.** `\operatorname{place}` is what CURRENT-POSITION line 87 and SIGNATURE Σ-F9 use, and Lean's `Cells` structure names its field `place`.
- **No dated note is added.** The line states no superseded sentence. It is the unapplied half of a formula that TC-020 had already applied.

**Found, not changed.** THEORY §3 line 49 says "The word "expression" is kept in this document only where a historical ruling is quoted". Two lines do not follow that:

- line 28: "The model does not infer or select the axiom from the observed expressions." It is left as it is, on the head's instruction.
- line 284, in §8 after the equation: "does not compute $A$ from the expressions". This is the whole carrier of CL-186, approved by Will by name (W-002). It is kept verbatim, and CL-186 carries the reading; see Rounds 2 and 3.

Line 28 is left on the head's instruction. Line 284 is kept verbatim, and CL-186 is annotated (round 3).

So line 49's sentence is now known to be inaccurate at lines 28 and 284, and nothing in THEORY.md says so. CL-186's note is in the register only. This is proposed as a separate tracker item: a line-neutral correction of line 49 or a marking of lines 28 and 284, possibly after a question to Will about his approved sentence at line 284 (review F4).

CURRENT-POSITION line 87 keeps "expression e … place(e)". Its §2a note at line 77 says "expression" there is the adoption's own wording and reads "cell". That line is therefore consistent and unchanged.

## Item 2: register rows CL-168 to CL-172, and CL-186

Each row gets one appended `tc_applied` object, in TC-021's style. The object carries:

- `tc`: TC-022;
- `date`: 2026-10-27;
- `tracker`: #40;
- `authority`: TC-020 with its W-keys;
- `effect`, which always begins "annotation only" and ends "statement unchanged";
- `text`.

No statement, status, approval or other field changed. Each edited line equals the old line minus its closing brace, followed by the new field.

I used `tc_applied`, not `tc_note`. On these rows a `tc_note` would look like TC-020's note of 2026-10-22, and this note was added on 2026-10-27.

| row | RULES row | ruling on record that warrants a note | note says |
|---|---|---|---|
| CL-168 | T27, the gap's two routes; "Hull and shadow qualify; reach does not." | TC-020's consequence row for R2 and D3 (W-017 "we're ditching the fixity of the height…", W-025 "Different heights at different moments"), with W-024 "Can change": "T27, T28 claims fail for cells under hull and shadow". W-028 for the hull's status. | Fails as a claim for cells. Lean witness `cell_tilt_bookkeeping_fails_hull`, stated for the hull. For one cell the shadow is the same set by the definitions, but no Lean lemma states that. "Hull and shadow qualify; reach does not" is kept as mathematics (`hull_domResp`, `shadow_domResp`, `reach_not_domResp`). The hull is no longer a candidate (W-028). `two_routes` and the related theorems stand for `Placement`. |
| CL-169 (round 2) | T28, the two residuals move strictly opposite only in mixed windows | same as CL-168 | Fails as a claim for cells. Lean witness `cell_residuals_oppose_single`: one cell, one move, no appearance or cessation, while the interior residual rises and the hull gap falls. It is stated for the hull, with the same one-cell coincidence caveat as CL-168. `residuals_oppose_needs_mixed` stands for `Placement`. |
| CL-170 | T29, zero sets agree | the same consequence row (W-017, W-025): "T29–T32 stand as positional facts"; W-028 (D16, Will: "no i don't believe so"), which TC-020 reads as keeping the hull "as mathematics and as the witness for T29–T31" | Stands for cells as a positional fact. "Hull" here is the hull as a rule and witness, not as a candidate. `zero_sets_agree_*` stand; the cell forms `Cells.zero_sets_agree_hull`/`_shadow` state it for cells (errata F8). Authority W-017, W-025, W-028 (errata F7). |
| CL-171 | T30, total gap | same as CL-170 | Same as CL-170. `totalGap_*` stand; cell forms `Cells.totalGap_hull`/`_shadow`. |
| CL-172 | T31, H1 ⇔ the interior residual is never zero | same as CL-170 | Same as CL-170, and the equivalence says nothing about whether H1 is true (T17). `H1_iff_interior_*` stand. The cell form `Cells.H1_iff_interior_hull` exists; there is no cell-form `H1_iff_interior_shadow`, so the shadow side for cells rests on TC-020's reading. |

A ruling on record warrants a note for each of the five rows, so none was left without one.

**Which rows this pass annotates (errata F3).** This pass annotates:

- the rows that the #38 review and #37 named: CL-168, CL-170, CL-171, CL-172;
- two more found on the way: CL-169 and CL-186.

It is not a sweep of the register. The 24 approved rows below still say "expression" and carry no TC note. None of them is annotated here. For most of them the same authority would apply (TC-020 with W-018: "expression" reads "cell"). Four need a per-row reading, because "expression" is not the cell sense there, so W-018's reading may not apply. They are CL-077 (the ordinary sense: gene and verbal expression), CL-024's "observed aggregate expression" sentence, CL-197 (the observed aggregate) and CL-039 (a historical label) (recheck R2). Annotating any of them is a separate pass.

Some of their carriers are covered by CURRENT-POSITION §2a's blanket note at line 77. CL-199 is the register's form of the dual-interior formula. Its THEORY location 258–282 includes line 273, which this pass fixed, but its register statement still reads "for every expression e … place(e)".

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

**CL-186 (round 3).** This is THEORY line 284, approved by Will as W-002. Its note is authorised by TC-020 with W-018 and records that "expressions" reads "cells". The statement is unchanged, and the carrier line is kept word for word as history.

CL-173 (T32, the cylinder) needs nothing. It does not name the hull, and TC-020 lists it as standing.

CLAIMS.jsonl sha256:

- before (0ddb202): `d9f4cec87acd32d87f012a6a27bf61cab95ba2a399e422da85fa95c7b00a95f4`
- after round 1: `d385d3f00466cb06d28be58998cf68ee2e00205ca51b4e09ab8c850ee4dbc3de`
- after round 2: `d0e92e9ecebb8d72861f510eaffaf4d25562dc19b9f2e830a6b4fd14cd1a67ca`
- after round 3 (final): `65f78256ae130d25e378c445884ada26a79cbc4e78f589b77c0933132c65f81b`

## Item 3: two lists of drawings still in play (nothing changed)

*Answered 2026-10-27 night: put by the new head in one line ("Which drawings stay in play: the four in the theory text, the three being tested, all five, or another set?"); Will: "The four". Recorded as W-040; applied under TC-025 (tracker #80).*

### In plain words, for Will

The record names two different sets of drawings as "still in play", and neither set is in your words.

**The first list** is in the list of claims. It names two drawings:

- **the tent:** each cell joined to the cone by straight lines;
- **the straight-down cone:** a cone with the main cone's own 45° sides, pointing straight down from the cell to the floor. It is added on its own and does not fill the space between it and the main cone or other cells.

The record ties this list to the interior section you approved on 12 October ("this was a valid pass and it belongs in the theory formally"). That approval was of the whole section, and you did not name the drawings one by one. The text of that day is not in the repository. The earliest copy we have, from 20 October, names three:

- the drawing that wraps the cone and every cell in one lump;
- the tent;
- the straight-down cone.

The straight-down cone appears in the formal-proof work as its own addition, not as your term. Whether it was already in the text you approved, we cannot tell. On 26 October the lump was taken off the list because of your answer "no i don't believe so", to whether the space between two cells on opposite sides should count as extra room. Nothing you have said touches the straight-down cone.

**The second list** is in the theory text, the current-position text and the rules. It names four drawings:

- **the tent;**
- **the own-distance drawing:** everything between the cone and the line from the top point through the cell, out to the cell's own distance from the top point;
- **the slid cone:** the cone slid along the straight line from the top point to the cell;
- **the blade:** a thin blade standing out from the cone toward the cell.

The research session wrote this list on 22 October, right after the same answer of yours. It was that session's own summary of what was on the table. Its working notes had included the straight-down cone a few pages earlier, and the final summary leaves it out without saying why.

**Three items the notes attribute to you are on neither list.** The same working notes also named three things that are on neither list:

- **The cylinder.** You proposed it as a boundary for measuring the room, not as a way of drawing: "this is why i think perhaps the circumference of the cone base should be a cyllindrical boundary that extends up the height of the apex", and later "the cylinder itself is a chosen cutoff". The summary dropped it with a reason: with it, the extra room is not zero even when every cell sits on the cone's surface.
- **A bell.** The notes mention a bell and date it to 18 October. We have not found your words for it anywhere in the repository.
- **Something called "penrosing it".** A record from 19 October mentions it. We have not found your words for it either.

The summary dropped the bell and "penrosing it" without a reason.

**A third, shorter mention.** On 26 October you said: "Keep the tent as the working default; let a test on real motion decide the drawing." The record of that answer adds, in its own words, that the own-distance drawing and the slid cone stay in play beside the tent. It does not mention the blade or the straight-down cone.

**One fact that may help.** For any one cell, the straight-down cone is the last position of the slid cone. The slid cone covers every position from the top point down to the cell, and the straight-down cone keeps only the final one. So wherever the straight-down cone draws, the slid cone draws too. This follows from the two definitions; it is not a computer-checked proof. None of the proved links between the extra room outside the cone and the accounting inside it covers the straight-down cone. What is proved is that it lacks the property those proofs need, not that the links fail for it.

**What your answer would do.** The question already on record asks which of these drawings you want kept in play. Your answer would bring both lists into line with your words.

| if you keep… | the list of claims (now: tent, straight-down cone) | the theory text (now: tent, own-distance, slid cone, blade) |
|---|---|---|
| all five | gains the own-distance drawing, the slid cone and the blade | gains the straight-down cone |
| the four in the theory text | loses the straight-down cone; gains three | unchanged |
| the three now being tested (tent, own-distance, slid cone) | loses the straight-down cone; gains two | loses the blade |
| the tent and the straight-down cone | unchanged | loses three; gains the straight-down cone |
| any other set | becomes that set | becomes that set |

Whatever you answer:

- no drawing is chosen by it, and the test on real motion still decides among the ones you keep;
- your words would go in a new change record;
- the theory text would get dated notes beside the old sentences;
- the list of claims would be revised, with the old wording kept.

The computer-checked proofs would not change, because they define every drawing and select none.

### Sources (for the head and the reviewer; not for the question)

| list | where it stands now | how it got there | Will's words behind it |
|---|---|---|---|
| **A: shadow (tent), reach** | CLAIMS.jsonl CL-166 statement and the `exterior-links` row. The pre-TC-020 sentence is still in RULES E3 line 139 and SIGNATURE Σ-F34 ("`convexHull`, `shadowCl`, `reach` as drawing rules"), each with a TC-020 note beside it. | (1) RULES E3 "The hull, shadow and reach rules are **candidates**" is present at the initial import `02536b9` (2026-10-20). Git history goes no further back. (2) SIGNATURE Σ-F34 gives the source as G33 (W12–W17), the interior research pass. (3) Lean `Reach`/`reachFun` (Interior.lean line 1175 on) carry the doc-comment tag "ADDED (L07)": a formalization addition, not Will's term. (4) TC-021, commit `8520c7a` (2026-10-26, #38), removed the hull from CL-166 and kept the reach, because no ruling covers it. | INTERIOR (2026-10-12): "this was a valid pass and it belongs in the theory formally", a section approval with no itemized list. The tie of the import's sentence to that approval is the register's attribution (CL-166's approval basis); the 2026-10-12 text is not in git (errata F2); S50/G08: the drawing rule "stays open"; W-028 removes the hull only. |
| **B: shadow, sector, Minkowski (sweep), fin** | TC-020 notes in CURRENT-POSITION line 271, RULES E3 line 139 and SIGNATURE Σ-F34; THEORY §8 line 316 ("Every remaining candidate (shadow, sector, Minkowski, fin)"); W-028's `scope` field in APPROVALS.jsonl | (1) RECORD-PROPOSAL (`records/runs/20261022-what-occupies/`, commit `84d151e`), line 78, lists "hull, shadow, reach (SIGNATURE Σ-F34, "not selected"), Will's cylinder (GAPS.md:106, 2026-10-11), Will's Gaussian bell (Discord 2026-10-18) and "penrosing it" (2026-10-19), and now the sector rule". Line 223 adds the Minkowski sweep and the fin family (from the filed envelope-rules report). Line 227, "Net for D6", gives "hull, shadow, sector, Minkowski, fin" and drops the reach without a stated reason. It also drops Will's cylinder, with a reason ("the cylinder failing the zero condition", which is T32's cylinder: gap 2π/3 while IRV = 0), and the Gaussian bell and "penrosing it" without one. Line 78 attributes the bell to Will; no source in git attributes "penrosing it" to him (#38 review `71cd35d` F2(b)). The #38 RESULTS (`records/runs/20261026-carrier-integration/RESULTS.md`, "What was dropped from the earlier draft") found no primary source for the bell or "penrosing it" in git: `git log --all -S` finds only RECORD-PROPOSAL line 78 and #38's own files, and `.arkenos/` and `.optimus/` give nothing. The same RESULTS cites Will's cylinder as a measuring boundary (GAPS G11, "this is why i think perhaps the circumference of the cone base should be a cyllindrical boundary that extends up the height of the apex"; GAPS Q20c, "the cylinder itself is a chosen cutoff"). (2) TC-020 `bdfa7ff` (D16 binding reading; D6 under "Left open"). (3) APPROVALS `a26c4e8` (W-028 scope). (4) Carriers `21b654b`. | W-028 "no i don't believe so" (removes the hull); D6 "Not done" and D9 "Go ahead" (examine an A-centred distance-aware rule, which produced the sector). No Will words list B. |
| **C: tent, sector, sweep** | W-031's `scope` field ("the sector and the sweep stay in play beside it"); `package/src/obelisk/regions.py` `DRAWINGS = ("tent", "sector", "sweep")` | the head's record of W-031 (2026-10-26); the software has had three drawings since #21 because no fin is implemented | W-031: "Keep the tent as the working default; let a test on real motion decide the drawing." The list is the recorder's text. |

**What an answer would touch:**

- in list A: CL-166, `exterior-links`, and the claim-map `exterior-links` sentence "The reach candidate is not dominance-respecting". That sentence is the claim map's, and editing it is not mine.
- in list B: CURRENT-POSITION line 271, RULES E3 line 139, SIGNATURE Σ-F34 and THEORY §8 line 316, each as a dated note. W-028's scope is append-only history and would be followed by a new W-key.
- The package only if the fin were kept and implemented (ratchet).
- Lean in no case.

**Application leakage check.** Neither list shows a Canonicle-motivated definition. The words "canonicle oversight" in `02536b9`'s message name the repository the theory was imported from. They are not a motivation. I found no evidence either way for the reach before that import.

**The slid cone contains the straight-down cone (derivation, not Lean-checked).**

- The sweep of p is ([A,p] + C) cut to the slab. At μ = 1 the condition in `regions.in_sweep_of` is (1 − h_q) − (1 − h_p) ≥ |q_xy − p_xy|, that is, h_p − h_q ≥ |q_xy − p_xy|. That is Lean's `Reach q p`.
- With the slab's floor h_q ≥ 0, the μ = 1 slice is exactly `reachFun`'s added set for p. The point p itself is in the sweep at μ = 1 with q = p.
- The reach drawing is `reachFun (X ∪ cone)`, so the reach images of cone points must also be covered. They stay in the cone: if q is in reach of a cone point p, then ‖q.1‖ ≤ ‖p.1‖ + (p.2 − q.2) ≤ (1 − p.2) + (p.2 − q.2) = 1 − q.2, and 0 ≤ q.2 ≤ p.2 ≤ 1.
- Cells lie in the slab (0 ≤ h < 1), so the slab cut in `in_sweep_of` removes nothing the reach adds: every point the reach adds has 0 ≤ h_q ≤ h_p.
- Both drawings contain the cone and are unions over cells. So for every finite set of cells, the reach drawing is a subset of the sweep drawing (errata F10; the review reproduced it, item 8).

## Checks run

Both checks were run at the start, before any edit (`*-before.txt`). They were run again after round 1, and the final runs are in `*-after.txt` (`check_proofs.py` after round 2, `claims_register.py check` after round 3).

| check | before | after |
|---|---|---|
| `python3 .github/scripts/check_proofs.py` | PASS, exit 0 | PASS after round 1. Final run: FAIL, 4 errors, all naming the untracked `Obelisk/NeverRaisesInstances.lean`, #42's in-progress file per the head; nothing in TC-022 touches Lean. |
| `python3 .github/scripts/claims_register.py check` | exit 1: `../experiments/register/hypotheses/README.md: missing index`; `../experiments/register/lessons/README.md: missing index`; `theory/CLAIMS.jsonl is stale` | final run (after round 3) identical to before (`diff` empty). With the line-284 edit in place it added `W-002 rules on unknown or retired id 'CL-186'`, which disappeared on the revert. TC-022's header and index row raise no error. |

**Not run, and why:**

- **`claims_register.py build`.** It is forbidden: it would retire hand-maintained rows and drop notes (TC-021).
- **The research contract check, `check_research.mjs`.** The brief did not list it. The THEORY.md hash change means it will need ratchet's refresh. THEORY.md's math-block count is unchanged, because the edit is inside an existing `$$` block.
- **No Lean build.** No Lean file was touched.
- **No pytest.** No package file was touched.

Other hashes after the edits:

- `theory/changes/README.md`: `121071247b0a69d68b5d7cf8ecb8ba1c8065713b2bd8ec098fb458b62b3ba622` (before `baa0efa2…`);
- `theory/changes/TC-022-theory-place-symbol-and-register-notes.md`: `73f443afd3b20d99f858009ab42d940cd3dcc736fa80f561db69eb30a938db76`.

## Assumptions

- TC-020's consequence-row readings ("T27, T28 claims fail for cells…", "T29–T32 stand as positional facts") and its D16 reading are the binding readings on record. I cite them and do not re-derive them.
- `tc_applied` may carry an annotation-only effect. In TC-021 it always went with a statement edit; here the `effect` says "annotation only… statement unchanged". No script reads the field.

## What this does not establish

- No claim is adopted, revised or retired. Six statements are unchanged, and one formula symbol is corrected to match its own quantifier.
- No drawing rule is selected, ranked, added or dropped. The two lists stay as they are.
- Whether the reach, the blade or any other drawing stays in play is not decided.
- Nothing is said about whether H1 is true.
- No Lean statement was checked, built or changed. The claim that the slid cone contains the straight-down cone is a hand derivation, not a Lean proof.
- The shadow side of the T27 and T28 failures rests on the hull witness plus the two rules coinciding for one cell by definition. No Lean lemma states that coincidence.

## How to check

- `git diff 0ddb202 -- theory/THEORY.md`: one line, 273, with `place(e)` becoming `place(c)`. `shasum -a 256 theory/THEORY.md` gives `8450c6ba…`.
- `git diff 0ddb202 -- theory/CLAIMS.jsonl`: six lines (168 to 172, and CL-186's line). Each new line starts with the old line minus its final `}` and adds only `"tc_applied": {…}`.
- Run `python3 -c "import json;[json.loads(l) for l in open('theory/CLAIMS.jsonl')]"` to confirm every line still parses.
- `python3 .github/scripts/claims_register.py check`: the same three errors as before. `python3 .github/scripts/check_proofs.py`: PASS, unless another worker's untracked Lean file is present.
- For item 3: `git log -S'The hull, shadow and reach rules are **candidates**' -- theory/formalization/RULES.md` gives `02536b9`. `git log -S'shadow, sector, Minkowski, fin' -- theory/` reaches back to `bdfa7ff`. Also read RECORD-PROPOSAL lines 78, 223 and 227.

## Files written

- `theory/THEORY.md`: line 273.
- `theory/CLAIMS.jsonl`: lines 168 to 172, and CL-186's line.
- `theory/changes/TC-022-theory-place-symbol-and-register-notes.md`: new.
- `theory/changes/README.md`: the TC-022 index row.
- `records/runs/20261027-theory-place-fix/`:
  - `brief.md`, `RESULTS.md`;
  - `check-proofs-before.txt`, `check-proofs-after.txt`, `register-check-before.txt`, `register-check-after.txt`.

All of the above are uncommitted.
*Status correction (2026-10-29, tracker #104):* all of the above are committed: rounds 1 to 3 at 35e9bce, the errata at 8bae623, the recheck changes at b619c35 (all on main).
