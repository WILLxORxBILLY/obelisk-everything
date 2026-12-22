# TC-028 Will's four approved wordings of 15 October reach the carriers

```text
id: TC-028
status: applied
from: [TC-020, TC-023]
touches: [THEORY.md lines 343-344 (W-011) and 379 (W-006), formalization/RULES.md lines 121 (W-009) and 163 (W-004), CLAIMS.jsonl CL-156 CL-180 CL-187 CL-189 (notes only)]
level: core
ruling: W-067 (Will, 2026-10-29, head session obelisk-head-handover-a8d468, button "Yes, both") authorises applying W-004 "4. recommended revision", W-006 "nix the last sentence", W-009 "and okay" and W-011 "2. approve revision" (Will, 2026-10-15, Hermes session 20261015_033247_ed4ec5)
```

tracker #105. Owner alpha-trion. Reviewer starscream. Run folder `records/runs/20261029-fifteen-october-wordings/` (`brief.md` is the head's brief; `RESULTS.md` has the diffs, pins and checks; `WILL-TABLE.md` is the before/after table for Will). **Applied 2026-10-29** in the worktree of the head session; not committed by the owner, and it reaches `main` only on Will's word.

## Context

On 2026-10-15, in the Hermes session `20261015_033247_ed4ec5`, Will ruled on register rows one by one. For four rows he approved a revised wording rather than the carrier's text. The register took the revised wording as its `statement` and marked each row with the `carrier_note` "the carrier text predates the revision; the statement is the wording Will approved". The carriers themselves were never edited. For two weeks the approved text and the register said one thing, and THEORY.md and RULES.md said another. Inventory A of the organization exercise found this (`records/runs/20261029-organization/inventory/A-theory-carriers.md` §3 P2).

On 2026-10-29 Will clicked "Yes, both" (W-067). The message behind the button, drafted by the head, read: "first apply my four 15 October wordings that never reached the text, then clean up the approved text ... Show me every changed sentence before and after." This record is the first half of that word. It writes into the carriers the words Will approved on 15 October, and nothing else.

### The picture, before and after

**No shape changes.** All four changes are wording. None of them adds, removes or moves a cell. None changes the cone, the drawn region, the gap, a reading or any proved statement.

The one change that speaks about geometry is the first (W-004). Here is what its sentence says, in a picture.

- Stand at A, the point at the top of the cone, and look down.
- Put one cell on the input side of the axis and one on the output side, half a turn apart. For example, both at height 0.5, each 0.6 from the axis (the cone's surface at that height is 0.5 from the axis).
- Draw a line from A to each cell. The angle between the two lines at A is more than a right angle. Measured as RULES D12 measures it: (0.6)(−0.6) + (0.5)(0.5) = −0.11, below zero, so they oppose (D13).

The same holds for the local and global sides.

- **Before**, the RULES line said this with bold type and a label "G29" for the pole placement. It added a sentence about what S49 "said only", and a sentence saying the line "is listed for Will" with a draft file.
- **After**, it says the same geometric fact in the words Will approved. The picture is identical before and after.

## Routing evidence

**Verified before any edit** (worktree `obelisk-head-handover-a8d468` at `e6e65f3`):
- Each carrier line was read at the line inventory A gives: THEORY.md 337–344 and 379, RULES.md 121 and 163.
- Each register row was read in full (CL-180, CL-189, CL-156, CL-187). All four carry the `carrier_note` quoted above and an `approval` with `basis` "session ruling: revise".
- Each ruling was read in `theory/APPROVALS.jsonl` (W-004, W-006, W-009, W-011). Its `rules_on.wording` is identical to the register statement in all four cases.

**The 15 October exchange itself is not in this repository or on this machine as far as I could find.** I searched the repository, `.arkenos/`, `~/.hermes/sessions` and the Hermes message database (read-only) for the session id and the message ids that APPROVALS cites. The messages are not there. The readings below therefore rest on what APPROVALS records:
- `verbatim`: Will's words;
- `message_verbatim`: his whole message;
- `rules_on.wording` and `wording_source`: which proposal item was approved.

The two-way readings are flagged against those fields.

**CURRENT-POSITION.md was checked.** None of the four sentences occurs in it. Its §5 (line 193) already lists the distinct quantities without "energy": "L2, available capacity, supplied work, required work, and change in residual volume are distinct quantities." So it already agrees with W-011, and it is not touched.

**Copies not touched.** `theory/proofs/upstream/RULES.md` lines 121 and 163 hold the old wording. They are a frozen upstream copy, not a carrier.

## The four, one by one

### 1. W-004, register CL-180, formalization/RULES.md line 163 (§E5)

- **Will's words (2026-10-15, verbatim).** "4. recommended revision". The full message was "1. approve\n2. approve\n3. approve\n4. recommended revision". The wording approved is "hermes:…/m34, burst 1 item 4, proposed wording".
- **Register statement (CL-180).** "With the ruled pairing and the pole placement of S49, at A's own level input opposes output and local opposes global: poles half a turn apart are more than a right angle apart at A. This follows from the ruling; it is not a separate choice."
- **Carrier line before.** "With the ruled pairing and the pole placement of G29 (S49), at A's own level \*\*input opposes output and local opposes global\*\*: poles half a turn apart are more than a right angle apart at A. S49 said only "a placement, not a claim of independence". This follows from the ruling; it is not a separate choice. It is listed for Will with the §2 wording (SECTION2-DRAFT.md)."
- **Carrier line after.** The register statement word for word, then: "\*Applied 2026-10-29 (TC-028, W-004):\* Will's revised wording of 2026-10-15 ("4. recommended revision") replaces the earlier text of this line."
- **Reading.** Will chose the recommended revision, and its words are the register statement. Four things go with the old text:
  - "G29", an internal label;
  - the bold type;
  - the sentence about what S49 "said only";
  - the sentence that cites `SECTION2-DRAFT.md`.

  That file is not in this repository. TC-012 records the draft as missing from this checkout, and RULES §E6 says the same. Nothing replaces the reference, and no file is named in its place.
- **Left as it was.** The §E5 heading ("A consequence to show Will"). The TC-020 locus note on line 162, which still governs the reading for cells: A's own level has no occupant, and the consequence holds for cells below it.

### 2. W-006, register CL-189, THEORY.md line 379 (§11)

- **Will's words (2026-10-15, verbatim).** "nix the last sentence". The full message: "approve\nnix the last sentence\nno. very basically, …\nneed more detail on this". This was item 2 of the second burst. The wording approved is "carrier text with its last sentence removed, as Will ordered".
- **Register statement (CL-189).** "The formal encoding makes choices such as Euclidean coordinates and measurable regions. Those choices support precise statements and volume calculations."
- **Carrier line before.** "The formal encoding makes choices such as Euclidean coordinates and measurable regions. Those choices support precise statements and volume calculations. They do not supply an empirical coordinate reader, a population, or a causal mechanism."
- **Carrier line after.** The register statement word for word, then: "\*Applied 2026-10-29 (TC-028, W-006):\* Will's word of 2026-10-15, "nix the last sentence", is applied: the sentence that followed here is removed."
- **Reading.** One reading only. The removed sentence is not repeated in the note: Will ordered it out of the text. It stays in this record and in the register's `revised_from`.

### 3. W-009, register CL-156, formalization/RULES.md line 121 (§E1)

- **Will's words (2026-10-15, verbatim).** "and okay". The full message: "yes to your question. and okay".
  - "yes to your question" is W-007/W-008, on the agent rows.
  - "and okay" answers item 4 of the second burst, CL-156. The wording approved is "m66 item 4 proposed wording; m80 option 1 (recommended)".
- **Register statement (CL-156).** "Encoding choices: the bookkeeping words appeared, ceased, persists, moved in, moved out and outermost; and "finitely many expressions per state" where a theorem says so."
- **Carrier line before.** "\*\*Still ADDED (encoding choices, not ruled):\*\* the bookkeeping words appeared, ceased, persists, moved in, moved out, outermost; and "finitely many expressions per state" where a theorem says so."
- **Carrier line after.** The register statement word for word, then: "\*Applied 2026-10-29 (TC-028, W-009):\* Will's revised wording of 2026-10-15 ("and okay") replaces the earlier wording of this line."
- **Reading.** The label "Still ADDED … not ruled" goes, because Will approved the line in its revised form. The approved wording has no bold, so none is added. This is the narrower choice: the neighbouring labels in RULES are bold, but adding bold would be my formatting, not his words.
- **Line 122 is not touched.** It is TC-020's note for cells, and it ends "The bookkeeping on `Cells` (ceased, appeared, drew in, tilt rose, turned) is likewise ADDED". Its "likewise" now points back to a line that no longer says ADDED. W-009 predates cells by a week and cannot have ruled on the cell bookkeeping words. So line 122's statement stands as written. See "What this record does not decide".
- **TC-023's register note on CL-156 stands.** "finitely many expressions per state" reads "finitely many cells per state"; "outermost" has no referent for cells.

### 4. W-011, register CL-187, THEORY.md lines 337–344 (§9)

- **Will's words (2026-10-15, verbatim).** "2. approve revision". The full message: "1. approve\n2. approve revision\n3. approve revision\n4. approve revision". The wording approved is "m94 burst 3 item 2, proposed wording".
- **Register statement (CL-187).** "The following quantities remain distinct: activation, L2; available capacity; supplied work; required work; change in residual volume."
- **Carrier before (lines 337–344).** "The following quantities remain distinct:", a blank line, then six list items: "activation, $L2$;", "available capacity;", "supplied work;", "required work;", "energy;", "change in residual volume."
- **Carrier after (lines 337–344).** The same introduction and the same list without the "energy;" item. Line 343 is now "- change in residual volume.". Line 344 is a dated note, indented as a continuation of the last item: "\*Applied 2026-10-29 (TC-028, W-011):\* Will's revised wording of 2026-10-15 ("2. approve revision") is applied: "energy" is no longer in this list."
- **Layout.** The note takes the freed line, so no line of THEORY.md moves. The register's bindings (`theory/claims-bindings.json`, `design/THEORY-TEXT-COMPARISON.md`) cite THEORY.md by line number, and a moved line would bind the wrong text. The list keeps its layout and `$L2$`. The register statement is a flattened copy of the same list.
- **Reading, and the narrower choice.** The approved wording removes "energy" from the list only. Two nearby sentences still say "energy":
  - line 346: "**Density** describes the energy required to reduce a unit of residual space. This definition does not select an energy unit, aggregation rule, or evolution law."
  - line 348: "A relation between activation, work, energy, and geometric change needs additional stated assumptions and evidence."

  Read broadly, W-011 might mean energy should leave the section. Read narrowly, it means energy is not one of the listed distinct quantities. The register statement, Will's words and CURRENT-POSITION §5 (which keeps the density sentence with "energy") all support only the narrow reading. Lines 346 and 348 are other approved rows (comparison H2, H3), and W-011 did not rule on them. They are left as written.

## New prediction

None. No cell, region, gap, reading or proved statement changes.

## Options

None was put. Will ruled the wordings on 2026-10-15 and authorised applying them on 2026-10-29 (W-067). This record applies them; it proposes nothing.

## Recommendation

Not applicable (see Options).

## Will's ruling (verbatim)

- W-067 (2026-10-29): "Yes, both". This was a button click; its message, drafted by the head, is quoted under Context.
- W-004 (2026-10-15): "4. recommended revision".
- W-006 (2026-10-15): "nix the last sentence".
- W-009 (2026-10-15): "and okay".
- W-011 (2026-10-15): "2. approve revision".

## Consequences

- **Carriers.** THEORY.md lines 343, 344 and 379, and RULES.md lines 121 and 163, now carry the approved wordings with dated notes. No line was added, removed or moved in either file.
- **Register.** CL-180, CL-187 and CL-189 gain a `tc_applied` note. CL-156 gains a TC-028 `addendum` inside its TC-023 `tc_applied`. No statement, status, approval, key or `carrier_note` was edited. Each note says the carrier now matches the statement and the `carrier_note` is superseded.
- **The register's rebuild can no longer reconcile these four rows** (the statement check reports INCOMPLETE). This is a property of the builder, not of the theory:
  - The builder identifies a row by a hash of its carrier text and re-applies each 15 October ruling to the row with that id. With the carrier now in the approved words, the hash differs. A rebuild would retire the four ids and mint new ones, and the four rulings would then point at retired ids.
  - For line 121 the builder only recognises a line that starts "\*\*Still ADDED". The approved wording no longer starts that way.

  A two-part fix outside this record's files was tested on a scratch copy and returns the check to its pinned 59 differences (`RESULTS.md`, "Register: what applying the wordings does to the check"). That fix is the head's to decide. The theory text does not depend on it.
- **Research contract.** THEORY.md's whole-file sha256 and the §9 and §11 digests change. A new refresh block, `tc028Refresh`, pins them. The theory math is unchanged (164 tokens). The pinned document set gains this file.

## What this record does not decide

- **Whether "energy" should leave §9 altogether** (the density definition, line 346, and line 348). Not ruled. Left as written.
- **Whether the cell bookkeeping words (drew in, tilt rose, turned) are settled encoding choices like the older ones**, or remain ADDED as RULES line 122 says. W-009 predates cells. The "likewise" on line 122 now reads against a line that no longer says ADDED. This is for the clean edition (tracker #106) or for Will, not for this record.
- **What replaces the reference to the §2 draft wording** (`SECTION2-DRAFT.md`). Nothing does. RULES §E6 and TC-012 keep the pending §2 question as they had it.
- **The status of the §E5 heading** "A consequence to show Will", now that Will has approved its wording. Left as it was.
- **Any change to Lean.** No Lean file encodes these sentences. The pole-opposition consequence of W-004 has no Lean theorem of its own in `theory/proofs/lean/Obelisk/`, as far as a search for it shows.

## Flagged, not handled here

- **A research observation on the W-004 consequence as TC-020 narrowed it.** At A's own level, where the sentence put it, the angle at A between two places half a turn apart is always more than a right angle. Both lie at depth 0 below A, so D12 gives −r·r′ < 0.
  - Below A's level, the TC-020 locus note on RULES line 162 ("at any height, poles half a turn apart are more than a right angle apart at A") is exact only when at least one of the two cells lies beyond the cone's surface.
  - Two cells both on the surface, half a turn apart, are exactly a right angle apart: D12 gives −(1−h)(1−h′) + (1−h)(1−h′) = 0. So they do not oppose (D13 is strict). This is the 45° cone's self-duality.
  - Cells may sit on the surface (A13, "on or beyond").
  - This concerns TC-020's note and CL-180's `tc_note`, not Will's wording or this record. A one-line qualification ("unless both lie on the surface, where the angle is exactly right") would be a theory change, so it is listed for the head.
- **APPROVALS.jsonl W-067** has `"tc": null`. The head may set it to TC-028 with a correction row, as it did for W-054 and W-055.
- **The index row** for TC-028 in `theory/changes/README.md` is the head's to add, as for TC-027. Until it is added, `claims_register.py check` reports TC-028 missing from the index. The proposed row is in `RESULTS.md`.
- **`test_research.mjs`** lists the refresh blocks by name. It needs `'tc028Refresh'` added to `refreshBlocks`, as #83 and #103 did. That file is outside this record's list, so the one-line change is left to the head (patch in the run folder).

## Tests run

Before and after, with outputs in `records/runs/20261029-fifteen-october-wordings/outputs/`; the full table is in `RESULTS.md`.
- `claims_register.py check --statements`: before, 59 differences (sha256 619261b7…). After, INCOMPLETE, with the four ruling errors described under Consequences.
- `check --citations`: PASS before and after.
- The check-script suite: 21 failed / 114 passed before; 39 failed / 98 passed after. The after count is the same 21 plus 16 register tests that expect a build without errors, plus two subtests. With the tested register fix candidate and the index row, it is back to the same 21.
- The research checker: the same 9 baseline errors before and after. No theory section or file error after the `tc028Refresh` block.
- `test_research.mjs`: 15/16 before. After, 14/16 until `'tc028Refresh'` is added to its `refreshBlocks` list; with that one-line patch, 15/16.
- Lean: not run, because no Lean file changed.

## Questions for Will

None. All four wordings are fully determined by the approved text. The points above that only Will could settle (energy elsewhere in §9; the cell bookkeeping words) are not applied, and nothing in the four changes waits on them.

## Applied by the head (7b4f926), 2026-10-29

Addendum after the owner's report; the text above describes the state before it. The head applied the owner's `register_fix_candidate.py` as bookkeeping under W-066: the builder in `.github/scripts/claims_register.py` recognises the E1 line by its old start or by "Encoding choices:" (one condition widened); the `key` of the four rows set to the hash of their current carrier text: CL-156 `95743c92…` → `a3f2b401…`, CL-180 `4616f957…` → `18e4201d…`, CL-187 `846a34bd…` → `eb252a22…`, CL-189 `0b394346…` → `27686549…`. No statement, status or approval changed. Also: the index row added to `theory/changes/README.md`; the correction row W-067-tc appended to APPROVALS (W-067's `tc` is TC-028); `'tc028Refresh'` added to `test_research.mjs`'s list. Pins: register sha256 `18b7851e…` → `78381bdc…`; committed map `7cb7728a…` → `8289e40e…`; rebuild map `f9995c4c…` → `46e3d877…`. Final results: `check --statements` 59 differences, differences sha256 `619261b7…` (as before TC-028); `check --citations` pass; check-script suite 21 failed / 114 passed, the same 21; research checker pins match (119 documents); `test_research.mjs` 15 of 16 (the one pre-existing failure). Reviewed: `records/runs/20261029-fifteen-october-wordings/review.md` (pass with fixes; fixes applied). In the picture above, the cells are drawn at height 0.5: that illustrates the 22 October note (lower down), not the sentence's own level.
